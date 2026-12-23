all: build

GIT_COMMIT:=$(shell git rev-list -1 HEAD)
GIT_LAST_TAG:=$(shell git describe --abbrev=0 --tags)
GIT_EXACT_TAG:=$(shell git name-rev --name-only --tags HEAD)

VERSION_PATH:=github.com/MichaelMure/mdr
LDFLAGS:=-X main.GitCommit=${GIT_COMMIT} \
	-X main.GitLastTag=${GIT_LAST_TAG} \
	-X main.GitExactTag=${GIT_EXACT_TAG}

build:
	go build -ldflags "$(LDFLAGS)" .

install:
	go install -ldflags "$(LDFLAGS)" .

GOX_OSARCH:=linux/386 linux/amd64 linux/arm linux/arm64 \
	darwin/amd64 darwin/arm64 \
	windows/386 windows/amd64 windows/arm64 \
	freebsd/386 freebsd/amd64 freebsd/arm64 \
	openbsd/386 openbsd/amd64 openbsd/arm64 \
	netbsd/386 netbsd/amd64 netbsd/arm64 \
	dragonfly/amd64

releases:
	gox -ldflags "$(LDFLAGS)" -output "dist/{{.Dir}}_{{.OS}}_{{.Arch}}" -osarch "$(GOX_OSARCH)"

.PHONY: build install releases
