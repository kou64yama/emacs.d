#!/usr/bin/env bash

if [[ ! -r ${1:-} ]]; then
  printf '%s\n' 'Cannot read the commit message file.' >&2
  exit 1
fi

title=
IFS= read -r title < "$1" || :
title=${title%$'\r'}
types='build|chore|ci|docs|feat|fix|perf|refactor|revert|style|test'
pattern="^($types)"'(\([^()]*[^[:space:]()][^()]*\))?!?: [^[:space:]].*$'

if [[ ! $title =~ $pattern ]]; then
  printf '%s\n' \
    'Commit title must follow: type(scope)!: description' \
    'The scope and ! are optional; the description is required.' \
    'Allowed types: build, chore, ci, docs, feat, fix, perf, refactor,' \
    'revert, style, test.' >&2
  exit 1
fi
