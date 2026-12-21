CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3406-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3406 demo
grafico:
	./bin/ara3406 grafico assets/grafico.svg
serve:
	./bin/ara3406 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3406 demo
	./bin/ara3406 grafico /tmp/ara3406-grafico.svg
	diff assets/grafico.svg /tmp/ara3406-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3406-bin
clean:
	rm -f bin/ara3406-bin
