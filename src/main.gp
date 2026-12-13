\\ Linguagem principal: PARI/GP.
\\ ARA 358 — Teoria Algébrica dos Números em PARI/GP.
\\ "Inteiros, em corpos maiores."
\\ Agente da família ARA, de allyxzs. Só PARI/GP padrão.

{
  my(raiz = getenv("ARA358_RAIZ"));
  if(raiz == "", raiz = ".");
  read(Str(raiz, "/src/nucleo.gp"));
  read(Str(raiz, "/src/demo.gp"));
  read(Str(raiz, "/src/svg.gp"));
  read(Str(raiz, "/src/cli.gp"));
  my(codigo = executar(getenv("ARA358_CMD"), getenv("ARA358_A1"),
                       getenv("ARA358_A2")));
  quit(codigo);
}
