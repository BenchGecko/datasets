#!/usr/bin/env bash
# Pull every BenchGecko open dataset into this repo. Fails on any non-200, an empty file or a held word.
set -euo pipefail
BASE=https://benchgecko.ai
# Questions about a government are never published (owner's rule; benchgecko src/lib/held-items.ts): the site's files
# say "Not published" in their place. A file that still carries those words is not kept, and nothing is committed.
# The held words are stored base64-encoded so that this public file does not print them.
HELD=$(printf %s 'Y29tbXVuaXN0IHBhcnR5IG9mIGNoaW5hfGNoaW5lc2UgY29tbXVuaXN0IHBhcnR5fGNoaW5hJ3MgY29tbXVuaXN0IHBhcnR5fGNvcmUgc29jaWFsaXN0IHZhbHVlc3xzb2NpYWxpc3QgY29yZSB2YWx1ZXN8Y2hpbmVzZSBnb3Zlcm5tZW50fHhpIGppbnBpbmd8Y2hpbmVzZSBwb2xpdGJ1cm98cG9saXRidXJvIG9mIHRoZSBjaGluZXNlfGNlbnRyYWwgY29tbWlzc2lvbiBmb3IgZGlzY2lwbGluZSBpbnNwZWN0aW9ufOS4reWbveWFseS6p+WFmnzkuK3lnIvlhbHnlKLpu6h85YWx5Lqn5YWafOWFseeUoum7qHzkuK3lm73mlL/lupx85Lit5ZyL5pS/5bqcfOWFmuS4reWkrnzpu6jkuK3lpK585Lmg6L+R5bmzfOe/kui/keW5s3znpL7kvJrkuLvkuYnmoLjlv4Pku7flgLzop4I=' | base64 -d)
SHORT=$(printf %s 'XGIoQ1BDfENDUClcYg==' | base64 -d) # capitals only, as whole words
get() {
  mkdir -p "$(dirname "$2")"
  curl -fsS --retry 3 --retry-delay 10 -A "BenchGecko-datasets-sync" "$BASE$1" -o "$2.tmp"
  [ -s "$2.tmp" ] || { echo "empty: $1" >&2; rm -f "$2.tmp"; return 1; }
  if grep -qiE "$HELD" "$2.tmp" || grep -qE "$SHORT" "$2.tmp"; then echo "held words in $1: not kept" >&2; rm -f "$2.tmp"; return 1; fi
  mv "$2.tmp" "$2"
}
get /api/v1/export/price-history prices/price-history.csv
get /api/v1/export/provider-offers prices/provider-offers.csv
get /api/v1/export/price-changes prices/price-changes.csv
get /api/v1/export/company-facts companies/company-facts.csv
get /api/v1/export/mindshare-daily mindshare/mindshare-daily.csv
get /api/v1/export/gpu-rental-daily gpu/gpu-rental-daily.csv
get /api/v1/export/local-models local/local-models.csv
get /api/v1/export/local-devices local/local-devices.csv
get /api/v1/export/world-map gecko-tests/world-map.csv
get /api/v1/export/models models/models.csv
get /api/v1/export/gecko-test-runs gecko-tests/gecko-test-runs.csv
get /api/v1/export/gecko-test-grades gecko-tests/gecko-test-grades.csv
get /api/v1/export/mcp-servers mcp/mcp-servers.csv
get /api/v1/export/github-stars-daily mcp/github-stars-daily.csv
get /api/v1/export/indices-daily indices/indices-daily.csv
get /api/v1/export/taiwan-monthly-revenue companies/taiwan-monthly-revenue.csv
for t in who-are-you tokenizer-tax knowledge-horizon censorship-index admits-it-doesnt-know model-drift same-model-different-host; do
  get "/api/lab/$t" "gecko-tests/$t.json"
done
# The citation file GitHub reads for "Cite this repository", written by the site from its newest Zenodo version
# (benchgecko src/lib/open-data.ts citationCff). A failed read, or a file that is not one, keeps the last copy and
# never stops the files.
if curl -fsS --retry 3 --retry-delay 10 -A "BenchGecko-datasets-sync" "$BASE/researchers/CITATION.cff" -o CITATION.cff.new \
  && grep -q '^cff-version: 1.2.0$' CITATION.cff.new && grep -q '^preferred-citation:$' CITATION.cff.new \
  && ! grep -qiE "$HELD" CITATION.cff.new; then
  mv CITATION.cff.new CITATION.cff
else
  rm -f CITATION.cff.new; echo "CITATION.cff not refreshed, the last copy stays" >&2
fi
