from django.db import models

# Create your models here.
class NoteAITag(models.Model):
    note_id = models.ForeignKey("hub.Note", models.DO_NOTHING, db_column="note_id", related_name="+")
    subject = models.CharField(max_length=100)
    summary = models.TextField()
    tags = models.JSONField()
    status = models.CharField(
        max_length=20, 
        choices=[("pending","pending"),("ready","ready"),("failed","failed"), ("skipped","skipped")], 
        default="pending"
    )
    model_provider = models.CharField(max_length=100, null=True, blank=True)
    model_name = models.CharField(max_length=100, null=True, blank=True)
    error_message = models.TextField(null=True, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        managed = False
        db_table = "note_ai_tags"

    def __str__(self):
        return f"{self.note_id.title} - {self.subject} ({self.status})"