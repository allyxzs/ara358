#!/usr/bin/env python3
"""Servidor web mínimo do ARA 358 (só 127.0.0.1).

O GP não tem sockets; este arquivo só despacha: serve a página e, nas
rotas /api/*, chama o núcleo GP por subprocesso e devolve o JSON/SVG
que ele imprimir. Nenhuma matemática mora aqui.
"""
import os
import subprocess
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import urlparse, parse_qs

RAIZ = os.environ.get("ARA358_RAIZ", ".")
GP = os.environ.get("GP", "gp")
ROTAS = {"/api/decomposicao": "api-decomposicao",
         "/api/pell": "api-pell", "/api/classe": "api-classe"}


def chamar_gp(cmd, a1="", a2=""):
    env = dict(os.environ, ARA358_RAIZ=RAIZ, ARA358_CMD=cmd,
               ARA358_A1=a1, ARA358_A2=a2)
    r = subprocess.run([GP, "-q", os.path.join(RAIZ, "src/main.gp")],
                       capture_output=True, text=True, encoding="utf-8",
                       env=env, timeout=30)
    return r.stdout


class Atendente(BaseHTTPRequestHandler):
    def responder(self, codigo, tipo, corpo):
        dados = corpo.encode("utf-8")
        self.send_response(codigo)
        self.send_header("Content-Type", tipo)
        self.send_header("Content-Length", str(len(dados)))
        self.end_headers()
        self.wfile.write(dados)

    def erro(self, codigo, msg):
        self.responder(codigo, "application/json; charset=utf-8",
                       '{"erro":"%s"}\n' % msg)

    def do_GET(self):
        u = urlparse(self.path)
        q = parse_qs(u.query)
        if u.path == "/":
            with open(os.path.join(RAIZ, "src/pagina.html"),
                      encoding="utf-8") as f:
                self.responder(200, "text/html; charset=utf-8", f.read())
        elif u.path == "/api/grafico.svg":
            self.responder(200, "image/svg+xml; charset=utf-8",
                           chamar_gp("api-grafico"))
        elif u.path in ROTAS:
            saida = chamar_gp(ROTAS[u.path], q.get("d", [""])[0],
                              q.get("p", [""])[0])
            codigo = 400 if '"erro"' in saida else 200
            self.responder(codigo, "application/json; charset=utf-8", saida)
        else:
            self.erro(404, "rota não encontrada: " + u.path)

    def _metodo(self):
        self.erro(405, "método não permitido")

    do_POST = do_PUT = do_DELETE = do_PATCH = _metodo

    def log_message(self, *args):
        pass


if __name__ == "__main__":
    porta = int(sys.argv[1]) if len(sys.argv) > 1 else 3580
    print("ARA 358 ouvindo em http://127.0.0.1:%d/ (Ctrl+C para parar)" % porta)
    HTTPServer(("127.0.0.1", porta), Atendente).serve_forever()
