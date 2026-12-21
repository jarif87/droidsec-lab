run_evidence() {
    id="$1"
    shift
    file="${id}.txt"

    {
        echo "========================================"
        echo "COMMAND: $id"
        echo "DATE: $(date -Is)"
        echo "========================================"
        printf '%q ' "$@"
        echo
        echo
        echo "=============== OUTPUT ================="

        "$@"
        result=$?

        echo
        echo "============= EXIT CODE ================"
        echo "$result"
        echo "FINISHED: $(date -Is)"
    } > "$file" 2>&1

    echo "Saved: $file (exit code: $result)"
    return 0
}
