# Todo CLI in Bash

A simple command-line todo application built with Bash.

## Features
- Add tasks
- List tasks
- Mark tasks as done
- Delete tasks

## Usage

```bash
chmod +x todo.sh
./todo.sh help
```

## Example

```bash
./todo.sh add "Belajar Bash"
./todo.sh list
./todo.sh done 1
./todo.sh delete 1
```

## Data Format

Tasks are stored in `data/tasks.txt` using this format:

`id|status|task`

Example:

`1|pending|Belajar Bash`

## Future Improvements
- Add priority
- Add due date
- Add search/filter
