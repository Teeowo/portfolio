#!/bin/bash
# Local preview at http://localhost:4000 (rebuilds when files change).
# Runs Jekyll straight from the user gem folder, because its optional live-reload
# dependencies need system headers that are not installed on this machine.
GEMS="$HOME/.local/share/gem/ruby/3.3.0/gems"
cd "$(dirname "$0")"
exec ruby -I "$GEMS/jekyll-4.4.1/lib" -I "$GEMS/jekyll-feed-0.18.0/lib" "$GEMS/jekyll-4.4.1/exe/jekyll" serve --port 4000 --destination /tmp/tosinowobo-preview "$@"
