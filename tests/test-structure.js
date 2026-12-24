const fs = require('fs');
const path = require('path');

// Resolve repo root relative to this file (portable: works locally and in CI)
const base = path.resolve(__dirname, '..');
const checks = [
  'README.md',
  'CONTRIBUTING.md',
  'SECURITY.md',
  'LICENSE',
  'manifest/manifest.json',
  'IMPLEMENTATION-STATUS.md',
  'instructions/project-architecture.md',
  'instructions/business-rules.md',
  'skills/project-architecture/SKILL.md',
  'skills/business-rules/SKILL.md',
  'agents/software-architect/AGENT.md',
  'agents/senior-developer/AGENT.md',
  'agents/code-reviewer/AGENT.md',
  'agents/test-engineer/AGENT.md',
  'workflows/feature-development/WORKFLOW.md',
  'workflows/bug-fixing/WORKFLOW.md',
  'workflows/code-review/WORKFLOW.md',
  'workflows/refactoring/WORKFLOW.md',
  'hooks/common/README.md',
  'hooks/adapters/README.md',
  'mcp/README.md'
];

let ok = true;
checks.forEach(c => {
  const p = path.join(base, c);
  if (fs.existsSync(p)) console.log('✓', c); else { console.log('✗ MISSING', c); ok = false; }
});
process.exit(ok ? 0 : 1);
