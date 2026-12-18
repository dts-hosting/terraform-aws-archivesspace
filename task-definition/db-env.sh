# Builds APPCONFIG_DB_URL from the container's database secrets.
#
# The app container writes this file to $BASH_ENV at startup, so bash sources it
# before every script: startup.sh, and scripts run through ECS exec (for example
# password-reset.sh). Keep it free of output and side effects.
_aspace_urlencode() {
    local LC_ALL=C
    local value=$1 byte i

    for ((i = 0; i < ${#value}; i++)); do
        byte=${value:i:1}
        case $byte in
            [a-zA-Z0-9.~_-]) printf '%s' "$byte" ;;
            *) printf '%%%02X' "'$byte" ;;
        esac
    done
}

export APPCONFIG_DB_URL="${ASPACE_DB_URL_BASE}&user=$(_aspace_urlencode "$ASPACE_DB_USERNAME")&password=$(_aspace_urlencode "$ASPACE_DB_PASSWORD")"
