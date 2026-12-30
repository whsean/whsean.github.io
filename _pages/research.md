---
layout: page
permalink: /research/
nav: true
nav_order: 2
title: Research
description: I study how statistical assumptions shape the conclusions we draw from clinical data.
---
<div class="projects">
  {% for project in site.projects %}
    <section id="{{ project.slug }}" class="project">
      {% include plot.liquid type=project.plot %}
      <div>
        <h2>{{ project.title }}</h2>
        {{ project.content | markdownify }}
      </div>
    </section>
  {% endfor %}
</div>
<div>
  <a class="more-link" href="{{ '/publications/' | relative_url }}">Publications and presentations {% include icon.liquid name="arrow" %}</a>
</div>
