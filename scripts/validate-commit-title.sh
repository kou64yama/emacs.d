#!/usr/bin/env bash

validate_commit_title() {
  local LC_ALL=C
  local title=${1-} type
  local types='build|chore|ci|docs|feat|fix|perf|refactor|revert|style|test'
  local pattern="^($types)"'(\([^()]+\))?!?: [[:graph:]][[:print:][:blank:]]*$'

  if [[ $title == *[![:print:][:blank:]]* ]]; then
    printf '%s\n' 'Title must contain only printable ASCII and tabs.' >&2
    return 1
  fi

  if (( ${#title} > 50 )); then
    printf 'Title is %s characters; the limit is 50.\n' "${#title}" >&2
    return 1
  fi

  if [[ $title =~ ^([[:alpha:]]+) ]]; then
    type=${BASH_REMATCH[1]}
  else
    type=
  fi
  if [[ ! $type =~ ^($types)$ ]]; then
    printf '%s\n' \
      'Invalid type. Use build, chore, ci, docs, feat, fix, perf,' \
      'refactor, revert, style, or test.' >&2
    return 1
  fi

  if [[ ! $title =~ $pattern ]]; then
    printf '%s\n' \
      'Invalid title format. Use type(scope)!: description;' \
      'scope and ! are optional, but the space and description are required.' >&2
    return 1
  fi
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  if [[ ! -r ${1:-} ]]; then
    printf '%s\n' 'Cannot read the commit message file.' >&2
    exit 1
  fi
  title=
  if IFS= read -r title < "$1"; then
    title=${title%$'\r'}
  fi
  validate_commit_title "$title"
fi
