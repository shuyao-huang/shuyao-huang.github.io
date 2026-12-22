#!/bin/sh
export LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8
set -eu
cd "$(dirname "$0")"
export GEM_HOME="$PWD/.gems"
export PATH="$GEM_HOME/bin:$PATH" BUNDLE_USER_HOME="$PWD/.bundle"
bundle check || bundle install
exec bundle exec ruby -W0 -S jekyll serve --host 127.0.0.1 --port 4000
