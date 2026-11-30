"""Compile the mapped Lean proofs and optionally verify manuscript versions."""

import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
TOOLCHAIN = "leanprover/lean4:v4.19.0"
COMMIT = "6caaee842e94"
AUDIT = re.compile(r"'([A-Za-z][A-Za-z0-9]*\.[a-z_]+)' "
                   r"(?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])")


def digest(path):
    with path.open("rb") as source:
        return hashlib.file_digest(source, "sha256").hexdigest()


def compile_proofs(compiler, sources, expected):
    # The modules import only Lean and each uses its own namespace.
    # Import the compiler libraries once for the whole replay.
    pieces = ["import Lean"]
    for source in sources:
        header, _, body = source.read_text().partition("\n")
        if header != "import Lean" or re.search(r"^import\s", body, re.M):
            raise ValueError(f"unexpected Lean dependency in {source.name}")
        pieces.append(f"-- Module {source.name}\n{body}")
    with TemporaryDirectory(prefix="t-manuscript-proofs-") as directory:
        packet = Path(directory) / "ProofPacket.lean"
        packet.write_text("\n".join(pieces))
        result = subprocess.run([str(compiler), "-j", "1", "-DwarningAsError=true", str(packet)],
                                text=True, capture_output=True, timeout=60)
    if result.returncode or result.stderr:
        raise ValueError(f"Lean replay failed\n{result.stdout}{result.stderr}")
    found = {}
    for line in result.stdout.splitlines():
        match = AUDIT.fullmatch(line)
        if not match or match[1] in found:
            raise ValueError(f"unexpected or repeated Lean output: {line}")
        axioms = match[2].split(", ") if match[2] else []
        if set(axioms) - ALLOWED_AXIOMS:
            raise ValueError(f"extra axioms for {match[1]}: {axioms}")
        found[match[1]] = axioms
    if len(set(expected)) != len(expected) or set(found) != set(expected):
        raise ValueError("declaration mismatch in Lean replay")
    return found


def verify(compiler, papers):
    if (ROOT / "lean-toolchain").read_text().strip() != TOOLCHAIN:
        raise ValueError("Lean toolchain pin changed")
    version = subprocess.run([str(compiler), "--version"], check=True, text=True,
                             capture_output=True, timeout=5).stdout.strip()
    if "version 4.19.0," not in version or f"commit {COMMIT}," not in version:
        raise ValueError(f"unexpected compiler: {version}")
    manifest = ROOT / "coverage.json"
    rows = json.loads(manifest.read_text())["papers"]
    seen_papers = set()
    seen_proofs = set()
    sources = []
    declarations = []
    for row in rows:
        pdf = Path(row["pdf"])
        tex = Path(row["tex"])
        proof_name = row["proof"]
        if (len(pdf.parts) != 2 or pdf.parts[0] not in {"correction", "protection", "training"}
                or pdf.suffix != ".pdf" or tex != pdf.with_suffix(".tex")
                or not re.fullmatch(r"[A-Za-z][A-Za-z0-9]*\.lean", proof_name)
                or pdf in seen_papers or proof_name in seen_proofs):
            raise ValueError("invalid or duplicate paper mapping")
        seen_papers.add(pdf)
        seen_proofs.add(proof_name)
        if papers is not None:
            for artifact, field in ((pdf, "pdf_sha256"), (tex, "tex_sha256")):
                if digest(papers / artifact) != row[field]:
                    raise ValueError(f"manuscript version changed: {artifact}")
            source_lines = (papers / tex).read_text().splitlines()
            for item in row["claims"]:
                heading = source_lines[item["tex_heading_line"] - 1]
                if item["section"] not in heading:
                    raise ValueError(f"claim heading changed: {tex}")
        source = ROOT / proof_name
        if digest(source) != row["proof_sha256"]:
            raise ValueError(f"proof version changed: {source.name}")
        expected = [name for item in row["claims"] for name in item["declarations"]]
        if not expected:
            raise ValueError(f"no audited declaration in {source.name}")
        if any(name.split(".")[0] != source.stem for name in expected):
            raise ValueError(f"declaration has the wrong namespace: {source.name}")
        sources.append(source)
        declarations.extend(expected)
    if seen_proofs != {p.name for p in ROOT.glob("*.lean")}:
        raise ValueError("some Lean modules are missing from the map")
    if papers is not None:
        actual = {p.relative_to(papers) for p in papers.rglob("*.pdf")}
        if seen_papers != actual:
            raise ValueError(f"PDF coverage mismatch: {sorted(seen_papers ^ actual)}")
    audited = compile_proofs(compiler, sources, declarations)
    return {
        "status": "pass",
        "toolchain": TOOLCHAIN,
        "compiler": version,
        "compiler_sha256": digest(compiler),
        "coverage_sha256": digest(manifest),
        "proof_modules": len(seen_proofs),
        "papers_bound_by_pdf_and_tex_hash": len(seen_papers) if papers is not None else None,
        "theorem_axioms": audited,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("lean", type=Path, help="path to the Lean compiler binary")
    parser.add_argument("--papers", type=Path, help="check every PDF and TeX in this collection")
    args = parser.parse_args()
    result = verify(args.lean.resolve(strict=True), args.papers.resolve(strict=True) if args.papers else None)
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
