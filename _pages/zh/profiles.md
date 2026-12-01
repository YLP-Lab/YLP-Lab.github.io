---
layout: page
permalink: /people/
lang: zh
page_id: people
title: 团队成员
description: 宁波大学医学部林允斌教授癌症精准医学与转化肿瘤学实验室（YPLab）科研团队成员介绍。
nav: true
nav_order: 6
---

<style>
  /* ==========================================================================
     YPLab - Interactive Academic "People" Webpage (Website Theme Adaptive)
     ========================================================================== */
  #search-toggle .nav-link {
    font-size: 0 !important;
  }
  #search-toggle .nav-link i {
    font-size: 1rem !important;
  }

  .post-header {
    text-align: center;
    margin-bottom: 2.5rem;
    padding-bottom: 1.5rem;
    border-bottom: 1px solid var(--global-divider-color);
  }
  .post-header .post-title {
    font-size: clamp(2rem, 3.8vw, 2.65rem);
    font-weight: 800;
    letter-spacing: -0.02em;
    margin-bottom: 0.6rem;
  }
  .post-header .post-description {
    font-size: 1.02rem;
    color: var(--global-text-color-light);
    max-width: 680px;
    margin: 0 auto;
    line-height: 1.65;
  }

  .ylp-people-wrapper {
    padding: 0.5rem 0 3rem 0;
  }

  /* Category Sections & Elegant Horizontal Dividers */
  .ylp-category-section {
    padding: 2.5rem 0;
  }
  .ylp-category-section:first-child {
    padding-top: 0.5rem;
  }
  .ylp-category-divider {
    position: relative;
    border: 0;
    height: 1px;
    margin: 0.75rem 0;
    background: linear-gradient(
      90deg,
      transparent 0%,
      var(--global-divider-color) 15%,
      var(--global-theme-color) 50%,
      var(--global-divider-color) 85%,
      transparent 100%
    );
    opacity: 0.75;
  }

  .ylp-category-header {
    text-align: center;
    margin-bottom: 2.25rem;
  }
  .ylp-category-kicker {
    display: inline-block;
    font-size: 0.74rem;
    font-weight: 700;
    letter-spacing: 0.1em;
    color: var(--global-theme-color);
    background: rgba(38, 152, 186, 0.1);
    border: 1px solid rgba(38, 152, 186, 0.25);
    padding: 0.28rem 0.85rem;
    border-radius: 999px;
    margin-bottom: 0.65rem;
  }
  .ylp-category-title {
    font-size: clamp(1.45rem, 2.5vw, 1.85rem);
    font-weight: 700;
    color: var(--global-text-color);
    margin: 0;
    letter-spacing: -0.01em;
  }

  /* Responsive Grids */
  .ylp-pi-grid {
    display: flex;
    justify-content: center;
    align-items: stretch;
  }
  .ylp-pi-grid .ylp-person-card {
    width: 100%;
    max-width: 310px;
  }

  .ylp-team-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 1.65rem;
    align-items: stretch;
  }

  @media (max-width: 991.98px) {
    .ylp-team-grid {
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 1.35rem;
    }
  }
  @media (max-width: 639.98px) {
    .ylp-team-grid {
      grid-template-columns: 1fr;
      max-width: 320px;
      margin: 0 auto;
      gap: 1.35rem;
    }
  }

  /* Interactive Member Card */
  .ylp-person-card {
    position: relative;
    display: flex;
    flex-direction: column;
    align-items: center;
    text-align: center;
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color);
    border-radius: 16px;
    padding: 0.85rem 0.85rem 1.2rem;
    cursor: pointer;
    transition:
      transform 0.28s cubic-bezier(0.22, 1, 0.36, 1),
      box-shadow 0.28s cubic-bezier(0.22, 1, 0.36, 1),
      border-color 0.28s ease;
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
    overflow: hidden;
    user-select: none;
  }
  .ylp-person-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 3px;
    background: var(--global-theme-color);
    opacity: 0;
    transition: opacity 0.25s ease;
    z-index: 2;
  }
  .ylp-person-card:hover,
  .ylp-person-card:focus-visible {
    transform: translateY(-6px);
    border-color: var(--global-theme-color);
    box-shadow: 0 14px 32px rgba(0, 0, 0, 0.22);
    outline: none;
  }
  .ylp-person-card:hover::before,
  .ylp-person-card:focus-visible::before {
    opacity: 1;
  }

  /* Card Photo Frame */
  .ylp-card-photo-wrap {
    width: 100%;
    aspect-ratio: 4 / 4.7;
    border-radius: 12px;
    overflow: hidden;
    margin-bottom: 1rem;
    border: 1px solid var(--global-divider-color);
    background: var(--global-bg-color);
    box-shadow: 0 4px 14px rgba(0, 0, 0, 0.12);
    transition: border-color 0.25s ease;
    flex-shrink: 0;
  }
  .ylp-person-card:hover .ylp-card-photo-wrap {
    border-color: var(--global-theme-color);
  }
  .ylp-card-photo {
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: top center;
    display: block;
    transition: transform 0.35s ease;
  }
  .ylp-person-card:hover .ylp-card-photo {
    transform: scale(1.04);
  }

  /* Card Typography */
  .ylp-card-name {
    font-size: 1.06rem;
    font-weight: 700;
    color: var(--global-text-color);
    line-height: 1.35;
    margin: 0 0 0.3rem 0;
    padding: 0 0.25rem;
  }
  .ylp-card-role {
    font-size: 0.85rem;
    font-weight: 600;
    color: var(--global-theme-color);
    line-height: 1.35;
    margin: 0 0 0.2rem 0;
  }
  .ylp-card-org {
    font-size: 0.8rem;
    color: var(--global-text-color-light);
    line-height: 1.4;
    margin: 0;
  }

  /* Modal Popup Overlay */
  .ylp-modal-backdrop {
    position: fixed;
    inset: 0;
    z-index: 9999;
    background: rgba(8, 12, 20, 0.8);
    backdrop-filter: blur(8px);
    -webkit-backdrop-filter: blur(8px);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 1.5rem;
    opacity: 0;
    visibility: hidden;
    pointer-events: none;
    transition: opacity 0.25s ease, visibility 0.25s ease;
  }
  .ylp-modal-backdrop.is-open {
    opacity: 1;
    visibility: visible;
    pointer-events: auto;
  }

  .ylp-modal-dialog {
    position: relative;
    width: 100%;
    max-width: 940px;
    max-height: 88vh;
    overflow-y: auto;
    background: var(--global-card-bg-color);
    color: var(--global-text-color);
    border: 1px solid var(--global-divider-color);
    border-top: 3px solid var(--global-theme-color);
    border-radius: 16px;
    padding: 2.25rem 2.25rem 2rem;
    box-shadow: 0 25px 65px rgba(0, 0, 0, 0.35);
    transform: translateY(18px) scale(0.96);
    transition: transform 0.28s cubic-bezier(0.22, 1, 0.36, 1), background-color 0.25s ease, color 0.25s ease;
  }
  .ylp-modal-backdrop.is-open .ylp-modal-dialog {
    transform: translateY(0) scale(1);
  }

  .ylp-modal-close {
    position: absolute;
    top: 1rem;
    right: 1rem;
    width: 36px;
    height: 36px;
    border-radius: 50%;
    border: 1px solid var(--global-divider-color);
    background: var(--global-bg-color);
    color: var(--global-text-color);
    display: inline-flex;
    align-items: center;
    justify-content: center;
    font-size: 1.05rem;
    line-height: 1;
    cursor: pointer;
    transition: background 0.2s ease, color 0.2s ease, border-color 0.2s ease, transform 0.2s ease;
    z-index: 5;
  }
  .ylp-modal-close:hover {
    color: var(--global-theme-color);
    border-color: var(--global-theme-color);
    transform: rotate(90deg);
  }

  .ylp-modal-grid {
    display: flex;
    flex-direction: row;
    align-items: stretch;
    width: 100%;
  }

  .ylp-modal-col-left {
    flex: 0 0 24%;
    max-width: 24%;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 0.25rem 0.25rem;
  }

  .ylp-modal-col-divider {
    flex: 0 0 5%;
    max-width: 5%;
    display: flex;
    align-items: stretch;
    justify-content: center;
    padding: 0.25rem 0;
  }
  .ylp-modal-divider-line {
    width: 1.5px;
    height: 100%;
    min-height: 240px;
    background: linear-gradient(
      180deg,
      transparent 0%,
      var(--global-divider-color) 15%,
      var(--global-theme-color) 50%,
      var(--global-divider-color) 85%,
      transparent 100%
    );
    border-radius: 999px;
  }

  .ylp-modal-col-right {
    flex: 0 0 71%;
    max-width: 71%;
    display: flex;
    flex-direction: column;
    justify-content: center;
    padding: 0.25rem 0.85rem;
    box-sizing: border-box;
  }

  .ylp-modal-avatar-wrap {
    width: 100%;
    max-width: 175px;
    aspect-ratio: 4 / 4.7;
    margin: 0 auto 1rem auto;
    border-radius: 14px;
    overflow: hidden;
    border: 2px solid var(--global-theme-color);
    box-shadow: 0 10px 26px rgba(0, 0, 0, 0.18);
    background: var(--global-bg-color);
    flex-shrink: 0;
  }
  .ylp-modal-avatar {
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: top center;
    display: block;
  }

  .ylp-modal-name {
    font-size: 1.12rem;
    font-weight: 800;
    color: var(--global-text-color);
    margin: 0 0 0.35rem 0;
    line-height: 1.32;
    text-align: center;
  }
  .ylp-modal-role {
    font-size: 0.86rem;
    font-weight: 700;
    color: var(--global-theme-color);
    margin: 0 0 0.25rem 0;
    line-height: 1.35;
    text-align: center;
  }
  .ylp-modal-org {
    font-size: 0.8rem;
    color: var(--global-text-color-light);
    margin: 0 0 0.2rem 0;
    line-height: 1.4;
    text-align: center;
  }

  .ylp-modal-socials {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 0.45rem;
    flex-wrap: wrap;
    margin-top: 0.65rem;
    padding-top: 0.7rem;
    width: 100%;
    border-top: 1px solid var(--global-divider-color);
  }
  .ylp-modal-socials:empty {
    display: none;
  }
  .ylp-social-icon {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 2.15rem;
    height: 2.15rem;
    border-radius: 9px;
    border: 1px solid var(--global-divider-color);
    background: var(--global-bg-color);
    color: var(--global-text-color) !important;
    font-size: 1.02rem;
    text-decoration: none !important;
    transition: transform 0.15s ease, border-color 0.15s ease, color 0.15s ease, box-shadow 0.15s ease;
  }
  .ylp-social-icon:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  }
  .ylp-social-icon.scholar:hover {
    color: #4285F4 !important;
    border-color: #4285F4;
  }
  .ylp-social-icon.linkedin:hover {
    color: #0A66C2 !important;
    border-color: #0A66C2;
  }
  .ylp-social-icon.orcid:hover {
    color: #A6CE39 !important;
    border-color: #A6CE39;
  }
  .ylp-social-icon.researchgate:hover {
    color: #00CCBB !important;
    border-color: #00CCBB;
  }
  .ylp-social-icon.baidu:hover {
    color: #2932E1 !important;
    border-color: #2932E1;
  }
  .ylp-social-icon.email:hover {
    color: var(--global-theme-color) !important;
    border-color: var(--global-theme-color);
  }

  .ylp-modal-bio-heading {
    font-size: 1.05rem;
    font-weight: 700;
    letter-spacing: 0.04em;
    color: var(--global-theme-color);
    margin: 0 0 0.9rem 0;
    padding-bottom: 0.55rem;
    border-bottom: 1px solid var(--global-divider-color);
    text-align: left;
  }
  .ylp-modal-bio {
    text-align: justify;
    text-justify: inter-word;
    font-size: 0.95rem;
    line-height: 1.78;
    color: var(--global-text-color);
    padding: 0;
    margin: 0;
  }
  .ylp-modal-bio p {
    text-align: justify !important;
    text-justify: inter-word;
    color: var(--global-text-color);
    margin: 0 0 1rem 0;
  }
  .ylp-modal-bio p:last-child {
    margin-bottom: 0;
  }

  @media (max-width: 767.98px) {
    .ylp-modal-dialog {
      padding: 1.75rem 1.25rem 1.5rem;
      max-height: 90vh;
    }
    .ylp-modal-grid {
      flex-direction: column;
    }
    .ylp-modal-col-left,
    .ylp-modal-col-right {
      flex: 0 0 100%;
      max-width: 100%;
      padding: 0 0.35rem;
    }
    .ylp-modal-col-divider {
      flex: 0 0 auto;
      max-width: 100%;
      width: 100%;
      padding: 1.15rem 0;
    }
    .ylp-modal-divider-line {
      width: 100%;
      height: 1.5px;
      min-height: 1.5px;
      background: linear-gradient(
        90deg,
        transparent 0%,
        var(--global-divider-color) 15%,
        var(--global-theme-color) 50%,
        var(--global-divider-color) 85%,
        transparent 100%
      );
    }
    .ylp-modal-avatar-wrap {
      max-width: 150px;
    }
    .ylp-modal-bio {
      font-size: 0.92rem;
    }
  }
