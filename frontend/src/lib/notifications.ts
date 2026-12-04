import api from "@/lib/api";
import { getCSRFToken } from "@/lib/utils";

export type NotificationItem = {
  id: number;
  type: "new_pending_note" | "note_approved" | "note_rejected" | "followed_user_upload" | "rank_updated";
  note_id: number | null;
  note_title: string | null;
  message: string | null;
  is_read: number | boolean;
  created_at: string;
};

export type NotificationsResponse = {
  status: string;
  notifications: NotificationItem[];
  total: number;
  unread_count: number;
  limit: number;
  offset: number;
  has_more: boolean;
};

export async function listNotifications(limit = 10): Promise<NotificationsResponse> {
  const { data } = await api.get<NotificationsResponse>("/notifications/", { params: { limit, offset: 0 } });
  return data;
}

export async function markNotificationRead(id: number) {
  const csrfToken = await getCSRFToken();
  await api.post(`/notifications/${id}/read/`, {}, csrfToken ? { headers: { "X-CSRFToken": csrfToken } } : undefined);
}

export async function markAllNotificationsRead() {
  const csrfToken = await getCSRFToken();
  await api.post("/notifications/read-all/", {}, csrfToken ? { headers: { "X-CSRFToken": csrfToken } } : undefined);
}
