from django.contrib import admin

from .models import *

# Register your models here.
@admin.register(NotesDailyViews)
class NotesDailyViewsAdmin(admin.ModelAdmin):
    def get_list_display(self, request):
        return [field.name for field in self.model._meta.fields]
    search_fields = ("note__title", "viewer__full_name")
    list_filter = ("view_date", "created_at", "note__title", )