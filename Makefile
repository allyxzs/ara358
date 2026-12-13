.PHONY: test demo grafico clean

test:
	ARA358_RAIZ=$(CURDIR) sh -c 'GP=$${GP:-$$(command -v gp || echo $$HOME/pari/gp)}; "$$GP" -q tests/testes.gp </dev/null'

demo:
	./bin/ara358 demo

grafico:
	ARA358_RAIZ=$(CURDIR) sh -c 'GP=$${GP:-$$(command -v gp || echo $$HOME/pari/gp)}; "$$GP" -q tools/gerar_svg.gp </dev/null'

clean:
	rm -f /tmp/ara358-grafico-teste.svg
