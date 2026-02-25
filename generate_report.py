import subprocess
import os

questions = {
    1: "Write a script to check if a number is positive, negative, or zero.",
    2: "Write a script to find the largest and smallest of three numbers.",
    3: "Write a script to find the sum and average of N numbers.",
    4: "Write a script to calculate the factorial of a number.",
    5: "Write a script to print odd numbers up to n.",
    6: "Write a script to calculate the sum of squares up to n.",
    7: "Write a script to create a basic calculator (+, -, *, /) using case statement.",
    8: "Write a script to find the length of a given string.",
    9: "Write a script to search for a pattern/word in a given file.",
    10: "Write a menu-driven script to calculate the sum of natural numbers or sum of squares up to N terms.",
    11: "Write a script to check if a number is a palindrome.",
    12: "Write a script to check if a specific user is currently logged in."
}

inputs = {
    1: "5\n",
    2: "10 25 5\n",
    3: "3\n10\n20\n30\n",
    4: "5\n",
    5: "10\n",
    6: "4\n",
    7: "10 5\n*\n",
    8: "HelloWorld\n",
    # for 9, we need a file and pattern. Let's use report.md and "bash"
    9: "report.md\nbash\n",
    10: "2\n5\n",
    11: "12321\n",
    # for 12, check local user 'ayushmehta'
    12: "ayushmehta\n"
}

output_md = "execution_report.md"

with open(output_md, "w") as f:
    f.write("# Shell Scripts Execution Report\n\n")

    for i in range(1, 13):
        script_name = f"program{i}.sh"
        if not os.path.exists(script_name):
            continue
        
        # Ensure it is executable
        os.chmod(script_name, 0o755)

        # Read code
        with open(script_name, "r") as code_file:
            code_content = code_file.read()

        # Run script
        process = subprocess.Popen(["./" + script_name], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        stdout, stderr = process.communicate(input=inputs[i])

        f.write(f"## Question {i}\n")
        f.write(f"**{questions[i]}**\n\n")
        
        f.write(f"### Code (`{script_name}`)\n")
        f.write("```bash\n")
        f.write(code_content.strip() + "\n")
        f.write("```\n\n")

        f.write("### Test Output (with random inputs)\n")
        f.write("```text\n")
        
        # Combine stdout (which contains prompts as well usually, wait, bash read -p prints to stderr if interactive, or stdout?)
        # For simplicity, we just print the raw stdout and stderr.
        # Note: bash `read -p` writes the prompt to stderr.
        # So we'll combine them or just write both clearly.
        full_output = stdout
        if stderr:
             full_output += stderr
        
        f.write(full_output.strip() + "\n")
        f.write("```\n\n")

print("Report generated successfully as execution_report.md")
