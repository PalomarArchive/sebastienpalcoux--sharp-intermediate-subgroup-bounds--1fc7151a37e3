#!/usr/bin/env python3
"""Fast repository-layout checks before a Palomar submission.

This is deliberately not a replacement for Lean, Comparator, NanoDa, or
Palomar's own verifier.  It catches common packaging and metadata mistakes.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path
from typing import Any

try:
    import yaml  # type: ignore
except ImportError:
    yaml = None

ROOT = Path(__file__).resolve().parents[1]
ALLOWED_LICENSE_NAMES = {
    "license", "licence", "copying", "unlicense", "ofl",
    "license.md", "licence.md", "copying.md", "unlicense.md", "ofl.md",
    "license.markdown", "licence.markdown", "copying.markdown",
    "unlicense.markdown", "ofl.markdown", "license.txt", "licence.txt",
    "copying.txt", "unlicense.txt", "ofl.txt",
}
REQUIRED_ROOT = {
    "lean-toolchain",
    "lakefile.lean",
    "lake-manifest.json",
    "Challenge.lean",
    "Solution.lean",
    "comparator.json",
    "formalization.yaml",
    "LICENSE",
}
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
ALLOWED_RELATIONSHIPS = {
    "formalizes", "adapts", "independently-proves", "background", "other"
}
ALLOWED_SOURCE_TYPES = {"paper", "book", "web discussion", "folklore", "original-proof", "other"}


def fail(message: str) -> None:
    print(f"ERROR: {message}", file=sys.stderr)
    raise SystemExit(1)


def require(condition: bool, message: str) -> None:
    if not condition:
        fail(message)


def load_yaml(path: Path) -> dict[str, Any] | None:
    if yaml is None:
        print("WARNING: PyYAML is unavailable; using text-level metadata checks. "
              "Palomar will perform the authoritative YAML validation.")
        return None
    try:
        data = yaml.safe_load(path.read_text(encoding="utf-8"))
    except Exception as exc:  # pragma: no cover - diagnostics only
        fail(f"cannot parse {path.name}: {exc}")
    require(isinstance(data, dict), f"{path.name} must contain one top-level mapping")
    return data


def main() -> None:
    missing = sorted(name for name in REQUIRED_ROOT if not (ROOT / name).is_file())
    require(not missing, f"missing required root files: {', '.join(missing)}")

    lakefiles = [p for p in (ROOT / "lakefile.lean", ROOT / "lakefile.toml") if p.exists()]
    require(len(lakefiles) == 1, "exactly one of lakefile.lean and lakefile.toml must exist")

    license_files = [
        p for p in ROOT.iterdir()
        if p.is_file() and p.name.lower() in ALLOWED_LICENSE_NAMES
    ]
    require(len(license_files) == 1, "repository root must contain exactly one conventional licence file")
    license_text = license_files[0].read_text(encoding="utf-8")
    require("Apache License" in license_text and "Version 2.0" in license_text,
            "LICENSE is not recognizably Apache-2.0")

    challenge = (ROOT / "Challenge.lean").read_text(encoding="utf-8")
    challenge_lines = challenge.count("\n") + 1
    challenge_bytes = len(challenge.encode("utf-8"))
    require(challenge_lines <= 1000, f"Challenge.lean has {challenge_lines} lines (hard limit 1000)")
    require(challenge_bytes <= 100 * 1024,
            f"Challenge.lean has {challenge_bytes} bytes (hard limit 100 KiB)")
    if challenge_lines > 300 or challenge_bytes > 32 * 1024:
        print(f"WARNING: Challenge.lean exceeds Palomar's preferred review surface: "
              f"{challenge_lines} lines, {challenge_bytes} bytes")
    require(re.findall(r"^import\s+([^\s]+)", challenge, flags=re.MULTILINE) == ["Mathlib"],
            "Challenge.lean should import only the pinned canonical Mathlib root")
    for literal in (
        "local instance packingSubgroupDecidableEq",
        "local instance subgroupFinite",
    ):
        require(literal in challenge,
                f"Challenge.lean is missing the source-matching dependency {literal}")

    try:
        comparator = json.loads((ROOT / "comparator.json").read_text(encoding="utf-8"))
    except Exception as exc:
        fail(f"cannot parse comparator.json: {exc}")
    required_comparator = {"challenge_module", "solution_module", "theorem_names", "permitted_axioms"}
    require(required_comparator <= comparator.keys(), "comparator.json is missing a required key")
    require(comparator["challenge_module"] == "Challenge", "challenge_module must be Challenge")
    require(comparator["solution_module"] == "Solution", "solution_module must be Solution")
    theorem_names = comparator["theorem_names"]
    require(isinstance(theorem_names, list) and theorem_names,
            "theorem_names must be a nonempty list")
    require(len(theorem_names) == len(set(theorem_names)), "theorem_names contains duplicates")
    require(set(comparator["permitted_axioms"]) == ALLOWED_AXIOMS,
            "permitted_axioms must be exactly the three standard Lean axioms")

    substantive = "\n".join(
        p.read_text(encoding="utf-8")
        for p in sorted((ROOT / "SharpIntermediateSubgroupBounds").glob("*.lean"))
    )
    solution = (ROOT / "Solution.lean").read_text(encoding="utf-8")
    wrapper_prefix = "SharpIntermediateSubgroupBounds.Palomar."
    wrapper_names = {name for name in theorem_names if name.startswith(wrapper_prefix)}
    expected_wrappers = {
        wrapper_prefix + "primePower_interval_bound_optimal",
        wrapper_prefix + "manuscript_elementaryAbelian_displayed_ratio_tendsto_sharpConstant",
        wrapper_prefix + "manuscript_elementaryAbelian_interval_div_finiteUQ_tendsto_one",
        wrapper_prefix + "manuscript_sharpConstant_le_of_positive_elementaryAbelian_bound",
        wrapper_prefix + "manuscript_no_subquarter_positive_elementaryAbelian_rpow_bound",
    }
    require(wrapper_names == expected_wrappers,
            "the five instance-free Palomar wrapper declarations are not configured exactly")

    def theorem_signature(text: str, short: str) -> str:
        match = re.search(
            rf"\btheorem\s+{re.escape(short)}\b(?P<signature>.*?):=\s*by\b",
            text,
            flags=re.DOTALL,
        )
        require(match is not None, f"cannot extract theorem signature for {short}")
        return re.sub(r"\s+", " ", match.group("signature")).strip()

    for full_name in theorem_names:
        short = full_name.rsplit(".", 1)[-1]
        require(re.search(rf"\btheorem\s+{re.escape(short)}\b", challenge) is not None,
                f"{full_name} is not declared in Challenge.lean")
        if full_name.startswith(wrapper_prefix):
            require(re.search(rf"\btheorem\s+{re.escape(short)}\b", solution) is not None,
                    f"{full_name} is not proved in Solution.lean")
            challenge_signature = theorem_signature(challenge, short)
            solution_signature = theorem_signature(solution, short)
            require(challenge_signature == solution_signature,
                    f"textual Challenge/Solution signature mismatch for {full_name}")
            require("Nat.card" in challenge_signature,
                    f"{full_name} must use instance-free Nat.card in its exported statement")
        else:
            require(re.search(rf"\btheorem\s+{re.escape(short)}\b", substantive) is not None,
                    f"{full_name} is not found in the substantive proof sources")
            challenge_signature = theorem_signature(challenge, short)
            source_signature = theorem_signature(substantive, short)
            require(challenge_signature == source_signature,
                    f"textual Challenge/source signature mismatch for {full_name}")

    require(re.search(r"(^|[^A-Za-z])(sorry|admit)([^A-Za-z]|$)|"
                      r"^[ \t]*axiom[ \t]", solution, flags=re.MULTILINE) is None,
            "Solution.lean contains a proof hole or project-defined axiom")

    metadata_path = ROOT / "formalization.yaml"
    metadata_text = metadata_path.read_text(encoding="utf-8")
    require("TEMPLATE" not in metadata_text,
            "formalization.yaml still contains a TEMPLATE placeholder")
    require(re.search(r'^version:\s*["\']?v0\.4["\']?\s*$', metadata_text, re.MULTILINE) is not None,
            "formalization.yaml must use version v0.4")
    for literal in ("project:", "sources:", "automation:", "review:",
                    'license: "Apache-2.0"', 'status: "unchecked"'):
        require(literal in metadata_text, f"formalization.yaml is missing {literal}")

    metadata = load_yaml(metadata_path)
    if metadata is not None:
        require(metadata.get("version") == "v0.4", "formalization.yaml must use version v0.4")
        project = metadata.get("project")
        require(isinstance(project, dict), "formalization.yaml needs a project mapping")
        for key in ("name", "description", "authors", "license", "responsible_maintainers"):
            require(project.get(key), f"project.{key} must be nonempty")
        require(project["license"] == "Apache-2.0", "project.license must match LICENSE")

        sources = metadata.get("sources")
        require(isinstance(sources, list) and sources, "sources must be a nonempty list")
        for index, source in enumerate(sources, 1):
            require(isinstance(source, dict) and source.get("title"),
                    f"sources[{index}] needs a title")
            require(source.get("relationship") in ALLOWED_RELATIONSHIPS,
                    f"sources[{index}] has an invalid relationship")
            if "type" in source:
                require(source["type"] in ALLOWED_SOURCE_TYPES,
                        f"sources[{index}] has a Palomar-incompatible type")
        original = [s for s in sources if s.get("type") == "original-proof"]
        substantive_relationships = {"formalizes", "adapts", "independently-proves"}
        if original:
            require(all(s.get("relationship") in {"background", "other"} for s in sources),
                    "original-proof mode may contain only background/other relationships")
        else:
            require(any(s.get("relationship") in substantive_relationships for s in sources),
                    "source-based mode needs a formalizes/adapts/independently-proves source")

        methods = metadata.get("automation", {}).get("methods")
        require(isinstance(methods, list) and methods and all(m.get("method") for m in methods),
                "automation.methods must be a nonempty list of method mappings")
        require(metadata.get("review", {}).get("status"), "review.status must be nonempty")

        alignment = metadata.get("alignment", {}).get("statements")
        require(isinstance(alignment, list), "alignment.statements must be a list")
        aligned_names = {item.get("lean") for item in alignment if isinstance(item, dict)}
        require(set(theorem_names) == aligned_names,
                "alignment statements must cover exactly the compared theorem names")
    else:
        aligned_names = set(re.findall(r'^\s*lean:\s*["\']([^"\']+)["\']\s*$',
                                       metadata_text, re.MULTILINE))
        require(set(theorem_names) == aligned_names,
                "text-level alignment entries must cover exactly the compared theorem names")

    require(solution.startswith("import SharpIntermediateSubgroupBounds"),
        "Solution.lean must import the substantive development")

    print("Palomar static packaging checks passed.")
    print(f"Challenge surface: {challenge_lines} lines, {challenge_bytes} bytes")
    print(f"Compared theorems: {len(theorem_names)}")


if __name__ == "__main__":
    main()
