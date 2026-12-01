---
layout: page
permalink: /join/
lang: zh
page_id: join
title: 加入我们
description: 加入林允斌教授实验室（YPLab）：宁波大学诚聘博士后研究员与招收博士研究生。
nav: true
nav_order: 8
---

<style>
  /* Join Us Page — Matches Main Website & Homepage Design System */
  html {
    scroll-behavior: smooth;
  }

  .ylp-join-banner {
    padding: 1.15rem 1.35rem;
    margin-bottom: 1.5rem;
    border-left: 4px solid var(--global-theme-color);
    background: var(--global-card-bg-color);
    border-top: 1px solid var(--global-divider-color);
    border-right: 1px solid var(--global-divider-color);
    border-bottom: 1px solid var(--global-divider-color);
    border-radius: 0 12px 12px 0;
    box-shadow: 0 4px 14px rgba(0, 0, 0, 0.04);
  }
  .ylp-join-banner-label {
    font-size: 0.72rem;
    font-weight: 700;
    letter-spacing: 0.08em;
    color: var(--global-theme-color);
    margin-bottom: 0.3rem;
  }
  .ylp-join-banner-title {
    font-size: clamp(1.25rem, 2.2vw, 1.5rem);
    font-weight: 700;
    color: var(--global-text-color);
    margin: 0 0 0.45rem 0;
  }
  .ylp-join-banner-text {
    font-size: 0.96rem;
    line-height: 1.65;
    color: var(--global-text-color);
    margin: 0 0 1rem 0;
  }
  .ylp-quick-links {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 0.55rem;
  }
  .ylp-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 0.45rem;
    padding: 0.48rem 0.95rem;
    border-radius: 8px;
    font-size: 0.875rem;
    font-weight: 600;
    text-decoration: none !important;
    border: 1px solid var(--global-divider-color);
    background: var(--global-card-bg-color);
    color: var(--global-text-color) !important;
    cursor: pointer;
    transition: transform 0.15s ease, border-color 0.15s ease, box-shadow 0.15s ease;
  }
  .ylp-btn:hover {
    transform: translateY(-2px);
    border-color: var(--global-theme-color);
    color: var(--global-theme-color) !important;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.07);
  }
  .ylp-btn-primary {
    background: var(--global-theme-color);
    border-color: var(--global-theme-color);
    color: #ffffff !important;
  }
  .ylp-btn-primary:hover {
    opacity: 0.92;
    color: #ffffff !important;
  }

  /* Compact 4-Column Overview Strip */
  .ylp-metrics-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 0.9rem;
    margin: 0.5rem 0 2.25rem 0;
  }
  .ylp-metric-card {
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color);
    border-radius: 12px;
    padding: 1.05rem 1rem;
    text-align: center;
    box-shadow: 0 3px 10px rgba(0, 0, 0, 0.03);
  }
  .ylp-metric-val {
    font-size: clamp(1.25rem, 2vw, 1.55rem);
    font-weight: 800;
    color: var(--global-theme-color);
    line-height: 1.2;
    margin-bottom: 0.25rem;
  }
  .ylp-metric-label {
    font-size: 0.82rem;
    font-weight: 600;
    color: var(--global-text-color);
    line-height: 1.35;
  }
  .ylp-metric-sub {
    font-size: 0.76rem;
    color: var(--global-text-color-light);
    margin-top: 0.15rem;
  }

  /* Section Headings */
  .ylp-section {
    margin-bottom: 2.25rem;
    scroll-margin-top: 80px;
  }
  .ylp-section-title {
    font-size: 1.35rem;
    font-weight: 700;
    color: var(--global-text-color);
    margin-bottom: 1rem;
    padding-bottom: 0.45rem;
    border-bottom: 2px solid var(--global-divider-color);
    display: flex;
    align-items: center;
    gap: 0.5rem;
  }
  .ylp-section-title i {
    color: var(--global-theme-color);
  }

  /* Open Positions Filter Tabs */
  .ylp-pos-tabs {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
    margin-bottom: 1.1rem;
  }
  .ylp-pos-tab {
    padding: 0.42rem 0.9rem;
    border-radius: 8px;
    font-size: 0.82rem;
    font-weight: 600;
    border: 1px solid var(--global-divider-color);
    background: var(--global-card-bg-color);
    color: var(--global-text-color);
    cursor: pointer;
    transition: all 0.15s ease;
  }
  .ylp-pos-tab:hover {
    border-color: var(--global-theme-color);
    color: var(--global-theme-color);
  }
  .ylp-pos-tab.active {
    background: var(--global-theme-color);
    border-color: var(--global-theme-color);
    color: #ffffff;
  }
  .ylp-pos-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 1.1rem;
  }
  .ylp-pos-card {
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color);
    border-radius: 12px;
    padding: 1.25rem;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
  }
  .ylp-pos-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.07);
  }
  .ylp-pos-card.hidden-card {
    display: none;
  }
  .ylp-pos-kicker {
    font-size: 0.75rem;
    font-weight: 700;
    letter-spacing: 0.05em;
    color: var(--global-theme-color);
    margin-bottom: 0.25rem;
  }
  .ylp-pos-title {
    font-size: 1.08rem;
    font-weight: 700;
    color: var(--global-text-color);
    margin: 0 0 0.45rem 0;
  }
  .ylp-pos-summary {
    font-size: 0.88rem;
    line-height: 1.55;
    color: var(--global-text-color-light);
    margin: 0 0 0.85rem 0;
  }

  /* Accordions inside Position Cards */
  .ylp-accordion-group {
    border-top: 1px solid var(--global-divider-color);
    margin-bottom: 1rem;
  }
  .ylp-acc-item {
    border-bottom: 1px solid var(--global-divider-color);
  }
  .ylp-acc-trigger {
    width: 100%;
    background: none;
    border: none;
    padding: 0.6rem 0.1rem;
    display: flex;
    align-items: center;
    justify-content: space-between;
    font-size: 0.84rem;
    font-weight: 700;
    color: var(--global-text-color);
    cursor: pointer;
    text-align: left;
  }
  .ylp-acc-trigger:hover {
    color: var(--global-theme-color);
  }
  .ylp-acc-icon {
    font-size: 0.72rem;
    transition: transform 0.2s ease;
    color: var(--global-theme-color);
  }
  .ylp-acc-item.open .ylp-acc-icon {
    transform: rotate(180deg);
  }
  .ylp-acc-body {
    display: none;
    padding: 0 0.1rem 0.7rem 0.1rem;
    font-size: 0.83rem;
    line-height: 1.55;
    color: var(--global-text-color-light);
  }
  .ylp-acc-item.open .ylp-acc-body {
    display: block;
  }
  .ylp-acc-list {
    margin: 0;
    padding-left: 1.1rem;
    display: flex;
    flex-direction: column;
    gap: 0.35rem;
  }

  /* Research Focus Areas */
  .ylp-focus-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 1.1rem;
  }
  .ylp-focus-card {
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color);
    border-radius: 12px;
    padding: 1.25rem;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
  }
  .ylp-focus-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.07);
  }
  .ylp-focus-icon {
    font-size: 1.4rem;
    color: var(--global-theme-color);
    margin-bottom: 0.55rem;
    line-height: 1;
  }
  .ylp-focus-title {
    font-size: 1.02rem;
    font-weight: 700;
    color: var(--global-text-color);
    margin: 0 0 0.4rem 0;
  }
  .ylp-focus-desc {
    font-size: 0.88rem;
    line-height: 1.65;
    color: var(--global-text-color-light);
    margin: 0;
  }

  /* Application Section */
  .ylp-panel {
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color);
    border-radius: 12px;
    padding: 1.35rem;
  }
  .ylp-panel-title {
    font-size: 1.15rem;
    font-weight: 700;
    color: var(--global-text-color);
    margin-top: 0;
    margin-bottom: 0.9rem;
    padding-bottom: 0.45rem;
    border-bottom: 1px solid var(--global-divider-color);
    display: flex;
    align-items: center;
    gap: 0.5rem;
  }
  .ylp-panel-title i {
    color: var(--global-theme-color);
  }
  .ylp-subject-code {
    display: block;
    margin-top: 0.4rem;
    padding: 0.45rem 0.65rem;
    border-radius: 6px;
    background: var(--global-bg-color);
    border: 1px dashed var(--global-theme-color);
    font-family: monospace;
    font-size: 0.8rem;
    color: var(--global-theme-color);
    word-break: break-all;
  }

  /* Form Elements */
  .ylp-field-block {
    margin-bottom: 0.95rem;
  }
  .ylp-form-label {
    display: flex;
    justify-content: space-between;
    font-size: 0.83rem;
    font-weight: 700;
    color: var(--global-text-color);
    margin-bottom: 0.3rem;
  }
  .ylp-form-input,
  .ylp-form-select,
  .ylp-form-textarea {
    width: 100%;
    padding: 0.58rem 0.8rem;
    border-radius: 8px;
    border: 1px solid var(--global-divider-color);
    background: var(--global-bg-color);
    color: var(--global-text-color);
    font-size: 0.88rem;
    font-family: inherit;
    transition: border-color 0.15s ease;
  }
  .ylp-form-input:focus,
  .ylp-form-select:focus,
  .ylp-form-textarea:focus {
    outline: none;
    border-color: var(--global-theme-color);
  }
  .ylp-form-input.input-error,
  .ylp-form-select.input-error,
  .ylp-form-textarea.input-error {
    border-color: #ef4444;
  }
  .ylp-error-msg {
    display: none;
    font-size: 0.76rem;
    color: #ef4444;
    margin-top: 0.25rem;
  }
  .ylp-error-msg.visible {
    display: block;
  }
  .ylp-upload-zone {
    border: 1px dashed var(--global-divider-color);
    border-radius: 8px;
    padding: 0.85rem;
    text-align: center;
    background: var(--global-bg-color);
    cursor: pointer;
    transition: border-color 0.15s ease;
  }
  .ylp-upload-zone:hover {
    border-color: var(--global-theme-color);
  }
  .ylp-form-success {
    display: none;
    padding: 1.2rem;
    border-radius: 10px;
    background: var(--global-bg-color);
    border: 1px solid var(--global-theme-color);
  }
  .ylp-form-success.visible {
    display: block;
  }

  @media (max-width: 991.98px) {
    .ylp-metrics-grid {
      grid-template-columns: repeat(2, 1fr);
    }
    .ylp-pos-grid,
    .ylp-focus-grid {
      grid-template-columns: 1fr;
    }
  }
  @media (max-width: 480px) {
    .ylp-metrics-grid {
      grid-template-columns: 1fr 1fr;
      gap: 0.65rem;
    }
  }
  #search-toggle .nav-link {
    font-size: 0 !important;
  }
  #search-toggle .nav-link i {
    font-size: 1rem !important;
  }
