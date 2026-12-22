#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
# The Lean tables of Eusebius and the letters of Matthew 1 are the pinned ones.
exec python3 tools/gen_tables.py --check
