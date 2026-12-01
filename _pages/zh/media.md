---
layout: page
permalink: /media/
lang: zh
page_id: media
title: 新闻动态
description: 宁波大学医学部 YPLab 实验室的重要学术活动、成员里程碑、出站答辩及荣誉成果展示。
nav: true
nav_order: 7
---

<!-- _pages/zh/media.md -->

<style>
  #search-toggle .nav-link {
    font-size: 0 !important;
  }
  #search-toggle .nav-link i {
    font-size: 1rem !important;
  }

  .ylp-media-page {
    font-family: inherit;
    color: var(--global-text-color);
  }

  /* Intro Banner */
  .ylp-media-banner {
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color);
    border-left: 4px solid var(--global-theme-color);
    border-radius: 10px;
    padding: 1.15rem 1.35rem;
    margin-bottom: 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.03);
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 1rem;
  }
  .ylp-media-banner-content {
    flex: 1 1 420px;
  }
  .ylp-media-banner-label {
    font-size: 0.72rem;
    font-weight: 700;
    letter-spacing: 0.08em;
    color: var(--global-theme-color);
    margin-bottom: 0.3rem;
  }
  .ylp-media-banner-text {
    font-size: 0.95rem;
    line-height: 1.65;
    color: var(--global-text-color);
    margin: 0;
  }
  .ylp-media-tags {
    display: flex;
    flex-wrap: wrap;
    gap: 0.45rem;
  }
  .ylp-media-tag {
    display: inline-flex;
    align-items: center;
    gap: 0.35rem;
    padding: 0.32rem 0.7rem;
    border-radius: 8px;
    font-size: 0.78rem;
    font-weight: 600;
    background: var(--global-bg-color);
    border: 1px solid var(--global-divider-color);
    color: var(--global-text-color);
  }
  .ylp-media-tag i {
    color: var(--global-theme-color);
  }

  /* Section Header */
  .ylp-section-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 0.6rem;
    margin-bottom: 1.25rem;
    padding-bottom: 0.55rem;
    border-bottom: 2px solid var(--global-divider-color);
  }
  .ylp-section-header-left {
    display: flex;
    align-items: center;
    gap: 0.6rem;
  }
  .ylp-section-icon {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 2rem;
    height: 2rem;
    border-radius: 8px;
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color);
    color: var(--global-theme-color);
    font-size: 0.95rem;
  }
  .ylp-section-title {
    font-size: 1.35rem;
    font-weight: 700;
    margin: 0;
    color: var(--global-text-color);
  }

  /* Timeline / Post Feed */
  .ylp-media-feed {
    display: flex;
    flex-direction: column;
    gap: 2rem;
  }

  .ylp-media-card {
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color);
    border-radius: 14px;
    padding: 1.65rem;
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.05);
    transition: border-color 0.2s ease, box-shadow 0.2s ease;
  }
  .ylp-media-card:hover {
    border-color: var(--global-theme-color);
    box-shadow: 0 10px 26px rgba(0, 0, 0, 0.09);
  }

  /* Post Meta Bar */
  .ylp-post-meta {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 0.75rem;
    margin-bottom: 1rem;
    padding-bottom: 0.85rem;
    border-bottom: 1px solid var(--global-divider-color);
  }
  .ylp-post-badges {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 0.5rem;
  }
  .ylp-post-category {
    display: inline-flex;
    align-items: center;
    gap: 0.4rem;
    padding: 0.3rem 0.75rem;
    border-radius: 999px;
    font-size: 0.76rem;
    font-weight: 700;
    letter-spacing: 0.04em;
    background: var(--global-theme-color);
    color: #ffffff !important;
  }
  .ylp-post-highlight-badge {
    display: inline-flex;
    align-items: center;
    gap: 0.35rem;
    padding: 0.28rem 0.7rem;
    border-radius: 999px;
    font-size: 0.76rem;
    font-weight: 600;
    background: var(--global-bg-color);
    border: 1px solid var(--global-divider-color);
    color: var(--global-text-color);
  }
  .ylp-post-highlight-badge i {
    color: var(--global-theme-color);
  }
  .ylp-post-date {
    display: inline-flex;
    align-items: center;
    gap: 0.4rem;
    font-size: 0.85rem;
    font-weight: 600;
    color: var(--global-text-color-light);
    background: var(--global-bg-color);
    border: 1px solid var(--global-divider-color);
    padding: 0.3rem 0.75rem;
    border-radius: 8px;
  }
  .ylp-post-date i {
    color: var(--global-theme-color);
  }

  /* Post Title & Story Content */
  .ylp-post-title {
    font-size: 1.28rem;
    font-weight: 700;
    line-height: 1.45;
    color: var(--global-text-color);
    margin: 0 0 0.9rem 0;
  }
  .ylp-post-body {
    font-size: 0.98rem;
    line-height: 1.78;
    color: var(--global-text-color);
    background: var(--global-bg-color);
    border: 1px solid var(--global-divider-color);
    border-left: 3px solid var(--global-theme-color);
    border-radius: 10px;
    padding: 1.1rem 1.25rem;
    margin-bottom: 1.25rem;
  }
  .ylp-post-body p {
    margin: 0;
  }
  .ylp-post-body a {
    font-weight: 700;
    color: var(--global-theme-color);
    text-decoration: none;
    border-bottom: 1px dashed var(--global-theme-color);
    transition: border-bottom-style 0.15s ease;
  }
  .ylp-post-body a:hover {
    border-bottom-style: solid;
  }

  /* Honoree Achievement Cards */
  .ylp-honoree-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 1rem;
    margin-bottom: 1.35rem;
  }
  .ylp-honoree-card {
    background: var(--global-bg-color);
    border: 1px solid var(--global-divider-color);
    border-radius: 10px;
    padding: 0.95rem 1.1rem;
    display: flex;
    flex-direction: column;
    gap: 0.35rem;
  }
  .ylp-honoree-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 0.5rem;
  }
  .ylp-honoree-name {
    font-size: 0.96rem;
    font-weight: 700;
    color: var(--global-text-color);
    display: inline-flex;
    align-items: center;
    gap: 0.45rem;
    text-decoration: none !important;
  }
  .ylp-honoree-name:hover {
    color: var(--global-theme-color);
  }
  .ylp-honoree-name i {
    color: #0A66C2;
    font-size: 1rem;
  }
  .ylp-honoree-month {
    font-size: 0.74rem;
    font-weight: 700;
    color: var(--global-theme-color);
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color);
    padding: 0.18rem 0.55rem;
    border-radius: 6px;
  }
  .ylp-honoree-outcome {
    font-size: 0.85rem;
    line-height: 1.5;
    color: var(--global-text-color-light);
    margin: 0;
  }
  .ylp-honoree-outcome strong {
    color: var(--global-text-color);
  }

  /* Photo Gallery Grid */
  .ylp-media-gallery {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 1.15rem;
  }
  .ylp-media-gallery.single-item {
    grid-template-columns: 1fr;
    max-width: 820px;
    margin: 0 auto;
  }
  .ylp-media-gallery.single-item .ylp-gallery-img-wrap {
    aspect-ratio: 3 / 2;
  }
  .ylp-gallery-item {
    margin: 0;
    background: var(--global-bg-color);
    border: 1px solid var(--global-divider-color);
    border-radius: 12px;
    overflow: hidden;
    transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
  }
  .ylp-gallery-item:hover {
    transform: translateY(-3px);
    border-color: var(--global-theme-color);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
  }
  .ylp-gallery-img-wrap {
    width: 100%;
    aspect-ratio: 4 / 3;
    overflow: hidden;
    background: #0f172a;
  }
  .ylp-gallery-img-wrap img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
    cursor: zoom-in;
    transition: transform 0.3s ease;
  }
  .ylp-gallery-item:hover .ylp-gallery-img-wrap img {
    transform: scale(1.02);
  }
  .ylp-gallery-caption {
    padding: 0.75rem 0.95rem;
    font-size: 0.82rem;
    line-height: 1.45;
    color: var(--global-text-color-light);
    border-top: 1px solid var(--global-divider-color);
    display: flex;
    align-items: center;
    gap: 0.45rem;
  }
  .ylp-gallery-caption i {
    color: var(--global-theme-color);
    flex-shrink: 0;
  }

  @media (max-width: 767.98px) {
    .ylp-media-card {
      padding: 1.2rem;
    }
    .ylp-honoree-grid,
    .ylp-media-gallery {
      grid-template-columns: 1fr;
    }
  }
