# Export SSH_AUTH_SOCK, only for X11/Wayland sessions of user 'elias'
_TARGET_USER="elias"
_HAS_GRAPHICAL_SESSION=false

while read -r SESSION_ID; do
    SESSION_TYPE=$(loginctl show-session "$SESSION_ID" -p Type --value)

    if [[ "$SESSION_TYPE" == "x11" || "$SESSION_TYPE" == "wayland" ]]; then
        _HAS_GRAPHICAL_SESSION=true
        break
    fi
done < <(loginctl list-sessions --no-legend | awk -v u="$_TARGET_USER" '$3 == u {print $1}')

if [[ "$_HAS_GRAPHICAL_SESSION" == true ]]; then
    export SSH_AUTH_SOCK="/run/user/$(id -u "$_TARGET_USER")/ssh-agent.socket"
fi

unset _TARGET_USER _HAS_GRAPHICAL_SESSION