</style>

<div class="ylp-people-wrapper" markdown="0">

  <!-- =====================================================================
       CATEGORY 1: PRINCIPAL INVESTIGATOR
       ===================================================================== -->
  <section class="ylp-category-section" aria-labelledby="cat-pi">
    <div class="ylp-category-header">
      <span class="ylp-category-kicker">实验室学术带头人</span>
      <h2 class="ylp-category-title" id="cat-pi">首席研究员（PI）</h2>
    </div>

    <div class="ylp-pi-grid">
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看林允斌教授个人简介与研究详情"
        data-member-id="member-lim"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/prof_pic.jpg' | relative_url }}" alt="林允斌教授" loading="lazy">
        </div>
        <h3 class="ylp-card-name">林允斌 教授 (Prof. Lim Yoon Pin)</h3>
        <p class="ylp-card-role">首席研究员（Principal Investigator）</p>
        <p class="ylp-card-org">宁波大学医学部</p>

        <template id="member-lim">
          <div class="ylp-tpl-data"
               data-name="林允斌 教授 (Prof. Lim Yoon Pin)"
               data-role="首席研究员（PI）"
               data-org="宁波大学医学部"
               data-img="{{ '/assets/img/prof_pic.jpg' | relative_url }}">
            <div class="ylp-tpl-socials">
              <a class="ylp-social-icon scholar" href="https://scholar.google.com/citations?user=-csRnRQAAAAJ&amp;hl=en" target="_blank" rel="noopener noreferrer" title="Google Scholar" aria-label="Google Scholar">
                <i class="ai ai-google-scholar" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon linkedin" href="https://www.linkedin.com/in/yoon-pin-lim-b6457417/" target="_blank" rel="noopener noreferrer" title="LinkedIn" aria-label="LinkedIn">
                <i class="fa-brands fa-linkedin" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon baidu" href="https://baike.baidu.com/item/%E6%9E%97%E5%85%81%E6%96%8C/64129235" target="_blank" rel="noopener noreferrer" title="百度百科" aria-label="百度百科">
                <i class="fa-solid fa-paw" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon email" href="#" data-email-u="bGlteW9vbnBpbg==" data-email-d="bmJ1LmVkdS5jbg==" title="致信林教授" aria-label="致信林教授" role="button">
                <i class="fa-solid fa-envelope" aria-hidden="true"></i>
              </a>
            </div>
            <div class="ylp-tpl-bio">
              <p><strong>林允斌教授（Prof. Lim Yoon Pin）</strong>出生于新加坡，是国际知名的肿瘤学专家，在分子肿瘤学、转化医学和临床癌症研究领域拥有逾 20 年研究经验，现任宁波大学医学部教授。他荣获中国教育部颁授的最高学术荣誉<strong>“长江学者”</strong>称号。其研究工作聚焦于<strong>磷酸化蛋白质组学</strong>、<strong>WBP2 癌基因</strong>及<strong>癌症精准诊断</strong>。</p>
              <p>此前，林教授曾担任宁波分子与转化癌症研究中心主任兼首席研究员，并在新加坡国立大学（NUS）任教 16 年且兼任质谱平台主任；更早以前，他曾在<strong>哈佛大学医学院丹娜-法伯癌症研究所（Dana-Farber Cancer Institute）</strong>和<strong>新加坡国家癌症中心</strong>从事博士后研究。他主持科研项目累计获得<strong>逾 800 万美元</strong>经费支持（作为合作负责人累计获得<strong>逾 2200 万美元</strong>），拥有 <strong>10 余项国际专利</strong>（其中 4 项专利技术已成功对外许可转化），累计指导 <strong>100 余名</strong>科研人员，在 <em>EMBO Journal</em>、<em>Journal of Clinical Investigation</em>、<em>Cancer Research</em>、<em>Clinical Cancer Research</em>、<em>ACS Nano</em> 及 <em>Oncogene</em> 等国际顶级学术期刊发表<strong>约 70 篇</strong>同行评审学术论文。</p>
            </div>
          </div>
        </template>
      </div>
    </div>

  </section>

  <hr class="ylp-category-divider" aria-hidden="true">

  <!-- =====================================================================
       CATEGORY 2: POSTDOCTORAL RESEARCHERS
       ===================================================================== -->
  <section class="ylp-category-section" aria-labelledby="cat-postdocs">
    <div class="ylp-category-header">
      <span class="ylp-category-kicker">博士后研究团队</span>
      <h2 class="ylp-category-title" id="cat-postdocs">博士后研究员</h2>
    </div>

    <div class="ylp-team-grid">
      <!-- 1. Dr. Amir Sabbaghian -->
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看 Amir Sabbaghian 博士个人简介与研究详情"
        data-member-id="member-amir"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/Amir.jpg?v=20261102' | relative_url }}" alt="Dr. Amir Sabbaghian" loading="lazy">
        </div>
        <h3 class="ylp-card-name">Dr. Amir Sabbaghian</h3>
        <p class="ylp-card-role">博士后研究员</p>
        <p class="ylp-card-org">宁波大学</p>

        <template id="member-amir">
          <div class="ylp-tpl-data"
               data-name="Dr. Amir Sabbaghian"
               data-role="博士后研究员"
               data-org="宁波大学"
               data-img="{{ '/assets/img/Amir.jpg?v=20261102' | relative_url }}">
            <div class="ylp-tpl-socials">
              <a class="ylp-social-icon scholar" href="https://scholar.google.com/citations?user=kxTGKY4AAAAJ&amp;hl=en" target="_blank" rel="noopener noreferrer" title="Google Scholar" aria-label="Google Scholar">
                <i class="ai ai-google-scholar" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon linkedin" href="https://www.linkedin.com/in/amir-sabbaghian-ph-d-959178159/" target="_blank" rel="noopener noreferrer" title="LinkedIn" aria-label="LinkedIn">
                <i class="fa-brands fa-linkedin" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon orcid" href="https://orcid.org/0000-0003-0141-3547" target="_blank" rel="noopener noreferrer" title="ORCID" aria-label="ORCID">
                <i class="fa-brands fa-orcid" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon researchgate" href="https://www.researchgate.net/profile/Amir-Sabbaghian" target="_blank" rel="noopener noreferrer" title="ResearchGate" aria-label="ResearchGate">
                <i class="ai ai-researchgate" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon email" href="#" data-email-u="c2FiYmFnaGlhbg==" data-email-d="bmJ1LmVkdS5jb20=" title="致信 Dr. Amir Sabbaghian" aria-label="致信 Dr. Amir Sabbaghian" role="button">
                <i class="fa-solid fa-envelope" aria-hidden="true"></i>
              </a>
            </div>
            <div class="ylp-tpl-bio">
              <p><strong>Dr. Amir Sabbaghian</strong> 现任宁波大学博士后研究员，拥有分子医学博士学位，此前曾在浙江大学从事博士后研究。其科研方向主要聚焦于转化肿瘤学研究。</p>
              <p>他目前的研究重点为乳腺癌生物标志物发现及肿瘤免疫应答机制。他首次报道了 WFIKKN2 与癌症之间的相关性，并持续深入解析其潜在的促瘤功能及临床应用价值；同时，他系统探讨了 WBP2 在调控肿瘤细胞对免疫信号应答中的作用，尤其关注其在肿瘤免疫逃逸中的关键机制。截至目前，Sabbaghian 博士已申请中国发明专利一项，并在 <em>Biomarker Research</em>、<em>Cells</em> 和 <em>International Journal of Cancer</em> 等国际知名同行评审期刊发表了九篇学术论文。</p>
            </div>
          </div>
        </template>
      </div>

      <!-- 2. Dr. Tianyu Ma -->
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看马天宇博士个人简介与研究详情"
        data-member-id="member-tianyu"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/Tianyu.jpg' | relative_url }}" alt="马天宇博士" loading="lazy">
        </div>
        <h3 class="ylp-card-name">马天宇 博士 (Dr. Tianyu Ma)</h3>
        <p class="ylp-card-role">博士后研究员</p>
        <p class="ylp-card-org">宁波大学</p>

        <template id="member-tianyu">
          <div class="ylp-tpl-data"
               data-name="马天宇 博士 (Dr. Tianyu Ma)"
               data-role="博士后研究员"
               data-org="宁波大学"
               data-img="{{ '/assets/img/Tianyu.jpg' | relative_url }}">
            <div class="ylp-tpl-socials">
              <a class="ylp-social-icon email" href="#" data-email-u="bndvcmwkamFzb24=" data-email-d="MTYzLmNvbQ==" title="致信马天宇博士" aria-label="致信马天宇博士" role="button">
                <i class="fa-solid fa-envelope" aria-hidden="true"></i>
              </a>
            </div>
            <div class="ylp-tpl-bio">
              <p><strong>马天宇博士（Dr. Tianyu Ma）</strong>毕业于北京协和医学院并获博士学位，现为宁波大学博士后研究员，研究方向为表观遗传学与肿瘤发生发展机制。他的工作重点关注驱动肿瘤进展的分子调控机制，特别是表观遗传调控因子、染色质修饰复合物（如 CRL4B）及其在乳腺肿瘤发生和环境健康中的作用。</p>
              <p>马博士已在 <em>Cell Death &amp; Differentiation</em>、<em>Advanced Science</em> 和 <em>Frontiers of Medicine</em> 等高影响力国际期刊发表多项同行评审研究成果。此外，他还荣获全国无偿献血奉献奖铜奖（2020–2021）及连续获得北京协和医学院学业奖学金。</p>
            </div>
          </div>
        </template>
      </div>

      <!-- 3. Dr. Muhammad Wajeeh Us Sima -->
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看 Muhammad Wajeeh Us Sima 博士个人简介与研究详情"
        data-member-id="member-wajeeh"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/wajeeh.jpg?v=20261102b' | relative_url }}" alt="Dr. Muhammad Wajeeh Us Sima" loading="lazy">
        </div>
        <h3 class="ylp-card-name">Dr. Muhammad Wajeeh Us Sima</h3>
        <p class="ylp-card-role">博士后研究员</p>
        <p class="ylp-card-org">宁波大学</p>

        <template id="member-wajeeh">
          <div class="ylp-tpl-data"
               data-name="Dr. Muhammad Wajeeh Us Sima"
               data-role="博士后研究员"
               data-org="宁波大学"
               data-img="{{ '/assets/img/wajeeh.jpg?v=20261102b' | relative_url }}">
            <div class="ylp-tpl-socials">
              <a class="ylp-social-icon scholar" href="https://scholar.google.com/citations?user=K1_iHZkAAAAJ" target="_blank" rel="noopener noreferrer" title="Google Scholar" aria-label="Google Scholar">
                <i class="ai ai-google-scholar" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon linkedin" href="https://www.linkedin.com/in/wajeeh-rathore/" target="_blank" rel="noopener noreferrer" title="LinkedIn" aria-label="LinkedIn">
                <i class="fa-brands fa-linkedin" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon orcid" href="https://orcid.org/0000-0002-0100-2900" target="_blank" rel="noopener noreferrer" title="ORCID" aria-label="ORCID">
                <i class="fa-brands fa-orcid" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon researchgate" href="https://www.researchgate.net/profile/Muhammad-Wajeeh-Us-Sima" target="_blank" rel="noopener noreferrer" title="ResearchGate" aria-label="ResearchGate">
                <i class="ai ai-researchgate" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon email" href="#" data-email-u="c2ltYQ==" data-email-d="bmJ1LmVkdS5jbg==" title="致信 Wajeeh 博士" aria-label="致信 Wajeeh 博士" role="button">
                <i class="fa-solid fa-envelope" aria-hidden="true"></i>
              </a>
            </div>
            <div class="ylp-tpl-bio">
              <p><strong>Dr. Muhammad Wajeeh Us Sima</strong> 是一名专注于深度学习与医学图像分析的计算机科学与人工智能研究员。他获得重庆大学计算机科学与技术博士学位，现任宁波大学博士后研究员，研究方向聚焦于乳腺癌<strong>肿瘤微环境空间图谱构建（Spatial Mapping of the Tumor Microenvironment）</strong>。</p>
              <p>凭借超过五年的跨学科科研积累，Wajeeh 博士致力于推动面向复杂医学场景的人工智能研究，涵盖计算病理学、染色泛化以及多模态医学影像分析（MRI、X-ray 和 HIP-CT），并涉足隐私保护医疗人工智能与医疗物联网（IoMT）智能安全研究。他已在 <em>Journal of Big Data</em>、<em>IEEE Transactions on Consumer Electronics</em>、<em>BioData Mining</em>、<em>Image and Vision Computing</em>、<em>Internet of Things</em> 和 <em>Frontiers in Medicine</em> 等国际重要期刊发表 11 篇以上同行评审论文，另发表多篇会议论文及关于糖尿病视网膜病变视网膜微血管分析的学术专著章节。他曾任高校讲师并担任多个国际期刊审稿人，于 2025 年获重庆大学学术研究创新奖。</p>
            </div>
          </div>
        </template>
      </div>

      <!-- 4. Dr. Muhammad Waqas Nasir -->
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看 Muhammad Waqas Nasir 博士个人简介与研究详情"
        data-member-id="member-waqas"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/Waqas.jpg?v=20261102' | relative_url }}" alt="Dr. Muhammad Waqas Nasir" loading="lazy">
        </div>
        <h3 class="ylp-card-name">Dr. Muhammad Waqas Nasir</h3>
        <p class="ylp-card-role">博士后研究员</p>
        <p class="ylp-card-org">宁波大学</p>

        <template id="member-waqas">
          <div class="ylp-tpl-data"
               data-name="Dr. Muhammad Waqas Nasir"
               data-role="博士后研究员"
               data-org="宁波大学"
               data-img="{{ '/assets/img/Waqas.jpg?v=20261102' | relative_url }}">
            <div class="ylp-tpl-socials">
              <a class="ylp-social-icon scholar" href="https://scholar.google.com/citations?user=MqFExWMAAAAJ&amp;hl=en" target="_blank" rel="noopener noreferrer" title="Google Scholar" aria-label="Google Scholar">
                <i class="ai ai-google-scholar" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon email" href="#" data-email-u="d2FxYXNuYXNpcg==" data-email-d="bWFpbC51c3RjLmVkdS5jbg==" title="致信 Waqas 博士" aria-label="致信 Waqas 博士" role="button">
                <i class="fa-solid fa-envelope" aria-hidden="true"></i>
              </a>
            </div>
            <div class="ylp-tpl-bio">
              <p><strong>Dr. Muhammad Waqas Nasir</strong> 博士后研究员毕业于中国科学技术大学（USTC），获生物化学与分子生物学博士学位。其专业研究方向涵盖生物化学、分子生物学、结构生物学及抗体工程，重点围绕结构导向的抗体工程改造、病毒免疫学以及基于结构的治疗药物研发，特别是新冠病毒中和抗体与病毒免疫逃逸机制。</p>
              <p>他将 X 射线晶体学、蛋白质工程及分子生物学实验技术与计算模拟紧密结合，深入解析抗体识别机制并设计高效候选治疗药物。其结构生物学代表性成果包括解析 SARS-CoV-2 受体结合域与 XG83 Fab 复合物的晶体结构（PDB ID: 9UTF）。Nasir 博士已在 <em>European Journal of Medicinal Chemistry</em>、<em>Microbiology Spectrum</em>、<em>Journal of Structural Biology: X</em> 和 <em>Journal of Medical Virology</em> 等重要期刊发表多篇关键研究论文，并曾获极具声誉的 CAS-ANSO 青年人才奖学金及受邀参与国际 AEARU 全球学习计划。</p>
            </div>
          </div>
        </template>
      </div>

      <!-- 5. Dr. Unnikrishnan P. S. -->
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看 Unnikrishnan P. S. 博士个人简介与研究详情"
        data-member-id="member-unni"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/Unikrishnan.jpg' | relative_url }}" alt="Dr. Unnikrishnan P. S." loading="lazy">
        </div>
        <h3 class="ylp-card-name">Dr. Unnikrishnan P. S.</h3>
        <p class="ylp-card-role">博士后研究员</p>
        <p class="ylp-card-org">宁波大学</p>

        <template id="member-unni">
          <div class="ylp-tpl-data"
               data-name="Dr. Unnikrishnan P. S."
               data-role="博士后研究员"
               data-org="宁波大学"
               data-img="{{ '/assets/img/Unikrishnan.jpg' | relative_url }}">
            <div class="ylp-tpl-socials">
              <a class="ylp-social-icon scholar" href="https://scholar.google.com/citations?user=8lfNs2EAAAAJ&amp;hl=en" target="_blank" rel="noopener noreferrer" title="Google Scholar" aria-label="Google Scholar">
                <i class="ai ai-google-scholar" aria-hidden="true"></i>
              </a>
              <a class="ylp-social-icon email" href="#" data-email-u="cHN1bm5pa3Jpc2huYW4uaWl0aA==" data-email-d="Z21haWwuY29t" title="致信 Unnikrishnan 博士" aria-label="致信 Unnikrishnan 博士" role="button">
                <i class="fa-solid fa-envelope" aria-hidden="true"></i>
              </a>
            </div>
            <div class="ylp-tpl-bio">
              <p><strong>Dr. Unnikrishnan P. S.</strong> 现任宁波大学博士后研究员，研究领域涵盖生物技术、蛋白质生物化学、分子生物学与 DNA 损伤修复机制。他毕业于印度理工学院海得拉巴分校（IITH）并获生物技术博士学位，其博士研究聚焦于人源 DNA 修复酶 ALKBH2 的选择性抑制、蛋白-配体动力学以及用于活细胞成像以克服肿瘤化疗耐药性的细胞透性荧光探针开发。</p>
              <p>目前在宁波大学的研究中，Unnikrishnan 博士主要致力于阐明 WBP2 在 DNA 损伤应答与修复中的功能机制、探索其对细胞代谢的调控作用并推进靶向抗肿瘤治疗研究。他已在 <em>Talanta</em>、<em>Journal of Biological Chemistry</em>、<em>DNA Repair</em>、<em>Biochemical Journal</em> 及 <em>Dalton Transactions</em> 等知名学术期刊发表 10 篇同行评审论文并合著一部学术专著，曾通过 CSIR-UGC NET JRF、GATE 及 TIFR-JGEEBILS 等多项国家级竞争性学术资格考试。</p>
            </div>
          </div>
        </template>
      </div>

      <!-- 6. Dr. Baitul Islam -->
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看 Baitul Islam 博士个人简介与研究详情"
        data-member-id="member-baitul"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/baitul.jpg' | relative_url }}" alt="Dr. Baitul Islam" loading="lazy">
        </div>
        <h3 class="ylp-card-name">Dr. Baitul Islam</h3>
        <p class="ylp-card-role">博士后研究员</p>
        <p class="ylp-card-org">宁波大学</p>

        <template id="member-baitul">
          <div class="ylp-tpl-data"
               data-name="Dr. Baitul Islam"
               data-role="博士后研究员"
               data-org="宁波大学"
               data-img="{{ '/assets/img/baitul.jpg' | relative_url }}">
            <div class="ylp-tpl-socials"></div>
            <div class="ylp-tpl-bio">
              <p><strong>Dr. Baitul Islam</strong> 现任宁波大学基础医学院博士后研究员。他博士毕业于中南大学湘雅基础医学院微生物学专业，博士期间主要围绕肝细胞癌（HCC）发生的分子机制解析及潜在治疗靶点筛选开展深入研究。</p>
              <p>目前，Islam 博士将分子生物学、肿瘤遗传学与生物信息学方法相结合，重点开展肿瘤细胞内蛋白转运机制研究以及乳腺癌创新药物研发。他已在 <em>Phytomedicine</em>、<em>Epigenetics</em> 和 <em>Journal of Biomolecular Structure &amp; Dynamics</em> 等国际同行评审期刊发表多篇研究论文，近期也在乙肝相关肝癌药物发现与预后标志物领域取得进展，并曾获国际低温生物学与活体生物样本库研讨会（CBLB）优秀口头报告三等奖。</p>
            </div>
          </div>
        </template>
      </div>
    </div>

  </section>

  <hr class="ylp-category-divider" aria-hidden="true">

  <!-- =====================================================================
       CATEGORY 3: ASSISTANT RESEARCHER & MASTER STUDENTS
       ===================================================================== -->
  <section class="ylp-category-section" aria-labelledby="cat-staff-students">
    <div class="ylp-category-header">
      <span class="ylp-category-kicker">科研人员与硕士研究生</span>
      <h2 class="ylp-category-title" id="cat-staff-students">助理研究员与硕士研究生</h2>
    </div>

    <div class="ylp-team-grid">
      <!-- 1. Wang Xiaofang -->
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看王晓芳个人简介与研究详情"
        data-member-id="member-xiaofang"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/xiaofang.jpg?v=20261102' | relative_url }}" alt="王晓芳" loading="lazy">
        </div>
        <h3 class="ylp-card-name">王晓芳 (Wang Xiaofang)</h3>
        <p class="ylp-card-role">助理研究员</p>
        <p class="ylp-card-org">宁波大学</p>

        <template id="member-xiaofang">
          <div class="ylp-tpl-data"
               data-name="王晓芳 (Wang Xiaofang)"
               data-role="助理研究员"
               data-org="宁波大学医学部"
               data-img="{{ '/assets/img/xiaofang.jpg?v=20261102' | relative_url }}">
            <div class="ylp-tpl-socials">
              <a class="ylp-social-icon email" href="#" data-email-u="d2FuZ3hpYW9mYW5nMg==" data-email-d="bmJ1LmVkdS5jbg==" title="致信王晓芳" aria-label="致信王晓芳" role="button">
                <i class="fa-solid fa-envelope" aria-hidden="true"></i>
              </a>
            </div>
            <div class="ylp-tpl-bio">
              <p><strong>王晓芳</strong>，毕业于辽宁中医药大学，现就职于宁波大学医学部（医学院），任助理研究员。她的研究工作聚焦于小分子药物的抗肿瘤作用机制。至今已主持宁波市自然科学基金项目 1 项、宁波市科技医学项目 1 项，并参与浙江省自然科学基金项目 1 项。</p>
            </div>
          </div>
        </template>
      </div>

      <!-- 2. Zhao Yi (Ella) -->
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看赵怡 (Ella) 个人简介与研究详情"
        data-member-id="member-ella"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/Ella.jpg' | relative_url }}" alt="赵怡 (Ella)" loading="lazy">
        </div>
        <h3 class="ylp-card-name">赵怡 (Zhao Yi / Ella)</h3>
        <p class="ylp-card-role">硕士研究生</p>
        <p class="ylp-card-org">宁波大学</p>

        <template id="member-ella">
          <div class="ylp-tpl-data"
               data-name="赵怡 (Zhao Yi / Ella)"
               data-role="硕士研究生"
               data-org="宁波大学"
               data-img="{{ '/assets/img/Ella.jpg' | relative_url }}">
            <div class="ylp-tpl-socials"></div>
            <div class="ylp-tpl-bio">
              <p><strong>赵怡（Ella）</strong>现为宁波大学肿瘤生物学与生物医学方向硕士研究生，本科毕业于浙江中医药大学。她的研究聚焦于解析肿瘤代谢的分子机制，致力于助力新型抗肿瘤治疗策略的探索与开发。在科研之余，她热衷于科学传播与跨文化交流，曾多次参加国内外英语及跨文化交流竞赛。</p>
            </div>
          </div>
        </template>
      </div>

      <!-- 3. Li Jiaying -->
      <div
        class="ylp-person-card"
        tabindex="0"
        role="button"
        aria-haspopup="dialog"
        aria-label="查看李佳颖个人简介与研究详情"
        data-member-id="member-jiaying"
      >
        <div class="ylp-card-photo-wrap">
          <img class="ylp-card-photo" src="{{ '/assets/img/Jiaying.jpg?v=20261102' | relative_url }}" alt="李佳颖" loading="lazy">
        </div>
        <h3 class="ylp-card-name">李佳颖 (Li Jiaying)</h3>
        <p class="ylp-card-role">硕士研究生</p>
        <p class="ylp-card-org">宁波大学</p>

        <template id="member-jiaying">
          <div class="ylp-tpl-data"
               data-name="李佳颖 (Li Jiaying)"
               data-role="硕士研究生"
               data-org="宁波大学"
               data-img="{{ '/assets/img/Jiaying.jpg?v=20261102' | relative_url }}">
            <div class="ylp-tpl-socials"></div>
            <div class="ylp-tpl-bio">
              <p><strong>李佳颖</strong>现为宁波大学基础医学方向硕士研究生。她的研究致力于探索癌症进展过程中的关键细胞与分子调控机制，助力基础生物医学与癌症精准治疗研究。</p>
            </div>
          </div>
        </template>
      </div>
    </div>

  </section>

