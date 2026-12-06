from flask import jsonify, request
from models.chat_model import (
    test_db,
    create_conversation,
    get_all_conversations,
    get_conversation_by_id,
    update_conversation_title,
    delete_conversation,
    save_message,
    get_messages_by_conversation
)
from services.gemini_service import chat

def health_check():
    db_status = test_db()
    return jsonify({"status": "running", "database": bool(db_status)}), 200

def list_conversations():
    conversations = get_all_conversations()
    return jsonify({"conversations": conversations}), 200

def start_conversation():
    data = request.get_json(silent=True) or {}
    title = (data.get("title") or "New Chat").strip() or "New Chat"
    conversation_id = create_conversation(title)
    conversation = get_conversation_by_id(conversation_id)
    return jsonify({"conversation": conversation}), 201

def get_conversation(conversation_id):
    conversation = get_conversation_by_id(conversation_id)
    if not conversation:
        return jsonify({"error": "Conversation not found"}), 404
    messages = get_messages_by_conversation(conversation_id)
    return jsonify({"conversation": conversation, "messages": messages}), 200

def rename_conversation(conversation_id):
    conversation = get_conversation_by_id(conversation_id)
    if not conversation:
        return jsonify({"error": "Conversation not found"}), 404

    data = request.get_json(silent=True) or {}
    title = (data.get("title") or "").strip()

    if not title:
        return jsonify({"error": "title is required"}), 400

    update_conversation_title(conversation_id, title)
    updated_conversation = get_conversation_by_id(conversation_id)
    return jsonify({"conversation": updated_conversation}), 200

def remove_conversation(conversation_id):
    deleted = delete_conversation(conversation_id)
    if not deleted:
        return jsonify({"error": "Conversation not found"}), 404
    return jsonify({"message": "Conversation deleted", "conversation_id": conversation_id}), 200

def send_message(conversation_id):
    conversation = get_conversation_by_id(conversation_id)
    if not conversation:
        return jsonify({"error": "Conversation not found"}), 404

    data = request.get_json(silent=True) or {}
    content = (data.get("content") or data.get("message") or "").strip()

    if not content:
        return jsonify({"error": "content is required"}), 400

    db_messages = get_messages_by_conversation(conversation_id)
    history = db_messages + [{"role": "user", "content": content}]

    try:
        reply = chat(history)
    except ValueError as e:
        return jsonify({"error": str(e)}), 502
    except Exception as e:
        return jsonify({"error": f"Model failed to respond: {str(e)}"}), 502

    if not db_messages and conversation["title"] == "New Chat":
        auto_title = content[:40] + ("..." if len(content) > 40 else "")
        update_conversation_title(conversation_id, auto_title)

    save_message(conversation_id, "user", content)
    save_message(conversation_id, "model", reply)

    return jsonify({
        "conversation": get_conversation_by_id(conversation_id),
        "reply": reply,
        "messages": get_messages_by_conversation(conversation_id)
    }), 201