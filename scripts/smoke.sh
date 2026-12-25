#!/usr/bin/env bash
set -euo pipefail
port=${1:?port}
name=${2:?service}
[[ "$port" =~ ^[0-9]+$ && "$name" =~ ^[a-z-]+$ ]]
mkdir -p checks
base="http://127.0.0.1:$port/api"
curl -fsS --max-time 8 --retry 40 --retry-all-errors --retry-delay 2 "$base/health" -o "checks/$name-health.json"
curl -fsS --max-time 8 "$base/products" -o "checks/$name-products.json"
jq -e '.status=="ok" and .products==3' "checks/$name-health.json" >/dev/null
jq -e 'sort_by(.id) | map([.id,.name,.price]) == [[1,"Produit A",10.99],[2,"Produit B",15.49],[3,"Produit C",7.25]]' "checks/$name-products.json" >/dev/null
echo "$name · GET /api/health et /api/products · 3 produits contrôlés"
