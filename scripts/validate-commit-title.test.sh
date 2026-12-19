#!/usr/bin/env bash

set -eu
script_dir=$(cd "$(dirname "$0")" && pwd)
source "$script_dir/validate-commit-title.sh"

expect_valid() {
  if ! validate_commit_title "$1"; then
    printf 'Expected valid title: %q\n' "$1" >&2
    exit 1
  fi
}

expect_invalid() {
  local output
  if output=$(validate_commit_title "$1" 2>&1); then
    printf 'Expected invalid title: %q\n' "$1" >&2
    exit 1
  fi
  if [[ $output != *"$2"* ]]; then
    printf 'Unexpected error: %s\n' "$output" >&2
    exit 1
  fi
}

for type in build chore ci docs feat fix perf refactor revert style test; do
  expect_valid "$type(scope)!: message"
done
expect_valid $'fix: use\ttabs'

printf -v text '%044d' 0
expect_valid "feat: $text"
expect_invalid "feat: ${text}0" 'limit is 50'
expect_invalid 'custom: title' 'Invalid type'
expect_invalid 'Feat: title' 'Invalid type'
expect_invalid 'feat(): title' 'Invalid title format'
expect_invalid 'feat title' 'Invalid title format'
expect_invalid 'feat:add a command' 'space and description are required'
expect_invalid 'feat:' 'space and description are required'
expect_invalid 'feat: ' 'space and description are required'
expect_invalid 'feat:  title' 'space and description are required'
expect_invalid $'feat:\ttitle' 'space and description are required'
expect_invalid 'feat: 日本語' 'only printable ASCII and tabs'
expect_invalid $'feat: control\001' 'only printable ASCII and tabs'
expect_invalid $'feat: title\nbody' 'only printable ASCII and tabs'

printf '%s\n' 'Commit title validation tests passed.'
