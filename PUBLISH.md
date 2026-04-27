# Como publicar este template no GitHub

## Passo 1: Criar o repositório no GitHub

1. Acesse https://github.com/new
2. Preencha:
   - **Nome do repositório**: `harness-template` (ou outro nome de sua preferência)
   - **Descrição**: "Stack-agnostic harness engineering template for Claude Code projects"
   - **Visibilidade**: Public (para que outros possam usar como template)
   - ⚠️ **NÃO** marque "Add a README file"
   - ⚠️ **NÃO** marque "Add .gitignore"
   - ⚠️ **NÃO** marque "Choose a license"
3. Clique em "Create repository"

## Passo 2: Fazer push do código local

```bash
# Adicionar o remote (substitua SEU_USUARIO pelo seu username do GitHub)
git remote add origin git@github.com:SEU_USUARIO/harness-template.git

# Fazer push da branch main
git push -u origin main
```

Se preferir HTTPS em vez de SSH:
```bash
git remote add origin https://github.com/SEU_USUARIO/harness-template.git
git push -u origin main
```

## Passo 3: Configurar como Template Repository

1. Acesse o repositório no GitHub
2. Vá em **Settings** (engrenagem no canto superior direito)
3. Na seção "General", encontre a opção **Template repository**
4. Marque a checkbox ✅ **Template repository**
5. A página será recarregada

## Passo 4: Configurar Topics (opcional mas recomendado)

1. Na página principal do repo, clique em ⚙️ ao lado de "About"
2. Adicione topics relevantes:
   - `claude-code`
   - `harness-engineering`
   - `ai-agents`
   - `template`
   - `boilerplate`
3. Clique em "Save changes"

## Passo 5: Testar o template

1. Acesse seu repositório no GitHub
2. Você verá um botão verde **"Use this template"** ao lado de "Code"
3. Clique nele e teste criando um repositório de exemplo
4. Clone o novo repo e rode `claude "/bootstrap"` para verificar que tudo funciona

## Passo 6: Divulgar (opcional)

Considere:
- Criar uma release (v1.0.0) com changelog
- Compartilhar no Twitter/LinkedIn mencionando @anthropic
- Adicionar um badge no README: `[![Use this template](https://img.shields.io/badge/use-this%20template-blue)](https://github.com/SEU_USUARIO/harness-template/generate)`

## Estrutura final no GitHub

Quando publicado corretamente, usuários verão:

- Badge "Template" ao lado do nome
- Botão "Use this template" destacado
- Topics configurados
- README explicando como usar
- LICENSE clara (MIT)
- CONTRIBUTING.md para colaboradores

## Comandos completos (resumo)

```bash
# Configure seu usuário se ainda não fez
git config --global user.name "Seu Nome"
git config --global user.email "seu@email.com"

# Push (substitua SEU_USUARIO)
git remote add origin git@github.com:SEU_USUARIO/harness-template.git
git push -u origin main

# Depois vá no GitHub e marque como Template Repository
```

## Troubleshooting

**Erro ao fazer push**: Verifique se você tem permissão SSH configurada ou use HTTPS.

**Template repository option não aparece**: Certifique-se que o repo é público.

**Botão "Use this template" não aparece**: Aguarde alguns minutos após marcar como template, às vezes leva um tempo para refletir.

## Próximos passos após publicar

1. Crie issues para features futuras
2. Configure GitHub Actions para CI (já incluído em `.github/workflows/ci.yml`)
3. Adicione exemplos de uso na wiki
4. Considere criar um vídeo demo do `/bootstrap` em ação

Boa sorte! 🚀
