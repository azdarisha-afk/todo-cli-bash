#!/usr/bin/env bash

set -u

DATA_DIR="./data"
TASK_FILE="$DATA_DIR/tasks.txt"

init_storage() {
  mkdir -p "$DATA_DIR"
  touch "$TASK_FILE"
}

print_help() {
  cat <<'EOF'
Todo List CLI in Bash

Usage:
  ./todo.sh add "Isi task"
  ./todo.sh list
  ./todo.sh done ID
  ./todo.sh delete ID
  ./todo.sh help

Commands:
  add       Tambah task baru
  list      Tampilkan semua task
  done      Tandai task sebagai selesai
  delete    Hapus task berdasarkan ID
  help      Tampilkan bantuan
EOF
}

next_id() {
  if [[ ! -s "$TASK_FILE" ]]; then
    echo 1
  else
    awk -F'|' '
      BEGIN { max = 0 }
      { if ($1 > max) max = $1 }
      END { print max + 1 }
    ' "$TASK_FILE"
  fi
}

add_task() {
  local task="$*"

  if [[ -z "${task// }" ]]; then
    echo "Error: task tidak boleh kosong."
    exit 1
  fi

  task="${task//$'\n'/ }"
  task="${task//|/-}"

  local id
  id="$(next_id)"

  echo "$id|pending|$task" >> "$TASK_FILE"
  echo "Task ditambahkan: [$id] $task"
}

list_tasks() {
  if [[ ! -s "$TASK_FILE" ]]; then
    echo "Belum ada task."
    exit 0
  fi

  printf "%-4s %-10s %s\n" "ID" "STATUS" "TASK"
  printf "%-4s %-10s %s\n" "----" "----------" "------------------------------"

  while IFS='|' read -r id status task; do
    printf "%-4s %-10s %s\n" "$id" "$status" "$task"
  done < "$TASK_FILE"
}

done_task() {
  local id="${1:-}"

  if [[ -z "$id" ]]; then
    echo "Error: masukkan ID task."
    exit 1
  fi

  if ! [[ "$id" =~ ^[0-9]+$ ]]; then
    echo "Error: ID harus angka."
    exit 1
  fi

  local tmp_file
  tmp_file="$(mktemp)"

  if awk -F'|' -v OFS='|' -v target="$id" '
    BEGIN { found = 0 }
    {
      if ($1 == target) {
        $2 = "done"
        found = 1
      }
      print
    }
    END {
      if (found == 0) exit 1
    }
  ' "$TASK_FILE" > "$tmp_file"; then
    mv "$tmp_file" "$TASK_FILE"
    echo "Task $id ditandai selesai."
  else
    rm -f "$tmp_file"
    echo "Error: task dengan ID $id tidak ditemukan."
    exit 1
  fi
}

delete_task() {
  local id="${1:-}"

  if [[ -z "$id" ]]; then
    echo "Error: masukkan ID task."
    exit 1
  fi

  if ! [[ "$id" =~ ^[0-9]+$ ]]; then
    echo "Error: ID harus angka."
    exit 1
  fi

  local tmp_file
  tmp_file="$(mktemp)"

  if awk -F'|' -v OFS='|' -v target="$id" '
    BEGIN { found = 0 }
    {
      if ($1 == target) {
        found = 1
        next
      }
      print
    }
    END {
      if (found == 0) exit 1
    }
  ' "$TASK_FILE" > "$tmp_file"; then
    mv "$tmp_file" "$TASK_FILE"
    echo "Task $id berhasil dihapus."
  else
    rm -f "$tmp_file"
    echo "Error: task dengan ID $id tidak ditemukan."
    exit 1
  fi
}

main() {
  init_storage

  local command="${1:-help}"
  shift || true

  case "$command" in
    add)
      add_task "$@"
      ;;
    list)
      list_tasks
      ;;
    done)
      done_task "${1:-}"
      ;;
    delete)
      delete_task "${1:-}"
      ;;
    help|-h|--help)
      print_help
      ;;
    *)
      echo "Command tidak dikenal: $command"
      echo
      print_help
      exit 1
      ;;
  esac
}

main "$@"
