# Quick Start Guide

Get up and running with `warp-ralph` in 2 minutes.

## 1. Install

```bash
cd ~/projects/warp-ralph
./install.sh
source ~/.zshrc  # or restart your terminal
```

## 2. Verify Installation

```bash
warp-ralph --help
```

You should see the help message with all available options.

## 3. Your First Loop

Create a simple task file:

```bash
cat > ~/my-first-task.md << 'EOF'
Create a hello.txt file with the message "Hello from warp-ralph!"

Verification:
- File should exist
- File should contain the exact message
- Use cat to verify the contents

When complete, output: HELLO_COMPLETE
EOF
```

Run the loop:

```bash
warp-ralph -p ~/my-first-task.md -c "HELLO_COMPLETE" -m 10 -v
```

## 4. Check the Results

```bash
# View the created file
cat hello.txt

# View logs from the loop
ls -la .warp-ralph/
cat .warp-ralph/iteration_1_*.log
```

## What Just Happened?

1. `warp-ralph` read your task from `my-first-task.md`
2. It invoked Warp Agent with that prompt
3. Warp Agent created the file and verified it
4. The output contained "HELLO_COMPLETE"
5. The loop detected completion and exited successfully

## Next Steps

### Try the Example Task

```bash
cd ~/projects/warp-ralph
warp-ralph -p example-task.md -c "CALCULATOR_COMPLETE" -m 10
```

This will create a calculator script with error handling and test it automatically.

### Write Your Own Tasks

Best practices for task prompts:

1. **Clear requirements**: List exactly what needs to be done
2. **Verification steps**: Tell the agent how to test its work
3. **Completion signal**: Include a unique string like "TASK_COMPLETE"
4. **Reasonable scope**: Start small, especially while learning

### Real-World Example

Here's a more practical task:

```bash
cat > refactor-imports.md << 'EOF'
Refactor all relative imports to use absolute imports in src/

Requirements:
1. Find all .js and .ts files in src/
2. Convert relative imports (../, ./) to absolute (@/)
3. Ensure all files still compile
4. Run npm run typecheck to verify

Verification:
- No relative imports remain
- TypeScript compilation succeeds
- All tests pass

Output "IMPORTS_REFACTORED" when complete.
EOF

warp-ralph -p refactor-imports.md -c "IMPORTS_REFACTORED" -m 40
```

## Troubleshooting

### "Warp CLI not found"

Make sure Warp is installed and the CLI is available in your PATH.

### Loop never completes

- Check that the completion promise matches exactly (case-sensitive)
- Use `-v` flag to see verbose output
- Review logs in `.warp-ralph/` directory

### Agent makes mistakes

- Increase max iterations to give more chances to self-correct
- Make your prompt more specific about verification steps
- Break complex tasks into smaller subtasks

## Tips

- Start with low iterations (10-20) while learning
- Use verbose mode (`-v`) to understand what's happening
- Review logs after each run to improve your prompts
- The agent learns from its mistakes across iterations

## Advanced: Overnight Tasks

For long-running tasks:

```bash
# Run in background
nohup warp-ralph -p big-task.md -c "COMPLETE" -m 100 > ralph.log 2>&1 &

# Save the PID
echo $! > ralph.pid

# Check progress later
tail -f ralph.log

# Stop if needed
kill $(cat ralph.pid)
```

## More Examples

Check out `README.md` for:
- Bug fix marathons
- Test coverage improvement
- Documentation generation
- Multi-phase projects

---

**Remember**: The loop learns from failures. Don't worry if early iterations make mistakes—that's expected and part of the design!
