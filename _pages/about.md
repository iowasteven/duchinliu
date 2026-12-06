---
permalink: /
title: "About me"
author_profile: true
redirect_from:
  - /about/
  - /about.html
  - /cv/
  - /resume/
---

{% assign cv_pdf = site.static_files | where: "path", "/files/CV.pdf" | first %}
{% if cv_pdf %}
<p><a class="btn btn--primary" href="{{ cv_pdf.path | relative_url }}"><i class="fas fa-file-pdf" aria-hidden="true"></i> Download full CV (PDF)</a></p>
{% endif %}

Hi, I'm **Du-Chin (Steven) Liu**, a mechanical engineer working at the intersection of physics, computation, and innovation. [Write 2-3 sentences: your research background, the skills you bring, and the kind of role you are looking for.]

Experience
======
* **[Job title]**, [Organization], [Start] to [End]
  * [What you did, with numbers where possible. Link the matching project, e.g. [Example project](/projects/01-example-project/).]

Education
======
* Ph.D. in [Field], University of Iowa, [Year]
* [Previous degree], [University], [Year]

Skills
======
* **[Category]** - [skills, comma-separated]

Selected projects
======
<ul>{% for project in site.projects %}
  <li><a href="{{ project.url | relative_url }}">{{ project.title }}</a></li>
{% endfor %}</ul>

Publications
======
See the [Publications](/publications/) page or my [Google Scholar profile]({{ site.author.googlescholar }}){:target="_blank" rel="noopener noreferrer"}.
