import json
import requests
import gc
import os

class OllamaManager:
    """Handle calls to Ollama (local LLM API)"""

    def __init__(
        self,
        system_instructions: str,
        host: str = "http://localhost:11434",
        model: str = "llama2:13b"
    ):
        """
        :param system_instructions: texto enviado como `role=system`
        :param host: URL do servidor Ollama (padrão localhost:11434)
        :param model: nome exato do modelo (veja em `ollama list`)
        """
        self.host = host.rstrip("/")
        self.model = model
        self.system_instructions = system_instructions

    def ask_ollama(self, message: str) -> str:
        """
        Envia a prompt para a IA local e retorna a resposta completa.
        """
        url = f"{self.host}/api/generate"
        payload = {
            "model": self.model,
            "prompt": f"{self.system_instructions}\n\nUsuário: {message}\nAssistente (responda em português brasileiro):",
            "stream": False,
            "keep_alive": "24h",
            "options": {
                "temperature": 0.7,
                "top_p": 0.9,
                "num_ctx": 4096,
                "num_thread": 1,
                "num_gpu": 1,
                "main_gpu": 0,
                "split_mode": 0,
                "tensor_split": None,
                "rope_frequency_base": 10000.0,
                "rope_frequency_scale": 1.0
            }
        }

        try:
            resp = requests.post(url, json=payload)
            resp.raise_for_status()
            data = resp.json()
            return data["response"]
        except requests.exceptions.RequestException as e:
            raise RuntimeError(f"Erro na comunicação com Ollama: {e}")
        except (KeyError, IndexError, json.JSONDecodeError) as e:
            raise RuntimeError(f"Resposta inesperada do servidor Ollama: {e}")
    
    def limpa_memoria(self):
        """
        Limpa memória RAM e VRAM da GPU após cada resposta
        """
        try:
            # Limpeza de memória RAM Python
            gc.collect()
            
            # Força limpeza de cache do sistema (Windows)
            os.system('echo 3 > /proc/sys/vm/drop_caches 2>nul')
            
            # Limpa cache do Ollama via API
            requests.post(f"{self.host}/api/generate", 
                         json={"model": self.model, "prompt": "", "keep_alive": "0s"}, 
                         timeout=5)
        except:
            pass  # Ignora erros de limpeza
