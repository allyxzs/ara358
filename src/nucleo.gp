\\ nucleo.gp — núcleo matemático do ARA 358 (teoria algébrica dos números).
\\ A aritmética é implementada aqui, à mão, em GP; as funções prontas do
\\ PARI (kronecker, qfbclassno) só aparecem nos testes, como conferência.
\\ Convenção: elemento de Q(sqrt(d)) é o par [a, b] = a + b*sqrt(d),
\\ com a, b inteiros (ou racionais) e d livre de quadrados, d != 0, 1.

\\ ---------- utilidades ----------

eh_quadrado_livre(d) =
{
  my(f = factor(abs(d)));
  for(i = 1, matsize(f)[1], if(f[i,2] > 1, return(0)));
  return(1);
}

\\ Discriminante fundamental do corpo quadrático Q(sqrt(d)).
discriminante(d) = if(d % 4 == 1, d, 4*d);

\\ Base integral: {1, (1+sqrt(d))/2} se d = 1 (mod 4), senão {1, sqrt(d)}.
base_integral(d) =
{
  if(d % 4 == 1,
    return(Str("{1, (1+sqrt(", d, "))/2}")),
    return(Str("{1, sqrt(", d, ")}")));
}

\\ ---------- aritmética em Q(sqrt(d)) ----------

norma(d, z) = z[1]^2 - d*z[2]^2;
traco(z) = 2*z[1];
conjugado(z) = [z[1], -z[2]];
soma(z, w) = [z[1] + w[1], z[2] + w[2]];
produto(d, z, w) = [z[1]*w[1] + d*z[2]*w[2], z[1]*w[2] + z[2]*w[1]];

\\ Texto de a + b*sqrt(d), com os sinais arrumados.
elemento_texto(d, z) =
{
  my(a = z[1], b = z[2]);
  if(b == 0, return(Str(a)));
  my(termo = if(abs(b) == 1, Str("sqrt(", d, ")"),
                Str(abs(b), "*sqrt(", d, ")")));
  if(a == 0, return(if(b < 0, Str("-", termo), termo)));
  return(Str(a, if(b < 0, " - ", " + "), termo));
}

\\ ---------- Legendre e Jacobi, à mão ----------

\\ Símbolo de Legendre (a/p), p primo ímpar, pelo critério de Euler.
legendre(a, p) =
{
  my(r = lift(Mod(a, p)^((p - 1)/2)));
  if(r == p - 1, return(-1));
  return(r);
}

\\ Símbolo de Jacobi (a/n), n ímpar positivo, pelo algoritmo clássico
\\ (redução, fatores 2, reciprocidade) — sem chamar kronecker().
jacobi(a, n) =
{
  if(n == 1, return(1));
  a = a % n;
  my(t = 1);
  while(a != 0,
    while(a % 2 == 0,
      a /= 2;
      my(r = n % 8);
      if(r == 3 || r == 5, t = -t);
    );
    \\ reciprocidade quadrática
    if(a % 4 == 3 && n % 4 == 3, t = -t);
    my(tmp = a); a = n % a; n = tmp;
  );
  if(n == 1, return(t), return(0));
}

\\ Símbolo de Kronecker (D/p) para D discriminante fundamental e p primo:
\\ é ele que decide a decomposição de p no corpo quadrático.
kronecker_quadr(d, p) =
{
  my(D = discriminante(d));
  if(D % p == 0, return(0));
  if(p == 2,
    my(r = D % 8);
    if(r == 1 || r == 7, return(1));
    if(r == 3 || r == 5, return(-1));
    return(0);
  );
  return(legendre(D, p));
}

\\ "decompõe" | "inerte" | "ramifica" para o primo p em Q(sqrt(d)).
decomposicao(d, p) =
{
  my(k = kronecker_quadr(d, p));
  if(k == 0, return("ramifica"));
  if(k == 1, return("decompoe"));
  return("inerte");
}

decomposicao_texto(d, p) =
{
  my(r = decomposicao(d, p));
  if(r == "decompoe", return("decompõe"));
  return(r);
}

