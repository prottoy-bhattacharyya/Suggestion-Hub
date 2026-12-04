import json

from django.http import JsonResponse

from core.utils import get_db_connection


def _get_session_user(request):
    return request.session.get("user")


def list_notifications(request):
    if request.method != "GET":
        return JsonResponse({"status": "error", "message": "Invalid request method."}, status=405)

    session_user = _get_session_user(request)
    if not session_user:
        return JsonResponse({"status": "error", "message": "You need to login first."}, status=401)

    try:
        limit = min(max(int(request.GET.get("limit", 20)), 1), 50)
        offset = max(int(request.GET.get("offset", 0)), 0)
    except (TypeError, ValueError):
        return JsonResponse({"status": "error", "message": "Invalid pagination parameters."}, status=400)

    conn = get_db_connection()
    try:
        with conn.cursor(dictionary=True) as cursor:
            cursor.execute(
                """
                SELECT COUNT(*) AS total
                FROM notifications
                WHERE user_id = %s
                """,
                (session_user["id"],),
            )
            total = int(cursor.fetchone()["total"])

            cursor.execute(
                """
                SELECT COUNT(*) AS unread_count
                FROM notifications
                WHERE user_id = %s AND is_read = 0
                """,
                (session_user["id"],),
            )
            unread_count = int(cursor.fetchone()["unread_count"])

            cursor.execute(
                """
                SELECT
                    n.id, n.type, n.note_id, n.message, n.is_read, n.created_at,
                    notes.title AS note_title
                FROM notifications n
                LEFT JOIN notes ON notes.id = n.note_id
                WHERE n.user_id = %s
                ORDER BY n.created_at DESC, n.id DESC
                LIMIT %s OFFSET %s
                """,
                (session_user["id"], limit, offset),
            )
            notifications = cursor.fetchall()

        return JsonResponse(
            {
                "status": "success",
                "notifications": notifications,
                "total": total,
                "unread_count": unread_count,
                "limit": limit,
                "offset": offset,
                "has_more": offset + len(notifications) < total,
            }
        )
    finally:
        conn.close()


def mark_notification_read(request, notification_id):
    if request.method != "POST":
        return JsonResponse({"status": "error", "message": "Invalid request method."}, status=405)

    session_user = _get_session_user(request)
    if not session_user:
        return JsonResponse({"status": "error", "message": "You need to login first."}, status=401)

    conn = get_db_connection()
    try:
        with conn.cursor() as cursor:
            cursor.execute(
                """
                UPDATE notifications
                SET is_read = 1
                WHERE id = %s AND user_id = %s
                """,
                (notification_id, session_user["id"]),
            )
            updated = cursor.rowcount
            conn.commit()
    finally:
        conn.close()

    if updated == 0:
        return JsonResponse({"status": "error", "message": "Notification not found."}, status=404)
    return JsonResponse({"status": "success", "message": "Notification marked as read."})


def mark_all_notifications_read(request):
    if request.method != "POST":
        return JsonResponse({"status": "error", "message": "Invalid request method."}, status=405)

    session_user = _get_session_user(request)
    if not session_user:
        return JsonResponse({"status": "error", "message": "You need to login first."}, status=401)

    conn = get_db_connection()
    try:
        with conn.cursor() as cursor:
            cursor.execute(
                """
                UPDATE notifications
                SET is_read = 1
                WHERE user_id = %s AND is_read = 0
                """,
                (session_user["id"],),
            )
            updated = cursor.rowcount
            conn.commit()
    finally:
        conn.close()

    return JsonResponse({"status": "success", "message": "Notifications marked as read.", "updated": int(updated)})
