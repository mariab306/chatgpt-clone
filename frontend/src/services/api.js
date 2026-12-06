const API_BASE_URL = "http://127.0.0.1:5000/api";

export async function getAllConversations() {
  const response = await fetch(`${API_BASE_URL}/conversations`);
  if (!response.ok) {
    throw new Error("Failed to load conversation history");
  }
  return response.json();
}

export async function getConversationById(conversationId) {
  const response = await fetch(`${API_BASE_URL}/conversations/${conversationId}`);
  if (!response.ok) {
    throw new Error("Failed to load conversation");
  }
  return response.json();
}

export async function createConversation() {
  const response = await fetch(`${API_BASE_URL}/conversations`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json"
    },
    body: JSON.stringify({})
  });

  if (!response.ok) {
    throw new Error("Failed to start a new conversation");
  }

  return response.json();
}

export async function sendMessageToConversation(conversationId, content) {
  const response = await fetch(`${API_BASE_URL}/conversations/${conversationId}/messages`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json"
    },
    body: JSON.stringify({ content })
  });

  const data = await response.json();

  if (!response.ok) {
    throw new Error(data.error || "Failed to send message");
  }

  return data;
}

export async function deleteConversation(conversationId) {
  const response = await fetch(`${API_BASE_URL}/conversations/${conversationId}`, {
    method: "DELETE"
  });

  if (!response.ok) {
    throw new Error("Failed to delete conversation");
  }

  return response.json();
}