</style>

<div markdown="0">
  <!-- Hero Callout Banner -->
  <div class="ylp-join-banner">
    <div class="ylp-join-banner-label">宁波大学医学部 · 浙江宁波</div>
    <h2 class="ylp-join-banner-title">加入我们的研究团队</h2>
    <p class="ylp-join-banner-text">
      在<strong>林允斌教授（Prof. Lim Yoon Pin）</strong>的带领下，本实验室深度融合分子肿瘤学、磷酸化蛋白质组学、WBP2 癌基因机制研究及计算与空间肿瘤生物学。我们诚挚欢迎充满科研热情的<strong>博士后研究员及博士研究生</strong>加入宁波大学研究团队。
    </p>
    <div class="ylp-quick-links">
      <a class="ylp-btn ylp-btn-primary" href="#open-positions">
        <i class="fa-solid fa-briefcase" aria-hidden="true"></i> 招聘岗位
      </a>
      <a class="ylp-btn" href="#research-focus">
        <i class="fa-solid fa-microscope" aria-hidden="true"></i> 研究方向
      </a>
      <a class="ylp-btn" href="#contact-apply">
        <i class="fa-solid fa-paper-plane" aria-hidden="true"></i> 在线申请与联系
      </a>
      <a class="ylp-btn" href="#" data-email-u="bGlteW9vbnBpbg==" data-email-d="bmJ1LmVkdS5jbg==" title="致信林教授" aria-label="致信林教授" role="button">
        <i class="fa-solid fa-envelope" aria-hidden="true"></i> 直接发送邮件
      </a>
    </div>
  </div>

  <!-- Compact 4-Card Summary Bar -->
  <div class="ylp-metrics-grid">
    <div class="ylp-metric-card">
      <div class="ylp-metric-val">20+ 年</div>
      <div class="ylp-metric-label">转化肿瘤学积累</div>
      <div class="ylp-metric-sub">分子基础与临床转化</div>
    </div>
    <div class="ylp-metric-card">
      <div class="ylp-metric-val">四大支柱</div>
      <div class="ylp-metric-label">核心研究领域</div>
      <div class="ylp-metric-sub">湿实验肿瘤学与医学 AI</div>
    </div>
    <div class="ylp-metric-card">
      <div class="ylp-metric-val">国际视野</div>
      <div class="ylp-metric-label">全球合作网络</div>
      <div class="ylp-metric-sub">多学科交叉科研协作</div>
    </div>
    <div class="ylp-metric-card">
      <div class="ylp-metric-val">2 类通道</div>
      <div class="ylp-metric-label">常年开放招聘</div>
      <div class="ylp-metric-sub">博士后及博士研究生</div>
    </div>
  </div>

  <!-- Open Positions Section -->
  <section id="open-positions" class="ylp-section">
    <h2 class="ylp-section-title">招聘与招生岗位</h2>

    <div class="ylp-pos-tabs" role="tablist" aria-label="筛选岗位类别">
      <button type="button" class="ylp-pos-tab active" data-filter="all">全部岗位 (2)</button>
      <button type="button" class="ylp-pos-tab" data-filter="postdoc">博士后研究员</button>
      <button type="button" class="ylp-pos-tab" data-filter="phd">博士研究生</button>
    </div>

    <div class="ylp-pos-grid">
      <!-- Postdoctoral Fellows -->
      <div class="ylp-pos-card" data-category="postdoc">
        <div>
          <div class="ylp-pos-kicker">全职 · 常年诚聘</div>
          <h3 class="ylp-pos-title">博士后研究员 (Postdoctoral Fellows)</h3>
          <p class="ylp-pos-summary">
            围绕转化肿瘤学、磷酸化蛋白质组学、结构生物学或计算与空间肿瘤生物学开展独立及协作科研。
          </p>

          <div class="ylp-accordion-group">
            <div class="ylp-acc-item open">
              <button type="button" class="ylp-acc-trigger">
                <span>任职要求</span>
                <i class="fa-solid fa-chevron-down ylp-acc-icon" aria-hidden="true"></i>
              </button>
              <div class="ylp-acc-body">
                <ul class="ylp-acc-list">
                  <li>具有分子生物学、肿瘤学、生物信息学或计算机科学/医学影像等相关学科博士学位。</li>
                  <li>在国际同行评审学术期刊上发表过高质量研究论文。</li>
                </ul>
              </div>
            </div>
            <div class="ylp-acc-item">
              <button type="button" class="ylp-acc-trigger">
                <span>岗位职责</span>
                <i class="fa-solid fa-chevron-down ylp-acc-icon" aria-hidden="true"></i>
              </button>
              <div class="ylp-acc-body">
                <ul class="ylp-acc-list">
                  <li>主导 WBP2 信号通路、癌症生物标志物筛选或肿瘤微环境空间分析等前沿课题研究。</li>
                  <li>撰写高水平科研论文与基金项目申请书，并协助指导研究生开展科研工作。</li>
                </ul>
              </div>
            </div>
            <div class="ylp-acc-item">
              <button type="button" class="ylp-acc-trigger">
                <span>薪酬待遇与支持</span>
                <i class="fa-solid fa-chevron-down ylp-acc-icon" aria-hidden="true"></i>
              </button>
              <div class="ylp-acc-body">
                <ul class="ylp-acc-list">
                  <li>提供具有竞争力的宁波大学博士后薪酬待遇、充足的科研经费支持与系统的职业发展指导。</li>
                </ul>
              </div>
            </div>
          </div>
        </div>
        <button type="button" class="ylp-btn ylp-btn-primary ylp-select-role-btn" data-role="Postdoctoral Fellow">
          申请博士后岗位
        </button>
      </div>

      <!-- Ph.D. Students -->
      <div class="ylp-pos-card" data-category="phd">
        <div>
          <div class="ylp-pos-kicker">博士项目 · 欢迎报考</div>
          <h3 class="ylp-pos-title">博士研究生 (Ph.D. Students)</h3>
          <p class="ylp-pos-summary">
            聚焦癌症精准医学、致癌信号转导调控、多组学整合及人工智能辅助数字病理学领域的系统博士训练。
          </p>

          <div class="ylp-accordion-group">
            <div class="ylp-acc-item open">
              <button type="button" class="ylp-acc-trigger">
                <span>学术背景要求</span>
                <i class="fa-solid fa-chevron-down ylp-acc-icon" aria-hidden="true"></i>
              </button>
              <div class="ylp-acc-body">
                <ul class="ylp-acc-list">
                  <li>具备生物医学、分子生物学、生物信息学或计算机科学等领域的硕士学位（或成绩优异的本科学历直接攻博）。</li>
                </ul>
              </div>
            </div>
            <div class="ylp-acc-item">
              <button type="button" class="ylp-acc-trigger">
                <span>入学条件</span>
                <i class="fa-solid fa-chevron-down ylp-acc-icon" aria-hidden="true"></i>
              </button>
              <div class="ylp-acc-body">
                <ul class="ylp-acc-list">
                  <li>符合宁波大学医学部博士研究生招生录取标准及相应的英语水平要求。</li>
                </ul>
              </div>
            </div>
            <div class="ylp-acc-item">
              <button type="button" class="ylp-acc-trigger">
                <span>研究课题范围</span>
                <i class="fa-solid fa-chevron-down ylp-acc-icon" aria-hidden="true"></i>
              </button>
              <div class="ylp-acc-body">
                <ul class="ylp-acc-list">
                  <li>学位论文研究涵盖 WBP2 癌基因调控网络、循环肿瘤生物标志物发现及计算肿瘤学等方向。</li>
                </ul>
              </div>
            </div>
          </div>
        </div>
        <button type="button" class="ylp-btn ylp-btn-primary ylp-select-role-btn" data-role="Ph.D. Candidate">
          申请博士研究生
        </button>
      </div>
    </div>

  </section>

  <!-- Research Focus Areas Section -->
  <section id="research-focus" class="ylp-section">
    <h2 class="ylp-section-title">重点研究方向</h2>
    <div class="ylp-focus-grid">
      <div class="ylp-focus-card">
        <div class="ylp-focus-icon"><i class="fa-solid fa-dna" aria-hidden="true"></i></div>
        <div class="ylp-focus-title">分子与转化肿瘤学</div>
        <p class="ylp-focus-desc">
          深入剖析 <strong>WBP2 癌基因</strong>在人类肿瘤中对 Hippo、Wnt、PI3K/AKT 及 AMPK 信号通路的分子调控机制。
        </p>
      </div>
      <div class="ylp-focus-card">
        <div class="ylp-focus-icon"><i class="fa-solid fa-microscope" aria-hidden="true"></i></div>
        <div class="ylp-focus-title">生物标志物发现与临床验证</div>
        <p class="ylp-focus-desc">
          运用定量<strong>磷酸化蛋白质组学</strong>与分泌蛋白质组学技术，挖掘用于癌症早期筛查与体外诊断（IVD）的血液及组织标志物。
        </p>
      </div>
      <div class="ylp-focus-card">
        <div class="ylp-focus-icon"><i class="fa-solid fa-brain" aria-hidden="true"></i></div>
        <div class="ylp-focus-title">计算与空间肿瘤生物学</div>
        <p class="ylp-focus-desc">
          融合深度学习、计算组织病理学与多模态医学影像技术，精准绘制肿瘤微环境空间结构图谱。
        </p>
      </div>
      <div class="ylp-focus-card">
        <div class="ylp-focus-icon"><i class="fa-solid fa-stethoscope" aria-hidden="true"></i></div>
        <div class="ylp-focus-title">治疗靶点与药物开发</div>
        <p class="ylp-focus-desc">
          结合结构生物学、抗体工程与创新药物筛选，开发旨在克服临床耐药性的精准靶向治疗方案。
        </p>
      </div>
    </div>
  </section>

  <!-- Contact & Application Section -->
  <section id="contact-apply" class="ylp-section">
    <h2 class="ylp-section-title" style="justify-content: center;">联系与在线申请</h2>
    <div style="max-width: 640px; margin: 0 auto;">
      <div class="ylp-panel">
        <h3 class="ylp-panel-title"><i class="fa-solid fa-paper-plane" aria-hidden="true"></i> 发送申请 / 合作咨询</h3>

        <form id="ylp-application-form" novalidate>
          <div class="ylp-field-block">
            <label class="ylp-form-label" for="ylp-full-name">
              <span>姓名 <span style="color: #ef4444;">*</span></span>
            </label>
            <input type="text" id="ylp-full-name" class="ylp-form-input" placeholder="请输入您的姓名" required>
            <div class="ylp-error-msg" id="err-full-name">请输入您的姓名。</div>
          </div>

          <div class="ylp-field-block">
            <label class="ylp-form-label" for="ylp-email">
              <span>电子邮箱 <span style="color: #ef4444;">*</span></span>
            </label>
            <input type="email" id="ylp-email" class="ylp-form-input" placeholder="your.email@university.edu" required>
            <div class="ylp-error-msg" id="err-email">请输入有效的电子邮箱地址。</div>
          </div>

          <div class="ylp-field-block">
            <label class="ylp-form-label" for="ylp-position">
              <span>申请岗位 / 咨询类别 <span style="color: #ef4444;">*</span></span>
            </label>
            <select id="ylp-position" class="ylp-form-select" required>
              <option value="">-- 请选择岗位类别 --</option>
              <option value="Postdoctoral Fellow">博士后研究员 (Postdoctoral Fellow)</option>
              <option value="Ph.D. Candidate">博士研究生 (Ph.D. Candidate)</option>
              <option value="General Inquiry / Collaboration">常规咨询 / 科研合作</option>
            </select>
            <div class="ylp-error-msg" id="err-position">请选择申请岗位或咨询类别。</div>
          </div>

          <div class="ylp-field-block">
            <label class="ylp-form-label" for="ylp-message">
              <span>个人研究陈述 / 留言 <span style="color: #ef4444;">*</span></span>
              <span id="ylp-char-count" style="font-weight: 500; font-size: 0.75rem; color: var(--global-text-color-light);">0 / 2000</span>
            </label>
            <textarea id="ylp-message" class="ylp-form-textarea" rows="4" maxlength="2000" placeholder="请简要介绍您的学术背景与研究兴趣..." required></textarea>
            <div class="ylp-error-msg" id="err-message">请输入至少 20 个字符的简介或留言。</div>
          </div>

          <div class="ylp-field-block">
            <label class="ylp-form-label" for="ylp-cv-file">
              <span>个人简历 / CV（PDF、DOC、DOCX）</span>
            </label>
            <div class="ylp-upload-zone" id="ylp-upload-dropzone">
              <input type="file" id="ylp-cv-file" accept=".pdf,.doc,.docx" style="display: none;">
              <div id="ylp-upload-label" style="font-size: 0.82rem; color: var(--global-text-color-light);">
                <i class="fa-solid fa-file-arrow-up" style="color: var(--global-theme-color); margin-right: 0.35rem;" aria-hidden="true"></i>
                点击选择简历文件（请在邮件客户端中添加为附件发送）
              </div>
            </div>
          </div>

          <button type="submit" class="ylp-btn ylp-btn-primary" style="width: 100%; padding: 0.65rem;">
            <i class="fa-solid fa-paper-plane" aria-hidden="true"></i> 生成并准备发送申请
          </button>
        </form>

        <div class="ylp-form-success" id="ylp-form-success-box" role="status" aria-live="polite">
          <div style="font-weight: 700; color: var(--global-theme-color); margin-bottom: 0.4rem;">
            <i class="fa-solid fa-circle-check" aria-hidden="true"></i> 申请信息已校验并准备就绪
          </div>
          <p style="font-size: 0.84rem; color: var(--global-text-color); margin: 0 0 0.4rem 0;">
            标准邮件主题：
          </p>
          <code class="ylp-subject-code" id="ylp-generated-subject" style="margin-bottom: 0.85rem;"></code>
          <div style="display: flex; flex-wrap: wrap; gap: 0.5rem;">
            <a id="ylp-mailto-launch" href="#" data-email-u="bGlteW9vbnBpbg==" data-email-d="bmJ1LmVkdS5jbg==" class="ylp-btn ylp-btn-primary" role="button">
              <i class="fa-solid fa-envelope" aria-hidden="true"></i> 在邮件客户端中打开
            </a>
            <button type="button" id="ylp-reset-form-btn" class="ylp-btn">返回修改</button>
          </div>
        </div>
      </div>
    </div>

  </section>
