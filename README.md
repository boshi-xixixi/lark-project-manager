# Lark Project Manager

AI-Powered Full Lifecycle Project Manager on Feishu/Lark.

Multi-Skill orchestration with AGENTS.md as the Agent brain. (Feishu CLI Creator Competition Entry)

## Features

- **Project Initialization**: Create and setup new projects with templates
- **Status Tracking**: Monitor project progress and milestones
- **Meeting Management**: Link meetings to projects and generate reports
- **Report Generation**: Automated project status reports
- **Multi-Skill Orchestration**: Leverage Feishu/Lark CLI skills for comprehensive management

## Quick Start

```bash
# Initialize a new project
./start.sh init <project-name>

# Check project status
./start.sh status <project-name>

# Generate project report
./start.sh report <project-name>
```

## Structure

```
lark-project-manager/
├── skills/
│   └── lark-project-manager/
│       ├── AGENTS.md          # Agent brain - orchestrates all operations
│       ├── SKILL.md           # Skill definition and usage guide
│       └── scripts/
│           ├── init_project.py    # Project initialization
│           ├── status.py          # Status tracking
│           ├── meeting_link.py    # Meeting integration
│           └── gen_report.py      # Report generation
├── .env.example               # Environment variables template
├── .gitignore                # Git ignore rules
├── LICENSE                   # MIT License
├── README.md                 # This file
└── start.sh                  # Main entry point
```

## AGENTS.md - The Agent Brain

The `AGENTS.md` file serves as the central orchestration layer, defining:
- Agent capabilities and responsibilities
- Decision-making workflows
- Skill invocation patterns
- Error handling strategies
- Context management protocols

## License

MIT License - see [LICENSE](LICENSE) file for details.