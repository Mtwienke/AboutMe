# Markus Wienkemeier

I’m a Business Informatics master’s student at Paderborn University, focused on operations research. I like turning messy operational questions into models that make the trade-offs visible. I use optimization, simulation, and software to test what works and where it stops working.

[Download my CV (PDF)](cv/cv.pdf) · [Project index](PROJECTS.md) · [Contact me on LinkedIn](https://www.linkedin.com/in/markus-wienkemeier-872553290/)

## Selected work

### Electric fleet dispatch · bachelor’s thesis

I trained dispatch and charging rules for an on-demand electric fleet and tested them on two real road networks. The best policy reused across configurations averaged **3.7% lower modeled cost** than a nearest-neighbor baseline, but it performed worse in six of the 18 configurations. That gap between the average and individual scenarios is what made the result interesting.

[Read the case study](projects/electric-fleet-dispatch.md) · [GPHH source code](https://github.com/Mtwienke/GPHH)

### PowerSim · optimal power flow

I built a research environment to compare learned and numerical approaches to optimal power flow. The dashboard visualizes solutions on benchmarks such as IEEE 30-bus, and the evaluations distinguish raw model predictions from numerical fallback. The [evaluation write-up](https://github.com/Mtwienke/PowerSim/blob/master/docs/gao-reconstruction-results.md) explains where my results diverged from the published findings.

[View PowerSim](https://github.com/Mtwienke/PowerSim)

### FlyAway · automated fare alerts with n8n

For my flight home from China to Germany, I had a €350 budget and 252 combinations of airports and dates to check. I built **three linked n8n workflows** around a Python API. Each morning, n8n starts the searches, waits for results, and sends a fare alert, a daily summary, or a warning if the search was incomplete.

[Explore the n8n workflows](https://github.com/Mtwienke/FlyAway/blob/main/docs/workflows.md) · [Try the demo](https://github.com/Mtwienke/FlyAway/blob/main/docs/demo.md) · [View FlyAway](https://github.com/Mtwienke/FlyAway)

### Mynd · research notes in Markdown

I built a local-first Python tool that turns research PDFs into Obsidian-ready Markdown notes. It looks up paper metadata by DOI, links citations where possible, and can summarize papers with a local model. The resulting notes are ordinary Markdown files.

[View Mynd](https://github.com/Mtwienke/Mynd)
