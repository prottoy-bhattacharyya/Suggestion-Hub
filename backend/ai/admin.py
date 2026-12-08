from django.contrib import admin

from ai.models import NoteAITag

# Register your models here.
@admin.register(NoteAITag)
class NoteAITagAdmin(admin.ModelAdmin):
    list_display = ("note_id", "subject", "summary", "tags", "status", "model_provider", "model_name", "error_message", "created_at", "updated_at")
    list_filter = ("status", "model_provider", "model_name")
    search_fields = ("note_id__title", "subject", "tags")