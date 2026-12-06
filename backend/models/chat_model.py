from config.db import get_db_connection

def test_db():
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT 1")
    result = cursor.fetchone()
    cursor.close()
    conn.close()
    return result

def create_conversation(title="New Chat"):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute(
        "INSERT INTO conversations (title) VALUES (%s)",
        (title,)
    )
    conn.commit()
    conversation_id = cursor.lastrowid
    cursor.close()
    conn.close()
    return conversation_id

def get_all_conversations():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM conversations ORDER BY id DESC")
    conversations = cursor.fetchall()
    cursor.close()
    conn.close()
    return conversations

def get_conversation_by_id(conversation_id):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM conversations WHERE id = %s", (conversation_id,))
    conversation = cursor.fetchone()
    cursor.close()
    conn.close()
    return conversation

def update_conversation_title(conversation_id, title):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute(
        "UPDATE conversations SET title = %s WHERE id = %s",
        (title, conversation_id)
    )
    conn.commit()
    updated = cursor.rowcount > 0
    cursor.close()
    conn.close()
    return updated

def delete_conversation(conversation_id):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("DELETE FROM conversations WHERE id = %s", (conversation_id,))
    conn.commit()
    deleted = cursor.rowcount > 0
    cursor.close()
    conn.close()
    return deleted

def save_message(conversation_id, role, content):
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute(
        "INSERT INTO messages (conversation_id, role, content) VALUES (%s, %s, %s)",
        (conversation_id, role, content)
    )
    conn.commit()
    message_id = cursor.lastrowid
    cursor.close()
    conn.close()
    return message_id

def get_messages_by_conversation(conversation_id):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute(
        "SELECT role, content FROM messages WHERE conversation_id = %s ORDER BY id ASC",
        (conversation_id,)
    )
    messages = cursor.fetchall()
    cursor.close()
    conn.close()
    return messages