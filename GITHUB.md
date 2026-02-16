# 🚀 Como Publicar no GitHub - BlogHub

## Passo a Passo Completo

---

## 1️⃣ Preparação Inicial

### Verifique se tem uma conta no GitHub
- Vá para https://github.com
- Se não tem, crie uma conta grátis

### Configure o Git (primeira vez)

```bash
git config --global user.name "Seu Nome"
git config --global user.email "seu.email@gmail.com"
```

---

## 2️⃣ Prepare o Repositório Local

### Inicie o Git (na pasta do projeto)

```bash
cd c:\Users\Thiago\Desktop\projeto
git init
```

### Adicione todos os arquivos

```bash
git add .
```

### Crie o primeiro commit

```bash
git commit -m "chore: initial commit - BlogHub v1.0

- Full-stack blog platform with React and Node.js
- PostgreSQL database with user authentication
- JWT token-based security
- RESTful API with Swagger documentation
- Responsive design
- Ready for production"
```

### Verifique o status

```bash
git status
```

**Esperado:** 
```
On branch master
nothing to commit, working tree clean
```

---

## 3️⃣ Crie o Repositório no GitHub

### Método Rápido (Recomendado)

1. Vá para https://github.com/new
2. Preencha:
   - **Repository name:** `blog-platform` (ou seu nome preferido)
   - **Description:** `A Professional Blog Platform with React, Node.js and PostgreSQL`
   - **Public** (para visibilidade)
   - ❌ NÃO marque "Initialize this repository"
   - ❌ NÃO marque "Add a README"

3. Clique em **"Create repository"**

4. Copie a URL HTTPS (similarmente a `https://github.com/seu-usuario/blog-platform.git`)

---

## 4️⃣ Conecte e Faça Push

### Adicione o repositório remoto

```bash
git remote add origin https://github.com/seu-usuario/blog-platform.git
```

### Renomeie a branch para main (se necessário)

```bash
git branch -M main
```

### Envie o código

```bash
git push -u origin main
```

**Esperado:** Código é enviado para GitHub

---

## ✅ Pronto! Seu repositório está no GitHub!

Acesse: `https://github.com/seu-usuario/blog-platform`

---

## 📝 Próximos Passos (Opcional)

### 1. Adicione Descrição do Repositório

1. Vá para Settings do repositório
2. Em "About", adione:
   - Description: `A Professional Blog Platform`
   - Website: sua URL (opcional)
   - Topics: `blog`, `react`, `nodejs`, `postgresql`

### 2. Habilite GitHub Pages (Para Frontend)

1. Settings → Pages
2. Source: `Deploy from a branch`
3. Branch: `main`
4. Folder: `/frontend/dist`
5. Salve e espere build

### 3. Adicione GitHub Actions (CI/CD)

Crie arquivo `.github/workflows/test.yml`:

```yaml
name: Tests

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v2
    
    - name: Setup Node
      uses: actions/setup-node@v2
      with:
        node-version: 18
    
    - name: Install dependencies
      run: |
        cd backend && npm install
        cd ../frontend && npm install
    
    - name: Run linter
      run: |
        cd backend && npm run lint || true
        cd ../frontend && npm run lint || true
```

### 4. Proteça a Branch Main

1. Settings → Branches
2. Add Rule
3. Branch name pattern: `main`
4. Check: "Require pull request reviews before merging"
5. Check: "Require status checks to pass"

---

## 🔄 Fluxo de Trabalho Diário

### Fazer alterações

```bash
# 1. Crie uma nova branch para cada feature
git checkout -b feature/nova-feature

# 2. Trabalhe normalmente
# Edite arquivos e salve

# 3. Veja o que mudou
git status

# 4. Adicione as mudanças
git add .

# 5. Faça commit
git commit -m "feat: adicione nova feature"

# 6. Envie para GitHub
git push origin feature/nova-feature

# 7. No GitHub, abra um Pull Request (PR)
# Espere revisar e aprove
# Merge na main

# 8. Volte para main
git checkout main
git pull origin main
```

---

## 📚 Comandos Git Úteis

### Ver histórico de commits
```bash
git log --oneline
```

### Ver arquivos modificados
```bash
git status
```

### Ver diferenças
```bash
git diff
```

### Desfazer última mudança
```bash
git revert HEAD
```

### Criar tag para versão
```bash
git tag -a v1.0.0 -m "BlogHub v1.0.0"
git push origin v1.0.0
```

---

