PROTO=xcb-proto-1.17.0-26-ga239b65
PROTO_OUT=x11rb-protocol/src/protocol
X11RB_OUT=x11rb/src/protocol
ASYNC_OUT=x11rb-async/src/protocol

generate:
	mkdir -p "$(PROTO_OUT)" "$(X11RB_OUT)" "$(ASYNC_OUT)"
	cargo run -p x11rb-generator -- "$(PROTO)/src" "$(PROTO_OUT)" "$(X11RB_OUT)" "$(ASYNC_OUT)"
	cargo run -p extract-generated-code-doc -- "doc/generated_code.md" "$(PROTO_OUT)/xproto.rs" "$(X11RB_OUT)/xproto.rs"

.PHONY: generate
