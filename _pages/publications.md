---
layout: page
permalink: /publications/
title: publications
description: Asterisks (*) denote equal contributions.
nav: true
nav_order: 1
_styles: >
  .pub-section {
    margin-bottom: 2.5rem;
  }
  .pub-section .links a.btn {
    color: var(--global-text-color);
    cursor: pointer;
  }
  .pub-section .links a.btn:hover {
    color: var(--global-theme-color);
  }
  .pub-section div.abstract.hidden,
  .pub-section div.video-embed.hidden {
    max-height: 0;
    overflow: hidden;
    border: dashed 1px transparent;
    transition: all 0.15s ease;
  }
  .pub-section div.abstract.hidden {
    font-size: 0.875rem;
    text-align: justify;
  }
  .pub-section div.abstract.hidden p {
    line-height: 1.4em;
    margin: 10px;
  }
  .pub-section div.abstract.hidden.open,
  .pub-section div.video-embed.hidden.open {
    max-height: 100em;
  }
  .pub-section div.abstract.hidden.open {
    border-color: var(--global-text-color);
  }
  .pub-section h2 {
    font-size: 1.3rem;
    font-weight: 600;
    color: var(--global-theme-color);
    border-bottom: 2px solid var(--global-theme-color);
    padding-bottom: 0.4rem;
    margin-bottom: 1rem;
  }
  .rank-panels {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 1.2rem 2rem;
    margin: 0.8rem 0 1.8rem 0;
    padding: 1rem 0.6rem;
    border-top: 1px solid var(--global-divider-color);
    border-bottom: 1px solid var(--global-divider-color);
  }
  .rank-summaries {
    flex: 1 1 320px;
  }
  .rank-summaries .jcr-summary {
    margin: 0;
  }
  .jcr-summary-row {
    display: flex;
    align-items: center;
    gap: 1.2rem;
  }
  .jcr-donut {
    flex-shrink: 0;
    width: 90px;
    height: 90px;
    border-radius: 50%;
    position: relative;
  }
  .jcr-donut::after {
    content: '';
    position: absolute;
    top: 18px; left: 18px;
    width: 54px; height: 54px;
    border-radius: 50%;
    background: var(--global-bg-color);
  }
  .jcr-donut-label {
    position: absolute;
    inset: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 0.75rem;
    font-weight: 700;
    color: var(--global-text-color);
    z-index: 1;
  }
  .journal-covers {
    flex: 0 1 auto;
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 1.2rem;
    justify-items: center;
    align-items: flex-end;
  }
  .journal-covers a {
    text-align: center;
    text-decoration: none !important;
    color: var(--global-text-color-light);
    font-size: 0.75rem;
    line-height: 1.2;
    transition: transform 0.15s ease;
    display: flex;
    flex-direction: column;
    align-items: center;
    max-width: 110px;
  }
  .journal-covers a:hover {
    transform: translateY(-3px);
    color: var(--global-theme-color);
  }
  .journal-covers img {
    height: 130px;
    width: auto;
    max-width: 100%;
    object-fit: contain;
    box-shadow: 0 3px 10px rgba(0,0,0,0.15);
    border-radius: 3px;
    margin-bottom: 0.4rem;
  }
  .journal-covers img.jc-logo {
    background: #0b2a5b;
    padding: 22px;
    box-sizing: border-box;
  }
  .journal-covers .jc-name {
    font-weight: 600;
    color: var(--global-text-color);
  }
  .journal-covers .jc-count {
    margin-top: 0.2rem;
    font-size: 0.7rem;
    color: var(--global-text-color-light);
  }
  .journal-covers .jc-count strong {
    color: var(--global-theme-color);
    font-weight: 700;
  }
  .pub-section ol.bibliography {
    counter-reset: none !important;
    list-style: none !important;
    padding-left: 0 !important;
  }
  .pub-section ol.bibliography li {
    padding-left: 0 !important;
    list-style: none !important;
    border-bottom: 1px solid var(--global-divider-color);
    padding-bottom: 1rem;
    margin-bottom: 1rem;
  }
  .pub-section ol.bibliography li:last-child {
    border-bottom: none;
  }
  .pub-section ol.bibliography li::before,
  .pub-section ol.bibliography li::marker {
    display: none !important;
    content: none !important;
  }
  .pub-empty {
    color: var(--global-text-color-light);
    font-style: italic;
    font-size: 0.9rem;
  }
---

<!-- _pages/publications.md -->

{% include bib_search.liquid %}

<!--
  Journal paper counts. jekyll-scholar's query DSL does not reliably filter
  on values containing spaces, so these are hardcoded. Update when a new
  paper is added to one of these journals in _bibliography/papers.bib.
-->

{% assign jmd_count = 1 %}
{% assign eaai_count = 2 %}
{% assign advei_count = 2 %}
{% assign aaai_count = 1 %}
{% assign jcde_count = 1 %}

