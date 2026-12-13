APP=pck3r
.PHONY: build install clean
build:
	go build -trimpath -ldflags="-s -w" -o $(APP) ./cmd/pck3r
install: build
	strip ./pck3r && sudo cp $(APP) /usr/bin
clean:
	rm -f $(APP)
