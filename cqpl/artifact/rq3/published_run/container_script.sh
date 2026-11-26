
set -euo pipefail


mkdir -p /tmp/rq3-bin

cat > /tmp/rq3-bin/cc <<'WRAPPER'
#!/bin/sh
exec /usr/lib/llvm-13/bin/clang -flto=thin "$@"
WRAPPER

cat > /tmp/rq3-bin/ar <<'WRAPPER'
#!/bin/sh
exec /usr/lib/llvm-13/bin/llvm-ar "$@"
WRAPPER

chmod +x /tmp/rq3-bin/cc /tmp/rq3-bin/ar

export PATH="/tmp/rq3-bin:/usr/lib/llvm-13/bin:$PATH"

export CARGO_NET_OFFLINE=true
export RUST_LOG=info
unset CARGO_TARGET_DIR

mkdir -p /tmp/rq3-project

tar -C /input --exclude=target -cf - . |
    tar -C /tmp/rq3-project -xf -

cd /tmp/rq3-project

if [ "$REGENERATE_LOCK" = "1" ]; then
    rm -f Cargo.lock
fi

if [ ! -f Cargo.lock ]; then
    timeout 60s cargo generate-lockfile --offline
fi

echo "=== EFFECTIVE LOCKFILE ==="
cat Cargo.lock

echo "=== METADATA ==="

timeout 60s cargo metadata \
    --offline --locked --format-version 1 \
    > /tmp/metadata.json

echo "METADATA_OK"
echo "=== FFICHECKER ANALYSIS ==="

RC=0

timeout -k 10s 300s \
    cargo ffi-checker --offline --locked \
    -- --precision_filter low || RC=$?
echo "FFICHECKER_COMMAND_EXIT_CODE=$RC"

echo "=== ENTRY POINTS ==="

if [ -d target/entry_points ]; then
    find target/entry_points -type f \
        -print -exec cat {} \;
fi

echo "=== BITCODE PATHS ==="

if [ -f target/bitcode_paths ]; then
    cat target/bitcode_paths
fi


if [ "$RC" = "0" ] && [ -s target/bitcode_paths ]; then

    VALID=1

    while IFS= read -r P || [ -n "$P" ]
    do
        if llvm-dis "$P" -o /dev/null; then
            echo "VALID_BITCODE: $P"
        else
            VALID=0
        fi
    done < target/bitcode_paths

    if [ "$VALID" = "1" ]; then
        echo "VALIDATED_BITCODE_OK"
    fi

    while IFS= read -r OBJ
    do
        MAGIC=$(od -An -tx1 -N4 "$OBJ" | tr -d '[:space:]')

        if [ "$MAGIC" = "7f454c46" ] &&
           ! grep -Fxq "$OBJ" target/bitcode_paths; then
            echo "NATIVE_EXTERNAL_OK"
        fi

        if grep -Fxq "$OBJ" target/bitcode_paths; then
            if llvm-dis "$OBJ" -o /tmp/external.ll; then
                if grep -Eq '^define .*@d3_observe[(]' /tmp/external.ll; then
                    echo "REPRESENTED_C_BODY_OK"
                fi
            fi
        fi

    done < <(
        find "$PWD/target/debug/build"             -name external.o -type f 2>/dev/null || true
    )

fi

echo "FFICHECKER_EXIT_CODE=$RC"
exit "$RC"
