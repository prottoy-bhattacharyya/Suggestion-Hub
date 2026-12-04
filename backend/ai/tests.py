from unittest.mock import patch

from django.test import SimpleTestCase

from ai.tagging import parse_tag_payload


class AITaggingTests(SimpleTestCase):
    def test_parse_tag_payload_normalizes_and_dedupes_tags(self):
        payload = parse_tag_payload("""
        ```json
        {
          \"subject\": \"Database Management\",
          \"tags\": [\"SQL\", \" sql \", \"ER Diagram\", \"Primary Key\", \"\", \"Relational Database\"],
          \"summary\": \"Intro to relational databases.\"
        }
        ```
        """)
        self.assertEqual(payload["subject"], "Database Management")
        self.assertEqual(payload["summary"], "Intro to relational databases.")
        self.assertEqual(payload["tags"], ["SQL", "ER Diagram", "Primary Key", "Relational Database"])

    def test_parse_tag_payload_rejects_too_few_tags(self):
        with self.assertRaises(ValueError):
            parse_tag_payload('{"subject":"Math","summary":"Short","tags":["Algebra","Calculus"]}')
