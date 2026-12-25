import json
import os
import smtplib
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

seen = set(json.loads(SEEN_FILE.read_text())) if SEEN_FILE.exists() else set()
new_papers = []

# 1. Search PubMed (NCBI E-utilities)
try:
    handle = Entrez.esearch(db="pubmed", term="WBP2[Title/Abstract]", sort="pub_date", retmax=10)
    pmids = Entrez.read(handle)["IdList"]
    unseen_pmids = [p for p in pmids if f"pmid:{p}" not in seen]

    if unseen_pmids:
        fetch = Entrez.efetch(db="pubmed", id=",".join(unseen_pmids), retmode="xml")
        for art in Entrez.read(fetch)["PubmedArticle"]:
            pmid = str(art["MedlineCitation"]["PMID"])
            article = art["MedlineCitation"]["Article"]
            title = str(article["ArticleTitle"])
            abstract_parts = article.get("Abstract", {}).get("AbstractText", [])
            abstract = " ".join(str(x) for x in abstract_parts) if abstract_parts else "No abstract available."
            # Take the last 2 sentences as a quick conclusion fallback
            conclusion = " ".join(abstract.split(". ")[-2:])
            new_papers.append({
                "id": f"pmid:{pmid}",
                "source": "PubMed",
                "title": title,
                "url": f"https://pubmed.ncbi.nlm.nih.gov/{pmid}/",
                "conclusion": conclusion
            })
except Exception as e:
    print(f"PubMed error: {e}")

# 2. Search OpenAlex (Free Google Scholar alternative)
try:
    res = requests.get(
        "https://api.openalex.org/works",
        params={"search": "WBP2", "sort": "publication_date:desc", "per-page": 10},
        timeout=15
    )
    res.raise_for_status()
    for work in res.json().get("results", []):
        oid = f"oa:{work['id'].split('/')[-1]}"
        if oid in seen:
            continue
        title = work.get("title") or "Untitled"
        url = work.get("doi") or work.get("id")
        # Reconstruct abstract from OpenAlex inverted index if present
        inv = work.get("abstract_inverted_index")
        if inv:
            words = {}
            for word, positions in inv.items():
                for pos in positions:
                    words[pos] = word
            abstract = " ".join(words[i] for i in sorted(words))
            conclusion = " ".join(abstract.split(". ")[-2:])
        else:
            conclusion = "Full abstract not indexed—check link for conclusions."
        new_papers.append({
            "id": oid,
            "source": "OpenAlex",
            "title": title,
            "url": url,
            "conclusion": conclusion
        })
except Exception as e:
    print(f"OpenAlex error: {e}")

# 3. Email the professor & save state
if new_papers:
    body = f"Hello Professor,\n\nThe following {len(new_papers)} new WBP2 paper(s) were detected:\n\n"
    for p in new_papers:
        body += f"[{p['source']}] {p['title']}\n"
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
        seen.add(p["id"])
    SEEN_FILE.write_text(json.dumps(sorted(seen), indent=2))
    print(f"Emailed {len(new_papers)} new papers.")
else:
    print("No new papers found.")

