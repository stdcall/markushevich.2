"""Keep an explicitly blank leaf while rejecting accidental empty pages."""

from pathlib import Path
import sys
import unittest

import pymupdf

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts"))
from project import check_page_content


class BlankPageTests(unittest.TestCase):
    def test_declared_blank_requires_no_text_or_drawings(self):
        document = pymupdf.open()
        document.new_page().insert_text((50, 50), "First page")
        document.new_page()
        document.new_page().insert_text((50, 50), "Following page")
        metadata = [{"value": {"kind": "intentional-blank"},
                     "position": {"page": 2}}]
        with self.assertRaisesRegex(AssertionError, "Empty page 2"):
            check_page_content(document, [])
        check_page_content(document, metadata)
        document[1].insert_text((50, 50), "Stray folio")
        with self.assertRaisesRegex(AssertionError, "contains visible content"):
            check_page_content(document, metadata)
        clean = pymupdf.open()
        clean.new_page().draw_line((20, 20), (40, 40))
        with self.assertRaisesRegex(AssertionError, "contains visible content"):
            check_page_content(clean, [{"value": {"kind": "intentional-blank"},
                                        "position": {"page": 1}}])


if __name__ == "__main__":
    unittest.main()
