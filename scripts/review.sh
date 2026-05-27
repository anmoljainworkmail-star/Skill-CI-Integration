#!/usr/bin/env bash
set -euo pipefail

BASE="${GITHUB_BASE_SHA:-HEAD~1}"
HEAD_SHA="${GITHUB_HEAD_SHA:-HEAD}"
MAX_CHARS=30000

DIFF=$(git diff "$BASE" "$HEAD_SHA" -- . ':(exclude)package-lock.json' 2>/dev/null || true)

if [ -z "${DIFF}" ]; then
  echo "No diff found — skipping review"
  exit 0
fi

if [ "${#DIFF}" -gt "$MAX_CHARS" ]; then
  DIFF="${DIFF:0:$MAX_CHARS}"$'\n\n[DIFF TRUNCATED — showing first 30,000 chars]'
fi

REVIEW=$(claude --print "Use the code-reviewer agent to review the following git diff and return its complete output:

\`\`\`diff
${DIFF}
\`\`\`")

{
  echo "## AI Code Review"
  echo ""
  echo "> Agent: \`code-reviewer\` | Model: \`claude-sonnet-4-6\`"
  echo ""
  echo "${REVIEW}"
} >> "${GITHUB_STEP_SUMMARY:-/dev/stdout}"
