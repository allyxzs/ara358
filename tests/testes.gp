\\ testes.gp — harness próprio do ARA 358 (sem framework externo).
\\ Rode com `make test`. Sai com 0 se tudo passar, 1 se algo falhar.
\\ As funções prontas do PARI (kronecker, qfbclassno) aparecem só aqui,
\\ como conferência independente da implementação à mão.

total = 0; falhas = 0;
verifica(descricao, condicao) =
{
  total++;
  if(!condicao, falhas++; print(Str("FALHOU: ", descricao)));
};
igual(descricao, obtido, esperado) =
{
  verifica(Str(descricao, " (obtido=", obtido, ", esperado=", esperado, ")"),
           obtido == esperado);
};

{
my(raiz = getenv("ARA358_RAIZ"));
if(raiz == "", raiz = ".");
read(Str(raiz, "/src/nucleo.gp"));
read(Str(raiz, "/src/demo.gp"));
read(Str(raiz, "/src/svg.gp"));

\\ --- discriminante e base integral ---
igual("D(Q(i)) = -4", discriminante(-1), -4);
igual("D(Q(sqrt(-5))) = -20", discriminante(-5), -20);
igual("D(Q(sqrt(5))) = 5", discriminante(5), 5);
igual("D(Q(sqrt(2))) = 8", discriminante(2), 8);
igual("D(Q(sqrt(-3))) = -3", discriminante(-3), -3);
igual("D(Q(sqrt(13))) = 13", discriminante(13), 13);
verifica("base integral d=5 tem (1+sqrt)/2",
  base_integral(5) == "{1, (1+sqrt(5))/2}");
verifica("base integral d=-5 é {1, sqrt}",
  base_integral(-5) == "{1, sqrt(-5)}");
verifica("6 não é livre de quadrados", !eh_quadrado_livre(12));
verifica("-5 é livre de quadrados", eh_quadrado_livre(-5));

\\ --- aritmética em Q(sqrt(d)) ---
igual("N(3+2sqrt5) = 9-20", norma(5, [3, 2]), -11);
igual("N(1+sqrt(-5)) = 6", norma(-5, [1, 1]), 6);
igual("N(2+i) = 5", norma(-1, [2, 1]), 5);
igual("Tr(3+2sqrt5) = 6", traco([3, 2]), 6);
verifica("conjugado", conjugado([3, 2]) == [3, -2]);
verifica("produto (1+sqrt(-5))(1-sqrt(-5)) = 6",
  produto(-5, [1, 1], [1, -1]) == [6, 0]);
verifica("N multiplicativa em Q(sqrt(7))",
  norma(7, produto(7, [2, 3], [5, -1]))
    == norma(7, [2, 3]) * norma(7, [5, -1]));
verifica("texto 3 + 2*sqrt(5)",
  elemento_texto(5, [3, 2]) == "3 + 2*sqrt(5)");
verifica("texto sqrt(-5)", elemento_texto(-5, [0, 1]) == "sqrt(-5)");

\\ --- Legendre / Jacobi / reciprocidade ---
igual("(2/7) = 1", legendre(2, 7), 1);
igual("(3/7) = -1", legendre(3, 7), -1);
igual("(-1/13) = 1", legendre(-1, 13), 1);
igual("(-1/7) = -1", legendre(-1, 7), -1);
igual("(5/5) = 0", legendre(5, 5), 0);
igual("Jacobi (1001/9907) = -1", jacobi(1001, 9907), -1);
igual("Jacobi (19/45) = 1", jacobi(19, 45), 1);
\\ grade: jacobi confere com kronecker do PARI
my(ok = 1);
for(n = 3, 99, if(n % 2 == 1,
  for(a = -50, 50, if(jacobi(a, n) != kronecker(a, n), ok = 0))));
verifica("jacobi == kronecker (PARI) na grade", ok);
\\ reciprocidade quadrática na grade de primos ímpares distintos
ok = 1;
forprime(p = 3, 199, forprime(q = 3, 199, if(p != q,
  my(esperado = if(p % 4 == 3 && q % 4 == 3, -1, 1));
  if(legendre(p, q) * legendre(q, p) != esperado, ok = 0);
)));
verifica("reciprocidade quadrática p,q < 200", ok);
\\ lei suplementar do 2
ok = 1;
forprime(p = 3, 199,
  my(esperado = if(p % 8 == 1 || p % 8 == 7, 1, -1));
  if(legendre(2, p) != esperado, ok = 0);
);
verifica("(2/p) pela classe mod 8, p < 200", ok);

\\ --- decomposição de primos ---
verifica("5 decompõe em Q(i)", decomposicao(-1, 5) == "decompoe");
verifica("3 inerte em Q(i)", decomposicao(-1, 3) == "inerte");
verifica("2 ramifica em Q(i)", decomposicao(-1, 2) == "ramifica");
verifica("13 decompõe em Q(i)", decomposicao(-1, 13) == "decompoe");
verifica("7 inerte em Q(i)", decomposicao(-1, 7) == "inerte");
verifica("3 decompõe em Q(sqrt(-5))", decomposicao(-5, 3) == "decompoe");
verifica("7 decompõe em Q(sqrt(-5))", decomposicao(-5, 7) == "decompoe");
verifica("5 ramifica em Q(sqrt(-5))", decomposicao(-5, 5) == "ramifica");
verifica("2 ramifica em Q(sqrt(-5))", decomposicao(-5, 2) == "ramifica");
verifica("11 inerte em Q(sqrt(-5))", decomposicao(-5, 11) == "inerte");
\\ conferência com kronecker(D, p) do PARI em grade
ok = 1;
foreach([-1, -5, -3, 2, 5, 13, -21], d,
  forprime(p = 2, 97,
    if(kronecker_quadr(d, p) != kronecker(discriminante(d), p), ok = 0)));
verifica("(D/p) == kronecker do PARI na grade", ok);

\\ --- Pell e fração contínua ---
verifica("período sqrt(2) = [2]", periodo_sqrt(2) == [2]);
verifica("período sqrt(3) = [1,2]", periodo_sqrt(3) == [1, 2]);
igual("período sqrt(61) tem 11 termos", #periodo_sqrt(61), 11);
\\ nota: 1+sqrt(2) tem norma -1; a menor solução de Pell é 3+2sqrt(2)
verifica("Pell d=2 = (3,2)", pell(2) == [3, 2]);
verifica("Pell d=3 = (2,1)", pell(3) == [2, 1]);
verifica("Pell d=5 = (9,4) em Z[sqrt5]", pell(5) == [9, 4]);
verifica("Pell d=10 = (19,6)", pell(10) == [19, 6]);
verifica("Pell d=61 âncora", pell(61) == [1766319049, 226153980]);
ok = 1;
for(d = 2, 60, if(!issquare(d),
  my(s = pell(d));
  if(s[1]^2 - d*s[2]^2 != 1, ok = 0)));
verifica("Pell satisfaz a equação para d <= 60", ok);

\\ --- soma de dois quadrados ---
verifica("5 = 1+4", dois_quadrados(5) == [1, 2] || dois_quadrados(5) == [2, 1]);
my(s97 = dois_quadrados(97));
igual("97 = x^2+y^2", s97[1]^2 + s97[2]^2, 97);
verifica("7 não é soma de dois quadrados", dois_quadrados(7) == []);
verifica("3 não é soma de dois quadrados", dois_quadrados(3) == []);
ok = 1;
forprime(p = 2, 500,
  my(s = dois_quadrados(p));
  if(p == 2 || p % 4 == 1,
    if(s == [] || s[1]^2 + s[2]^2 != p, ok = 0),
    if(s != [], ok = 0)));
verifica("dois quadrados sse p=2 ou p=1 mod 4, p < 500", ok);

\\ --- Minkowski ---
verifica("Minkowski Q(i) = 4/pi",
  abs(minkowski(-1) - 4/Pi) < 1e-12);
verifica("Minkowski Q(sqrt(-5)) = 2/pi*sqrt(20)",
  abs(minkowski(-5) - 2/Pi*sqrt(20)) < 1e-12);
verifica("Minkowski Q(sqrt(5)) = sqrt(5)/2",
  abs(minkowski(5) - sqrt(5)/2) < 1e-12);
verifica("cota de Q(i) < 2 (classe 1 de imediato)", minkowski(-1) < 2);

\\ --- número de classe por formas reduzidas ---
igual("h(Q(i)) = 1", numero_classe(-1), 1);
igual("h(Q(sqrt(-3))) = 1", numero_classe(-3), 1);
igual("h(Q(sqrt(-5))) = 2", numero_classe(-5), 2);
igual("h(Q(sqrt(-21))) = 4", numero_classe(-21), 4);
igual("h(Q(sqrt(-163))) = 1", numero_classe(-163), 1);
my(formas = formas_reduzidas(-20));
igual("formas de D=-20: 2", #formas, 2);
verifica("forma principal x^2+5y^2 presente",
  formas[1] == [1, 0, 5] || formas[2] == [1, 0, 5]);
verifica("forma 2x^2+2xy+3y^2 presente",
  formas[1] == [2, 2, 3] || formas[2] == [2, 2, 3]);
\\ conferência com qfbclassno do PARI
ok = 1;
for(d = -200, -1, if(eh_quadrado_livre(d),
  if(numero_classe(d) != qfbclassno(discriminante(d)), ok = 0)));
verifica("h == qfbclassno (PARI) para -200 <= d < 0", ok);

\\ --- primos de Gauss ---
verifica("2+i primo de Gauss", primo_gauss(2, 1));
verifica("3 primo de Gauss (eixo, 3 mod 4)", primo_gauss(3, 0));
verifica("5 não é primo de Gauss", !primo_gauss(5, 0));
verifica("1+i primo de Gauss", primo_gauss(1, 1));
verifica("4+0i não é primo", !primo_gauss(4, 0));
verifica("unidade não é primo", !primo_gauss(1, 0));

\\ --- grafico e demo determinísticos ---
my(g = grafico_svg());
verifica("grafico começa com <svg", #strsplit(g, "<svg") > 1);
verifica("grafico termina com </svg> e quebra de linha",
  #strsplit(g, "</svg>\n") > 1);
verifica("grafico determinístico", g == grafico_svg());
system("rm -f /tmp/ara358-grafico-teste.svg");
write1("/tmp/ara358-grafico-teste.svg", g);
verifica("assets/grafico.svg é byte a byte o gerador",
  system(Str("cmp -s /tmp/ara358-grafico-teste.svg ",
             raiz, "/assets/grafico.svg")) == 0);
my(demo = demo_texto());
verifica("demo menciona ARA 358", #strsplit(demo, "ARA 358") > 1);
verifica("demo menciona Pell 61", #strsplit(demo, "1766319049") > 1);
verifica("demo determinístico", demo == demo_texto());

print(Str(total - falhas, "/", total, " testes passaram"));
if(falhas > 0, print(Str(falhas, " falha(s)!")); quit(1));
quit(0);
}
