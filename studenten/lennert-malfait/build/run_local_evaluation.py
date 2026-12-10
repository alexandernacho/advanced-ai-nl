#!/usr/bin/env python3
"""Run the fixed v3 classifier prompt against local Ollama, one case at a time."""

import json
import sys
import time
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent
MODEL = "qwen3.5:4b"
PROMPT = """You classify one Outlook email for Lennert. Return exactly one JSON object and nothing else.

Choose exactly one label:
- \"doen\": Lennert must take a concrete follow-up action, such as meeting a deadline, submitting something, registering, or replying.
- \"lezen\": the message contains relevant information Lennert should read, but it requires no action.
- \"negeren\": the message requires neither action nor attention for Lennert; routine Canvas reports usually belong here, because they repeat information available in Canvas and do not themselves require an action.
- \"herhaling\": this is an unnecessary second copy of an earlier email: same sender, same subject, and substantially the same content with no useful new information.

Rules:
- If an earlier email is provided and this email is an identical duplicate, choose \"herhaling\".
- Otherwise choose the best label for this email itself.
- If an email only recommends an action (for example, \"would be useful\" or \"handig\") and explicitly gives an alternative if Lennert does not do it, choose \"lezen\", want Lennert is informed but is not required to act.
- If the email does not contain enough information to identify a required action or relevant information, choose \"negeren\". Do not guess.
- Do not invent facts that are absent from the email.

Examples:
- An email saying \"Please confirm your attendance before Friday\" is `doen`, because it asks Lennert to perform a concrete action.
- An email announcing an optional campus event is `lezen`, because it is relevant information but does not require action.
- An email saying that bringing a laptop would be useful but that students without one can work in pairs is `lezen`, because it offers an alternative and does not require a laptop.
- A weekly Canvas digest with no new deadline is `negeren`, because it repeats information available in Canvas and does not itself require an action.

Return this exact format:
{\"label\":\"doen|lezen|negeren|herhaling\"}"""


def main():
    cases_path = ROOT / (sys.argv[1] if len(sys.argv) > 1 else "week-08-cases.json")
    cases = json.loads(cases_path.read_text())
    results = []
    started = time.monotonic()
    for case in cases:
        user = (
            f"EMAIL\nSubject: {case['subject']}\nBody: {case['body']}\n\n"
            f"EARLIER EMAIL\n{case.get('earlier', 'none')}"
        )
        payload = {
            "model": MODEL,
            "messages": [
                {"role": "system", "content": PROMPT},
                {"role": "user", "content": user},
            ],
            "format": "json",
            "stream": False,
            "think": False,
            "options": {"temperature": 0},
            "keep_alive": "5m",
        }
        request = urllib.request.Request(
            "http://127.0.0.1:11434/api/chat",
            data=json.dumps(payload).encode(),
            headers={"Content-Type": "application/json"},
        )
        case_start = time.monotonic()
        with urllib.request.urlopen(request, timeout=300) as response:
            raw = json.loads(response.read())
        elapsed = time.monotonic() - case_start
        content = raw.get("message", {}).get("content", "")
        try:
            parsed = json.loads(content)
            label = parsed.get("label") if isinstance(parsed, dict) else None
        except json.JSONDecodeError:
            label = None
        results.append({
            "id": case["id"],
            "expected": case["expected"],
            "raw_response": content,
            "label": label,
            "correct": label == case["expected"],
            "elapsed_seconds": round(elapsed, 3),
            "total_duration_ns": raw.get("total_duration"),
            "prompt_tokens": raw.get("prompt_eval_count"),
            "output_tokens": raw.get("eval_count"),
        })
        print(f"{case['id']}: {label!r} ({elapsed:.1f}s)", flush=True)

    output = {
        "run_at_utc": datetime.now(timezone.utc).isoformat(),
        "model": MODEL,
        "runtime": "Ollama 0.40.21",
        "model_id": "7f3251fa6878",
        "parameter_count": "4.5B",
        "quantization": "NVFP4",
        "model_file_size": "4.0 GB",
        "hardware": "MacBook Pro, Apple M3 Pro, 18 GB unified memory",
        "cloud_models_disabled": True,
        "request_settings": {"temperature": 0, "think": False, "format": "json"},
        "prompt_version": "v3",
        "case_source_note": f"Anonymised case set: {cases_path.name}.",
        "cases": results,
        "correct": sum(bool(item["correct"]) for item in results),
        "total": len(results),
        "wall_seconds": round(time.monotonic() - started, 3),
    }
    target = ROOT / (sys.argv[2] if len(sys.argv) > 2 else "week-08-local-results.json")
    rerun = 2
    while target.exists():
        target = ROOT / f"week-08-local-results-rerun-{rerun}.json"
        rerun += 1
    target.write_text(json.dumps(output, ensure_ascii=False, indent=2) + "\n")
    print(f"Score: {output['correct']}/{output['total']}; {output['wall_seconds']}s")
    print(f"Saved: {target}")


if __name__ == "__main__":
    main()
