
# agent-hq (local task board, http://localhost:7700). Starts it again after Docker Desktop restarts or updates.
#   ahq-up            prod and staging
#   ahq-up prod       prod only
#   ahq-up staging    staging only (7701)
ahq-up() {
    /Users/zen/Documents/personal/agent-hq/scripts/up.sh "$@"
}
