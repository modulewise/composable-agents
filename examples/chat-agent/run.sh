#!/bin/sh

# Lists the agent in the given model's config (gemma via ollama by default),
# then asks it the given question (or default), streaming its answer to stdout
# and its status and usage to stderr. Each model's config is in <model>.toml.

set -e

cd "$(dirname "$0")"

MODEL="${1:-gemma}"
QUESTION="${2:-Why is the sky blue?}"

if [ ! -f "$MODEL.toml" ]; then
  echo "Usage: $0 [claude|gemma|gpt] [question]" >&2
  exit 1
fi

agents list "$MODEL.toml"
agents invoke "$MODEL.toml" -- assistant "$QUESTION"
