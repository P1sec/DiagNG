PREFIX ?= /usr/local

all: diagmond

target/release/diagmond-bin: diagmond

diagmond:
	cargo --locked fetch --verbose
	cargo --locked build --release --verbose

install: target/release/diagmond-bin
	mkdir -p $(PREFIX)/share $(PREFIX)/bin

	install -Dm755 target/release/diagmond-bin -t $(PREFIX)/bin/

	cp -r share/dbus-1 $(PREFIX)/share/
	cp -r share/polkit-1 $(PREFIX)/share/

.PHONY: diagmond install