</div>

<!-- CENTERED MODAL POPUP OVERLAY -->
<div class="ylp-modal-backdrop" id="ylp-person-modal" role="dialog" aria-modal="true" aria-labelledby="ylp-modal-name" aria-hidden="true">
  <div class="ylp-modal-dialog" role="document">
    <button type="button" class="ylp-modal-close" id="ylp-modal-close-btn" aria-label="关闭成员详情弹窗" title="关闭 (Esc)">
      &#10005;
    </button>

    <div class="ylp-modal-grid">
      <div class="ylp-modal-col-left">
        <div class="ylp-modal-avatar-wrap">
          <img class="ylp-modal-avatar" id="ylp-modal-img" src="" alt="">
        </div>
        <h3 class="ylp-modal-name" id="ylp-modal-name"></h3>
        <p class="ylp-modal-role" id="ylp-modal-role"></p>
        <p class="ylp-modal-org" id="ylp-modal-org"></p>
        <div class="ylp-modal-socials" id="ylp-modal-socials"></div>
      </div>

      <div class="ylp-modal-col-divider" aria-hidden="true">
        <div class="ylp-modal-divider-line"></div>
      </div>

      <div class="ylp-modal-col-right">
        <h4 class="ylp-modal-bio-heading">个人简介与研究方向</h4>
        <div class="ylp-modal-bio" id="ylp-modal-bio"></div>
      </div>
    </div>

  </div>
