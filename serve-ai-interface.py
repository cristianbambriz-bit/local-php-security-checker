#!/usr/bin/env python3
"""
Servidor simple para la interfaz web de IA Local (Ollama)
Ejecutar: python3 serve-ai-interface.py
Luego abre: http://localhost:8000
"""

import http.server
import socketserver
import os
from pathlib import Path

PORT = 8000
SCRIPT_DIR = Path(__file__).parent

class MyHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/' or self.path == '':
            self.path = '/ai-interface.html'
        return super().do_GET()
    
    def end_headers(self):
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', 'Content-Type')
        return super().end_headers()
    
    def log_message(self, format, *args):
        # Añadir colores al log
        print(f"[{self.log_date_time_string()}] {format % args}")

def main():
    os.chdir(SCRIPT_DIR)
    
    with socketserver.TCPServer(("", PORT), MyHTTPRequestHandler) as httpd:
        print("=" * 60)
        print("🤖 Servidor de Interfaz IA Local")
        print("=" * 60)
        print(f"✓ Servidor iniciado en: http://localhost:{PORT}")
        print(f"✓ Abre tu navegador y visita: http://localhost:{PORT}")
        print("\nAsegúrate de que Ollama está funcionando:")
        print("  → En otra terminal: ollama serve")
        print("\nPara descargar modelos:")
        print("  → ollama pull mistral")
        print("  → ollama pull orca-mini")
        print("\nPara detener el servidor: Presiona Ctrl+C")
        print("=" * 60 + "\n")
        
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            print("\n\nServidor detenido.")

if __name__ == "__main__":
    main()
