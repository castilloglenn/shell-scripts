switch_git_account() {
    if [[ -z "$1" ]]; then
        echo "Usage: switch_git_account <personal|lrtechs>"
        return 1
    fi

    local account="$1"
    local idx
    case "$account" in
        personal) idx=1 ;;
        lrtechs)  idx=2 ;;
        *)
            echo "Unknown account. Please specify 'personal' or 'lrtechs'."
            return 1
            ;;
    esac

    local name_var="GIT_USER_${idx}_NAME"
    local email_var="GIT_USER_${idx}_EMAIL"
    local token_var="GIT_USER_${idx}_TOKEN"

    # Resolve values without using bash-specific indirect expansion
    local name
    local email
    local token
    name=$(eval "printf '%s' \"\${$name_var}\"")
    email=$(eval "printf '%s' \"\${$email_var}\"")
    token=$(eval "printf '%s' \"\${$token_var}\"")

    if [[ -z "$name" || -z "$email" || -z "$token" ]]; then
        echo "Error: $name_var, $email_var, and $token_var must be set for account '$account'."
        return 1
    fi

    export GITHUB_TOKEN="$token"
    git config --global user.name "$name"
    git config --global user.email "$email"

    # git signs in through gh, chosen by repo owner (credential.* in ~/.gitconfig), so the token is not
    # written to ~/.netrc: an entry there comes first and hides the other account's repos.
    echo -e "\e[1;32m \033[0m Switched to: \e[1;33m $name\e[0m"
}

which_account() {
    git config --global user.name
    git config --global user.email
}

clone_with_explicit_token() {
    if [[ $1 != https://github.com/* ]]; then
        echo "Error: Invalid URL. Please provide a valid GitHub URL starting with 'https://github.com/'."
        return 1
    fi
    if [[ -z "$GITHUB_TOKEN" ]]; then
        echo "Error: GITHUB_TOKEN is not set. Run switch_git_account first."
        return 1
    fi
    # The token goes to git through the environment: in the URL, security tools log it and git saves it in .git/config.
    # The empty credential.helper stops git from falling back to another saved account.
    GIT_TERMINAL_PROMPT=0 \
    GIT_CONFIG_COUNT=2 \
    GIT_CONFIG_KEY_0="credential.helper" GIT_CONFIG_VALUE_0="" \
    GIT_CONFIG_KEY_1="http.https://github.com/.extraHeader" \
    GIT_CONFIG_VALUE_1="Authorization: Basic $(printf 'x-access-token:%s' "$GITHUB_TOKEN" | base64 | tr -d '\n')" \
        git clone "$1"
}

fetch_and_pull_rebase() {
    git add .
    git stash
    git fetch origin --prune
    git pull --rebase
    git stash pop
    echo "\nRebased successfully."
}
