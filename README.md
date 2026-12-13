<p align="center">
  <img src="assets/logo.svg" alt="Logo do ARA 358" width="180">
</p>

<h1 align="center">ARA 358 — Teoria Algébrica dos Números em PARI/GP</h1>

<p align="center"><em>"Inteiros, em corpos maiores."</em></p>

<p align="center">
  <img src="assets/print.png" alt="Terminal executando o demo do ARA 358" width="820">
</p>

<p align="center">
  <img src="assets/demo.gif" alt="Animação do demo do ARA 358" width="820">
</p>

Agente de **teoria algébrica dos números** da família ARA, de
**allyxzs**, escrito em **GP** (a linguagem do PARI/GP) — sem
bibliotecas externas, com harness de testes próprio.

A graça do projeto: a aritmética é implementada **à mão em GP**
(norma, Pell por fração contínua, Jacobi pelo algoritmo clássico,
número de classe por formas reduzidas). As funções prontas do PARI
(`kronecker`, `qfbclassno`) aparecem só nos testes, como
conferência independente — grade a grade.

## O que ele calcula

- **Corpos quadráticos** `Q(√d)`, `d` livre de quadrados: norma,
  traço, conjugado, produto, **discriminante fundamental** e
  **base integral** (`{1, (1+√d)/2}` quando `d ≡ 1 (mod 4)`).
- **Equação de Pell** `x² − d·y² = 1` por fração contínua de `√d`:
  para `d = 61`, a menor solução é `x = 1766319049`,
  `y = 226153980` — o exemplo que Fermat propôs como desafio.
- **Legendre e Jacobi** próprios (critério de Euler e o algoritmo
  de reciprocidade), com a **reciprocidade quadrática** conferida
  para todos os primos ímpares `p, q < 200`.
- **Decomposição de primos**: dado `p` e `Q(√d)`, diz se `p`
  **decompõe**, fica **inerte** ou **ramifica**, pelo símbolo de
  Kronecker `(D/p)`. Em `Q(i)`: 5 decompõe (`5 = (2+i)(2−i)`),
  3 é inerte, 2 ramifica. Em `Q(√−5)`: 3 e 7 decompõem, 2 e 5
  ramificam, 11 é inerte.
- **Soma de dois quadrados** pelo algoritmo de Cornacchia:
  `97 = 9² + 4²`; primos `p ≡ 3 (mod 4)` nunca são soma.
- **Cota de Minkowski** de cada corpo quadrático.
- **Número de classe** `h(Q(√d))` contando **formas quadráticas
  binárias reduzidas** de discriminante `D`, implementadas à mão:
  `h(Q(i)) = 1`, `h(Q(√−5)) = 2`, `h(Q(√−21)) = 4`,
  `h(Q(√−163)) = 1`. É o `h = 2` de `Q(√−5)` que explica
  `6 = 2·3 = (1+√−5)(1−√−5)`: sem fatoração única.

Tudo é **exato e determinístico**: inteiros de precisão arbitrária
do GP, nenhum arredondamento além da cota de Minkowski impressa.

<p align="center">
  <img src="assets/grafico.svg" alt="Rede de inteiros de Gauss em quadro-negro, primos circulados a giz" width="760">
</p>

## Demonstração

