#!/usr/bin/env bash
set -euo pipefail

# The published registry is assembled from the per-package source.
ruby -ryaml -e '
  packages = Dir["pkgs/*/*/registry.yaml"].sort.flat_map { |file| YAML.load_file(file).fetch("packages") }
  abort "empty or inconsistent published registry" unless !packages.empty? && packages == YAML.load_file("registry.yaml").fetch("packages")
'
cat > aqua.yaml <<'YAML'
registries:
  - name: plenoai
    type: local
    path: registry.yaml
packages: []
YAML
aqua -c aqua.yaml list | grep -F plenoai/pleno-dlp
