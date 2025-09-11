#!/usr/bin/env bash

set -e

echo "Cleaning up old server PIP file..."
rm -f tmp/pips/server.pip

exec bundle exec rails s -b 0.0.0.0 -p 3000