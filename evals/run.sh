#!/bin/bash
# Usage: evals/run.sh base|skill PROMPT REP [MODEL]
# Runs one test prompt in an empty folder, without the user's own settings, skills, memory or MCP servers.
set -u
root=$(cd "$(dirname "$0")/.." && pwd); arm=$1; p=$2; rep=$3; model=${4:-claude-sonnet-5-6}
out="$root/evals/out/$arm"; mkdir -p "$out"; work=$(mktemp -d); cd "$work" || exit 1
case $p in R*) tools="Skill,Read,WebSearch,WebFetch";; *) tools="Skill,Read,Bash";; esac
extra=(); [ "$arm" = skill ] && extra=(--plugin-dir "$root/plugin")
CLAUDE_CODE_DISABLE_AUTO_MEMORY=1 claude -p "$(cat "$root/evals/prompts/$p.txt")" --model "$model" \
  --setting-sources project --strict-mcp-config --no-session-persistence --tools "$tools" \
  --allowedTools "Skill,Read,WebSearch,WebFetch,Bash(python3:*)" --output-format stream-json --verbose \
  ${extra[@]+"${extra[@]}"} < /dev/null > "$out/$p-$rep.jsonl" 2> "$out/$p-$rep.err"
python3 - "$out/$p-$rep" <<'P'
import json,sys
b=sys.argv[1];tools=[];res={}
for l in open(b+'.jsonl'):
    try:d=json.loads(l)
    except ValueError:continue
    if d.get('type')=='assistant':
        tools+=[c['name']+(':'+str(c['input'].get('skill')) if c['name']=='Skill' else '') for c in d['message']['content'] if c['type']=='tool_use']
    if d.get('type')=='result':res=d
open(b+'.md','w').write(res.get('result') or 'NO RESULT')
print(b.split('/')[-1],'words',len((res.get('result') or '').split()),'sec',round(res.get('duration_ms',0)/1000),'tools',{t:tools.count(t) for t in set(tools)},'error' if res.get('is_error',True) else 'ok')
P
