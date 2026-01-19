#!/bin/bash

# Automated resume scoring using Copilot CLI
# Usage: ./score-cli.sh <job-description-file> [resume-file]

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
    echo "Usage: ./score-cli.sh <job-description-file> [resume-file]"
    echo "Example: ./score-cli.sh job-descriptions/lab3-senior-security-engineer.md"
    echo "Example: ./score-cli.sh job-descriptions/lab3-senior-security-engineer.md roles/lab3-senior-security-engineer.md"
    exit 1
fi

JOB_DESC_FILE="$1"
RESUME_FILE="${2:-base.md}"

# Validate files exist
if [ ! -f "$JOB_DESC_FILE" ]; then
    echo -e "${RED}Error: Job description file not found: $JOB_DESC_FILE${NC}"
    exit 1
fi

if [ ! -f "$RESUME_FILE" ]; then
    echo -e "${RED}Error: Resume file not found: $RESUME_FILE${NC}"
    exit 1
fi

# Create score directory
mkdir -p score

# Extract names for output
JOB_NAME=$(basename "$JOB_DESC_FILE" .md)
RESUME_NAME=$(basename "$RESUME_FILE" .md)
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
SCORE_FILE="score/${JOB_NAME}_${RESUME_NAME}_${TIMESTAMP}.md"

echo -e "${GREEN}=== Automated Resume Scoring ===${NC}"
echo -e "Job Description: ${YELLOW}$JOB_DESC_FILE${NC}"
echo -e "Resume: ${YELLOW}$RESUME_FILE${NC}"
echo -e "Score Report: ${YELLOW}$SCORE_FILE${NC}"
echo ""

# Read files
JOB_DESC=$(cat "$JOB_DESC_FILE")
RESUME=$(cat "$RESUME_FILE")

MODEL="claude-sonnet-4.5"

# Build the scoring prompt
PROMPT="Please score this resume against the job description. Provide a detailed analysis.

JOB DESCRIPTION:
$JOB_DESC

---

RESUME:
$RESUME

---

Provide a comprehensive scoring analysis with:

## Overall Score: X/100

### Score Breakdown:

**Hard Requirements Match (40 points)**
- Required skills match: X/20
- Experience level match: X/10
- Location/special requirements: X/10

**Keyword Alignment (30 points)**
- Technical keywords: X/15
- Domain/methodology keywords: X/15

**Experience Relevance (20 points)**
- Similar roles/responsibilities: X/10
- Industry/domain match: X/10

**Presentation Quality (10 points)**
- Clear, quantified achievements: X/5
- ATS-friendly format: X/5

### Strengths:
- List 3-5 key strengths that match the role

### Gaps/Weaknesses:
- List 3-5 missing elements or weak areas

### Red Flags:
- Any critical dealbreakers or concerns

### Recommendation:
- APPLY / TAILOR FIRST / SKIP
- Brief reasoning

### If Score < 70:
- Top 3 specific changes to improve the score"

echo -e "${YELLOW}Running Copilot analysis (this may take 30-60 seconds)...${NC}"
echo ""

# Run copilot and save output
copilot -p "$PROMPT" --model $MODEL --silent --allow-all > "$SCORE_FILE" 2>&1

# Check if output is valid
if [ -s "$SCORE_FILE" ]; then
    # Extract score from file (looking for "Overall Score: X/100")
    SCORE=$(grep -oE "Overall Score:\s*[0-9]+" "$SCORE_FILE" 2>/dev/null | grep -oE "[0-9]+" || echo "?")
    
    echo -e "${GREEN}✓ Score Report Created: $SCORE_FILE${NC}"
    echo ""
    
    # Color code the score
    if [ "$SCORE" != "?" ]; then
        echo -n "Score: "
        if [ "$SCORE" -ge 70 ]; then
            echo -e "${GREEN}${SCORE}/100${NC} - Strong Match"
        elif [ "$SCORE" -ge 60 ]; then
            echo -e "${YELLOW}${SCORE}/100${NC} - Tailor First"
        else
            echo -e "${RED}${SCORE}/100${NC} - Weak Match"
        fi
    fi
    
    # Show first few lines of the score
    echo ""
    echo -e "${BLUE}Score Summary:${NC}"
    head -n 20 "$SCORE_FILE"
    echo ""
    echo -e "${YELLOW}Full report: $SCORE_FILE${NC}"
    echo ""
    echo -e "${BLUE}Next steps:${NC}"
    echo "1. Review full report: cat $SCORE_FILE"
    echo "2. If score < 70: ./tailor-cli.sh $JOB_DESC_FILE"
    echo "3. Re-score after tailoring: ./score-cli.sh $JOB_DESC_FILE roles/${JOB_NAME}.md"
else
    echo -e "${RED}Error: No output received from Copilot${NC}"
    rm "$SCORE_FILE"
    exit 1
fi
