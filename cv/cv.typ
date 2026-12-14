#set document(
  title: "Markus Wienkemeier — CV",
  author: "Markus Wienkemeier",
)
#set page(paper: "a4", margin: (x: 18mm, y: 16mm))
#set text(font: "Libertinus Serif", size: 11.5pt, lang: "en", fill: rgb("#1b2635"))
#set par(leading: 0.58em, spacing: 0.75em)
#set list(indent: 0pt, body-indent: 0.55em, spacing: 0.5em)

#let accent = rgb("#174a66")
#show link: set text(fill: accent)
#show link: underline
#show heading.where(level: 1): set text(size: 14pt, weight: "bold", fill: accent)
#show heading.where(level: 1): set block(above: 1.1em, below: 0.5em)

#title[Markus Wienkemeier]

#text(size: 13pt)[Business Informatics · Operations Research] \
#link("https://www.linkedin.com/in/markus-wienkemeier-872553290/")[LinkedIn] · #link("https://github.com/Mtwienke")[github.com/Mtwienke]

#v(0.45em)
I use optimization, simulation, and software to make operational trade-offs visible and test decision rules against simple baselines.

= Education

*Paderborn University* \
Master’s studies in Business Informatics (focus on operations research) · 2026–present \
Bachelor’s degree in Business Informatics · 2016–2026

#v(0.45em)
*Bachelor’s thesis: Dispatch policies for an on-demand electric fleet* · #link("https://github.com/Mtwienke/GPHH")[Code]
- Developed genetic programming policies and benchmarked them across 18 fleet, demand, and road-network configurations. The best shared policy averaged 3.7% lower modeled cost than nearest-neighbor dispatch.
- Replaced repeated shortest-path computations with precomputed lookups in a training workflow with 4.5 million policy–instance evaluations.

#v(0.45em)
*Exchange semesters* \
Xidian University, Xi’an, China · Sep 2026–Jan 2027 (expected) \
University of Eastern Finland, Kuopio, Finland · Sep–Dec 2018

= Experience

*Student Assistant · COLOURS Implementation Office* | 2023–present \
Co-developed the alliance’s Student Charter and represented Paderborn University students at the 2025 Annual Conference in Kristianstad, Sweden.

#v(0.45em)
*Working Student · dSPACE* | 2022–2025 \
Refactored and tested internal C\# and PowerShell tooling and implemented new features for the development team.

#v(0.45em)
*Student Assistant in Operations Research · Paderborn University* | 2017–2018, 2019–2021 \
Led OR tutorials, designed practice exercises, and reviewed assignments.

= Selected projects

- #link("https://github.com/Mtwienke/PowerSim")[*PowerSim*] — Built a research environment for optimal power flow with numerical benchmarks, learned predictions, and physical feasibility checks.
- #link("https://github.com/Mtwienke/FlyAway")[*FlyAway*] — Automated daily flight searches across 252 combinations of routes and dates. Linked three n8n workflows to schedule searches, send fare alerts, and handle failures.
- #link("https://github.com/Mtwienke/Mynd")[*Mynd*] — Built a local-first Python tool that turns research PDFs into Obsidian-ready notes with citation links and optional local summaries.

= Leadership

*Managing Director · LOOK IN GbR* | 2021–2023 \
Coordinated a student team and ran a university career fair with around 60 participating companies.

#v(0.45em)
*Eurobiz e.V. · Volunteer staffing optimizer* \
Built an AIMMS model to assign roughly 40 volunteers to 40 events based on preferences, organizer experience, and staffing limits. Eurobiz used it for about five years.

= Technical skills

*Programming:* Python, C\#, PowerShell, Java \
*Automation and APIs:* n8n, FastAPI \
*Methods:* Optimization, simulation, genetic programming, experimental evaluation
