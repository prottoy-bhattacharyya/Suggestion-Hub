from django.db import models

# Create your models here.
class NotesDailyViews(models.Model):
    note = models.ForeignKey("hub.Note", models.DO_NOTHING, db_column="note_id")
    viewer = models.ForeignKey("hub.HubUser", models.DO_NOTHING, db_column="viewer_id")
    view_date = models.DateField()
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = False
        db_table = "note_daily_views"
