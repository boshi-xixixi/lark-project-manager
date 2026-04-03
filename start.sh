#!/bin/bash

# Lark Project Manager - Main Entry Point
set -e

echo "🚀 Lark Project Manager"
echo "========================="

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# Load environment variables
if [ -f .env ]; then
    export $(grep -v '^#' .env | xargs)
fi

# Check Python dependencies
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is required but not installed."
    exit 1
fi

# Install dependencies if needed
if ! python3 -c "import requests" &> /dev/null; then
    echo "Installing dependencies..."
    pip3 install requests python-dotenv -q
fi

case "$1" in
    init)
        if [ -z "$2" ]; then
            echo "Usage: $0 init <project-name>"
            exit 1
        fi
        echo "Initializing project: $2"
        python3 skills/lark-project-manager/scripts/init_project.py "$2"
        ;;
    status)
        if [ -z "$2" ]; then
            echo "Usage: $0 status <project-name>"
            exit 1
        fi
        echo "Checking status for: $2"
        python3 skills/lark-project-manager/scripts/status.py "$2"
        ;;
    report)
        if [ -z "$2" ]; then
            echo "Usage: $0 report <project-name>"
            exit 1
        fi
        echo "Generating report for: $2"
        python3 skills/lark-project-manager/scripts/gen_report.py "$2"
        ;;
    meeting)
        if [ -z "$2" ] || [ -z "$3" ]; then
            echo "Usage: $0 meeting <project-name> <meeting-url>"
            exit 1
        fi
        echo "Linking meeting to project: $2"
        python3 skills/lark-project-manager/scripts/meeting_link.py "$2" "$3"
        ;;
    *)
        echo "Lark Project Manager - AI-Powered Full Lifecycle Project Manager"
        echo ""
        echo "Commands:"
        echo "  init <name>     Initialize a new project"
        echo "  status <name>   Show project status"
        echo "  report <name>   Generate project report"
        echo "  meeting <name> <url>  Link meeting to project"
        echo ""
        echo "Example:"
        echo "  $0 init my-awesome-project"
        ;;
esac
