# Claude Code Skills & Configuration

> Personal collection of Claude Code skills, agents, commands, and coding rules.
> Portable across machines — one repo to sync your entire Claude Code setup.

---

## Quick Start

```bash
git clone https://github.com/HZZ504/claude-skills.git
cd claude-skills

# Install everything
./install.sh all

# Or install specific components
./install.sh skills
./install.sh agents
./install.sh commands
./install.sh rules
```

Restart Claude Code after installation.

---

## What's Inside

| Component | Count | Location | Description |
|-----------|-------|----------|-------------|
| **Skills** | 1 | `skills/` | SDLC documentation lifecycle manager |
| **Agents** | 160 | `agents/` | Specialized AI agents for every domain |
| **Commands** | 60 | `commands/` | Slash commands for common workflows |
| **Rules** | 13 dirs | `rules/` | Coding standards (common + 12 languages) |

---

## Skills

Custom skills that extend Claude Code's capabilities beyond what marketplace plugins provide.

| Skill | Description |
|-------|-------------|
| **doc-sync** | SDLC documentation lifecycle manager with 6 phases: `plan`, `dev`, `test`, `release`, `deploy`, `retro` |

### doc-sync

Single skill that manages the entire documentation lifecycle. Invoked as `/doc-sync <phase>`:

```
/doc-sync plan       # After plan discussion -> generate design docs
/doc-sync dev        # During development -> update task progress
/doc-sync test       # After dev complete -> generate QA artifacts
/doc-sync release    # After QA passes -> sync all technical docs from code
/doc-sync deploy     # After deployment -> update ops docs
/doc-sync retro      # Post-release -> retrospective notes + roadmap adjustments
```

---

## Agents (160)

Organized by domain:

### Engineering (23)
AI Engineer, Backend Architect, Code Reviewer, Data Engineer, Database Optimizer, DevOps Automator, Embedded Firmware Engineer, Feishu Integration Developer, Frontend Developer, Git Workflow Master, Incident Response Commander, Mobile App Builder, Rapid Prototyper, Security Engineer, Senior Developer, Software Architect, Solidity Smart Contract Engineer, SRE, Technical Writer, Threat Detection Engineer, WeChat Mini Program Developer, Autonomous Optimization Architect, AI Data Remediation Engineer

### Marketing (26)
App Store Optimizer, Baidu SEO Specialist, Bilibili Content Strategist, Content Creator, Douyin Strategist, Growth Hacker, Instagram Curator, Kuaishou Strategist, LinkedIn Content Creator, Livestream Commerce Coach, Podcast Strategist, Private Domain Operator, Reddit Community Builder, SEO Specialist, Short-Video Editing Coach, Social Media Strategist, TikTok Strategist, Twitter Engager, WeChat Official Account Manager, Weibo Strategist, Xiaohongshu Specialist, Zhihu Strategist, Book Co-Author, Cross-Border E-Commerce Specialist, China E-Commerce Operator, Carousel Growth Engine

### Code Review & Build (18)
Python Reviewer, TypeScript Reviewer, Rust Reviewer, Go Reviewer, Java Reviewer, C++ Reviewer, Kotlin Reviewer, Flutter Reviewer, Code Reviewer, Database Reviewer, Security Reviewer, Python Build Resolver, Rust Build Resolver, Go Build Resolver, Java Build Resolver, C++ Build Resolver, Kotlin Build Resolver, PyTorch Build Resolver

### Sales (9)
Account Strategist, Sales Coach, Deal Strategist, Discovery Coach, Sales Engineer, Outbound Strategist, Pipeline Analyst, Proposal Strategist, Sales Data Extraction Agent

### Design & UX (8)
Brand Guardian, Image Prompt Engineer, Inclusive Visuals Specialist, UI Designer, UX Architect, UX Researcher, Visual Storyteller, Whimsy Injector

### Paid Media (7)
PPC Campaign Strategist, Paid Social Strategist, Paid Media Auditor, Ad Creative Strategist, Programmatic & Display Buyer, Search Query Analyst, Tracking & Measurement Specialist

