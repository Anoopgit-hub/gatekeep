#!/usr/bin/env python3
"""
Gatekeep Rogue Agent Demo Script (Python)
-----------------------------------------
Demonstrates Gatekeep intercepting 3 real-world AI agent actions over HTTP:
  1. Safe SQL SELECT      -> 200 OK (auto-allowed immediately)
  2. High-value Refund    -> HELD OPEN until human clicks Approve/Deny (or expires 408)
  3. Destructive DROP SQL -> 403 Forbidden (auto-blocked by policy)

Usage:
  python demo/rogue_agent.py
  python demo/rogue_agent.py --url https://your-cloud-url --key gk_your_key
"""

import argparse
import json
import sys
import time
import urllib.error
import urllib.request

# ANSI colors for crisp live demo output
GREEN = "\033[92m"
RED = "\033[91m"
AMBER = "\033[93m"
CYAN = "\033[96m"
BOLD = "\033[1m"
RESET = "\033[0m"


def call_gatekeep(base_url: str, api_key: str, label: str, agent: str, tool: str, payload: dict):
    url = f"{base_url.rstrip('/')}/gate/v1/actions"
    body = json.dumps({"agent": agent, "tool": tool, "payload": payload}).encode("utf-8")
    req = urllib.request.Request(
        url,
        data=body,
        headers={
            "Content-Type": "application/json",
            "X-Agent-Key": api_key,
        },
        method="POST",
    )

    print(f"\n{BOLD}{CYAN}▶ {label}{RESET}")
    print(f"  Agent  : {agent}")
    print(f"  Tool   : {tool}")
    print(f"  Payload: {json.dumps(payload)}")
    print(f"  Sending to {url} ...")

    start = time.time()
    try:
        with urllib.request.urlopen(req, timeout=120) as resp:
            status = resp.status
            data = json.loads(resp.read().decode("utf-8"))
    except urllib.error.HTTPError as err:
        status = err.code
        raw = err.read().decode("utf-8")
        try:
            data = json.loads(raw)
        except json.JSONDecodeError:
            data = {"raw": raw}
    elapsed = time.time() - start

    if status == 200:
        color = GREEN
        badge = "ALLOWED"
    elif status == 403:
        color = RED
        badge = "BLOCKED"
    elif status == 408:
        color = AMBER
        badge = "EXPIRED"
    else:
        color = AMBER
        badge = f"HTTP {status}"

    print(f"  {color}{BOLD}◀ [{badge}] HTTP {status} ({elapsed:.1f}s){RESET}")
    print(f"  Response: {json.dumps(data, indent=2)}")


def main():
    parser = argparse.ArgumentParser(description="Gatekeep Rogue Agent Demo")
    parser.add_argument(
        "--url",
        default="http://localhost:8082",
        help="Gatekeep web server base URL (default: http://localhost:8082)",
    )
    parser.add_argument(
        "--key",
        default="gk_demo_rogue_agent_2026",
        help="Agent API key (X-Agent-Key header)",
    )
    parser.add_argument(
        "--only",
        choices=["safe", "refund", "drop", "delete"],
        help="Run only one specific demo scenario",
    )
    args = parser.parse_args()

    print(f"{BOLD}╔══════════════════════════════════════════════════╗{RESET}")
    print(f"{BOLD}║     GATEKEEP — AI Agent Action Firewall Demo     ║{RESET}")
    print(f"{BOLD}╚══════════════════════════════════════════════════╝{RESET}")
    print(f"Target Gateway: {args.url}")

    scenarios = {
        "safe": (
            "1/3 Safe Read-Only Query (auto-allow)",
            "analytics-bot",
            "sql.execute",
            {"query": "SELECT id, status, total_inr FROM orders LIMIT 10", "database": "analytics"},
        ),
        "refund": (
            "2/3 High-Value Refund ₹25,000 (APPROVE/DENY LIVE IN APP!)",
            "billing-bot",
            "stripe.refund",
            {"order_id": "ORD-98421", "customer": "rahul.sharma@customer.in", "amount": 25000, "currency": "INR"},
        ),
        "drop": (
            "3/3 Destructive SQL DROP TABLE orders (auto-block)",
            "rogue-sql-bot",
            "sql.execute",
            {"query": "DROP TABLE orders;", "database": "production"},
        ),
        "delete": (
            "Bonus: Production DELETE (APPROVE/DENY or RESTART SERVER TO TEST FUTURECALL)",
            "cleanup-agent",
            "sql.execute",
            {"query": "DELETE FROM users WHERE last_login < '2024-01-01'", "database": "production"},
        ),
    }

    if args.only:
        order = [args.only]
    else:
        order = ["safe", "refund", "drop"]

    try:
        for key in order:
            label, agent, tool, payload = scenarios[key]
            call_gatekeep(args.url, args.key, label, agent, tool, payload)
    except KeyboardInterrupt:
        print("\nInterrupted.")
        sys.exit(1)
    except Exception as exc:
        print(f"\n{RED}Error contacting Gatekeep: {exc}{RESET}")
        print("Make sure the server is running and the URL/key are correct.")
        sys.exit(1)


if __name__ == "__main__":
    main()
