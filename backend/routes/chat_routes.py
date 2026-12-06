from flask import Blueprint
from controllers.chat_controller import (
    health_check,
    list_conversations,
    start_conversation,
    get_conversation,
    rename_conversation,
    remove_conversation,
    send_message
)

chat_bp = Blueprint("chat", __name__)

chat_bp.route("/health", methods=["GET"])(health_check)
chat_bp.route("/conversations", methods=["GET"])(list_conversations)
chat_bp.route("/conversations", methods=["POST"])(start_conversation)
chat_bp.route("/conversations/<int:conversation_id>", methods=["GET"])(get_conversation)
chat_bp.route("/conversations/<int:conversation_id>", methods=["PATCH"])(rename_conversation)
chat_bp.route("/conversations/<int:conversation_id>", methods=["DELETE"])(remove_conversation)
chat_bp.route("/conversations/<int:conversation_id>/messages", methods=["POST"])(send_message)