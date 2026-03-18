# Todo CLI in Bash

A simple command-line todo application built with Bash. It lets users add, view, complete, and delete tasks directly from the terminal.

## Motivation

I built this project to practice working with Bash scripts, file-based data storage, and command-line workflows. It is a simple but practical tool that shows how I can build a functional CLI application with clear commands and persistent task tracking.

## Quick Start

```bash
chmod +x todo.sh
./todo.sh help
./todo.sh add "Belajar Bash"
./todo.sh list
```

## Usage

Available commands:

```bash
./todo.sh add "Task baru"
./todo.sh list
./todo.sh done ID
./todo.sh delete ID
./todo.sh help
```

Examples:

```bash
./todo.sh add "Kerjakan README"
./todo.sh list
./todo.sh done 2
./todo.sh delete 2
```
# Todo CLI in Bash

A simple command-line todo application built with Bash. It lets users add, view, complete, and delete tasks directly from the terminal.

## Motivation

I built this project to practice working with Bash scripts, file-based data storage, and command-line workflows. It is a simple but practical tool that shows how I can build a functional CLI application with clear commands and persistent task tracking.

## Quick Start

```bash
chmod +x todo.sh
./todo.sh help
./todo.sh add "Belajar Bash"
./todo.sh list
```

## Usage

Available commands:

```bash
./todo.sh add "Task baru"
./todo.sh list
./todo.sh done ID
./todo.sh delete ID
./todo.sh help
```

Examples:

```bash
./todo.sh add "Kerjakan README"
./todo.sh list
./todo.sh done 2
./todo.sh delete 2
```

Notes:
- Use `./todo.sh list` first to see the correct task ID.
- Tasks are stored in `data/tasks.txt`.
- Task format is: `id|status|task`

## Contributing

If you want to try or improve this project locally:

```bash
git clone https://github.com/azdarisha-afk/todo-cli-bash.git
cd todo-cli-bash
chmod +x todo.sh
./todo.sh help
```

Suggestions for improvement:
- Add search functionality
- Add filtering for pending or completed tasks
- Add priority levels and due dates
