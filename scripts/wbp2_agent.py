import json
import os
import re
import smtplib
from datetime import date
from email.message import EmailMessage
from pathlib import Path
import requests
from Bio import Entrez

# Config (loaded automatically from GitHub Secrets)
Entrez.email = os.environ.get("NCBI_EMAIL", "wajeehrathore84@gmail.com")
PROF_EMAIL = os.environ["PROF_EMAIL"]
SENDER_EMAIL = os.environ["SENDER_EMAIL"]
GMAIL_APP_PASSWORD = os.environ["GMAIL_APP_PASSWORD"]
SEEN_FILE = Path(__file__).parent / "seen_papers.json"

MIN_WBP2_MENTIONS = 3  # Require >= 3 WBP2 mentions across Title + Abstract

# Matches WBP2, WBP-2, Wbp2, wbp2, and full "WW domain-binding protein 2" variants.
# Paired parenthetical forms like "WW domain-binding protein 2 (WBP2)" count as 1 mention.
# Word boundaries (\b) prevent false matches like "WBP2NL" or "wbp-encoded".
WBP2_MENTION_RE = re.compile(
    r"\bww[- ]?(?:domain[- –]?)?binding protein[- ]?2\b(?:\s*\(\s*wbp-?2\s*\))?"
    r"|\bwbp-?2\b(?:\s*\(\s*ww[- ]?(?:domain[- –]?)?binding protein[- ]?2\b\s*\))?",
    re.IGNORECASE,
)

if SEEN_FILE.exists() and SEEN_FILE.read_text(encoding="utf-8").strip():
    seen = set(json.loads(SEEN_FILE.read_text(encoding="utf-8")))
else:
    seen = set()

new_papers = []
batch_keys = set()  # Prevents sending the same paper twice in one email


def normalize_title(t: str) -> str:
    return re.sub(r"[^a-z0-9]+", "", (t or "").lower())


def count_wbp2_mentions(title: str, abstract: str) -> int:
    combined_text = f"{title or ''} {abstract or ''}"
    return len(WBP2_MENTION_RE.findall(combined_text))


def clean_summary(abstract: str) -> str:
    if not abstract:
        return "No abstract available."
    sentences = re.split(r"(?<=[.!?])\s+", abstract.strip())
    if len(sentences) <= 2:
        return abstract.strip()
    return " ".join(sentences[-2:])


def extract_pubmed_doi(art: dict) -> str:
    article = art["MedlineCitation"]["Article"]
    for el in article.get("ELocationID", []):
        if getattr(el, "attributes", {}).get("EIdType") == "doi":
            return str(el).lower().strip()
    for aid in art.get("PubmedData", {}).get("ArticleIdList", []):
        if getattr(aid, "attributes", {}).get("IdType") == "doi":
            return str(aid).lower().strip()
    return ""


# 1. Search PubMed (NCBI E-utilities) — Title/Abstract across all WBP2 aliases
PUBMED_QUERY = (
    '"WBP2"[Title/Abstract] OR "WBP-2"[Title/Abstract] OR '
    '"WW domain binding protein 2"[Title/Abstract] OR '
    '"WW domain-binding protein 2"[Title/Abstract] OR '
    '"WW-domain binding protein 2"[Title/Abstract] OR '
    '"WW domain binding protein-2"[Title/Abstract] OR '
    '"WW domain-binding protein-2"[Title/Abstract] OR '
    '"WW-domain binding protein-2"[Title/Abstract] OR '
    '"WW-binding protein 2"[Title/Abstract]'
)

try:
    # Default PubMed esearch sort is Most Recent (Entrez indexing date descending)
    handle = Entrez.esearch(
        db="pubmed",
        term=PUBMED_QUERY,
        retmax=20,
    )
    pmids = Entrez.read(handle)["IdList"]
    unseen_pmids = [p for p in pmids if f"pmid:{p}" not in seen]

    if unseen_pmids:
        fetch = Entrez.efetch(db="pubmed", id=",".join(unseen_pmids), retmode="xml")
        for art in Entrez.read(fetch)["PubmedArticle"]:
            pmid = str(art["MedlineCitation"]["PMID"])
            article = art["MedlineCitation"]["Article"]
            title = str(article["ArticleTitle"])
            doi = extract_pubmed_doi(art)

            dedup_keys = [f"pmid:{pmid}", f"title:{normalize_title(title)}"]
            if doi:
                dedup_keys.append(f"doi:{doi}")

            if any(k in seen or k in batch_keys for k in dedup_keys):
                continue

            abstract_parts = article.get("Abstract", {}).get("AbstractText", [])
            abstract = " ".join(str(x) for x in abstract_parts) if abstract_parts else ""

            # Strict relevance gate: must mention WBP2 at least 3 times in Title + Abstract
            mentions = count_wbp2_mentions(title, abstract)
            if mentions < MIN_WBP2_MENTIONS:
                # Only mark as seen if an abstract is present; if PubMed hasn't indexed
                # the abstract yet and WBP2 is in the title, re-check on the next run.
                if abstract or count_wbp2_mentions(title, "") == 0:
                    seen.update(dedup_keys)
                continue

            batch_keys.update(dedup_keys)
            new_papers.append({
                "keys": dedup_keys,
                "source": "PubMed",
                "title": title,
                "mentions": mentions,
                "url": f"https://pubmed.ncbi.nlm.nih.gov/{pmid}/",
                "conclusion": clean_summary(abstract),
            })
