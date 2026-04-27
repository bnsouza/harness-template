# Agent instructions

Este projeto usa o padrão [AGENTS.md](https://agents.md/) para portabilidade entre agentes (Claude Code, Codex, Cursor, Amp, etc.).

**Leia `CLAUDE.md` na raiz.** Este arquivo é um ponteiro — todo o conteúdo operacional está lá. Em projetos onde o agente principal não lê `CLAUDE.md`, faça este arquivo um symlink ou cópia.

```bash
# Em sistemas POSIX
ln -sf CLAUDE.md AGENTS.md
```
