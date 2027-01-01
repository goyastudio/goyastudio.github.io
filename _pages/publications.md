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
  .rank-bars {
    width: 100%;
  }
  .rank-bars .rank-bar-section {
    margin-bottom: 0.6rem;
  }
  .rank-bars .rank-bar-section:last-child {
    margin-bottom: 0;
  }
  .rank-bar-title {
    font-weight: 700;
    font-size: 0.85rem;
    margin-bottom: 0.4rem;
  }
  .rank-bar-title a {
    color: var(--global-text-color) !important;
    text-decoration: none !important;
  }
  .rank-bar-row {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    margin: 0.25rem 0;
    cursor: default;
  }
  .rank-bar-row:hover .rank-bar-fill {
    filter: brightness(1.15);
  }
  .rank-bar-row:hover .rank-bar-count {
    transform: scale(1.15);
  }
  .rank-bar-label {
    flex: 0 0 125px;
    font-size: 0.9rem;
    text-align: right;
    white-space: nowrap;
  }
  .rank-bar-label .jcr-stars {
    margin-right: 0.3rem;
  }
  .rank-bar-track {
    flex: 1;
    height: 20px;
    background: var(--global-divider-color);
    border-radius: 4px;
    overflow: hidden;
    min-width: 40px;
  }
  .rank-bar-fill {
    height: 100%;
    border-radius: 4px;
    transition: width 0.6s ease, filter 0.15s ease;
  }
  .rank-bar-count {
    flex: 0 0 20px;
    font-weight: 700;
    font-size: 0.95rem;
    color: var(--global-theme-color);
    transition: transform 0.15s ease;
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
    {% assign max_count = 0 %}
    {% for row in site.data.jcr_summary %}{% if row.count > max_count %}{% assign max_count = row.count %}{% endif %}{% endfor %}
    {% for row in site.data.core_summary %}{% if row.count > max_count %}{% assign max_count = row.count %}{% endif %}{% endfor %}
    {% if max_count == 0 %}{% assign max_count = 1 %}{% endif %}
    <div class="rank-bars">
      <div class="rank-bar-section">
        <div class="rank-bar-title"><a href="https://jcr.clarivate.com/" target="_blank" rel="noopener">JCR Ranking</a></div>
        {% assign bar_colors = "#b8860b,#daa520,#a0a0a0,#787878" | split: "," %}
        {% for row in site.data.jcr_summary %}
          {% assign pct = row.count | times: 100 | divided_by: max_count %}
          {% if pct == 0 and row.count > 0 %}{% assign pct = 8 %}{% endif %}
          <div class="rank-bar-row" title="{{ row.label }}: {{ row.count }} paper{% if row.count != 1 %}s{% endif %}">
            <span class="rank-bar-label"><span class="jcr-stars">{% for i in (1..row.stars) %}★{% endfor %}</span>{{ row.label }}</span>
            <div class="rank-bar-track">
              <div class="rank-bar-fill" style="width: {{ pct }}%; background: {{ bar_colors[forloop.index0] }};"></div>
            </div>
            <span class="rank-bar-count">{{ row.count }}</span>
          </div>
        {% endfor %}
      </div>
      {% if site.data.core_summary.size > 0 %}
        <div class="rank-bar-section">
          <div class="rank-bar-title"><a href="https://portal.core.edu.au/conf-ranks/" target="_blank" rel="noopener">CORE Ranking</a></div>
          {% for row in site.data.core_summary %}
            {% assign pct = row.count | times: 100 | divided_by: max_count %}
            {% if pct == 0 and row.count > 0 %}{% assign pct = 8 %}{% endif %}
            <div class="rank-bar-row" title="CORE {{ row.rank }}: {{ row.count }} paper{% if row.count != 1 %}s{% endif %}">
              <span class="rank-bar-label"><a class="core-rank" href="https://portal.core.edu.au/conf-ranks/" target="_blank" rel="noopener">{{ row.rank }}</a> {%- for acronym in row.acronyms -%}{{ acronym }}{%- unless forloop.last %}, {% endunless -%}{%- endfor -%}</span>
              <div class="rank-bar-track">
                <div class="rank-bar-fill" style="width: {{ pct }}%; background: #c62828;"></div>
              </div>
              <span class="rank-bar-count">{{ row.count }}</span>
            </div>
          {% endfor %}
        </div>
      {% endif %}
    </div>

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
