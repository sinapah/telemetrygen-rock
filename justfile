set allow-duplicate-recipes
set allow-duplicate-variables
import? 'rocks.just'

source_repo := 'open-telemetry/opentelemetry-collector-contrib'

# Local override: no tests yet, so this skips instead of running `rockcraft test`
test version=latest_version:
  @echo "→ no tests defined for {{rock_name}} {{version}}, skipping"
