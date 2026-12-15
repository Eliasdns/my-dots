# Export SSH_AUTH_SOCK, only for X11/Wayland sessions of user 'elias'
if [ -n "$XDG_SESSION_ID" ]; then
    SESSION_USER=$(loginctl show-session "$XDG_SESSION_ID" -p Name --value)
    SESSION_TYPE=$(loginctl show-session "$XDG_SESSION_ID" -p Type --value)

    if [ "$SESSION_USER" = "elias" ] && { [ "$SESSION_TYPE" = "x11" ] || [ "$SESSION_TYPE" = "wayland" ]; }; then
        export SSH_AUTH_SOCK="/run/user/$(id -u elias)/ssh-agent.socket"
    fi
fi

