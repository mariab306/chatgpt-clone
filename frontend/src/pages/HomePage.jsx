import { useState, useEffect } from "react";
import {
  getAllConversations,
  getConversationById,
  createConversation,
  sendMessageToConversation,
  deleteConversation
} from "../services/api";

function HomePage() {
  const [conversations, setConversations] = useState([]);
  const [conversationId, setConversationId] = useState(null);
  const [messages, setMessages] = useState([]);
  const [input, setInput] = useState("");
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");

  const loadHistory = async () => {
    try {
      const data = await getAllConversations();
      setConversations(data.conversations);
    } catch (err) {
      setError(err.message);
    }
  };

  useEffect(() => {
    loadHistory();
  }, []);

  const handleSelectConversation = async (id) => {
    setError("");
    try {
      const data = await getConversationById(id);
      setConversationId(id);
      setMessages(data.messages);
    } catch (err) {
      setError(err.message);
    }
  };

  const handleDeleteConversation = async (id) => {
    setError("");
    try {
      await deleteConversation(id);
      if (conversationId === id) {
        setConversationId(null);
        setMessages([]);
      }
      loadHistory();
    } catch (err) {
      setError(err.message);
    }
  };

  const handleNewConversation = () => {
    setConversationId(null);
    setMessages([]);
    setInput("");
    setError("");
  };

  const handleSend = async (e) => {
    e.preventDefault();
    const trimmed = input.trim();
    if (!trimmed || loading) return;

    setLoading(true);
    setError("");
    setInput("");

    const optimisticUserMessage = { role: "user", content: trimmed };
    setMessages((prev) => [...prev, optimisticUserMessage]);

    try {
      let activeId = conversationId;

      if (!activeId) {
        const created = await createConversation();
        activeId = created.conversation.id;
        setConversationId(activeId);
      }

      const data = await sendMessageToConversation(activeId, trimmed);
      setMessages(data.messages);
      loadHistory();
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div>
      <aside>
        <h2>History</h2>

        <ul>
          {conversations.map((conv) => (
            <li key={conv.id}>
              <button type="button" onClick={() => handleSelectConversation(conv.id)}>
                {conv.title}
              </button>
              <button type="button" onClick={() => handleDeleteConversation(conv.id)}>
                Delete
              </button>
            </li>
          ))}
        </ul>
      </aside>

      <main>
        <section>
          <h1>AI Chat</h1>
          <button type="button" onClick={handleNewConversation}>
            New Conversation
          </button>

          <div>
            {messages.length === 0 && <p>Start a new conversation below.</p>}

            {messages.map((msg, index) => (
              <div key={index} data-role={msg.role}>
                <strong>{msg.role === "user" ? "You" : "ChatBot"}:</strong>
                <p>{msg.content}</p>
              </div>
            ))}

            {loading && <p>Thinking...</p>}
            {error && <p>{error}</p>}
          </div>

          <form onSubmit={handleSend}>
            <input
              type="text"
              value={input}
              onChange={(e) => setInput(e.target.value)}
              placeholder="Ask anything..."
              disabled={loading}
            />
            <button type="submit" disabled={loading || !input.trim()}>
              Send
            </button>
          </form>
        </section>
      </main>
    </div>
  );
}

export default HomePage;