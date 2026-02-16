# 🧪 Guia de Testes - BlogHub

## Como testar a aplicação antes de publicar no GitHub

---

## ✅ Preparação

### 1. Inicie todos os serviços

```bash
# Terminal 1: PostgreSQL (se usar Docker)
docker-compose up -d

# Terminal 2: Backend
cd backend
npm run dev

# Terminal 3: Frontend
cd frontend
npm run dev
```

### 2. Acesse as URLs

- Frontend: http://localhost:3000
- Backend: http://localhost:5000
- API Docs: http://localhost:5000/api-docs

---

## 🧑‍💻 Testes de Autenticação

### ✅ Teste 1: Registrar novo usuário

1. Acesse: http://localhost:3000/register
2. Preencha:
   - Username: `testuser`
   - Email: `test@example.com`
   - Password: `password123`
   - Confirm: `password123`
3. Clique em "Register"
4. **Esperado:** Redirecionado para `/dashboard`

### ✅ Teste 2: Tentar registrar com email existente

1. Acesse: http://localhost:3000/register
2. Use o mesmo email do teste anterior
3. **Esperado:** Erro "User already exists"

### ✅ Teste 3: Login com credenciais corretas

1. Acesse: http://localhost:3000/login
2. Email: `test@example.com`
3. Password: `password123`
4. **Esperado:** Redirecionado para `/dashboard`, username aparece no header

### ✅ Teste 4: Login com credenciais incorretas

1. Acesse: http://localhost:3000/login
2. Email: qualquer email
3. Password: qualquer senha
4. **Esperado:** Erro "Invalid credentials"

### ✅ Teste 5: Logout

1. Faça login primeiro
2. Clique em "Logout" no header
3. **Esperado:** Redirecionado para home, username desaparece

---

## 📝 Testes de Artigos

### ✅ Teste 6: Visualizar artigos (público)

1. Acesse: http://localhost:3000/
2. **Esperado:** 
   - Vê heróigem com "Welcome to BlogHub"
   - Lista de artigos (se houver)
   - Paginação com botões Previous/Next
   - Cada artigo mostra: título, excerpt, autor, data, views

### ✅ Teste 7: Botão "New Article" requer login

1. Acesse home sem estar logado
2. Tente acessar: http://localhost:3000/new-article
3. **Esperado:** Redirecionado para `/login`

### ✅ Teste 8: Criar novo artigo

1. Faça login primeiro
2. Clique em "New Article"
3. Preencha:
   - Title: `Meu Primeiro Artigo`
   - Excerpt: `Este é um artigo de teste`
   - Content: `Conteúdo do artigo aqui...`
4. Clique "Publish Article"
5. **Esperado:** Redirecionado para página do artigo

### ✅ Teste 9: Visualizar artigo publicado

1. Home exibe o novo artigo na lista
2. Clique em "Read More"
3. **Esperado:**
   - Mostra título completo
   - Mostra conteúdo
   - Mostra autor, data, view count
   - Seção de comentários aparece

### ✅ Teste 10: Slug funciona

1. Note o slug do seu artigo na URL (ex: `/articles/meu-primeiro-artigo`)
2. **Esperado:** Article carrega corretamente
3. Tente acessar: `/articles/artigo-inexistente`
4. **Esperado:** Erro "Article not found"

---

## 💬 Testes de Comentários

### ✅ Teste 11: Adicionar comentário (requer login)

1. Acesse um artigo publicado
2. Sem estar logado, veja a seção de comentários
3. **Esperado:** Mensagem "Login to post a comment"
4. Faça login
5. **Esperado:** Textbox comentário aparece
6. Digite: `Este é um ótimo artigo!`
7. Clique "Post Comment"
8. **Esperado:** Comentário aparece na lista

### ✅ Teste 12: Listar comentários

1. Preste atenção no contador de comentários após publicar
2. Adicione +2 comentários
3. **Esperado:** Contador atualiza em tempo real

### ✅ Teste 13: Visualizar comentários

1. Acesse um artigo
2. **Esperado:** Comentários aparecem em ordem cronológica
3. Cada comentário mostra: author, data, content

---

## 🔧 Testes de API com Swagger

### ✅ Teste 14: Abrir documentação Swagger

1. Acesse: http://localhost:5000/api-docs
2. **Esperado:** Interface Swagger está visível
3. Veja todos os endpoints listados

### ✅ Teste 15: Testar endpoint /health

1. Em Swagger, abra `GET /health`
2. Clique "Try it out" → "Execute"
3. **Esperado:** Response 200: `{ "status": "OK", "server": "Blog API is running" }`