<div class="rank-panels">
  <div class="rank-summaries">
    <div class="jcr-summary">
      <div class="jcr-summary-title"><a href="https://jcr.clarivate.com/" target="_blank" rel="noopener">JCR ranking summary</a></div>
      <div class="jcr-summary-row">
        {% assign total_jcr = 0 %}
        {% for row in site.data.jcr_summary %}{% assign total_jcr = total_jcr | plus: row.count %}{% endfor %}
        {% assign s4 = site.data.jcr_summary[0].count %}
        {% assign s3 = site.data.jcr_summary[1].count %}
        {% assign s2 = site.data.jcr_summary[2].count %}
        {% assign s1 = site.data.jcr_summary[3].count %}
        {% if total_jcr > 0 %}
          {% assign p4 = s4 | times: 100 | divided_by: total_jcr %}
          {% assign p34 = s3 | times: 100 | divided_by: total_jcr | plus: p4 %}
          {% assign p234 = s2 | times: 100 | divided_by: total_jcr | plus: p34 %}
        {% else %}
          {% assign p4 = 0 %}{% assign p34 = 0 %}{% assign p234 = 0 %}
        {% endif %}
        <div class="jcr-donut" style="background: conic-gradient(#e0a100 0% {{ p4 }}%, #f0c040 {{ p4 }}% {{ p34 }}%, #ccc {{ p34 }}% {{ p234 }}%, #999 {{ p234 }}% 100%);">
          <span class="jcr-donut-label">{{ total_jcr }}</span>
        </div>
        <ul>
          {% for row in site.data.jcr_summary %}
            <li>
              <span class="jcr-cell"><span class="jcr-stars">{% for i in (1..row.stars) %}★{% endfor %}</span></span> <span class="jcr-label">{{ row.label }}</span>
              <strong>{{ row.count }}</strong> paper{% if row.count != 1 %}s{% endif %}
            </li>
          {% endfor %}
        </ul>
      </div>
    </div>

    {% if site.data.core_summary.size > 0 %}
      <div class="jcr-summary">
        <div class="jcr-summary-title"><a href="https://portal.core.edu.au/conf-ranks/" target="_blank" rel="noopener">CORE conference ranking</a></div>
        <ul>
          {% for row in site.data.core_summary %}
            <li>
              <span class="jcr-cell"><a class="core-rank" href="https://portal.core.edu.au/conf-ranks/" target="_blank" rel="noopener" title="CORE conference ranking">{{ row.rank }}</a></span>
              <span class="jcr-label">
                {%- for acronym in row.acronyms -%}
                  <a href="https://portal.core.edu.au/conf-ranks/?search={{ acronym }}&by=acronym&source=all" target="_blank" rel="noopener">{{ acronym }}</a>
                  {%- unless forloop.last %}, {% endunless -%}
                {%- endfor -%}
              </span>
              <strong>{{ row.count }}</strong> paper{% if row.count != 1 %}s{% endif %}
            </li>
          {% endfor %}
        </ul>
      </div>
    {% endif %}

  </div>

  <div class="journal-covers" aria-label="Journals and conferences where my papers have appeared">
    <a href="https://aaai.org/conference/aaai/" target="_blank" rel="noopener" title="AAAI Conference on Artificial Intelligence">
      <img class="jc-logo" src="{{ '/assets/img/journal_covers/aaai.webp' | relative_url }}" alt="AAAI Conference on Artificial Intelligence logo">
      <span class="jc-name">AAAI</span>
      <span class="jc-count"><strong>{{ aaai_count }}</strong> paper{% if aaai_count != 1 %}s{% endif %}</span>
    </a>
    <a href="https://asmedigitalcollection.asme.org/mechanicaldesign" target="_blank" rel="noopener" title="Journal of Mechanical Design">
      <img src="{{ '/assets/img/journal_covers/jmd.png' | relative_url }}" alt="Journal of Mechanical Design cover">
      <span class="jc-name">JMD</span>
      <span class="jc-count"><strong>{{ jmd_count }}</strong> paper{% if jmd_count != 1 %}s{% endif %}</span>
    </a>
    <a href="https://www.sciencedirect.com/journal/engineering-applications-of-artificial-intelligence" target="_blank" rel="noopener" title="Engineering Applications of Artificial Intelligence">
      <img src="{{ '/assets/img/journal_covers/eaai.jpg' | relative_url }}" alt="Engineering Applications of Artificial Intelligence cover">
      <span class="jc-name">EAAI</span>
      <span class="jc-count"><strong>{{ eaai_count }}</strong> paper{% if eaai_count != 1 %}s{% endif %}</span>
    </a>
    <a href="https://www.sciencedirect.com/journal/advanced-engineering-informatics" target="_blank" rel="noopener" title="Advanced Engineering Informatics">
      <img src="{{ '/assets/img/journal_covers/advei.jpg' | relative_url }}" alt="Advanced Engineering Informatics cover">
      <span class="jc-name">AdvEI</span>
      <span class="jc-count"><strong>{{ advei_count }}</strong> paper{% if advei_count != 1 %}s{% endif %}</span>
    </a>
    <a href="https://academic.oup.com/jcde" target="_blank" rel="noopener" title="Journal of Computational Design and Engineering">
      <img src="{{ '/assets/img/journal_covers/jcde.jpg' | relative_url }}" alt="Journal of Computational Design and Engineering cover">
      <span class="jc-name">JCDE</span>
      <span class="jc-count"><strong>{{ jcde_count }}</strong> paper{% if jcde_count != 1 %}s{% endif %}</span>
    </a>
  </div>
</div>

<div class="pub-section">
<h2>Under Review</h2>
{% bibliography --group_by none --query @*[pubtype=under_review]* %}
</div>

<div class="pub-section">
<h2><a href="https://portal.core.edu.au/conf-ranks/" target="_blank" rel="noopener" style="color: inherit">Top-tier AI Conference</a></h2>
{% bibliography --query @*[pubtype=toptier_conf]* %}
</div>

<div class="pub-section">
<h2>International Journal</h2>
{% bibliography --query @*[pubtype=intl_journal]* %}
</div>

<div class="pub-section">
<h2>International Conference</h2>
{% bibliography --query @*[pubtype=intl_conf]* %}
</div>

<div class="pub-section">
<h2>Domestic Conference</h2>
{% bibliography --query @*[pubtype=domestic_conf]* %}
</div>
