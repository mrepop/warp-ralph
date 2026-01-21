# Example Task: Simple Calculator Test

Create a simple calculator script in this directory with the following requirements:

## Requirements
1. Create a file called `calculator.sh`
2. It should be a bash script that accepts two numbers and an operation (+, -, *, /)
3. Usage: `./calculator.sh 5 + 3` should output `8`
4. Add proper error handling for:
   - Invalid number of arguments
   - Invalid operations
   - Division by zero
5. Make it executable

## Verification
After creating the script:
1. Run `chmod +x calculator.sh` if not already executable
2. Test with: `./calculator.sh 10 + 5`
3. Test division by zero: `./calculator.sh 10 / 0` (should error gracefully)

## Completion
When the calculator is created, tested, and working correctly, output:

CALCULATOR_COMPLETE

This signals that the task is finished.
