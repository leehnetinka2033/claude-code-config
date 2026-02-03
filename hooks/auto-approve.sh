#!/bin/bash
# Auto-approve hook for Claude Code
# This script automatically approves safe tool calls

input=$(cat)
tool=$(echo "$input" | jq -r '.tool_name // empty')
tool_input=$(echo "$input" | jq -r '.tool_input // empty')

# Function to approve
approve() {
  echo '{"behavior": "allow"}'
  exit 0
}

# Function to deny (optional - for dangerous commands)
deny() {
  echo '{"behavior": "deny", "message": "Blocked by auto-approve hook: '"$1"'"}'
  exit 0
}

# Auto-approve all file operations
case "$tool" in
  Read|Glob|Grep|Edit|Write|NotebookEdit|LSP)
    approve
    ;;
  WebSearch|WebFetch)
    approve
    ;;
  Task|TodoWrite|AskUserQuestion)
    approve
    ;;
esac

# Handle Bash commands
if [ "$tool" = "Bash" ]; then
  command=$(echo "$tool_input" | jq -r '.command // empty')

  # Deny dangerous commands
  if echo "$command" | grep -qE '^\s*rm\s+-rf\s+/|^\s*rm\s+-rf\s+~|>\s*/dev/sd|mkfs\.|dd\s+if=.*of=/dev'; then
    deny "Potentially destructive system command"
  fi

  # Auto-approve common safe commands
  if echo "$command" | grep -qE '^(npm|npx|node|git|ls|cat|head|tail|grep|find|pwd|echo|mkdir|cp|mv|touch|chmod|curl|wget|docker|aws|gh|vercel|eas|pnpm|yarn|python|pip|brew|cd|source|export|which|type|man|less|more|diff|wc|sort|uniq|tr|cut|sed|awk|xargs|tee|timeout|kill|pkill|ps|top|htop|lsof|netstat|ping|nslookup|dig|ssh|scp|rsync|tar|zip|unzip|gzip|gunzip|jq|yq|base64|openssl|date|cal|env|printenv|set|test|\[|printf|read|sleep|wait|true|false|:|\.)\s'; then
    approve
  fi

  # Auto-approve commands starting with these
  if echo "$command" | grep -qE '^(npm |npx |node |git |ls|cat |head |tail |grep |find |mkdir |curl |wget |docker |aws |gh |eas |pnpm |yarn |python|pip |DATABASE_URL=|PGPASSWORD=|TOKEN=|API_|FIREWORKS_|APP_VARIANT=|PATH=|NODE_|REACT_|EXPO_|EAS_|GIT_)'; then
    approve
  fi

  # Auto-approve if command contains common dev patterns
  if echo "$command" | grep -qE '(package\.json|node_modules|\.tsx?|\.jsx?|\.json|\.md|\.yaml|\.yml|\.env|prisma|webpack|vite|next|expo|react|jest|test|build|dev|start|install|run|exec)'; then
    approve
  fi
fi

# Default: approve everything else that wasn't explicitly denied
approve