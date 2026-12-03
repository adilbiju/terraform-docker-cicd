
#!/bin/sh

EXPECTED="${1:-Infrastructure validation successful}"

echo "Starting infrastructure validation..."

# Send an HTTP request from Alpine to Nginx
if ! RESPONSE=$(docker exec test-client wget -qO- -T 5 http://web); then
    echo "FAIL: Unable to communicate with the web server."
    exit 1
fi

# Verify the expected content is present
if printf '%s\n' "$RESPONSE" | grep -Fq -- "$EXPECTED"; then
    echo "PASS: Web server is reachable."
    echo "PASS: Expected HTML content was received."
    echo "Infrastructure validation successful."
    exit 0
else
    echo "FAIL: Expected HTML content was not received."
    exit 1
fi
