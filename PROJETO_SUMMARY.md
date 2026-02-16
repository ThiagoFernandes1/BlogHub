# BlogHub - Professional Blog Platform

## 📊 Project Summary

**BlogHub** é uma plataforma profissional de blog completa, pronta para publicar no GitHub. O projeto segue as melhores práticas de desenvolvimento e padrões da indústria.

## 🎯 O que foi criado

### ✅ Backend (Node.js + Express + PostgreSQL)

```
backend/
├── src/
│   ├── config/              # Configuração do banco de dados
│   ├── controllers/         # Lógica de negócio
│   ├── middleware/          # Autenticação JWT
│   ├── routes/              # Definição de rotas API
│   ├── utils/               # Utilitários (JWT, etc)
│   └── server.js            # Servidor principal
├── package.json
├── .env.example
├── .gitignore
└── README.md
```

**Recursos:**
- ✅ Autenticação JWT completa
- ✅ API RESTful com 12+ endpoints
- ✅ Documentação Swagger/OpenAPI
- ✅ Hash de senhas com bcryptjs
- ✅ CRUD de artigos e comentários
- ✅ Paginação
- ✅ Contagem de views

---

### ✅ Frontend (React + Vite + CSS)

```
frontend/
├── src/
│   ├── components/         # Componentes reutilizáveis
│   ├── pages/              # Páginas (Home, Article, Auth, etc)
│   ├── services/           # Chamadas à API
│   ├── styles/             # CSS com design responsivo
│   ├── App.jsx
│   └── main.jsx
├── index.html
├── vite.config.js
├── package.json
└── .env.example
```

**Recursos:**
- ✅ 5 páginas principais
- ✅ Sistema de autenticação
- ✅ Listagem e paginação de artigos
- ✅ Detalhes de artigos com comentários
- ✅ Criação de novos artigos
- ✅ Design responsivo
- ✅ Interface moderna e profissional

---

### ✅ Banco de Dados (PostgreSQL)

**3 Tabelas principais:**

1. **users**
   - ID, username, email, password (hasheado)
   - bio e avatar_url
   - Timestamps

2. **articles**
   - ID, title, slug, content, excerpt
   - author_id (FK → users)
   - published flag, publicado_em
   - views_count
   - Timestamps

3. **comments**
   - ID, content
   - user_id (FK → users)
   - article_id (FK → articles)
   - Timestamps

**Relacionamentos:**
- Um usuário pode ter muitos artigos
- Um usuário pode deixar muitos comentários
- Um artigo pode ter muitos comentários

---

### ✅ Arquivos GitHub

```
.github/
├── ISSUE_TEMPLATE/
│   ├── bug_report.md
│   ├── feature_request.md
│   └── workflow.md
└── pull_request_template.md

CONTRIBUTING.md
LICENSE (MIT)
.gitignore
```

---

## 🚀 Como usar

### 1. Prepare o banco de dados

```bash
# Com Docker (Windows/Mac/Linux)
docker-compose up -d

# Ou use PostgreSQL local na porta 5432
```

### 2. Setup rápido (Windows)
```bash
setup.bat
```

### 3. Setup rápido (Mac/Linux)
```bash
chmod +x setup.sh
./setup.sh
```

### 4. Download manual

**Terminal 1 - Backend:**
```bash
cd backend
cp .env.example .env
npm install
npm run dev
```

**Terminal 2 - Frontend:**
```bash
cd frontend
cp .env.example .env
npm install
npm run dev
```

---

## 🌐 URLs

- **Frontend:** http://localhost:3000
- **Backend:** http://localhost:5000
- **API Docs:** http://localhost:5000/api-docs
- **Database:** localhost:5432

---

## 📋 Funcionalidades Implementadas

### Autenticação
- ✅ Registro de novos usuários
- ✅ Login com JWT
- ✅ Logout
- ✅ Perfil de usuário

### Artigos
- ✅ Listar artigos publicados
- ✅ Paginação
- ✅ Criar novo artigo (requer login)
- ✅ Editar artigo (apenas autor)
- ✅ Deletar artigo (apenas autor)
- ✅ Publicar/despublicar
- ✅ Contador de views

### Comentários
- ✅ Listar comentários
- ✅ Adicionar comentário (requer login)
- ✅ Deletar comentário (apenas autor)

### Frontend
- ✅ Header com navegação
- ✅ Páginas responsivas
- ✅ Loading states
- ✅ Error handling
- ✅ Design moderno

---

## 🔒 Segurança

- ✅ Senhas hasheadas com bcryptjs (10 rounds)
- ✅ Autenticação JWT
- ✅ CORS configurado
- ✅ Validação de inputs
- ✅ Proteção de rotas

---

## 📦 Dependências Principais

**Backend:**
- express (^4.18.2)
- pg (^8.11.3)
- jsonwebtoken (^9.1.2)
- bcryptjs (^2.4.3)
- swagger-ui-express (^5.0.0)

**Frontend:**
- react (^18.2.0)
- react-router-dom (^6.20.0)
- axios (^1.6.5)

---

## 📝 Estrutura de Commits Recomendada

```
git init
git add .
git commit -m "initial: project setup with full blog platform"
git remote add origin https://github.com/seu-usuario/blog-platform.git
git branch -M main
git push -u origin main
```

---

## 🎓 Próximos Passos para Melhorias

- [ ] Adicionar testes unitários (Jest)
- [ ] Implementar CI/CD (GitHub Actions)
- [ ] Adicionar sistema de drag & drop para upload de imagens
- [ ] Sistema de tags e categorias
- [ ] Search/filtro de artigos
- [ ] Dark mode
- [ ] Analytics
- [ ] Sistema de notifications

---

## 👨‍💻 Créditos

Projeto criado em: **16 de Fevereiro de 2026**

---

## 📄 Licença

MIT License - Veja o arquivo LICENSE

---

## 🤝 Contribuindo

Veja CONTRIBUTING.md para instruções

---

**Parabéns! 🎉 Seu projeto está pronto para publicar no GitHub!**

Dicas finais:
1. Customize o nome do projeto em package.json
2. Mude a URL do Git Remote
3. Adicione a descrição no GitHub
4. Considere adicionar uma badge de status
5. Configure secrets no GitHub para variáveis de ambiente

Happy coding! 🚀
