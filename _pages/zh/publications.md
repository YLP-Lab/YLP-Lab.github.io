---
layout: page
permalink: /publications/
lang: zh
page_id: publications
title: 发表论文
description: 林允斌教授及 YPLab 实验室按时间倒序排列的同行评审学术论文。
nav: true
nav_order: 2
---

<!-- _pages/zh/publications.md -->

<style>
  #search-toggle .nav-link {
    font-size: 0 !important;
  }
  #search-toggle .nav-link i {
    font-size: 1rem !important;
  }
</style>

<div style="display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 0.75rem; padding: 0.85rem 1.15rem; margin-bottom: 1.25rem; border-radius: 10px; border: 1px solid var(--global-divider-color); background: var(--global-card-bg-color);">
  <span style="font-size: 0.92rem; color: var(--global-text-color);">
    共收录 <strong>66 篇经 Google Scholar 索引的同行评审学术论文</strong>。
  </span>
  <a href="https://scholar.google.com/citations?user=-csRnRQAAAAJ&amp;hl=en" target="_blank" rel="noopener noreferrer" style="display: inline-flex; align-items: center; gap: 0.45rem; padding: 0.4rem 0.85rem; border-radius: 8px; font-size: 0.85rem; font-weight: 600; background: var(--global-theme-color); color: #ffffff !important; text-decoration: none;">
    <i class="ai ai-google-scholar" aria-hidden="true"></i> 查看 Google Scholar 主页
  </a>
</div>

<!-- Bibsearch Feature -->

{% include bib_search.liquid %}

<div class="publications">

{% bibliography %}

</div>
