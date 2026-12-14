#set document(
  title: "Markus Wienkemeier — CV",
  author: "Markus Wienkemeier",
)
#set page(paper: "a4", margin: (x: 17mm, y: 13mm))
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en", fill: rgb("#1b2635"))
#set par(leading: 0.42em, spacing: 0.42em)
#set list(indent: 0pt, body-indent: 0.55em, spacing: 0.25em)

#let accent = rgb("#174a66")
#show link: set text(fill: accent)
#show link: underline
#show heading.where(level: 1): set text(size: 12.5pt, weight: "bold", fill: accent)
#show heading.where(level: 1): set block(above: 0.65em, below: 0.25em)

#title[Markus Wienkemeier]

#text(size: 13pt)[Business Informatics · Operations Research & Automation] \
#link("https://www.linkedin.com/in/mtwienke/")[LinkedIn] · #link("https://github.com/Mtwienke")[github.com/Mtwienke]

#v(0.2em)
I use optimization, simulation, and software to improve decisions and automate work, with an emphasis on measurable results and reliability.

= Education

*Paderborn University* \
Master’s studies in Business Informatics (focus on operations research) · 2026–present \
Bachelor’s degree in Business Informatics · 2016–2026

#v(0.2em)
*Bachelor’s thesis: Dispatch policies for an on-demand electric fleet* · #link("https://github.com/Mtwienke/GPHH")[Code]
- Benchmarked genetic programming policies across 18 scenarios: the best shared policy reduced modeled cost by 3.7% on average versus nearest-neighbor dispatch, but performed worse in six scenarios.
- Precomputed shortest paths for a training workflow with 4.5 million policy–instance evaluations.

#v(0.2em)
*Exchange semesters* \
Xidian University, Xi’an, China · Sep 2026–Jan 2027 (expected) \
University of Eastern Finland, Kuopio, Finland · Sep–Dec 2018

= Experience

*Student Assistant · COLOURS European University Alliance* | Mar 2024–Aug 2026 \
Maintained reporting data, documented meetings, co-developed the Student Charter and represented students internationally as Student Chief Ambassador. Moved from the Coordination and Support Office to the Implementation Office in Mar 2025; hours increased from 9 to 19 per week for strong performance.

#v(0.2em)
*Working Student · dSPACE* | Feb 2022–Jan 2025 \
Developed and tested C\# and PowerShell build tools, debugged issues and created Azure DevOps CI pipelines.

#v(0.2em)
*Student Assistant in Operations Research · Paderborn University* | 2017–2018, 2019–2021 \
Led OR tutorials, designed practice exercises, and reviewed assignments.

= Selected projects

- #link("https://github.com/Mtwienke/PowerSim")[*PowerSim*] — Built a research environment for optimal power flow with numerical benchmarks, learned predictions, and physical feasibility checks.
- #link("https://github.com/Mtwienke/FlyAway")[*FlyAway*] — Automated monitoring of 252 airport/date combinations with three n8n workflows, FastAPI, SQLite and Streamlit; distinguished live results, cached indications and failures. Reproducible Docker demo.
- #link("https://github.com/Mtwienke/Mynd")[*Mynd*] — Local-first Python tool converting research PDFs into Obsidian-ready notes with citation links and optional local summaries.

= Leadership

*Managing Director · LOOK IN GbR* | 2021–2023 \
Led a student team organizing a career fair with around 60 companies.

#v(0.2em)
*Eurobiz e.V. · Chair (2021–2022), Member (2019–2026)* \
Built an AIMMS model assigning about 40 volunteers to 40 events based on preferences, experience and staffing limits; used internally about ten times.

#v(0.2em)
*Student Parliament · Paderborn University* | Oct 2025–Sep 2026 \
Deputy Chair of the presidium.

= Technical skills

*Programming:* Python, C\#, PowerShell, Java \
*Automation and APIs:* n8n, FastAPI, Azure DevOps CI, Docker Compose \
*Development and data:* Git, testing, debugging, SQLite, Streamlit, SQL fundamentals \
*Methods:* Optimization, simulation, genetic programming, experimental evaluation \
*Languages:* German (native), English (C1, TOEFL iBT 5.5/6)
