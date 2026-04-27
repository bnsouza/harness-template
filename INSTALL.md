# Instalação

## Cenário A — Projeto novo (greenfield)

```bash
# 1. Cria seu repositório a partir do template
gh repo create minha-org/meu-projeto --template sua-org/harness-template --private
git clone git@github.com:minha-org/meu-projeto.git
cd meu-projeto

# 2. Bootstrap conduzido pelo Claude Code
claude
> /bootstrap
```

O `/bootstrap` te entrevista, propõe defaults para cada decisão, e preenche todos os placeholders. Saída: árvore pronta para começar a codar.

## Cenário B — Projeto existente (brownfield)

### Opção 1 — degit (não traz histórico do template)

```bash
cd meu-projeto-existente

# Copia arquivos do template para a raiz, sem sobrescrever existentes
npx degit sua-org/harness-template . --force

# Verifica se nenhum arquivo crítico foi sobrescrito
git status

# Bootstrap em modo brownfield (lê o que já existe e adapta)
claude
> /bootstrap --brownfield
```

### Opção 2 — cherry-pick manual

Quando você tem arquivos sensíveis e não quer que `degit` toque em nada:

```bash
# Clone o template em pasta temporária
git clone git@github.com:sua-org/harness-template.git /tmp/harness-template

# Copie só o que precisa, conferindo cada arquivo
cp -i /tmp/harness-template/SPEC.md ./
cp -i /tmp/harness-template/CLAUDE.md ./
cp -ir /tmp/harness-template/.claude ./
cp -ir /tmp/harness-template/docs ./

# Bootstrap brownfield
claude
> /bootstrap --brownfield
```

### Opção 3 — auditoria primeiro, instalação depois

Útil quando você não tem certeza se vale a pena adotar:

```bash
# Clone template e copie só o SPEC para auditoria
cd meu-projeto
curl -o SPEC-temp.md https://raw.githubusercontent.com/sua-org/harness-template/main/SPEC.md

claude
> Leia SPEC-temp.md e me dê uma estimativa rápida: 
> em quanto tempo (em horas) eu adoto isso aqui? 
> Quais seriam os 3 itens de maior alavancagem para começar?

# Decida com base no relatório
rm SPEC-temp.md
```

## Após o bootstrap

```bash
# Audite o resultado
claude
> /audit

# Comite o harness
git add .
git commit -m "chore(harness): bootstrap inicial via /bootstrap"
git push
```

## Atualizando o harness ao longo do tempo

O harness evolui via `/ratchet`:

```bash
# Quando observar uma falha
claude
> /ratchet "bug X aconteceu porque Y não estava sendo verificado"
```

E periodicamente (ex: trimestral), revise o que ficou obsoleto:

```bash
claude
> Revise o CLAUDE.md, .claude/rules/ e .claude/agents/ procurando 
> regras que podem ter virado dead weight com a evolução do modelo. 
> Proponha remoções, mas não execute.
```

## Manutenção do template upstream

Se você é o mantenedor do template:

```bash
# A cada 3-6 meses, aplique o ratchet ao próprio template
git clone git@github.com:sua-org/harness-template.git
cd harness-template
claude
> Audite este template contra a documentação oficial mais recente do 
> Claude Code (claude.com/docs) e proponha atualizações. Foque em 
> features novas (skills, output styles, hooks novos) e em padrões 
> que se firmaram na comunidade desde a última revisão.
```