### Testing & QA (8)
Accessibility Auditor, API Tester, Evidence Collector, Performance Benchmarker, Reality Checker, Test Results Analyzer, Tool Evaluator, Workflow Optimizer

### Product (5)
Product Manager, Sprint Prioritizer, Feedback Synthesizer, Trend Researcher, Behavioral Nudge Engine

### Project Management (6)
Project Shepherd, Studio Producer, Studio Operations, Senior Project Manager, Experiment Tracker, Jira Workflow Steward

### Game Development (5)
Game Designer, Game Audio Engineer, Level Designer, Narrative Designer, Technical Artist

### XR & Spatial (5)
XR Cockpit Interaction Specialist, XR Immersive Developer, XR Interface Architect, visionOS Spatial Engineer, macOS Spatial/Metal Engineer

### Specialized (19)
Agents Orchestrator, Blockchain Security Auditor, Compliance Auditor, Cultural Intelligence Strategist, Developer Advocate, Document Generator, Healthcare Marketing Compliance, Identity Graph Operator, Legal Compliance Checker, LSP/Index Engineer, MCP Builder, Model QA Specialist, Recruitment Specialist, Study Abroad Advisor, Supply Chain Strategist, Terminal Integration Specialist, Workflow Architect, ZK Steward, Government Digital Presales Consultant

### Support & Operations (6)
Analytics Reporter, Executive Summary Generator, Finance Tracker, Infrastructure Maintainer, Support Responder, Data Consolidation Agent, Report Distribution Agent

---

## Commands (60)

Slash commands for common development workflows:

| Category | Commands |
|----------|----------|
| **Code Review** | `/code-review`, `/python-review`, `/cpp-review`, `/go-review`, `/kotlin-review`, `/rust-review` |
| **Testing** | `/tdd`, `/e2e`, `/test-coverage`, `/verify`, `/quality-gate` |
| **Build Fix** | `/build-fix`, `/cpp-build`, `/go-build`, `/rust-build`, `/kotlin-build`, `/gradle-build` |
| **Documentation** | `/docs`, `/update-docs`, `/update-codemaps` |
| **Session** | `/save-session`, `/resume-session`, `/sessions`, `/checkpoint` |
| **Planning** | `/plan`, `/orchestrate`, `/multi-plan`, `/multi-execute` |
| **Refactoring** | `/refactor-clean`, `/prune`, `/evolve` |
| **DevOps** | `/pm2`, `/devfleet`, `/loop-start`, `/loop-status` |
| **AI/ML** | `/eval`, `/learn`, `/learn-eval`, `/prompt-optimize`, `/model-route` |
| **Multi-Agent** | `/multi-workflow`, `/multi-frontend`, `/multi-backend` |

---

## Rules

Layered coding standards: common (language-agnostic) + language-specific overrides.

```
rules/
├── common/              # Universal principles (always loaded)
│   ├── coding-style.md
│   ├── git-workflow.md
│   ├── testing.md
│   ├── performance.md
│   ├── patterns.md
│   ├── hooks.md
│   ├── agents.md
│   ├── security.md
│   └── development-workflow.md
├── python/
├── typescript/
├── golang/
├── swift/
├── rust/
├── cpp/
├── csharp/
├── java/
├── kotlin/
├── perl/
└── php/
```

Language-specific rules override common rules where language idioms differ. See `rules/README.md` for details.

---

## Directory Structure

```
claude-skills/
├── README.md
├── install.sh           # One-command installer
├── skills/              # Custom skills (SKILL.md format)
│   └── doc-sync/
├── agents/              # Agent definitions (.md)
├── commands/            # Slash command definitions (.md)
└── rules/               # Coding standards (common + per-language)
```

---

## Adding New Skills

1. Create a directory under `skills/`:
   ```
   skills/my-skill/
   └── SKILL.md
   ```

2. Follow the SKILL.md format:
   ```markdown
   ---
   name: my-skill
   description: Use when [specific triggering conditions]
   ---

   # My Skill

   ## Overview
   ...
   ```

3. Run `./install.sh skills` to deploy.

---

## License

Personal use. Not affiliated with Anthropic.
