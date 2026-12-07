export const meta = {
  name: 'wide-build',
  description: 'Build a wide ticket: one builder per slice in its worktree, a review and fix round per slice, then the verifier over every criterion. Nothing is committed.',
  whenToUse: 'The build stage of a ticket whose approved plan spans several repos or many criteria, when the user starts it (G55). Ordinary builds use subagents.',
  phases: [
    { title: 'Build', detail: 'one builder per slice, in its own worktree' },
    { title: 'Review', detail: 'each slice diff against its criteria and the repo rules, fixed once' },
    { title: 'Verify', detail: 'every criterion proved with a check that could fail' },
  ],
}

// args: { ticket, criteria: [{ id, text, proof }], slices: [{ repo, worktree, change, criteria: [ids] }] }
// The build skill creates the worktrees (absolute paths) and fills args from the approved plan.
if (!args || !Array.isArray(args.slices) || !args.slices.length || !Array.isArray(args.criteria)) {
  throw new Error('wide-build needs args { ticket, criteria: [{id, text, proof}], slices: [{repo, worktree, change, criteria}] }')
}
const bad = args.slices.filter(s => !s.worktree || !s.worktree.startsWith('/'))
if (bad.length) throw new Error(`worktree paths must be absolute: ${bad.map(s => s.repo).join(', ')}`)

const criteriaOf = s => args.criteria.filter(c => (s.criteria || []).includes(c.id))
  .map(c => `- ${c.id} ${c.text} Proof: ${c.proof}`).join('\n')

const REVIEW = {
  type: 'object',
  properties: {
    findings: {
      type: 'array',
      items: {
        type: 'object',
        properties: { file: { type: 'string' }, line: { type: 'integer' }, problem: { type: 'string' }, fix: { type: 'string' } },
        required: ['file', 'problem', 'fix'],
      },
    },
  },
  required: ['findings'],
}

const VERDICTS = {
  type: 'object',
  properties: {
    criteria: {
      type: 'array',
      items: {
        type: 'object',
        properties: {
          id: { type: 'string' },
          result: { type: 'string', enum: ['proven', 'failed', 'blocked'] },
          evidence: { type: 'string' },
          not_covered: { type: 'string' },
        },
        required: ['id', 'result', 'evidence'],
      },
    },
  },
  required: ['criteria'],
}

const brief = s => `Ticket ${args.ticket}, repo ${s.repo}. Worktree (absolute): ${s.worktree}

Slice: ${s.change}

Criteria this slice serves:
${criteriaOf(s)}`

const slices = await pipeline(
  args.slices,
  s => agent(brief(s), { label: `build:${s.repo}`, phase: 'Build', agentType: 'dev-kit:builder' }),
  (built, s) => agent(
    `Review the uncommitted change in ${s.worktree} (\`git -C ${s.worktree} diff\` and the untracked files) against its slice and criteria and the repo's AGENTS.md. Report only real defects: wrong behaviour, a criterion not met, a broken rule of the repo, a security problem. Change no files.\n\n${brief(s)}`,
    { label: `review:${s.repo}`, phase: 'Review', schema: REVIEW, effort: 'high' },
  ).then(r => ({ built, findings: r ? r.findings : [] })),
  (r, s) => r.findings.length
    ? agent(`${brief(s)}\n\nFix these review findings at the root cause, then run the repo's lint and tests again:\n${r.findings.map(f => `- ${f.file}${f.line ? `:${f.line}` : ''} ${f.problem} -> ${f.fix}`).join('\n')}`,
      { label: `fix:${s.repo}`, phase: 'Review', agentType: 'dev-kit:builder' }).then(fixed => ({ ...r, fixed }))
    : r,
)

// Barrier: criteria can span repos, so the verifier needs every slice done.
phase('Verify')
const where = args.slices.map(s => `- ${s.repo}: ${s.worktree}`).join('\n')
const verdict = await agent(
  `Ticket ${args.ticket}. Prove each criterion; work only in these worktrees:\n${where}\n\nCriteria:\n${args.criteria.map(c => `- ${c.id} ${c.text} Proof: ${c.proof}`).join('\n')}`,
  { label: 'verify', phase: 'Verify', schema: VERDICTS, agentType: 'dev-kit:verifier' },
)

const failed = verdict ? verdict.criteria.filter(c => c.result !== 'proven') : args.criteria
if (failed.length) log(`not proven: ${failed.map(c => c.id).join(', ')}`)
return {
  ticket: args.ticket,
  slices: args.slices.map((s, i) => ({ repo: s.repo, worktree: s.worktree, report: slices[i] })),
  criteria: verdict ? verdict.criteria : null,
}
