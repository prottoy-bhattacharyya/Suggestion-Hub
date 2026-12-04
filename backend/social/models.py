from django.db import models

# Create your models here.
class NotesDailyViews(models.Model):
    note = models.ForeignKey("hub.Note", models.DO_NOTHING, db_column="note_id")
    viewer = models.ForeignKey("hub.HubUser", models.DO_NOTHING, db_column="viewer_id")
    date = models.DateField()
    views = models.IntegerField()

    class Meta:
        managed = False
        db_table = "notes_daily_views"
