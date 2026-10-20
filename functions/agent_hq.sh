
# agent-hq (local task board, http://localhost:7700). Starts it again after Docker Desktop restarts or updates.
#   ahq-up            prod
#   ahq-up staging    staging (7701)
#   ahq-up all        both
ahq-up() {
    /Users/zen/Documents/personal/agent-hq/scripts/up.sh "$@"
}
