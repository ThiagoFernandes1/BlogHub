# 🚀 Quick Start - BlogHub v2

## ✅ Pré-requisitos

- Node.js 14+
- PostgreSQL 12+ (via Docker)
- Git

## 📦 Instalação Rápida

### 1️⃣ Clone e Setup
```bash
cd projeto
npm install  # Instala dependências do root (se houver)
```

### 2️⃣ Configurar Backend
```bash
cd backend

# Copiar arquivo .env.example para .env
cp .env.example .env

# Editar .env se necessário (default geralmente funciona)
# DB_HOST=localhost
# DB_PORT=5432
# DB_NAME=bloghub
# DB_USER=postgres
# DB_PASSWORD=senha123
# JWT_SECRET=sua-chave-secreta

# Instalar dependências
npm install

# Iniciar servidor
npm start  # Ou npm run dev para modo desenvolvimento
```

Esperado: Servidor rodando em `http://localhost:5000`

### 3️⃣ Configurar Frontend
```bash
# Em outra aba do terminal
cd projeto/frontend

# Instalar dependências
npm install

# Iniciar desenvolvimento
npm run dev
```

Esperado: Frontend rodando em `http://localhost:3000`

## 🧪 Testar Nova Funcionalidade

### Via Python Script (Recomendado)
```bash
# Em outra aba, na pasta backend
cd backend
python test_api.py
```

Verifica automaticamente:
- ✅ Autenticação
- ✅ Criação de artigos
- ✅ Sistema de tags
- ✅ Sistema de likes
- ✅ Sistema de seguidores
- ✅ Sistema de notificações

### Manualmente via Interface Web

#### 1. Registrar Conta
1. Acesse `http://localhost:3000`
2. Clique "Registrar-se"
3. Preencha dados:
   - Nome de usuário: `testeuser`
   - Email: `teste@email.com`
   - Senha: `Senha123!`
4. Clique "Registrar"

#### 2. Criar Artigo
1. Clique "+ Novo Artigo"
2. Preencha:
   - Título: "Meu Primeiro Artigo"
   - Resumo: "Um resumo interessante"
   - Conteúdo: "Escreva algo..."
3. Clique "Publicar Artigo"

#### 3. Testar Likes
1. Na Homepage, localize o artigo
2. Clique no botão ❤️ (coração branco)
3. Observe: coração fica vermelho, contador aumenta
4. Clique novamente para descurtir

#### 4. Testar Notificações
1. Abra segundo navegador (ou modo privado)
2. Registre outro usuário
3. Procure artigo do primeiro usuário
4. Dê like
5. Volte ao navegador 1 e veja notification bell

#### 5. Testar Seguidores
1. Navegador 2: Acesse perfil do usuário 1
2. Clique "Seguir"
3. Veja mudança para "✓ Seguindo"
4. Receba notificação no navegador 1

## 📊 Visualizing da API

### Swagger Documentation
Com o servidor rodando:
```
http://localhost:5000/api-docs
```

Veja:
- Todos os endpoints disponíveis
- Parâmetros esperados
- Exemplos de resposta
- Tente fazer requisições diretamente

### Testar via cURL
```bash
# Login
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"teste@email.com","password":"Senha123!"}'

# Resultado: retorna token (copie-o)
# Use em próximas requisições como Authorization header
```

## 📁 Estrutura Modificada

### Backend - Arquivos Novos
```
backend/src/
├─ controllers/
│  ├─ tags.controller.js ← NOVO
│  ├─ likes.controller.js ← NOVO
│  ├─ followers.controller.js ← NOVO
│  └─ notifications.controller.js ← NOVO
├─ routes/
│  ├─ tags.routes.js ← NOVO
│  ├─ likes.routes.js ← NOVO
│  ├─ followers.routes.js ← NOVO
│  └─ notifications.routes.js ← NOVO
└─ config/
   └─ init-db.js ← ATUALIZADO (12 novas tabelas)

E: test_api.py ← NOVO (script de testes)
```

