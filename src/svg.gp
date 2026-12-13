\\ svg.gp — grafico.svg gerado pelo código GP (determinístico).
\\ Identidade: quadro-negro verde com giz. Rede de inteiros de Gauss
\\ de -6..6; primos de Gauss circulados a giz amarelo, eixos desenhados
\\ à mão (segmentos curtos com leve desvio, como traço de giz).

grafico_svg() =
{
  my(sb = "");
  \\ quadro
  sb = Str(sb, "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"760\" height=\"420\" viewBox=\"0 0 760 420\">\n");
  sb = Str(sb, "  <rect width=\"760\" height=\"420\" fill=\"#21402f\"/>\n");
  sb = Str(sb, "  <rect x=\"14\" y=\"14\" width=\"732\" height=\"392\" fill=\"none\" stroke=\"#e8e3d0\" stroke-width=\"1.5\" opacity=\"0.55\"/>\n");
  sb = Str(sb, "  <text x=\"46\" y=\"58\" fill=\"#f2efe4\" font-family=\"Georgia, serif\" font-style=\"italic\" font-size=\"25\">Inteiros de Gauss</text>\n");
  sb = Str(sb, "  <path d=\"M46 68 q60 5 128 1 t120 -2\" fill=\"none\" stroke=\"#e8e3d0\" stroke-width=\"2\" opacity=\"0.8\"/>\n");
  sb = Str(sb, "  <text x=\"46\" y=\"92\" fill=\"#cfd8c8\" font-family=\"Georgia, serif\" font-size=\"14\">a + bi, com -6 &lt;= a, b &lt;= 6; circulados a giz amarelo: os primos</text>\n");

  \\ rede: centro (300, 250), passo 24
  my(cx = 300, cy = 250, passo = 24);
  \\ eixos à mão: dois segmentos com desvio de 1px no meio
  sb = Str(sb, Strprintf("  <path d=\"M%d %d L%d %d L%d %d\" fill=\"none\" stroke=\"#e8e3d0\" stroke-width=\"1.6\" opacity=\"0.75\"/>\n",
    cx - 7*passo, cy + 1, cx, cy - 1, cx + 7*passo, cy));
  sb = Str(sb, Strprintf("  <path d=\"M%d %d L%d %d L%d %d\" fill=\"none\" stroke=\"#e8e3d0\" stroke-width=\"1.6\" opacity=\"0.75\"/>\n",
    cx + 1, cy + 7*passo, cx - 1, cy, cx, cy - 7*passo));
  sb = Str(sb, Strprintf("  <text x=\"%d\" y=\"%d\" fill=\"#e8e3d0\" font-family=\"Georgia, serif\" font-style=\"italic\" font-size=\"15\">Re</text>\n",
    cx + 7*passo + 4, cy + 5));
  sb = Str(sb, Strprintf("  <text x=\"%d\" y=\"%d\" fill=\"#e8e3d0\" font-family=\"Georgia, serif\" font-style=\"italic\" font-size=\"15\">Im</text>\n",
    cx + 6, cy - 7*passo - 6));

  for(a = -6, 6,
    for(b = -6, 6,
      my(x = cx + a*passo, y = cy - b*passo);
      if(primo_gauss(a, b),
        \\ círculo de giz levemente irregular (raio varia com a, b)
        my(r = 8 + ((a + 2*b) % 3));
        sb = Str(sb, Strprintf("  <circle cx=\"%d\" cy=\"%d\" r=\"%d\" fill=\"none\" stroke=\"#e9d27a\" stroke-width=\"2\" opacity=\"0.9\"/>\n", x, y, r));
        sb = Str(sb, Strprintf("  <circle cx=\"%d\" cy=\"%d\" r=\"2.6\" fill=\"#f2efe4\"/>\n", x, y));
      ,
        sb = Str(sb, Strprintf("  <circle cx=\"%d\" cy=\"%d\" r=\"2\" fill=\"#9db3a4\" opacity=\"0.8\"/>\n", x, y));
      );
    );
  );

  \\ anotações à direita, como margem de quadro
  sb = Str(sb, "  <text x=\"520\" y=\"150\" fill=\"#f2efe4\" font-family=\"Georgia, serif\" font-size=\"15\">5 = (2+i)(2-i)</text>\n");
  sb = Str(sb, "  <text x=\"520\" y=\"176\" fill=\"#cfd8c8\" font-family=\"Georgia, serif\" font-size=\"14\">decompõe em Q(i)</text>\n");
  sb = Str(sb, "  <text x=\"520\" y=\"214\" fill=\"#f2efe4\" font-family=\"Georgia, serif\" font-size=\"15\">3 continua primo</text>\n");
  sb = Str(sb, "  <text x=\"520\" y=\"240\" fill=\"#cfd8c8\" font-family=\"Georgia, serif\" font-size=\"14\">inerte: 3 = 3 (mod 4)</text>\n");
  sb = Str(sb, "  <text x=\"520\" y=\"278\" fill=\"#f2efe4\" font-family=\"Georgia, serif\" font-size=\"15\">2 = -i(1+i)^2</text>\n");
  sb = Str(sb, "  <text x=\"520\" y=\"304\" fill=\"#cfd8c8\" font-family=\"Georgia, serif\" font-size=\"14\">ramifica</text>\n");
  sb = Str(sb, "  <path d=\"M520 322 q55 4 118 0 t96 -2\" fill=\"none\" stroke=\"#e9d27a\" stroke-width=\"2\" opacity=\"0.85\"/>\n");
  sb = Str(sb, "  <text x=\"520\" y=\"348\" fill=\"#cfd8c8\" font-family=\"Georgia, serif\" font-style=\"italic\" font-size=\"14\">p decompõe sse p = 1 (mod 4)</text>\n");
  sb = Str(sb, "  <text x=\"46\" y=\"398\" fill=\"#9db3a4\" font-family=\"Georgia, serif\" font-size=\"13\">ARA 358 — Teoria Algébrica dos Números em PARI/GP</text>\n");
  sb = Str(sb, "</svg>\n");
  return(sb);
}
