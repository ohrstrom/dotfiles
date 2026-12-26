# Tooling

## Language Servers

```shell
# Python
uv tool install pyright

# JavaScript / TypeScript
bun install -g typescript typescript-language-server

# Rust
rustup component add rust-analyzer
```

## Bun Node Shim

```shell
mkdir -p ~/.local/bin

cat > ~/.local/bin/node <<'EOF'
#!/bin/sh
exec "$HOME/.bun/bin/bun" "$@"
EOF

chmod +x ~/.local/bin/node
```