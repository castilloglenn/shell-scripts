# agent-hq (local task board, http://localhost:7700). Starts it again after Docker Desktop restarts or updates.
#   ahq-server            prod and staging
#   ahq-server prod       prod only
#   ahq-server staging    staging only (7701)
#   ahq-up                the old name, same as ahq-server
ahq-server() {
    /Users/zen/Documents/personal/agent-hq/scripts/up.sh "$@"
}
ahq-up() {
    ahq-server "$@"
}

# Every agent's terminal in iTerm: reuses empty shell panes first, adds panes only for the rest, opens iTerm and a
# window when there's none. Each agent goes to its own folder, resumes its newest conversation, reconnects agent-hq
# and types listen always. Agents already running are left alone.
#   ahq-terminals             open them
#   ahq-terminals --dry-run   show which pane gets which agent, type nothing
ahq-terminals() {
    python3 /Users/zen/Documents/personal/agent-hq/scripts/ahq_agents.py start "$@"
}
