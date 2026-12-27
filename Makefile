CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4824-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4824 demo
grafico:
	./bin/ara4824 grafico assets/grafico.svg
serve:
	./bin/ara4824 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4824 demo
	./bin/ara4824 grafico /tmp/ara4824-grafico.svg
	diff assets/grafico.svg /tmp/ara4824-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4824-bin
clean:
	rm -f bin/ara4824-bin
