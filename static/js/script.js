const inputEl = document.getElementById("message-input");
const sendBtn = document.getElementById("send-button");
const chatContainer = document.getElementById("chat-container");

sendBtn.addEventListener("click", sendMessage);
inputEl.addEventListener("keydown", e => {
  if (e.key === "Enter") sendMessage();
});

function sendMessage() {
  const question = inputEl.value.trim();
  if (!question) return;
  appendMessage(question, "question");
  inputEl.value = "";

  fetch("/ask", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ question }),
  })
    .then(res => res.json())
    .then(data => appendMessage(data.answer, "answer"))
    .catch(err => appendMessage("Erro: " + err.message, "answer"));
}

function appendMessage(text, type) {
  const msg = document.createElement("div");
  msg.className = "message " + type;
  msg.textContent = text;
  chatContainer.appendChild(msg);
  chatContainer.scrollTop = chatContainer.scrollHeight;
}
