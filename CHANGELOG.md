# Changelog

## 1.0.0 — 2026-12-13

- Lançamento inicial do ARA 358, agente de teoria algébrica dos
  números em PARI/GP (linguagem GP, sem dependências além do PARI).
- Corpos quadráticos Q(√d): norma, traço, conjugado, discriminante
  fundamental e base integral, implementados à mão em GP.
- Equação de Pell por fração contínua de √d (d = 61 incluído).
- Símbolos de Legendre e Jacobi próprios, reciprocidade quadrática
  conferida em grade contra o `kronecker` do PARI nos testes.
- Decomposição de primos (decompõe/inerte/ramifica) em Q(i),
  Q(√−5) e demais corpos quadráticos; soma de dois quadrados por
  Cornacchia; cota de Minkowski.
- Número de classe por formas quadráticas binárias reduzidas,
  conferido contra `qfbclassno` nos testes: h(Q(√−5)) = 2.
- CLI, demo determinístico, interface web local em quadro-negro
  de giz (servidor mínimo em Python só despachando para o GP).