### Frontend - Arquivos Novos
```
frontend/src/
├─ components/
│  ├─ NotificationsBell.jsx ← NOVO
│  ├─ LikeButton.jsx ← NOVO
│  ├─ FollowButton.jsx ← NOVO
│  └─ useCustomHooks.js ← NOVO
├─ styles/
│  ├─ Notifications.css ← NOVO
│  ├─ LikeButton.css ← NOVO
│  └─ FollowButton.css ← NOVO
└─ pages/
   ├─ HomePage.jsx ← ATUALIZADO (tradução + likes)
   ├─ ArticleDetailPage.jsx ← ATUALIZADO (tradução + likes)
   ├─ LoginPage.jsx ← ATUALIZADO (tradução)
   ├─ RegisterPage.jsx ← ATUALIZADO (tradução)
   ├─ DashboardPage.jsx ← ATUALIZADO (tradução)
   ├─ SearchPage.jsx ← ATUALIZADO (tradução)
   ├─ NewArticlePage.jsx ← ATUALIZADO (tradução)
   ├─ EditArticlePage.jsx ← ATUALIZADO (tradução)
   └─ ProfilePage.jsx ← ATUALIZADO (seguidores + tradução)

Header.jsx ← ATUALIZADO (notificações + tradução)
Profile.css ← ATUALIZADO (estilos novo)
Home.css ← ATUALIZADO (estilos para actions)
```

## 🐛 Debug Mode

### Backend
```bash
# Ativar logs detalhados
DEBUG=bloghub:* npm start
```

### Frontend
```bash
# Abra DevTools (F12)
# Veja console para logs
# Network tab para ver requisições API
```

## 🔧 Comandos Úteis

### Backend
```bash
npm start              # Iniciar server
npm run dev            # Modo desenvolvimento (com restart automático)
npm test               # Rodar testes (se configurado)
npm run setup-db       # Reinicializar banco
```

### Frontend
```bash
npm run dev            # Modo desenvolvimento
npm run build          # Build para produção
npm run preview        # Preview do build
npm test               # Rodar testes Jest
```

### Geral
```bash
docker-compose up      # Iniciar banco de dados
docker-compose down    # Parar banco de dados
```

## 📈 Próximos Passos Recomendados

1. **Integração de Tags**
   - Adicionar seletor de tags em NewArticlePage
   - Exibir tags em artigos com links para busca por tag

2. **Páginas de Seguidores**
   - Criar FollowersPage.jsx em `/followers/:userId`
   - Criar FollowingPage.jsx em `/following/:userId`

3. **Melhorias de Performance**
   - Implementar paginação de notificações
   - Cache de likes em localStorage
   - Lazy loading de imagens

4. **Funcionalidades Sociais Avançadas**
   - Mencionar usuários (@username)
   - Hashtags (#tag)
   - Compartilhamento en redes sociais

5. **Real-time Features**
   - WebSockets para notificações instantâneas
   - Live comment updates
   - User online status

## 📞 Troubleshooting

### "Cannot find module" error
```bash
# Reinstale dependências
rm -rf node_modules package-lock.json
npm install
```

### Port já em uso
```bash
# Frontend porta 3000
npx kill-port 3000

# Backend porta 5000
npx kill-port 5000
```

### Banco de dados não conecta
```bash
# Verifique se Docker está rodando
docker ps

# Reinicie docker compose
docker-compose restart
```

### Errores de CORS
- Verifique se backend está rodando em :5000
- Verifique headers em server.js
- Clear cache do navegador (Ctrl+Shift+Delete)

---

## 🎯 Checklist de Verificação

- [ ] Backend rodando porta 5000
- [ ] Frontend rodando porta 3000
- [ ] Banco de dados conectado
- [ ] Consigo fazer login
- [ ] Consigo criar artigo
- [ ] Botão de curtida funciona
- [ ] Botão de seguir funciona
- [ ] Notificações aparecem
- [ ] Tudo em português

## 🎉 Parabéns!

Se tudo funcionou, congrats! 🎊

Você agora tem um blog social completamente funcional com:
- 📝 Artigos
- ❤️ Likes/Favoritos
- 👥 Seguir usuários
- 🔔 Notificações
- 🏷️ Tags/Categorias (backend pronto)
- 🌍 Interface 100% Portuguesa

Happy blogging! 📚✨
