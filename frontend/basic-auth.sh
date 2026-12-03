#!/bin/sh
set -eu

case "${BASIC_AUTH_ENABLED:-true}" in
    true)
        if [ ! -s /etc/nginx/.htpasswd ]; then
            echo "ERROR: Basic auth enabled but htpasswd is missing or empty." >&2
            exit 1
        fi

        cat > /etc/nginx/basic-auth.conf <<'EOF'
auth_basic "RESONATE — restricted";
auth_basic_user_file /etc/nginx/.htpasswd;
EOF
        echo "HTTP Basic Authentication enabled."
        ;;

    false)
        echo 'auth_basic off;' > /etc/nginx/basic-auth.conf
        echo "HTTP Basic Authentication disabled."
        ;;

    *)
        echo "ERROR: BASIC_AUTH_ENABLED must be true or false." >&2
        exit 1
        ;;
esac
