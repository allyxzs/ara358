\\ gerar_svg.gp — regenera assets/grafico.svg a partir do código.
\\ Rode com `make grafico`; o CI regenera e confere com git diff.

{
  my(raiz = getenv("ARA358_RAIZ"));
  if(raiz == "", raiz = ".");
  read(Str(raiz, "/src/nucleo.gp"));
  read(Str(raiz, "/src/svg.gp"));
  system(Str("rm -f ", raiz, "/assets/grafico.svg"));
  write1(Str(raiz, "/assets/grafico.svg"), grafico_svg());
  print("assets/grafico.svg regenerado.");
}
