#!/bin/bash

# Automated resume tailoring using Copilot CLI
# Usage: ./tailor-cli.sh <job-description-file>

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if copilot CLI is available
if ! command -v copilot &> /dev/null; then
    echo -e "${RED}Error: 'copilot' CLI not found${NC}"
    echo "Make sure copilot is installed and in your PATH"
    exit 1
fi

# Check if job description file is provided
if [ $# -eq 0 ]; then
    echo -e "${RED}Error: No job description file provided${NC}"
    echo "Usage: ./tailor-cli.sh <job-description-file>"
    echo "Example: ./tailor-cli.sh job-descriptions/lab3-senior-security-engineer.md"
    exit 1
fi

JOB_DESC_FILE="$1"

# Validate files exist
if [ ! -f "$JOB_DESC_FILE" ]; then
    echo -e "${RED}Error: Job description file not found: $JOB_DESC_FILE${NC}"
    exit 1
fi

if [ ! -f "base.md" ]; then
    echo -e "${RED}Error: base.md not found${NC}"
    exit 1
fi

if [ ! -f ".github/copilot-instructions.md" ]; then
    echo -e "${RED}Error: .github/copilot-instructions.md not found${NC}"
    exit 1
fi

# Extract job description filename for output
JOB_NAME=$(basename "$JOB_DESC_FILE" .md)
OUTPUT_FILE="roles/${JOB_NAME}.md"

# Ensure roles directory exists
mkdir -p roles

echo -e "${GREEN}=== Automated Resume Tailoring ===${NC}"
echo -e "Job Description: ${YELLOW}$JOB_DESC_FILE${NC}"
echo -e "Base Resume: ${YELLOW}base.md${NC}"
echo -e "Output: ${YELLOW}$OUTPUT_FILE${NC}"
echo ""

# Read the files
INSTRUCTIONS=$(cat .github/copilot-instructions.md)
BASE_RESUME=$(cat base.md)
JOB_DESC=$(cat "$JOB_DESC_FILE")

MODEL="claude-sonnet-4.5"

# Build the complete prompt
PROMPT="I need you to tailor a resume for a specific job posting.

INSTRUCTIONS TO FOLLOW:
$INSTRUCTIONS

---

BASE RESUME:
$BASE_RESUME

---

JOB DESCRIPTION:
$JOB_DESC

---

Please create a tailored version of the resume following the instructions above. 

IMPORTANT: Output ONLY the complete tailored resume in markdown format. Start with # Name and include all sections. Do not include any explanations, commentary, or code fences - just the resume content itself."

echo -e "${YELLOW}Running Copilot tailoring (this may take 60-90 seconds)...${NC}"
echo ""

# Run copilot and save output
copilot -p "$PROMPT" --model $MODEL --silent --allow-all > "$OUTPUT_FILE" 2>&1

# Check if output is valid
if [ -s "$OUTPUT_FILE" ]; then
    # Remove markdown code fences if copilot added them
    if grep -q '^```' "$OUTPUT_FILE"; then
        echo -e "${YELLOW}Cleaning up markdown code fences...${NC}"
        sed -i.bak '/^```markdown$/d; /^```$/d' "$OUTPUT_FILE"
        rm "${OUTPUT_FILE}.bak" 2>/dev/null || true
    fi
    
    echo -e "${GREEN}✓ Tailored resume created: $OUTPUT_FILE${NC}"
    echo ""
    echo -e "${BLUE}Next steps:${NC}"
    echo "1. Review the tailored resume: code $OUTPUT_FILE"
    echo "2. Score the improvement: ./score-cli.sh $JOB_DESC_FILE $OUTPUT_FILE"
    echo "3. Generate PDF/DOCX: ./export.sh $OUTPUT_FILE ${JOB_NAME}"
    echo "4. Compare with base: git diff --no-index base.md $OUTPUT_FILE"
else
    echo -e "${RED}Error: No output received from Copilot${NC}"
    rm "$OUTPUT_FILE"
    exit 1
fi
