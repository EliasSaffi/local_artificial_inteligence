from flask import Flask, render_template, request, jsonify
from ollama_manager import OllamaManager

# Instruções de sistema para o modelo
instructions = """
Sempre responda em português brasileiro (pt-BR).
Seja claro, objetivo, apropriada e formal.
"""

# Instancia o manager com essas instruções
ollama_manager = OllamaManager(instructions)

app = Flask(__name__, static_folder="static", template_folder="templates")

@app.route("/")
def home():
    return render_template("index.html")

@app.route("/ask", methods=["POST"])
def ask():
    data = request.get_json()
    pergunta_texto = data.get("question", "").strip()
    # monta o prompt no formato que você costuma usar
    pergunta = f"""
{pergunta_texto}
"""
    # chama sua função original
    resposta = ollama_manager.ask_ollama(pergunta)
    
    # limpa memória após resposta
    ollama_manager.limpa_memoria()
    
    return jsonify({"answer": resposta})

if __name__ == "__main__":
    app.run(debug=True)