except Exception as e:
    print(f"PubMed error: {e}")


# 2. Search OpenAlex — Restricted strictly to Title/Abstract + Articles/Reviews
OPENALEX_QUERY = (
    '("WBP2" OR "WBP-2" OR '
    '"WW domain binding protein 2" OR "WW domain-binding protein 2" OR '
    '"WW-domain binding protein 2" OR "WW domain binding protein-2" OR '
    '"WW domain-binding protein-2" OR "WW-domain binding protein-2" OR '
    '"WW-binding protein 2")'
)

try:
    res = requests.get(
        "https://api.openalex.org/works",
        params={
            "filter": (
                f"title_and_abstract.search:{OPENALEX_QUERY},"
                "type:article|review,"
                f"to_publication_date:{date.today().isoformat()}"
            ),
            "sort": "publication_date:desc",
            "per-page": 20,
            "mailto": Entrez.email,  # Polite pool for faster, reliable OpenAlex responses
        },
        timeout=15,
    )
    res.raise_for_status()
    for work in res.json().get("results", []):
        oid = f"oa:{work['id'].split('/')[-1]}"
        title = work.get("title") or "Untitled"
        doi = (work.get("doi") or "").replace("https://doi.org/", "").lower().strip()
        url = work.get("doi") or work.get("id")

        dedup_keys = [oid, f"title:{normalize_title(title)}"]
        if doi:
            dedup_keys.append(f"doi:{doi}")

        if any(k in seen or k in batch_keys for k in dedup_keys):
            continue

        inv = work.get("abstract_inverted_index")
        if inv:
            words = {pos: word for word, positions in inv.items() for pos in positions}
            abstract = " ".join(words[i] for i in sorted(words))
        else:
            abstract = ""

        # Strict relevance gate: must mention WBP2 at least 3 times in Title + Abstract
        mentions = count_wbp2_mentions(title, abstract)
        if mentions < MIN_WBP2_MENTIONS:
            if abstract or count_wbp2_mentions(title, "") == 0:
                seen.update(dedup_keys)
            continue

        batch_keys.update(dedup_keys)
        new_papers.append({
            "keys": dedup_keys,
            "source": "OpenAlex",
            "title": title,
            "mentions": mentions,
            "url": url,
            "conclusion": clean_summary(abstract),
        })
except Exception as e:
    print(f"OpenAlex error: {e}")


# 3. Email the professor & save state
if new_papers:
    body = f"Hello Professor,\n\nThe following {len(new_papers)} new WBP2 paper(s) were detected:\n\n"
    for p in new_papers:
        body += f"[{p['source']}] {p['title']} (WBP2 mentions in title/abstract: {p['mentions']})\n"
        body += f"Conclusion / Summary: {p['conclusion']}\n"
        body += f"Link: {p['url']}\n\n"

    msg = EmailMessage()
    msg["Subject"] = f"New WBP2 Literature Alert ({len(new_papers)} new)"
    msg["From"] = SENDER_EMAIL
    msg["To"] = PROF_EMAIL
    msg.set_content(body)

    with smtplib.SMTP_SSL("smtp.gmail.com", 465) as smtp:
        smtp.login(SENDER_EMAIL, GMAIL_APP_PASSWORD)
        smtp.send_message(msg)

    for p in new_papers:
        seen.update(p["keys"])
    print(f"Emailed {len(new_papers)} new papers.")
else:
    print("No new papers found.")

# Always persist seen state (including filtered-out noisy hits so they aren't re-checked)
SEEN_FILE.write_text(json.dumps(sorted(seen), indent=2), encoding="utf-8")