</div>

<script>
  (function () {
    var modalBackdrop = document.getElementById("ylp-person-modal");
    var closeBtn = document.getElementById("ylp-modal-close-btn");
    var modalImg = document.getElementById("ylp-modal-img");
    var modalName = document.getElementById("ylp-modal-name");
    var modalRole = document.getElementById("ylp-modal-role");
    var modalOrg = document.getElementById("ylp-modal-org");
    var modalSocials = document.getElementById("ylp-modal-socials");
    var modalBio = document.getElementById("ylp-modal-bio");
    var lastFocusedCard = null;

    if (!modalBackdrop) return;

    function openMemberModal(card) {
      var templateId = card.getAttribute("data-member-id");
      var tpl = document.getElementById(templateId);
      if (!tpl) return;

      var contentRoot = tpl.content.querySelector(".ylp-tpl-data");
      if (!contentRoot) return;

      lastFocusedCard = card;

      var name = contentRoot.getAttribute("data-name") || "";
      var role = contentRoot.getAttribute("data-role") || "";
      var org = contentRoot.getAttribute("data-org") || "";
      var img = contentRoot.getAttribute("data-img") || "";

      modalImg.src = img;
      modalImg.alt = name;
      modalName.textContent = name;
      modalRole.textContent = role;
      modalOrg.textContent = org;

      var socialsNode = contentRoot.querySelector(".ylp-tpl-socials");
      modalSocials.innerHTML = socialsNode ? socialsNode.innerHTML.trim() : "";

      var bioNode = contentRoot.querySelector(".ylp-tpl-bio");
      modalBio.innerHTML = bioNode ? bioNode.innerHTML : "";

      modalBackdrop.classList.add("is-open");
      modalBackdrop.setAttribute("aria-hidden", "false");
      document.body.style.overflow = "hidden";
      if (closeBtn) closeBtn.focus();
    }

    function closeMemberModal() {
      if (!modalBackdrop.classList.contains("is-open")) return;
      modalBackdrop.classList.remove("is-open");
      modalBackdrop.setAttribute("aria-hidden", "true");
      document.body.style.overflow = "";
      if (lastFocusedCard) {
        lastFocusedCard.focus();
        lastFocusedCard = null;
      }
    }

    var cards = document.querySelectorAll(".ylp-person-card[data-member-id]");
    cards.forEach(function (card) {
      card.addEventListener("click", function () {
        openMemberModal(card);
      });
      card.addEventListener("keydown", function (e) {
        if (e.key === "Enter" || e.key === " ") {
          e.preventDefault();
          openMemberModal(card);
        }
      });
    });

    if (closeBtn) {
      closeBtn.addEventListener("click", function (e) {
        e.stopPropagation();
        closeMemberModal();
      });
    }

    modalBackdrop.addEventListener("click", function (e) {
      if (e.target === modalBackdrop) {
        closeMemberModal();
      }
    });

    document.addEventListener("keydown", function (e) {
      if (e.key === "Escape" && modalBackdrop.classList.contains("is-open")) {
        closeMemberModal();
      }
    });
  })();
</script>