</div>

<script>
  (function () {
    // 1. Open Positions Filter Tabs
    var tabs = document.querySelectorAll(".ylp-pos-tab");
    var cards = document.querySelectorAll(".ylp-pos-card");
    tabs.forEach(function (tab) {
      tab.addEventListener("click", function () {
        var filter = tab.getAttribute("data-filter");
        tabs.forEach(function (t) {
          t.classList.remove("active");
        });
        tab.classList.add("active");
        cards.forEach(function (card) {
          if (filter === "all" || card.getAttribute("data-category") === filter) {
            card.classList.remove("hidden-card");
          } else {
            card.classList.add("hidden-card");
          }
        });
      });
    });

    // 2. Accordions
    var triggers = document.querySelectorAll(".ylp-acc-trigger");
    triggers.forEach(function (btn) {
      btn.addEventListener("click", function () {
        var item = btn.closest(".ylp-acc-item");
        if (item) item.classList.toggle("open");
      });
    });

    // 3. Role Selection
    var roleBtns = document.querySelectorAll(".ylp-select-role-btn");
    var posSelect = document.getElementById("ylp-position");
    var nameInput = document.getElementById("ylp-full-name");
    roleBtns.forEach(function (btn) {
      btn.addEventListener("click", function () {
        var role = btn.getAttribute("data-role");
        if (posSelect && role) posSelect.value = role;
        var formSection = document.getElementById("contact-apply");
        if (formSection) formSection.scrollIntoView({ behavior: "smooth" });
        setTimeout(function () {
          if (nameInput) nameInput.focus();
        }, 400);
      });
    });

    // 4. File Upload Placeholder
    var dropzone = document.getElementById("ylp-upload-dropzone");
    var fileInput = document.getElementById("ylp-cv-file");
    var uploadLabel = document.getElementById("ylp-upload-label");
    var selectedFileName = "";
    if (dropzone && fileInput) {
      dropzone.addEventListener("click", function () {
        fileInput.click();
      });
      fileInput.addEventListener("change", function () {
        if (fileInput.files && fileInput.files[0]) {
          var f = fileInput.files[0];
          selectedFileName = f.name;
          uploadLabel.innerHTML =
            '<i class="fa-solid fa-check" style="color:var(--global-theme-color);margin-right:0.35rem;"></i>已选择文件：<strong>' +
            f.name +
            "</strong>";
        }
      });
    }

    // 5. Character Counter & Form Validation
    var msgInput = document.getElementById("ylp-message");
    var charCount = document.getElementById("ylp-char-count");
    if (msgInput && charCount) {
      msgInput.addEventListener("input", function () {
        charCount.textContent = msgInput.value.length + " / 2000";
      });
    }

    var form = document.getElementById("ylp-application-form");
    var successBox = document.getElementById("ylp-form-success-box");
    var generatedSubj = document.getElementById("ylp-generated-subject");
    var mailtoLaunch = document.getElementById("ylp-mailto-launch");
    var resetBtn = document.getElementById("ylp-reset-form-btn");

    if (form) {
      form.addEventListener("submit", function (e) {
        e.preventDefault();
        var emailInput = document.getElementById("ylp-email");
        var valid = true;

        if (!nameInput.value.trim()) {
          nameInput.classList.add("input-error");
          document.getElementById("err-full-name").classList.add("visible");
          valid = false;
        } else {
          nameInput.classList.remove("input-error");
          document.getElementById("err-full-name").classList.remove("visible");
        }

        var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(emailInput.value.trim())) {
          emailInput.classList.add("input-error");
          document.getElementById("err-email").classList.add("visible");
          valid = false;
        } else {
          emailInput.classList.remove("input-error");
          document.getElementById("err-email").classList.remove("visible");
        }

        if (!posSelect.value) {
          posSelect.classList.add("input-error");
          document.getElementById("err-position").classList.add("visible");
          valid = false;
        } else {
          posSelect.classList.remove("input-error");
          document.getElementById("err-position").classList.remove("visible");
        }

        if (msgInput.value.trim().length < 20) {
          msgInput.classList.add("input-error");
          document.getElementById("err-message").classList.add("visible");
          valid = false;
        } else {
          msgInput.classList.remove("input-error");
          document.getElementById("err-message").classList.remove("visible");
        }

        if (!valid) return;

        var subject = "[Application - " + posSelect.value + "] - " + nameInput.value.trim();
        var bodyLines = [
          "尊敬的林允斌教授：",
          "",
          "您好！我谨致信申请/咨询贵课题组（宁波大学医学部）的「" + posSelect.value + "」职位。",
          "",
          "申请人姓名：" + nameInput.value.trim(),
          "申请人邮箱：" + emailInput.value.trim(),
          "申请岗位：" + posSelect.value,
          selectedFileName ? "待随邮件附件发送的简历文件：" + selectedFileName : "",
          "",
          "个人研究陈述 / 留言：",
          msgInput.value.trim(),
          "",
          "此致",
          "敬礼！",
          nameInput.value.trim()
        ].filter(Boolean);

        generatedSubj.textContent = subject;
        var decodedRecipient = atob("bGlteW9vbnBpbg==") + String.fromCharCode(64) + atob("bmJ1LmVkdS5jbg==");
        mailtoLaunch.removeAttribute("data-email-u");
        mailtoLaunch.removeAttribute("data-email-d");
        mailtoLaunch.setAttribute(
          "href",
          "mailto:" + decodedRecipient + "?subject=" + encodeURIComponent(subject) + "&body=" + encodeURIComponent(bodyLines.join("\n"))
        );
        form.style.display = "none";
        successBox.classList.add("visible");
      });
    }

    if (resetBtn && form && successBox) {
      resetBtn.addEventListener("click", function () {
        successBox.classList.remove("visible");
        form.style.display = "block";
      });
    }
  })();
</script>
