PREFIX ?= /usr/local

all: diagmond

diagmond:
	$(MAKE) -C diagmond

install-diagmond:
	$(MAKE) -C diagmond PREFIX=$(PREFIX) install

install-diagng: install-diagng-res
	pip3 install --verbose --exists-action=i --no-index --find-links="file://${PWD}" \
		--prefix=$(PREFIX) "." --no-build-isolation

install-diagng-res:
	install -Dm644 ./src/diagng/ui/assets/share/icons/hicolor/scalable/apps/com.p1security.diagng.svg \
		-t $(PREFIX)/share/icons/hicolor/scalable/apps/

	install -Dm644 ./src/diagng/ui/assets/share/metainfo/com.p1security.diagng.metainfo.xml \
		-t $(PREFIX)/share/metainfo/
	install -Dm644 ./src/diagng/ui/assets/share/applications/com.p1security.diagng.desktop \
		-t $(PREFIX)/share/applications/

	install -Dm644 ./src/diagng/ui/assets/share/dbus-1/interfaces/com.p1security.diagmetad.xml \
		-t $(PREFIX)/share/dbus-1/interfaces/
	install -Dm644 ./src/diagng/ui/assets/share/dbus-1/services/com.p1security.diagmetad.service \
		-t $(PREFIX)/share/dbus-1/services/

install: install-diagng install-diagmond

.PHONY: diagmond install install-diagng install-diagng-res install-diagmond
