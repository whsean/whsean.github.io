---
layout: page
permalink: /research/
nav: true
nav_order: 2
title: Research
description: My doctoral work focuses on ordinal regression and risk stratification.
---
{% assign doctoral_projects = site.projects | where: 'category', 'doctoral' %}
<div class="projects">
  {% for project in doctoral_projects %}
    <section id="{{ project.slug }}" class="project">
      {% include plot.liquid type=project.plot %}
      <div>
        <h2>{{ project.title }}</h2>
        {{ project.content | markdownify }}
      </div>
    </section>
  {% endfor %}
</div>
{% assign collaborations = site.projects | where: 'category', 'collaboration' %}
{% for project in collaborations %}
  <section id="{{ project.slug }}" class="collaboration">
    <h2>{{ project.title }}</h2>
    {{ project.content | markdownify }}
  </section>
{% endfor %}
<div>
  <a class="more-link" href="{{ '/publications/' | relative_url }}">Publications and presentations {% include icon.liquid name="arrow" %}</a>
</div>
