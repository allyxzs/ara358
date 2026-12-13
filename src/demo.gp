\\ demo.gp — demonstração determinística do ARA 358.

demo_texto() =
{
  my(l = []);
  l = concat(l, ["ARA 358 — Teoria Algébrica dos Números em PARI/GP"]);
  l = concat(l, ["\"Inteiros, em corpos maiores.\""]);
  l = concat(l, [""]);

  l = concat(l, ["== Corpos quadráticos Q(sqrt(d)) =="]);
  l = concat(l, [Str("  Q(sqrt(5)): discriminante = ", discriminante(5),
    ", base integral ", base_integral(5))]);
  l = concat(l, [Str("  Q(sqrt(-5)): discriminante = ", discriminante(-5),
    ", base integral ", base_integral(-5))]);
  my(z = [3, 2]);
  l = concat(l, [Str("  em Q(sqrt(5)): N(", elemento_texto(5, z), ") = ",
    norma(5, z), ", Tr = ", traco(z),
    ", conjugado = ", elemento_texto(5, conjugado(z)))]);
  l = concat(l, [""]);

  l = concat(l, ["== Equação de Pell x^2 - d*y^2 = 1 =="]);
  foreach([2, 3, 5, 10, 61], d,
    my(s = pell(d));
    l = concat(l, [Str("  d = ", d, ": x = ", s[1], ", y = ", s[2],
      "  (período ", #periodo_sqrt(d), ")")]);
  );
  l = concat(l, [""]);

  l = concat(l, ["== Legendre, Jacobi e reciprocidade =="]);
  l = concat(l, [Str("  (2/7) = ", legendre(2, 7), ", (3/7) = ",
    legendre(3, 7), ", (-1/13) = ", legendre(-1, 13))]);
  l = concat(l, [Str("  Jacobi (1001/9907) = ", jacobi(1001, 9907),
    "; reciprocidade confere na grade p,q < 200 (testes)")]);
  l = concat(l, [""]);

  l = concat(l, ["== Decomposição de primos =="]);
  l = concat(l, ["  em Q(i):  5 decompõe (5 = (2+i)(2-i)), 3 inerte, 2 ramifica"]);
  l = concat(l, [Str("    conferido: p=5 -> ", decomposicao_texto(-1, 5),
    ", p=3 -> ", decomposicao_texto(-1, 3), ", p=2 -> ", decomposicao_texto(-1, 2))]);
  l = concat(l, [Str("  em Q(sqrt(-5)): p=3 -> ", decomposicao_texto(-5, 3),
    ", p=7 -> ", decomposicao_texto(-5, 7), ", p=5 -> ", decomposicao_texto(-5, 5),
    ", p=2 -> ", decomposicao_texto(-5, 2))]);
  my(s = dois_quadrados(97));
  l = concat(l, [Str("  soma de dois quadrados: 97 = ", s[1], "^2 + ",
    s[2], "^2; 7 não é soma de dois quadrados")]);
  l = concat(l, [""]);

  l = concat(l, ["== Número de classe (formas reduzidas) =="]);
  foreach([-1, -3, -5, -21, -163], d,
    l = concat(l, [Str("  h(Q(sqrt(", d, "))) = ", numero_classe(d),
      "  (cota de Minkowski ", Strprintf("%.2f", minkowski(d)), ")")]);
  );
  l = concat(l, ["  Q(sqrt(-5)) tem classe 2: 6 = 2*3 = (1+sqrt(-5))(1-sqrt(-5))"]);
  l = concat(l, ["     sem fatoração única — o ideal (2, 1+sqrt(-5)) não é principal"]);
  return(Str(strjoin(l, "\n"), "\n"));
}
