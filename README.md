# warp-ralph

> Autonomous loop implementation for Warp Agent, inspired by the Ralph Wiggum technique

## Philosophy

**"Better to fail predictably than succeed unpredictably"**

Like Ralph Wiggum from The Simpsons—who fails constantly, makes silly mistakes, yet stubbornly continues—this tool implements continuous iteration loops where Warp Agent works autonomously until task completion. Each iteration sees the results of previous work, enabling self-correction and refinement.

## What It Does

`warp-ralph` runs Warp Agent in a loop, repeatedly working on a task until either:
1. A completion signal is detected (if specified)
2. Maximum iterations are reached

Each iteration:
- Sees the modified codebase from previous iterations
- Gets context about the iteration number
- Can learn from previous failures
- Continues until success or exhaustion

## Installation

### Quick Setup

```bash
# Add to your PATH
echo 'export PATH="$HOME/projects/warp-ralph:$PATH"' >> ~/.zshrc
source ~/.zshrc

# Verify installation
warp-ralph --help
```

### Global Install (Optional)

```bash
# Link to a directory in your PATH
sudo ln -s ~/projects/warp-ralph/warp-ralph /usr/local/bin/warp-ralph
```

## Usage

### Basic Usage

```bash
# Create a prompt file
cat > task.md << 'EOF'
Fix all TypeScript errors in the src/ directory.
Run tests after fixing.
When all tests pass, output: TASK_COMPLETE
EOF

# Run the loop
warp-ralph --prompt-file task.md --max-iterations 30 --completion-promise "TASK_COMPLETE"
```

### Command Line Options

```
-p, --prompt-file FILE      Path to file containing the prompt (required)
-m, --max-iterations N      Maximum number of iterations (default: 20)
-c, --completion-promise S  String to search for indicating completion
-o, --output-dir DIR        Directory to store logs (default: .warp-ralph)
-v, --verbose               Enable verbose output
-d, --dry-run               Show what would be run without executing
-h, --help                  Show this help message
```

## Examples

### Example 1: Refactoring with Tests

```bash
cat > refactor-task.md << 'EOF'
Refactor the authentication module in src/auth/:
1. Extract common logic into shared utilities
2. Add JSDoc comments to all public functions
3. Update tests to maintain 100% coverage
4. Run npm test to verify

Output "REFACTOR_COMPLETE" when done.
EOF

warp-ralph -p refactor-task.md -c "REFACTOR_COMPLETE" -m 40 -v
```

### Example 2: Bug Fix Marathon

```bash
cat > bugfix.md << 'EOF'
Fix all bugs listed in bugs.txt.
For each bug:
1. Reproduce the issue
2. Write a failing test
3. Fix the bug
4. Verify test passes
5. Mark bug as fixed in bugs.txt

Output "ALL_BUGS_FIXED" when complete.
EOF

warp-ralph -p bugfix.md -c "ALL_BUGS_FIXED" -m 50
```

### Example 3: Documentation Generation

```bash
cat > docs-task.md << 'EOF'
Generate comprehensive documentation:
1. Add README.md with setup instructions
2. Document all API endpoints in docs/api.md
3. Add inline JSDoc comments to all exported functions
4. Create CONTRIBUTING.md

Output "DOCS_COMPLETE" when finished.
EOF

warp-ralph -p docs-task.md -c "DOCS_COMPLETE" -m 25
```

### Example 4: Test Coverage Sprint

```bash
cat > coverage.md << 'EOF'
Increase test coverage to 90%:
1. Run coverage report to identify gaps
2. Write tests for uncovered code
3. Re-run coverage to verify improvement
4. Repeat until 90% coverage reached

Output "COVERAGE_TARGET_MET" when done.
EOF

warp-ralph -p coverage.md -c "COVERAGE_TARGET_MET" -m 60
```

## How It Works

