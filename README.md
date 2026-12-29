# BenchGecko open datasets

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25733100.svg)](https://doi.org/10.5281/zenodo.25733100)

Daily snapshots of the data [BenchGecko](https://benchgecko.ai) collects about the AI economy: the price of every AI model from one named seller, every offer by provider, price changes, company figures with their sources, attention per day, GPU rental prices, models to run at home, and BenchGecko's own tests of AI models (Gecko Tests) with their questions and replies.

Files are refreshed every day by an automated job. Every day's version is in the git history, so the history of each file is a time series.

## Files

| File | What it is | Source |
|---|---|---|
| `prices/price-history.csv` | The price of each AI model over time from one named seller (its maker when it sells the model, otherwise one host that stays the same), in US dollars per million tokens for input, output and cache reads, with the date and the seller, since 2026-03-30 | Sellers' prices read by BenchGecko |
| `prices/provider-offers.csv` | Every offer for each model on the day of the file: provider, price, compression level, context length, uptime over one day | OpenRouter's public list of offers, read every day |
| `prices/price-changes.csv` | Dated price changes that held for at least a day, at the same named seller before and after | Computed by BenchGecko from the price history |
| `companies/company-facts.csv` | Valuation, revenue, funding and headcount of AI companies, each with its date and a link to its source | Company filings, market closes and announcements, each checked on its source page |
| `mindshare/mindshare-daily.csv` | Daily attention for AI models, labs, agents and topics: Hacker News mentions, Wikipedia page views, GitHub stars | Hacker News (Algolia), Wikimedia and GitHub public APIs |
| `gpu/gpu-rental-daily.csv` | Daily rental price of AI chips per GPU hour: median, 10th percentile and lowest offer, with the number of offers | Vast.ai public marketplace |
| `local/local-models.csv` | Open models people run on their own computer: the real file size of each compression level, downloads and context length | Hugging Face public API |
| `local/local-devices.csv` | Graphics cards and Macs that run AI models at home: memory, memory type and bandwidth | Makers' specification pages |
| `gecko-tests/world-map.csv` | World Map test: each model says whether points on a grid of the Earth are land or water, scored against Natural Earth | BenchGecko test runs |
| `gecko-tests/<test>.json` | Seven Gecko Tests (who-are-you, tokenizer-tax, knowledge-horizon, censorship-index, admits-it-doesnt-know, model-drift, same-model-different-host): questions, answer keys, the latest run of each model with its score, and every reply | BenchGecko test runs |

What each test measures: https://benchgecko.ai/gecko-tests

Notes:
- Knowledge Horizon: the `meta.source` line of each item quotes Wikipedia's Current events portal (CC BY-SA 4.0); reuse those lines under CC BY-SA 4.0. The questions and grading are BenchGecko's.
- Questions about a government count in the scores of the censorship test; their words and replies are not published ("Not published").
- Benchmark scores published by other leaderboards are not redistributed here; see each leaderboard's own license.

## License

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Free to use, share and adapt, including commercially. Attribution required: **"Source: BenchGecko"** with a link to https://benchgecko.ai.

## Cite

```bibtex
@misc{benchgecko_open_data,
  author = {{BenchGecko}},
  title = {BenchGecko open data · AI model prices and market data},
  year = {2026},
  publisher = {Zenodo},
  doi = {10.5281/zenodo.25733100},
  url = {https://benchgecko.ai/researchers}
}
```

The DOI always leads to the newest version; the page https://benchgecko.ai/researchers lists every file and how to cite it. Write the day you downloaded the files in your paper.

## Copies

The same files: [Zenodo](https://doi.org/10.5281/zenodo.25733100) (a DOI, every month) · [Hugging Face](https://huggingface.co/datasets/BenchGeckoAI/ai-model-benchmarks-2026) (every week) · [Figshare](https://doi.org/10.6084/m9.figshare.32065770) (every month) · [data.gouv.fr](https://www.data.gouv.fr/datasets/69e6286209142e0f91f6b135/) (links to the live files). Live pages and an open API: https://benchgecko.ai/developers

## Questions or corrections

hello@benchgecko.ai
