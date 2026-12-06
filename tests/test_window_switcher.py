"""Unit tests for the Spheradian CMP-03 MRU Window Switcher."""

import unittest

from scripts.window_switcher import (
    domain_motif_for_app,
    format_window_entries,
    parse_selected_window_id,
)


class TestWindowSwitcher(unittest.TestCase):
    def test_domain_motif_mapping(self) -> None:
        self.assertEqual(domain_motif_for_app("foot"), "■")
        self.assertEqual(domain_motif_for_app("nemo"), "●")
        self.assertEqual(domain_motif_for_app("firefox"), "◆")
        self.assertEqual(domain_motif_for_app("keepassxc"), "★")

    def test_format_window_entries_sorts_by_mru_and_skips_current_first(self) -> None:
        windows = [
            {
                "id": 2,
                "title": "foot",
                "app_id": "foot",
                "workspace_id": 1,
                "is_focused": False,
                "focus_timestamp": {"secs": 100, "nanos": 0},
            },
            {
                "id": 4,
                "title": "Home",
                "app_id": "nemo",
                "workspace_id": 1,
                "is_focused": True,
                "focus_timestamp": {"secs": 300, "nanos": 0},
            },
            {
                "id": 5,
                "title": "Docs",
                "app_id": "firefox",
                "workspace_id": 2,
                "is_focused": False,
                "focus_timestamp": {"secs": 200, "nanos": 0},
            },
        ]
        workspaces = [{"id": 1, "idx": 1}, {"id": 2, "idx": 2}]
        entries = format_window_entries(windows, workspaces)
        self.assertEqual(len(entries), 3)
        # Most recently used *unfocused* window comes first for instant Alt+Tab feel
        self.assertIn("[G2] ◆ firefox — Docs", entries[0])
        self.assertIn("(id:5)", entries[0])
        self.assertEqual(parse_selected_window_id(entries[0]), 5)

    def test_parse_selected_window_id_handles_invalid_input(self) -> None:
        self.assertIsNone(parse_selected_window_id(""))
        self.assertIsNone(parse_selected_window_id("no id here"))


if __name__ == "__main__":
    unittest.main()
