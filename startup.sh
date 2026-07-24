#!/usr/bin/env bash
set -e

echo 'Running startup...'

cd "/money-saver/backend/target"

exec node daemon.js