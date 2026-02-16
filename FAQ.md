# ❓ FAQ - Perguntas Frequentes

## Instalação & Setup

### P: Como instalar as dependências?
**R:** Execute `npm install` em ambas as pastas (backend e frontend), ou use os scripts de setup:
```bash
# Windows
setup.bat

# Mac/Linux
chmod +x setup.sh
./setup.sh
```

### P: Qual versão do Node.js preciso?
**R:** Node.js 18.0.0 ou superior. Verifique com `node --version`.

### P: Como configuro o banco de dados?
**R:** Dois jeitos:
1. **Com Docker:** `docker-compose up -d`
2. **Local:** Instale PostgreSQL e certifique-se de está rodando na porta 5432

### P: Preciso mudar as variáveis de ambiente?
**R:** Sim, em produção. Para desenvolvimento, os valores padrão funcionam. Mude o JWT_SECRET sempre em produção.

---

## Execução

### P: Como inicio o projeto?
**R:** Três terminais:
```bash
# Terminal 1 - PostgreSQL (se não usar Docker)
# Inicie seu PostgreSQL

# Terminal 2 - Backend
cd backend && npm run dev

# Terminal 3 - Frontend
cd frontend && npm run dev
```

### P: Por que recebo erro de conexão com o banco?
**R:** Verifique se:
- Docker está rodando (`docker ps`)
- PostgreSQL está em `localhost:5432`
- Credenciais no `.env` estão corretas

### P: Como vejo a documentação da API?
**R:** Acesse `http://localhost:5000/api-docs` quando o backend estiver rodando.

---

## Desenvolvimento

### P: Como crio um novo artigo?
**R:** 
1. Faça login em `http://localhost:3000/login`
2. Clique em "New Article"
3. Preencha o formulário e publique

### P: Como deixo um comentário?
**R:** Faça login, vá para um artigo e clique em "Post Comment".

### P: Posso editar artigos já publicados?
**R:** Não na interface UI atual, mas a API suporta (PUT /api/articles/:id).

### P: Como altero a senha do usuário?
**R:** Não hay funcionalidade implementada ainda. Você pode adicionar!

---

## Problemas Comuns

### P: "Port 5000 is already in use"
**R:** Mude a porta em `backend/.env`:
```
PORT=5001
```
E atualize a URL do frontend em `frontend/.env`.

### P: "Port 3000 is already in use"
**R:** Mude em `frontend/vite.config.js`:
```js
server: {
  port: 3001,
  // ...
}
```

### P: Erro de CORS
**R:** O servidor Express tem CORS habilitado. Verifique se:
- Frontend e Backend estão em URLs diferentes
- Backend está rodando na port correta

### P: Erro "Cannot find module 'pg'"
**R:** Execute `npm install` novamente no backend.

### P: Página em branco no frontend
**R:** Verifique:
- Se backend está rodando
- Console do navegador (F12) para erros
- Se a URL da API está correta no `.env`

### P: Login não funciona
**R:** 
- Verifique credenciais
- Verifique se o usuário foi criado via register
- Veja console do servidor por erros

---

## Segurança

### P: As senhas são seguras?
**R:** Sim, usam bcryptjs com 10 rounds de hash.

### P: O JWT é seguro?
**R:** Para desenvolvimento sim. Em produção, mude `JWT_SECRET` para algo diferente.

### P: Como faço para resetar a senha?
**R:** Não está implementado ainda. Adicione como feature!

---

## Banco de Dados

### P: Como resetar o banco?
**R:** Apague o container Docker:
```bash
docker-compose down -v
docker-compose up -d
```

### P: Onde estão armazenados os dados?
**R:** Em `postgres_data/` (criado pelo Docker).

### P: Posso usar outro banco de dados?
**R:** Sim, mas precisará ajustar o SQL em `backend/src/config/init-db.js`.

### P: Como vejo os dados do banco?
**R:** Use um cliente PostgreSQL:
- pgAdmin (UI web)
- DBeaver
- VSCode com extensão SQL

---

## Deploy

### P: Como faço deploy para produção?
**R:** Veja o README.md para instruções. Basicamente:
1. Prepare um servidor com Node.js e PostgreSQL
2. Clone o repo
3. Configure variáveis de ambiente
4. Execute deploy commands

### P: Posso usar Heroku?
**R:** Sim, adicione Procfile e configure PostgreSQL add-on.

### P: Como faço CI/CD?
**R:** Configure GitHub Actions em `.github/workflows/`.

---

## Contribuição

### P: Como faço para contribuir?
**R:** Veja `CONTRIBUTING.md`. Resumindo:
1. Fork o repo
2. Crie uma branch: `git checkout -b feature/sua-feature`
3. Commit: `git commit -am 'Add feature'`
4. Push: `git push origin feature/sua-feature`
5. Abra Pull Request

### P: Qual é o código de conduta?
**R:** Seja respeitoso com todos. Veja CONTRIBUTING.md.

---

## Performance

### P: Por que está lento?
**R:** Verifique:
- Conexão com banco de dados
- Network da sua máquina
- Se há muitos artigos (implemente cache)

### P: Como otimizo a performance?
**R:** Algumas ideias:
- Adicione índices de banco de dados
- Implemente cache com Redis
- Use CDN para assets estáticos
- Comprima respostas com gzip

---

## Extensões & Features

### P: Como adiciono novas features?
**R:** Exemplo: Sistema de tags

1. **Backend:**
   - Crie tabela `tags` no banco
   - Crie controller para tags
   - Crie routes para tags

2. **Frontend:**
   - Crie componente de tags
   - Adicione à página de artigos
   - Faça requisições para API

### P: Posso adicionar upload de imagens?
**R:** Sim! Você pode usar:
- Multer (local upload)
- Cloudinary
- AWS S3

### P: Quero adicionar dark mode!
**R:** Adicione um toggle no Header e use CSS variables ou TailwindCSS.

---

## Dúvidas Técnicas

### P: Como funciona a autenticação?
**R:** 
1. Usuário faz login
2. Backend gera JWT com userId
3. Frontend armazena em localStorage
4. Cada requeste, JWT é enviado no header
5. Backend valida JWT antes de processar

### P: Por que usar slug em vez de ID?
**R:** URLs mais legíveis. `/articles/meu-artigo` vs `/articles/123`.

### P: Como as relações do banco funcionam?
**R:** Chaves estrangeiras:
- Cada artigo tem um `author_id` → users
- Cada comentário tem `user_id` e `article_id`

---

## Suporte

Ainda tem dúvidas?
- Abra uma issue no GitHub
- Veja a documentação completa em README.md
- Consulte os comentários do código

---

**Última atualização:** 16 de Fevereiro de 2026

Happy coding! 🚀
