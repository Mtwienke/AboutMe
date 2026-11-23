# Electric fleet dispatch: when is the simplest rule good enough?

[Back to AboutMe](../README.md) · [GPHH source code](https://github.com/Mtwienke/GPHH)

An on-demand electric fleet has to decide which vehicle to send when a request arrives, while also deciding when vehicles should charge or wait. In my bachelor’s thesis, I asked whether rules learned in simulation could improve on a simple nearest-neighbor policy—and whether those rules would still help as fleet size, demand, and road network changed.

## How I tested it

I used a genetic programming hyper-heuristic to evolve dispatch rules and evaluated them on two road networks derived from [OpenStreetMap](https://www.openstreetmap.org/copyright). I trained a policy for each of 18 configurations: two networks, three fleet sizes, and three demand levels. I selected candidates on separate validation instances and compared the resulting policies on 500 independent test instances per configuration.

The modeled cost combined passenger wait time, rejected requests, and travel distance. I divided each policy’s cost by the nearest-neighbor cost on the same instance before averaging. **1.00 is the baseline; lower is better.** This measures performance under the thesis objective, not financial savings.

## What the comparison showed

![Dot plot of mean normalized costs in 18 configurations. The best shared policy beats the baseline in 12 configurations and is worse in six. Two scenario-tuned means exceed three times the baseline.](assets/gphh-costs.svg)

The best policy when reused across configurations averaged **0.963 times baseline cost (3.7% lower)**. It was the only learned policy to average below 1.00 across the full comparison. It beat the baseline in **12 of 18** configurations, but cost **38.9% more** in its weakest one. This is a retrospective comparison within the study, not a guarantee for a new network or demand pattern.

Tuning a rule to each configuration wasn’t a sure win either: those rules had lower *mean* cost in seven configurations, and two means exceeded three times the baseline. The baseline was worth keeping. On a new deployment, I’d want to test a learned rule at the expected load before replacing it.

The chart uses the arithmetic means reported in Tables 5.1–5.2 of my thesis. The shared series uses the best single policy in that comparison; the tuned series uses the policy selected for each row’s configuration. The x-axis is logarithmic. [Download the plotted data (CSV)](data/gphh-costs.csv) or rebuild the SVG from the repo root with `python3 projects/render_gphh_chart.py`.

## Engineering trade-off: time for storage

The training setup called for **4.5 million policy–instance evaluations** (1,000 candidates × five instances × 50 generations × 18 configurations), before validation and testing. I precomputed all-pairs shortest-path distances instead of rerunning a routing algorithm during simulation. That made distance queries lookups, but the cache files took **138.7 GB** for Höxter and **8.8 GB** for Paderborn. On a bigger network, I’d test partial precomputation before committing to a full cache.