### ✅ Teste 16: Testar registro via API

1. Em Swagger: `POST /api/auth/register`
2. Clique "Try it out"
3. JSON:
```json
{
  "username": "apitestuser",
  "email": "apitest@example.com",
  "password": "password123"
}
```
4. **Esperado:** Response 201 com user e token

### ✅ Teste 17: Testar login via API

1. Em Swagger: `POST /api/auth/login`
2. JSON:
```json
{
  "email": "apitest@example.com",
  "password": "password123"
}
```
3. **Esperado:** Response 200 com token

### ✅ Teste 18: Testar artigos via API

1. `GET /api/articles` - Sem parâmetros
2. **Esperado:** Array de artigos publicados
3. `GET /api/articles?page=1&limit=5`
4. **Esperado:** Resposta paginada

---

## 🎨 Testes de UI/UX

### ✅ Teste 19: Responsividade Mobile

1. Abra DevTools (F12)
2. Clique em "Toggle device toolbar" (celular)
3. Redimensione para 375px (mobile)
4. **Esperado:**
   - Header adapta
   - Menu mobile funciona (se implementado)
   - Artigos legíveis
   - Formulários usáveis

### ✅ Teste 20: Responsividade Tablet

1. Redimensione para 768px
2. **Esperado:** Layout adapta bem

### ✅ Teste 21: Design & Cores

1. Página carrega com cores corretas
2. Gradiente roxo no header e hero
3. Botões com cor consistente
4. Textos legíveis

### ✅ Teste 22: Loading states

1. Crie artigo novo e note o loading "Publishing..."
2. Navegue entre páginas
3. **Esperado:** Estados de carregamento aparecem

---

## 🚨 Testes de Erros

### ✅ Teste 23: Envio de formulário vazio

1. Tente registrar sem preencher campos
2. **Esperado:** Validação HTML impede envio

### ✅ Teste 24: Erro de servidor

1. Desligue o backend: `Ctrl+C`
2. Tente fazer requisição no frontend
3. **Esperado:** Erro é mostrado ou interface não quebraa

### ✅ Teste 25: Rota inexistente

1. Acesse: http://localhost:3000/pagina-inexistente
2. **Esperado:** Erro 404 ou redirecionamento

---

## 📊 Checklist Final de Testes

### Autenticação
- [ ] Registrar funciona
- [ ] Login funciona
- [ ] Logout funciona
- [ ] Token é armazenado
- [ ] Acesso protegido funciona

### Artigos
- [ ] Listar artigos funciona
- [ ] Paginação funciona
- [ ] Criar artigo funciona
- [ ] Ler artigo completo funciona
- [ ] Slug é correto
- [ ] Views são contados
- [ ] Multi-página funciona

### Comentários
- [ ] Comentários aparecem
- [ ] Adicionar comentário funciona
- [ ] Requer autenticação
- [ ] Ordem cronológica está correta

### API
- [ ] Swagger acessível
- [ ] Endpoints respondendo
- [ ] JWT funcionando
- [ ] Paginação OK
- [ ] Erros retornando status corretos

### UI/UX
- [ ] Design profissional
- [ ] Responsivo em mobile
- [ ] Responsivo em tablet
- [ ] Responsivo em desktop
- [ ] Sem erros no console (F12)
- [ ] Loading states visíveis
- [ ] Mensagens de erro claras

### Banco de Dados
- [ ] Dados persistem após recarregar
- [ ] Relacionamentos funcionam
- [ ] Índices melhoram performance

---

## 🐛 Como Reportar Bugs

Se encontrar problemas:

1. Anote o passo que causou
2. Verifique o console (F12)
3. Verifique logs do servidor
4. Abra uma issue no GitHub com:
   - Descrição clara
   - Passos para reproduzir
   - Esperado vs real
   - Screenshots/videos

---

## ✨ Depois de Passar nos Testes

1. Commit final:
```bash
git add .
git commit -m "feat: Complete BlogHub v1.0 with all features tested"
```

2. Push para GitHub:
```bash
git push origin main
```

3. Crie um Release:
   - Vá para Releases no GitHub
   - Click "Create new release"
   - Tag: v1.0.0
   - Descrição: Resumo das features
   - Publish

4. Adicione badge de status no README:
```markdown
[![GitHub release](https://img.shields.io/github/v/release/seu-usuario/blog-platform)](https://github.com/seu-usuario/blog-platform/releases)
```

---

**Parabéns! 🎉 Seu projeto está pronto para production!**

---

Tempo estimado de testes: **30-45 minutos**

Data: 16 de Fevereiro de 2026
