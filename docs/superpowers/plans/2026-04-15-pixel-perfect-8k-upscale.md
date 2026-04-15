# Pixel-Perfect 8K Upscale Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Provide a reliable ImageMagick command to upscale low-resolution game assets to 8K while keeping pixels sharp.

**Architecture:** A simple CLI-based workflow using ImageMagick 7's `magick` command with a point filter.

**Tech Stack:** ImageMagick 7.

---

### Task 1: Environment Verification

**Files:**
- No files created/modified.

- [ ] **Step 1: Check ImageMagick version**

Run: `magick --version`
Expected: ImageMagick 7.x.x

- [ ] **Step 2: Commit (Note)**
(No changes to commit, just verification)

---

### Task 2: Create Test Asset

**Files:**
- Create: `tests/assets/source-pixel.png`

- [ ] **Step 1: Create a tiny 16x16 pixel art image for testing**

```bash
magick -size 16x16 xc:white \
  -fill red -draw "rectangle 0,0 7,7" \
  -fill blue -draw "rectangle 8,8 15,15" \
  tests/assets/source-pixel.png
```

- [ ] **Step 2: Run verification**

Run: `magick identify tests/assets/source-pixel.png`
Expected: `tests/assets/source-pixel.png PNG 16x16 ...`

- [ ] **Step 3: Commit**

```bash
git add tests/assets/source-pixel.png
git commit -m "test: add source pixel art for upscaling tests"
```

---

### Task 3: Implement 8K Upscale Command

**Files:**
- Create: `scripts/upscale-8k.sh`

- [ ] **Step 1: Create the upscale script**

```bash
cat << 'EOF' > scripts/upscale-8k.sh
#!/bin/bash
# Usage: ./scripts/upscale-8k.sh input.png output_8k.png

INPUT=$1
OUTPUT=$2

if [ -z "$INPUT" ] || [ -z "$OUTPUT" ]; then
  echo "Usage: $0 input.png output_8k.png"
  exit 1
fi

magick "$INPUT" \
  -limit memory 2GiB -limit map 4GiB \
  -filter point \
  -resize 7680x \
  -quality 95 \
  "$OUTPUT"

echo "Upscaled $INPUT to $OUTPUT (Width: 7680px, Point Filter applied)"
EOF
chmod +x scripts/upscale-8k.sh
```

- [ ] **Step 2: Run the script on the test asset**

Run: `./scripts/upscale-8k.sh tests/assets/source-pixel.png tests/assets/output-8k.png`
Expected: Output message "Upscaled tests/assets/source-pixel.png to tests/assets/output-8k.png..."

- [ ] **Step 3: Verify output dimensions**

Run: `magick identify tests/assets/output-8k.png`
Expected: `tests/assets/output-8k.png PNG 7680x7680 ...` (since 16x16 is square)

- [ ] **Step 4: Commit**

```bash
git add scripts/upscale-8k.sh
git commit -m "feat: add 8K pixel-perfect upscale script"
```

---

### Task 4: Final Cleanup and Documentation

**Files:**
- Create: `README.md` (if not exists) or update it.

- [ ] **Step 1: Add usage instructions to README.md**

```markdown
## 8K Pixel-Perfect Upscaler

To upscale a game asset (scene/map) to 8K with perfectly sharp pixels:

```bash
./scripts/upscale-8k.sh input.png output_8k.png
```
```

- [ ] **Step 2: Commit**

```bash
git add README.md
git commit -m "docs: add 8K upscale usage instructions"
```