</style>

<div class="ylp-media-page" markdown="0">
  <!-- Intro Banner -->
  <div class="ylp-media-banner">
    <div class="ylp-media-banner-content">
      <div class="ylp-media-banner-label">实验室要闻、重要里程碑与成员风采</div>
      <p class="ylp-media-banner-text">
        记录宁波大学医学部 <strong>YPLab</strong> 实验室的重要学术活动、博士后出站与研究生答辩、高水平论文发表、专利突破及团队成员成长历程。
      </p>
    </div>
    <div class="ylp-media-tags">
      <span class="ylp-media-tag"><i class="fa-solid fa-graduation-cap" aria-hidden="true"></i> 毕业与出站答辩</span>
      <span class="ylp-media-tag"><i class="fa-solid fa-trophy" aria-hidden="true"></i> 成员科研成就</span>
      <span class="ylp-media-tag"><i class="fa-solid fa-camera" aria-hidden="true"></i> 实验室活动</span>
    </div>
  </div>

  <!-- Chronological Feed Section -->
  <div class="ylp-section-header">
    <div class="ylp-section-header-left">
      <span class="ylp-section-icon"><i class="fa-solid fa-bullhorn" aria-hidden="true"></i></span>
      <h2 class="ylp-section-title">重点新闻与科研进展</h2>
    </div>
  </div>

  <div class="ylp-media-feed">
    <!-- Post 1: November 2026 - Academic Committee Appointment -->
    <article class="ylp-media-card" id="academic-committee-appointment-2026-11">
      <div class="ylp-post-meta">
        <div class="ylp-post-badges">
          <span class="ylp-post-category">
            <i class="fa-solid fa-landmark" aria-hidden="true"></i> 学术治理与领导力
          </span>
          <span class="ylp-post-highlight-badge">
            <i class="fa-solid fa-certificate" aria-hidden="true"></i> 宁波大学医学部第六届学术委员会
          </span>
        </div>
        <time class="ylp-post-date" datetime="2026-11-10">
          <i class="fa-regular fa-calendar-check" aria-hidden="true"></i> 2026年11月
        </time>
      </div>

      <h3 class="ylp-post-title">
        林允斌教授获聘宁波大学医学部第六届学术委员会委员
      </h3>

      <div class="ylp-post-body">
        <p>
          2026年11月10日，宁波大学医学院第六届学术委员会聘任仪式在王长来楼隆重举行，林允斌教授正式获聘为本届学术委员会 18 名委员之一。仪式由学术委员会主任沈昊伟教授主持，副校长汪庆庆教授出席。林教授与来自基础医学院的另外四位教授一同受聘，委员会汇聚了基础医学、临床医学、公共卫生及药学等领域的领军学者。作为医学院最高学术审议与决策机构，学术委员会统筹负责学术评价、学科建设、人才引进及研究生培养等工作，进一步夯实了宁波大学追求卓越学术与战略科研规划的坚实基础。
        </p>
      </div>

      <div class="ylp-media-gallery single-item">
        <figure class="ylp-gallery-item">
          <div class="ylp-gallery-img-wrap">
            <img
              src="/assets/img/appointment.jpg"
              alt="宁波大学医学院第六届学术委员会聘任仪式"
              data-zoomable
              loading="eager"
            >
          </div>
          <figcaption class="ylp-gallery-caption">
            <i class="fa-solid fa-camera" aria-hidden="true"></i>
            <span>宁波大学医学院第六届学术委员会官方聘任仪式于王长来楼举行（2026年11月10日）。</span>
          </figcaption>
        </figure>
      </div>
    </article>

    <!-- Post 2: July 2026 - Bao Yu Gan Distinguished Professor & A2-Level High-Level Talent -->
    <article class="ylp-media-card" id="bao-yu-gan-appointment-2026-07">
      <div class="ylp-post-meta">
        <div class="ylp-post-badges">
          <span class="ylp-post-category">
            <i class="fa-solid fa-award" aria-hidden="true"></i> 教师荣誉里程碑
          </span>
          <span class="ylp-post-highlight-badge">
            <i class="fa-solid fa-certificate" aria-hidden="true"></i> 包玉刚学者讲座教授 &amp; A2类高层次人才
          </span>
        </div>
        <time class="ylp-post-date" datetime="2026-07-09">
          <i class="fa-regular fa-calendar-check" aria-hidden="true"></i> 2026年7月
        </time>
      </div>

      <h3 class="ylp-post-title">
        林允斌教授获聘宁波大学“包玉刚学者讲座教授”暨 A2 类高层次人才
      </h3>

      <div class="ylp-post-body">
        <p>
          2026年7月9日，在宁波大学医学部 2026 年新进教职工入职暨欢迎仪式上，林允斌教授（Prof. Lim Yoon Pin）正式获聘为宁波大学<strong>“包玉刚学者”</strong>暨 <strong>A2 类高层次人才</strong>，并由副校长汪庆庆教授为其颁发聘书。作为中国教育部“长江学者”讲座教授及国际分子肿瘤学权威专家，林教授将携二十余年磷酸化蛋白质组学研究经验及 WBP2 癌基因的里程碑式发现，有力助推宁波大学“医学高峰”建设。履新后，其团队将持续在癌症早期筛查、生物标志物发掘及精准靶向治疗领域开拓创新，全面促进学校交叉学科研究与高层次医学人才培养。
        </p>
      </div>

      <div class="ylp-media-gallery">
        <figure class="ylp-gallery-item">
          <div class="ylp-gallery-img-wrap">
            <img
              src="/assets/img/bao-yu-gan.jpg"
              alt="汪庆庆副校长向林允斌教授颁发包玉刚学者聘书"
              data-zoomable
              loading="eager"
            >
          </div>
          <figcaption class="ylp-gallery-caption">
            <i class="fa-solid fa-camera" aria-hidden="true"></i>
            <span>官方聘任仪式：宁波大学副校长<strong>汪庆庆教授</strong>为<strong>林允斌教授</strong>颁发聘书。</span>
          </figcaption>
        </figure>

        <figure class="ylp-gallery-item">
          <div class="ylp-gallery-img-wrap">
            <img
              src="/assets/img/A2-talent.jpg"
              alt="林允斌教授获聘宁波大学 A2 类高层次人才仪式现场"
              data-zoomable
              loading="eager"
            >
          </div>
          <figcaption class="ylp-gallery-caption">
            <i class="fa-solid fa-camera" aria-hidden="true"></i>
            <span>新进教师入职欢迎仪式：<strong>林允斌教授</strong>正式获聘宁波大学<strong>A2 类高层次人才</strong>。</span>
          </figcaption>
        </figure>
      </div>
    </article>

    <!-- Post 3: May 2026 - Keynote Lecture -->
    <article class="ylp-media-card" id="keynote-spring-conference-2026-05">
      <div class="ylp-post-meta">
        <div class="ylp-post-badges">
          <span class="ylp-post-category">
            <i class="fa-solid fa-microphone-lines" aria-hidden="true"></i> 大会主旨报告
          </span>
          <span class="ylp-post-highlight-badge">
            <i class="fa-solid fa-globe" aria-hidden="true"></i> 肿瘤学与免疫学前沿国际会议
          </span>
        </div>
        <time class="ylp-post-date" datetime="2026-05-27">
          <i class="fa-regular fa-calendar-check" aria-hidden="true"></i> 2026年5月27–29日
        </time>
      </div>

      <h3 class="ylp-post-title">
        林允斌教授在“第一届宁波肿瘤学与免疫学前沿国际春季学术会议”作主旨报告
      </h3>

      <div class="ylp-post-body">
        <p>
          2026年5月27日至29日，由宁波大学医学部主办的“第一届宁波肿瘤学与免疫学前沿国际春季学术会议”在宁波院士中心成功举办，林允斌教授应邀担任主旨演讲嘉宾并作大会特邀报告。本次大会由宁波大学副校长汪庆庆教授担任主席，汇聚了来自牛津大学、新加坡国立大学（NUS）、首尔国立大学、韩国科学技术院（KAIST）及澳门大学等世界知名高校的杰出学者，围绕肿瘤免疫逃逸、新型免疫治疗靶点及细胞微环境等前沿转化议题展开深入交流。会议期间还迎来了国际与产学研合作的重大突破，宁波大学医学部与新加坡国立大学杨潞龄医学院正式签署了全面医学研究合作协议。
        </p>
      </div>

      <div class="ylp-media-gallery">
        <figure class="ylp-gallery-item">
          <div class="ylp-gallery-img-wrap">
            <img
              src="/assets/img/keynote-1.jpg"
              alt="林允斌教授在第一届宁波肿瘤学与免疫学前沿国际春季学术会议发表主旨演讲"
              data-zoomable
              loading="eager"
            >
          </div>
          <figcaption class="ylp-gallery-caption">
            <i class="fa-solid fa-camera" aria-hidden="true"></i>
            <span>大会主旨报告：<strong>林允斌教授</strong>在宁波院士中心就转化肿瘤学前沿进展作特邀报告。</span>
          </figcaption>
        </figure>

        <figure class="ylp-gallery-item">
          <div class="ylp-gallery-img-wrap">
            <img
              src="/assets/img/keynote-2.jpg"
              alt="第一届宁波肿瘤学与免疫学前沿国际春季学术会议特邀海内外专家学者合影交流"
              data-zoomable
              loading="eager"
            >
          </div>
          <figcaption class="ylp-gallery-caption">
            <i class="fa-solid fa-camera" aria-hidden="true"></i>
            <span>国际学术交流与合作：海内外专家学者围绕肿瘤微环境与跨院校科研合作展开研讨。</span>
          </figcaption>
        </figure>
      </div>
    </article>

    <!-- Post 4: March 6, 2026 -->
    <article class="ylp-media-card" id="postdoc-completion-2026-03-06">
      <div class="ylp-post-meta">
        <div class="ylp-post-badges">
          <span class="ylp-post-category">
            <i class="fa-solid fa-user-graduate" aria-hidden="true"></i> 博士后出站里程碑
          </span>
          <span class="ylp-post-highlight-badge">
            <i class="fa-solid fa-award" aria-hidden="true"></i> 论文影响因子均 &gt; 5 并申请发明专利
          </span>
        </div>
        <time class="ylp-post-date" datetime="2026-03-06">
          <i class="fa-regular fa-calendar-check" aria-hidden="true"></i> 2026年3月6日
        </time>
      </div>

      <h3 class="ylp-post-title">
        热烈祝贺团队博士后 Amir Sabbaghian 博士与林和先博士接连圆满完成两年博士后研究顺利出站
      </h3>

      <div class="ylp-post-body">
        <p>
          2026年2月与3月，课题组两位博士后成员
          <a href="https://www.linkedin.com/in/amir-sabbaghian-ph-d-959178159/" target="_blank" rel="noopener noreferrer">Amir Sabbaghian 博士</a>
          与
          <a href="https://www.linkedin.com/in/hexian-lin/" target="_blank" rel="noopener noreferrer">林和先博士（Hexian Lin）</a>
          接连以优异表现顺利完成要求极高的两年期博士后研究项目并圆满出站！其中，Amir 在站期间以第一作者发表 2 篇学术论文并申报 1 项发明专利；林和先以第一作者发表 1 篇论文、共同作者发表 1 篇论文。所有发表论文的影响因子均超过 5（IF &gt; 5）。为他们取得的出色成绩点赞！
        </p>
      </div>

      <!-- Honoree Summary Strip -->
      <div class="ylp-honoree-grid">
        <div class="ylp-honoree-card">
          <div class="ylp-honoree-top">
            <a class="ylp-honoree-name" href="https://www.linkedin.com/in/amir-sabbaghian-ph-d-959178159/" target="_blank" rel="noopener noreferrer">
              <i class="fa-brands fa-linkedin" aria-hidden="true"></i> Amir Sabbaghian, Ph.D.
            </a>
            <span class="ylp-honoree-month">2026年2月出站</span>
          </div>
          <p class="ylp-honoree-outcome">
            出站成果：<strong>2 篇第一作者论文（IF &gt; 5）</strong>及 <strong>1 项专利申请</strong>。
          </p>
        </div>

        <div class="ylp-honoree-card">
          <div class="ylp-honoree-top">
            <a class="ylp-honoree-name" href="https://www.linkedin.com/in/hexian-lin/" target="_blank" rel="noopener noreferrer">
              <i class="fa-brands fa-linkedin" aria-hidden="true"></i> 林和先博士 (Hexian Lin, Ph.D.)
            </a>
            <span class="ylp-honoree-month">2026年3月出站</span>
          </div>
          <p class="ylp-honoree-outcome">
            出站成果：<strong>1 篇第一作者论文</strong>及 <strong>1 篇合作作者论文（IF &gt; 5）</strong>。
          </p>
        </div>
      </div>

      <!-- Event Photo Gallery -->
      <div class="ylp-media-gallery">
        <figure class="ylp-gallery-item">
          <div class="ylp-gallery-img-wrap">
            <img
              src="/assets/img/amir_defense.jpg"
              alt="Amir Sabbaghian 博士后出站答辩合影"
              data-zoomable
              loading="eager"
            >
          </div>
          <figcaption class="ylp-gallery-caption">
            <i class="fa-solid fa-camera" aria-hidden="true"></i>
            <span><strong>Amir Sabbaghian 博士</strong>博士后出站答辩现场与林允斌教授及答辩委员会专家合影。</span>
          </figcaption>
        </figure>

        <figure class="ylp-gallery-item">
          <div class="ylp-gallery-img-wrap">
            <img
              src="/assets/img/amir_defense_2.jpg"
              alt="林和先博士后出站答辩合影"
              data-zoomable
              loading="eager"
            >
          </div>
          <figcaption class="ylp-gallery-caption">
            <i class="fa-solid fa-camera" aria-hidden="true"></i>
            <span><strong>林和先博士</strong>博士后出站答辩现场与林允斌教授及答辩委员会专家合影。</span>
          </figcaption>
        </figure>
      </div>
    </article>

  </div>
</div>
