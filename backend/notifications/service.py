from core.utils import get_db_connection


ALLOWED_TYPES = {
    "new_pending_note",
    "note_approved",
    "note_rejected",
    "followed_user_upload",
    "rank_updated",
}


def create_notification(cursor, user_id, type_, note_id=None, message=None):
    if not user_id or type_ not in ALLOWED_TYPES:
        return
    cursor.execute(
        """
        INSERT INTO notifications (user_id, type, note_id, message)
        VALUES (%s, %s, %s, %s)
        """,
        (user_id, type_, note_id, message),
    )


def create_notifications_for_users(cursor, user_ids, type_, note_id=None, message=None):
    seen = set()
    for user_id in user_ids:
        if not user_id or user_id in seen:
            continue
        seen.add(user_id)
        create_notification(cursor, user_id, type_, note_id=note_id, message=message)