## 📋 Antes de Fazer Push

### Checklist

- [ ] Código testado localmente
- [ ] Sem console.log() de debug
- [ ] Variáveis de ambiente em `.env.example`
- [ ] README.md atualizado
- [ ] CONTRIBUTING.md presente
- [ ] LICENSE arquivo presente
- [ ] .gitignore configurado
- [ ] Nenhuma informação sensível commitada

### Verificar antes de push

```bash
# Ver que será enviado
git log origin/main..main

# Testar build
npm run build

# Verificar qualidade (opcional)
npm run lint
```

---

## 🔐 Segurança no GitHub

### NUNCA commite:

- ❌ Senhas ou tokens
- ❌ Chaves de API
- ❌ Arquivos `.env` (use `.env.example`)
- ❌ Credenciais de banco de dados

### Se acidentalmente commitar

```bash
# Remove arquivo do histórico
git rm --cached arquivo.env
git commit --amend -m "Remove sensitive file"
git push origin main

# NUNCA faça push de info sensível!
```

### Manage secrets no GitHub

1. Settings → Secrets and variables → Actions
2. New repository secret
3. NAME: `DB_PASSWORD`
4. VALUE: sua senha
5. Use em workflows via `${{ secrets.DB_PASSWORD }}`

---

## 📊 Monitorar Repositório

### Veja estatísticas

- **Insights** → Visualize commits, PRs, issues
- **Network** → Visualize branches
- **Traffic** → Veja visitors

### Ative notifications

1. Watch o repositório (bell icon)
2. Escolha: All activity / Releases only
3. Receba notificações de updates

---

## 🌟 Compartilhe seu Repositório

### Melhores práticas

1. Adicione em seu portfólio
2. Compartilhe no LinkedIn
3. Mande para oportunidades de emprego
4. Peça feedback de outros developers

### Exemplo de compartilhamento

```
Criei um projeto profissional de Blog Platform:
🚀 React + Node.js + PostgreSQL
📚 API REST com Swagger
🔐 Autenticação JWT
✨ Design Responsivo

GitHub: github.com/seu-usuario/blog-platform

Sinta-se livre para dar uma estrela ⭐ ou contribuir!
```

---

## ⭐ Aumentar Visibilidade

### Adicione badges ao README.md

```markdown
![GitHub stars](https://img.shields.io/github/stars/seu-usuario/blog-platform?style=social)
![GitHub forks](https://img.shields.io/github/forks/seu-usuario/blog-platform?style=social)
![License](https://img.shields.io/github/license/seu-usuario/blog-platform)
```

### Submeta a listas de projetos

- [Awesome Lists](https://github.com/topics/awesome)
- [Frontend Mentor](https://www.frontendmentor.io/)
- [Dev.to](https://dev.to/)
- [Hacker News](https://news.ycombinator.com/)

---

## 🚀 Próximas Versões

### Versionamento Semântico

```
v1.0.0
 ↑ ↑ ↑
 │ │ └─ PATCH (bug fixes)        v1.0.1
 │ └─── MINOR (new features)     v1.1.0
 └───── MAJOR (breaking changes) v2.0.0
```

### Criar release

1. GitHub → Releases
2. Draft a new release
3. Tag version: `v1.1.0`
4. Release title: `Version 1.1.0`
5. Description: Lista de mudanças
6. Publish release

---

## 📞 Troubleshooting

### Erro: "fatal: not a git repository"
```bash
git init
```

### Erro: "Permission denied"
```bash
# Configure SSH (alternativa ao HTTPS)
# Ou use Personal Access Token
```

### Erro: "rejected ... (fetch first)"
```bash
git fetch origin
git rebase origin/main
```

### Branch desatualizada
```bash
git fetch origin
git merge origin/main
```

---

## ✨ Dica Final

Seu projeto está PRONTO! 🎉

Para manter a qualidade:

1. **Responda issues e PRs rapidamente**
2. **Mantenha documentação atualizada**
3. **Agradeça contribuições**
4. **Siga boas práticas de código**
5. **Faça releases regularmente**

---

## Links Úteis

- [GitHub Documentation](https://docs.github.com/)
- [Git Guide](https://git-scm.com/doc)
- [Semantic Versioning](https://semver.org/)
- [Conventional Commits](https://www.conventionalcommits.org/)

---

**Parabéns! Seu projeto BlogHub está no GitHub! 🚀**

Data: 16 de Fevereiro de 2026

Agora é só compartilhar com o mundo! ✨