1. **First Iteration**: Runs Warp Agent with your prompt
2. **Subsequent Iterations**: 
   - Adds context: `[ITERATION N of MAX]`
   - Reminds agent: "Previous iteration did not complete. Continue working on the task."
   - Includes completion instructions
3. **Completion Check**: After each iteration, searches output for completion promise
4. **Loop Exit**: Stops when promise found or max iterations reached

## Output & Logs

All iterations are logged to the output directory (default: `.warp-ralph/`):

```
.warp-ralph/
├── iteration_1_20260116_182000.log
├── iteration_1_prompt.txt
├── iteration_2_20260116_182345.log
├── iteration_2_prompt.txt
└── ...
```

Each log contains:
- Complete output from Warp Agent
- Any errors or warnings
- Tool calls and their results

## Best Practices

### Writing Effective Prompts

1. **Be Specific**: Define clear success criteria
2. **Include Verification**: Tell the agent to test its work
3. **Use Completion Promises**: Makes exit detection reliable
4. **Set Reasonable Iterations**: Start with 20-30, adjust based on task complexity

### Example of a Good Prompt

```markdown
Task: Implement user authentication API

Requirements:
- POST /api/auth/login endpoint
- JWT token generation
- Password hashing with bcrypt
- Rate limiting (5 attempts per minute)
- Input validation
- Error handling

Success Criteria:
- All endpoints respond correctly
- Tests pass with >80% coverage
- No security vulnerabilities
- API documentation updated

Verification:
Run npm test && npm run security-check

Output "AUTH_IMPLEMENTATION_COMPLETE" when all criteria met.
```

## Comparison to Original Ralph Wiggum

| Feature | Claude Code Ralph | warp-ralph |
|---------|-------------------|------------|
| Platform | Claude Code | Warp Agent |
| Implementation | Stop Hook | Bash Loop |
| Iteration Context | Git history, modified files | Same |
| Completion Detection | Promise matching | Promise matching |
| Rate Limiting | Built-in | 2s delay between iterations |
| Logs | Session logs | Per-iteration logs |

## Limitations & Warnings

- **Token Usage**: Each iteration consumes tokens. Long loops can be expensive
- **No Infinite Safety**: Always set `--max-iterations` 
- **Manual Review**: Review the output logs before deploying changes
- **Best for Mechanical Tasks**: Works well for refactoring, testing, documentation
- **Not for Architecture**: Don't use for complex architectural decisions

## Troubleshooting

### Loop Never Completes

- Check that your completion promise exactly matches the output
- Use `-v` (verbose) to see what's happening each iteration
- Review logs in `.warp-ralph/` to debug

### Agent Gets Stuck

- Task may be too complex or poorly defined
- Try breaking into smaller tasks
- Adjust the prompt to be more specific

### Rate Limiting

- Increase delay between iterations (edit line 264 in script)
- Reduce max iterations
- Use smaller context/tasks

## Advanced Usage

### Custom Output Directory

```bash
warp-ralph -p task.md -o ~/logs/ralph-session-$(date +%Y%m%d)
```

### Running Overnight

```bash
# Start in background with high iteration count
nohup warp-ralph -p large-task.md -m 100 -c "COMPLETE" > ralph.out 2>&1 &

# Monitor progress
tail -f ralph.out
```

### Chaining Tasks

```bash
#!/bin/bash
# multi-task.sh

warp-ralph -p phase1.md -c "PHASE1_DONE" -m 30
warp-ralph -p phase2.md -c "PHASE2_DONE" -m 30
warp-ralph -p phase3.md -c "PHASE3_DONE" -m 30
```

## Contributing

Contributions welcome! This is an experimental tool inspired by the Ralph Wiggum technique.

## License

MIT

## Acknowledgments

- Inspired by Geoffrey Huntley's Ralph Wiggum technique for Claude Code
- Built for the Warp terminal and Warp Agent
- Philosophy: "Deterministically bad" means failures are predictable and informative

---

**Remember**: Don't aim for perfect on first try. Let the loop refine the work.
