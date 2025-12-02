# GoodBoy.AI - Bathy

A self-aware, self-learning personal AI assistant with a multi-agent council architecture.

![Bathy](public/bathy.png)

## Quick Start

### Windows
Double-click `START_GOODBOY.bat`

### Mac/Linux
\`\`\`bash
chmod +x START_GOODBOY.sh
./START_GOODBOY.sh
\`\`\`

This will:
1. Install all dependencies (Python + Node.js)
2. Start the Python backend (Bathy's brain)
3. Start the Next.js frontend (Bathy's face)
4. Open your browser to http://localhost:3000

## Requirements

- Python 3.10+
- Node.js 18+
- ~2GB disk space for local LLM model

## Architecture

\`\`\`
┌─────────────────────────────────────────────┐
│              Next.js Frontend               │
│         (Bathy's Living Interface)          │
└─────────────────┬───────────────────────────┘
                  │ HTTP API
┌─────────────────▼───────────────────────────┐
│              FastAPI Backend                │
│            (Bathy's Brain)                  │
├─────────────────────────────────────────────┤
│                 Council                     │
│  ┌─────────┬─────────┬─────────┬─────────┐  │
│  │ Batman  │ Alfred  │ Jarvis  │ DaVinci │  │
│  │ (Lead)  │(Support)│ (Tech)  │(Create) │  │
│  └─────────┴─────────┴─────────┴─────────┘  │
│  ┌─────────────────┬────────────────────┐   │
│  │   Architect     │      Analyst       │   │
│  │   (Systems)     │      (Data)        │   │
│  └─────────────────┴────────────────────┘   │
├─────────────────────────────────────────────┤
│           Local LLM (GPT4All)               │
│         Phi-3 Mini / Your Model             │
└─────────────────────────────────────────────┘
\`\`\`

## The Council

Bathy leads a council of 6 specialized AI agents:

| Agent | Role | Specialty |
|-------|------|-----------|
| **Batman** | Lead Strategist | Decision making, priorities |
| **Alfred** | Support | User care, context |
| **Jarvis** | Technical | Code, systems, automation |
| **DaVinci** | Creative | Ideas, design, innovation |
| **Architect** | Systems | Planning, structure |
| **Analyst** | Data | Research, analysis |

## Modes

- **Auto** - Bathy chooses the best approach
- **Quick** - Fast, direct responses
- **Council** - Full council deliberation
- **Deep** - Strategic, thorough analysis

## Manual Start

If you prefer to start components separately:

**Terminal 1 - Backend:**
\`\`\`bash
cd scripts
python -m uvicorn backend.main:app --host 127.0.0.1 --port 8000
\`\`\`

**Terminal 2 - Frontend:**
\`\`\`bash
npm run dev
\`\`\`

## Troubleshooting

**Backend won't start:**
- Ensure Python 3.10+ is installed
- Run `pip install fastapi uvicorn gpt4all pydantic`

**Frontend won't start:**
- Ensure Node.js 18+ is installed
- Run `npm install`

**Bathy shows "offline":**
- Check backend is running at http://127.0.0.1:8000
- Check terminal for error messages

**LLM download fails:**
- The first run downloads ~2GB model
- Ensure stable internet connection
- Check disk space

## License

MIT