```
$ ./bin/ara358 demo
ARA 358 — Teoria Algébrica dos Números em PARI/GP
"Inteiros, em corpos maiores."

== Corpos quadráticos Q(sqrt(d)) ==
  Q(sqrt(5)): discriminante = 5, base integral {1, (1+sqrt(5))/2}
  Q(sqrt(-5)): discriminante = -20, base integral {1, sqrt(-5)}
  em Q(sqrt(5)): N(3 + 2*sqrt(5)) = -11, Tr = 6, conjugado = 3 - 2*sqrt(5)

== Equação de Pell x^2 - d*y^2 = 1 ==
  d = 2: x = 3, y = 2  (período 1)
  d = 3: x = 2, y = 1  (período 2)
  d = 5: x = 9, y = 4  (período 1)
  d = 10: x = 19, y = 6  (período 1)
  d = 61: x = 1766319049, y = 226153980  (período 11)

== Legendre, Jacobi e reciprocidade ==
  (2/7) = 1, (3/7) = -1, (-1/13) = 1
  Jacobi (1001/9907) = -1; reciprocidade confere na grade p,q < 200 (testes)

== Decomposição de primos ==
  em Q(i):  5 decompõe (5 = (2+i)(2-i)), 3 inerte, 2 ramifica
    conferido: p=5 -> decompõe, p=3 -> inerte, p=2 -> ramifica
  em Q(sqrt(-5)): p=3 -> decompõe, p=7 -> decompõe, p=5 -> ramifica, p=2 -> ramifica
  soma de dois quadrados: 97 = 9^2 + 4^2; 7 não é soma de dois quadrados

== Número de classe (formas reduzidas) ==
  h(Q(sqrt(-1))) = 1  (cota de Minkowski 1.27)
  h(Q(sqrt(-3))) = 1  (cota de Minkowski 1.10)
  h(Q(sqrt(-5))) = 2  (cota de Minkowski 2.85)
  h(Q(sqrt(-21))) = 4  (cota de Minkowski 5.83)
  h(Q(sqrt(-163))) = 1  (cota de Minkowski 8.13)
  Q(sqrt(-5)) tem classe 2: 6 = 2*3 = (1+sqrt(-5))(1-sqrt(-5))
     sem fatoração única — o ideal (2, 1+sqrt(-5)) não é principal
```

## Comandos

```
./bin/ara358 --version        # ARA 358 1.0.0
./bin/ara358 demo             # demonstração completa
./bin/ara358 pell 61          # menor solução de x^2 - 61*y^2 = 1
./bin/ara358 legendre 2 7     # símbolo de Legendre (2/7)
./bin/ara358 jacobi 1001 9907 # símbolo de Jacobi
./bin/ara358 decomposicao -5 3  # p=3 em Q(sqrt(-5))
./bin/ara358 classe -5        # número de classe e formas reduzidas
./bin/ara358 dois-quadrados 97  # 97 = 9^2 + 4^2
./bin/ara358 minkowski -5     # cota de Minkowski
./bin/ara358 serve            # web local em http://127.0.0.1:3580/
```

## Interface web

`./bin/ara358 serve [--port 3580]` sobe a página em
**quadro-negro verde com giz**: formulário interativo
(`d` e primo `p` → decomposição, consultando a API), tabela dos
primeiros primos em `Q(i)` e `Q(√−5)` preenchida pela API, e a
rede de inteiros de Gauss desenhada pelo código GP. Ouvindo
**só em 127.0.0.1**:

- `/` — a página do quadro;
- `/api/decomposicao?d=-5&p=3` — decomposição de `p` em `Q(√d)`;
- `/api/pell?d=61` — menor solução de Pell;
- `/api/classe?d=-5` — número de classe e cota de Minkowski;
- `/api/grafico.svg` — o gráfico acima.

Parâmetros inválidos respondem **400**, rotas desconhecidas
**404** e métodos diferentes de GET **405**. Como o GP não tem
sockets, um servidor mínimo em Python (`tools/servidor.py`, só
biblioteca padrão) despacha cada rota para o núcleo GP por
subprocesso — a matemática é toda do GP.

## Como rodar

Requer o **PARI/GP**:

```
sudo apt-get install -y pari-gp
./bin/ara358 demo
make test      # roda os testes
make grafico   # regenera assets/grafico.svg
```

O lançador acha o `gp` na variável `$GP`, em `~/pari` (instalação
em home, sem apt global) ou no `PATH`.

## Estrutura

```
bin/ara358            lançador (acha o gp e despacha)
src/main.gp           ponto de entrada
src/nucleo.gp         corpos quadráticos, Pell, Jacobi, formas
src/demo.gp           demonstração determinística
src/cli.gp            comandos e API JSON
src/svg.gp            grafico.svg gerado pelo código (quadro de giz)
src/pagina.html       página web (quadro-negro)
tests/testes.gp       harness próprio de testes
tools/servidor.py     servidor web mínimo (só despacha p/ o GP)
tools/gerar_svg.gp    regenera assets/grafico.svg
tools/make_gifs.py    gera assets/demo.gif e assets/print.png
assets/               logo.svg, grafico.svg, demo.gif, print.png
```

## Licença

MIT — veja [LICENSE](LICENSE). Projeto de **allyxzs**, família ARA.
