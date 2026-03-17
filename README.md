*This project has been created as part of the 42 curriculum by <abanuelo>, <itlopez->.*

# Minishell

## Description
Minishell is a simplified Unix shell implemented in C as part of the 42 school curriculum. Its main objective is to provide a minimal yet functional shell that can interpret and execute user commands, manage environment variables, handle pipes and redirections, and support built-in commands. The project aims to deepen understanding of process management, parsing, and system calls in Unix-like environments.

## Instructions

### Compilation
To compile the project, run the following command in the root directory:

```
make
```

### Execution
After compilation, start the shell with:

```
./minishell
```

### Usage
Once running, minishell accepts standard shell commands, supports built-ins like `cd`, `echo`, `pwd`, `export`, `unset`, `env`, and `exit`, as well as pipes and redirections.

### Cleaning
To remove all compiled files and clean the project directory, run:

```
make fclean
```

## Example Commands
Here are some example commands you can use to test minishell:

```
cd /tmp                # Change directory to /tmp
pwd                    # Print current working directory
echo Hello World       # Print text to the terminal
export VAR=test        # Set an environment variable
echo $VAR              # Print the value of a variable
echo "multi word string" # Print a string with spaces
env                    # Show environment variables
unset VAR              # Remove an environment variable
ls -l | grep minishell # List files and filter output with a pipe
cat < README.md | grep shell # Redirect input and filter output
echo hola > test.txt   # Redirect output to a file
echo Hello >> test.txt # Append output to a file
cat test.txt           # Display file contents
rm test.txt            # Remove a file
ls | grep .c | wc -l   # Chain multiple pipes
cat << EOF             # Use heredoc (end with EOF)
exit                   # Exit the shell
```
## Resources
- [GNU Bash Manual](https://www.gnu.org/software/bash/manual/bash.html)
- [UNIX Shell Programming](https://www.tutorialspoint.com/unix/unix-shell.htm)
- [42 Subject PDF]

### AI Usage
Artificial Intelligence tools were used for:
- Writing and translating the README to English
- Answering specific questions about errors and shell behavior

All project logic and implementation were written and reviewed by the project authors.

## Additional Information
- Project developed for educational purposes at 42.
- For any issues or questions, please refer to the Resources section or contact the project authors.

### Makefile Commands
- `make` – Compile the project and build the minishell executable.
- `make clean` – Remove all object files and build directories.
- `make fclean` – Remove all object files, build directories, and the minishell executable.
- `make re` – Clean everything and rebuild the project from scratch.
- `make fsa` – Build the project with AddressSanitizer enabled for debugging memory errors.

