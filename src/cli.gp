\\ cli.gp — comandos do ARA 358. O lançador passa comando e argumentos
\\ por variáveis de ambiente (ARA358_CMD, ARA358_A1, ARA358_A2), que é
\\ o jeito portável de conversar com um script GP.

ajuda() =
{
  print("ARA 358 — Teoria Algébrica dos Números em PARI/GP");
  print("Uso: ./bin/ara358 <comando> [argumentos]");
  print("Comandos:");
  print("  --version          mostra a versão");
  print("  demo               demonstração determinística");
  print("  pell [d]           menor solução de x^2 - d*y^2 = 1 (padrão 61)");
  print("  legendre a p       símbolo de Legendre (a/p)");
  print("  jacobi a n         símbolo de Jacobi (a/n)");
  print("  decomposicao d p   p em Q(sqrt(d)): decompõe/inerte/ramifica");
  print("  classe d           número de classe de Q(sqrt(d)), d < 0");
  print("  dois-quadrados p   p = x^2 + y^2, se existir");
  print("  minkowski d        cota de Minkowski de Q(sqrt(d))");
  print("  serve [--port 3580]  interface web em 127.0.0.1");
  return(1);
}

\\ inteiro de uma string, ou [] se inválido
inteiro(s) =
{
  if(s == "", return([]));
  my(v = eval(s));
  if(type(v) != "t_INT", return([]));
  return(v);
}

executar(cmd, a1, a2) =
{
  if(cmd == "--version", print("ARA 358 1.0.0"); return(0));
  if(cmd == "demo", printf("%s", demo_texto()); return(0));
  if(cmd == "pell",
    my(d = if(a1 == "", 61, inteiro(a1)));
    if(d == [] || d <= 0 || issquare(d), return(ajuda()));
    my(s = pell(d), per = periodo_sqrt(d));
    print(Str("x^2 - ", d, "*y^2 = 1: x = ", s[1], ", y = ", s[2]));
    print(Str("menor solução > 1 em Z[sqrt(", d, ")]: ",
      elemento_texto(d, s), " (norma ", norma(d, s), ")"));
    print(Str("período da fração contínua de sqrt(", d, "): ",
      #per, " termo(s)"));
    return(0);
  );
  if(cmd == "legendre",
    my(a = inteiro(a1), p = inteiro(a2));
    if(a == [] || p == [] || !isprime(p) || p == 2, return(ajuda()));
    print(Str("(", a, "/", p, ") = ", legendre(a, p)));
    return(0);
  );
  if(cmd == "jacobi",
    my(a = inteiro(a1), n = inteiro(a2));
    if(a == [] || n == [] || n <= 0 || n % 2 == 0, return(ajuda()));
    print(Str("Jacobi (", a, "/", n, ") = ", jacobi(a, n)));
    return(0);
  );
  if(cmd == "decomposicao",
    my(d = inteiro(a1), p = inteiro(a2));
    if(d == [] || p == [] || d == 0 || d == 1 || !eh_quadrado_livre(d)
       || !isprime(p), return(ajuda()));
    my(rotulo = decomposicao_texto(d, p));
    print(Str("p = ", p, " em Q(sqrt(", d, ")): ", rotulo,
      "  (D = ", discriminante(d), ", (D/p) = ", kronecker_quadr(d, p), ")"));
    return(0);
  );
  if(cmd == "classe",
    my(d = inteiro(a1));
    if(d == [] || d >= 0 || !eh_quadrado_livre(d), return(ajuda()));
    my(formas = formas_reduzidas(discriminante(d)));
    print(Str("h(Q(sqrt(", d, "))) = ", #formas,
      "  (D = ", discriminante(d), ")"));
    for(i = 1, #formas,
      my(f = formas[i]);
      print(Str("  forma ", f[1], "x^2 + ", f[2], "xy + ", f[3], "y^2"));
    );
    return(0);
  );
  if(cmd == "dois-quadrados",
    my(p = inteiro(a1));
    if(p == [] || !isprime(p), return(ajuda()));
    my(s = dois_quadrados(p));
    if(s == [],
      print(Str(p, " não é soma de dois quadrados (p = 3 mod 4)")),
      print(Str(p, " = ", s[1], "^2 + ", s[2], "^2")));
    return(0);
  );
  if(cmd == "minkowski",
    my(d = inteiro(a1));
    if(d == [] || d == 0 || d == 1 || !eh_quadrado_livre(d),
      return(ajuda()));
    print(Str("cota de Minkowski de Q(sqrt(", d, ")): ",
      Strprintf("%.6f", minkowski(d))));
    return(0);
  );
  \\ --- API JSON (usada pelo servidor web mínimo) ---
  if(cmd == "api-decomposicao",
    my(d = inteiro(a1), p = inteiro(a2));
    if(d == [] || p == [] || d == 0 || d == 1 || !eh_quadrado_livre(d)
       || !isprime(p),
      print("{\"erro\":\"use d livre de quadrados (d != 0,1) e p primo\"}");
      return(0);
    );
    printf("{\"d\":%d,\"p\":%d,\"discriminante\":%d,\"kronecker\":%d,\"resultado\":\"%s\"}\n",
      d, p, discriminante(d), kronecker_quadr(d, p), decomposicao(d, p));
    return(0);
  );
  if(cmd == "api-pell",
    my(d = inteiro(a1));
    if(d == [] || d <= 0 || issquare(d) || d > 10000,
      print("{\"erro\":\"use d > 0 não quadrado, d <= 10000\"}");
      return(0);
    );
    my(s = pell(d));
    printf("{\"d\":%d,\"x\":%d,\"y\":%d,\"periodo\":%d}\n",
      d, s[1], s[2], #periodo_sqrt(d));
    return(0);
  );
  if(cmd == "api-classe",
    my(d = inteiro(a1));
    if(d == [] || d >= 0 || !eh_quadrado_livre(d) || d < -10000,
      print("{\"erro\":\"use d < 0 livre de quadrados, d >= -10000\"}");
      return(0);
    );
    printf("{\"d\":%d,\"discriminante\":%d,\"classe\":%d,\"minkowski\":%.6f}\n",
      d, discriminante(d), numero_classe(d), minkowski(d));
    return(0);
  );
  if(cmd == "api-grafico", printf("%s", grafico_svg()); return(0));
  return(ajuda());
}