\\ ---------- fração contínua de sqrt(d) e equação de Pell ----------

\\ Período da fração contínua de sqrt(d), d > 0 não quadrado.
periodo_sqrt(d) =
{
  my(a0 = floor(sqrt(d)), m = 0, den = 1, a = a0, per = []);
  while(a != 2*a0,
    m = den*a - m;
    den = (d - m^2)/den;
    a = floor((a0 + m)/den);
    per = concat(per, [a]);
  );
  return(per);
}

\\ Menor solução x + y*sqrt(d) > 1 de x^2 - d*y^2 = 1 (Pell), via
\\ convergentes da fração contínua. Devolve [x, y].
pell(d) =
{
  my(a0 = floor(sqrt(d)), per = periodo_sqrt(d), L = #per);
  \\ período par: convergente L-1; período ímpar: convergente 2L-1
  my(alvo = if(L % 2 == 0, L - 1, 2*L - 1));
  my(pm2 = 1, pm1 = a0, qm2 = 0, qm1 = 1);
  if(alvo == 0, return([a0, 1]));
  for(i = 1, alvo,
    my(a = per[(i - 1) % L + 1]);
    my(p = a*pm1 + pm2, q = a*qm1 + qm2);
    pm2 = pm1; pm1 = p; qm2 = qm1; qm1 = q;
  );
  return([pm1, qm1]);
}

\\ ---------- soma de dois quadrados (Cornacchia) ----------

\\ p primo: devolve [x, y] com x^2 + y^2 = p, ou [] se impossível.
dois_quadrados(p) =
{
  if(p == 2, return([1, 1]));
  if(p % 4 != 1, return([]));
  \\ raiz de -1 mod p: g^((p-1)/4) para g não-resíduo; tenta g = 2, 3, ...
  my(r = 0);
  for(g = 2, p - 1,
    if(legendre(g, p) == -1,
      r = lift(Mod(g, p)^((p - 1)/4));
      break;
    );
  );
  \\ algoritmo de Cornacchia: Euclides a partir de (p, r)
  my(a = p, b = r);
  while(b^2 > p,
    my(tmp = a % b); a = b; b = tmp;
  );
  my(resto = p - b^2);
  if(issquare(resto), return([b, sqrtint(resto)]));
  return([]);
}

\\ ---------- cota de Minkowski ----------

\\ Todo ideal de classes contém um ideal de norma <= cota.
\\ n = 2: real -> sqrt(D)/2; imaginário -> (2/pi)*sqrt(|D|).
minkowski(d) =
{
  my(D = discriminante(d));
  if(d > 0, return(sqrt(D)/2));
  return(2/Pi*sqrt(abs(D)));
}

\\ ---------- número de classe via formas reduzidas ----------

\\ Formas quadráticas binárias positivas reduzidas de discriminante
\\ D < 0: b^2 - 4ac = D, |b| <= a <= c, e b >= 0 se |b| = a ou a = c.
\\ Devolve vetor de [a, b, c]; o tamanho é o número de classe h(D).
formas_reduzidas(D) =
{
  my(formas = [], bmax = floor(sqrt(abs(D)/3)));
  for(b = -bmax, bmax,
    if((b^2 - D) % 4 != 0, next);
    my(ac = (b^2 - D)/4);
    for(a = 1, ac,
      if(ac % a != 0, next);
      my(c = ac/a);
      if(abs(b) > a || a > c, next);
      if((abs(b) == a || a == c) && b < 0, next);
      formas = concat(formas, [[a, b, c]]);
    );
  );
  return(formas);
}

numero_classe(d) = #formas_reduzidas(discriminante(d));

\\ ---------- inteiros de Gauss (para o gráfico) ----------

\\ a + bi é primo de Gauss? (norma prima, ou eixo com p = 3 mod 4)
primo_gauss(a, b) =
{
  if(a == 0 && b == 0, return(0));
  my(n = a^2 + b^2);
  if(isprime(n), return(1));
  if((a == 0 || b == 0) && isprime(abs(a) + abs(b))
     && (abs(a) + abs(b)) % 4 == 3, return(1));
  return(0);
}
