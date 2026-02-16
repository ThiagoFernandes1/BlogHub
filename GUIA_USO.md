# 🎯 Guia de Uso - BlogHub v2 com Social Features

## 🏠 Página Inicial (HomePage)

### Novo Layout com Likes
- Cada artigo na página inicial agora tem um **botão ❤️ Curtir** integrado
- Clique para curtir/descurtir artigos
- O contador mostra quantas pessoas curtiram

### Artigo Destacado
- Exibe o artigo mais recente com destaque visual
- Também com botão de curtida destacado
- Links diretos para o autor

## 📝 Criar Novo Artigo (NewArticlePage)

```
Novo Artigo
├─ Título (obrigatório)
├─ Resumo (opcional)
└─ Conteúdo (obrigatório)
```

**Próxima versão**: Adição de seleção de tags durante criação

## 🎨 Ver Detalhes do Artigo

### Novos Recursos
- **❤️ Botão Curtir**: Dar/remover curtida, com contagem
- **💬 Comentários**: Sistema existente mantido
- **📤 Compartilhar**: Link para redes sociais (implementar após)

## 👤 Perfil de Usuário (ProfilePage)

### Novo Design
```
PERFIL
├─ Avatar
├─ Nome de Usuário
├─ [Botão Seguir/Deixar de Seguir] ← NOVO
├─ Estatísticas:
│  ├─ X Artigos publicados
│  ├─ X Seguidores ← NOVO
│  └─ X Seguindo ← NOVO
└─ Lista de Artigos
```

### Funcionalidades
- Se for **seu próprio perfil**: botão Seguir não aparece
- Se for **outro usuário**: vê botão Seguir/✓ Seguindo
- Clique para seguir/deixar de seguir automaticamente

## 🔔 Notificações (NotificationsBell)

### Localização
- **Header**: No canto superior direito (sino com badge vermelho)
- Apenas visível para usuários logados

### Como Usar
1. Clique no sino 🔔 para abrir dropdown
2. Veja suas notificações recentes (últimas 50)
3. Clique em notificação para ser redireccionado
4. Ações disponíveis:
   - ✓ Marcar como lida (clique em ✓)
   - 🔖 Marcar todos como lidos (botão no topo)
   - 🗑️ Apagar notificação (botão X)

### Tipos de Notificação
- **Novo Like**: "João curtiu seu artigo 'Título'"
- **Novo Seguidor**: "João começou a te seguir"

### Auto-update
- Badge atualiza automaticamente a cada 30 segundos
- Você pode forçar refresh clicando no sino

## 📊 Painel de Controle (DashboardPage)

### Novo Layout
```
PAINEL - Bem-vindo, [seu nome]!

Estatísticas:
├─ X Total de Artigos
├─ X Publicados
├─ X Rascunhos
└─ X Visualizações Totais

Seus Artigos
└─ Tabela com:
   ├─ Título
   ├─ Status (Publicado/Rascunho)
   ├─ Visualizações
   ├─ Data de Criação
   └─ Ações:
      ├─ Ver (abre artigo)
      ├─ Editar
      ├─ Publicar/Despublicar
      └─ Apagar
```

## 🔍 Buscar Artigos (SearchPage)

### Melhorias
- Busca por título e conteúdo
- Mostra quantidade de resultados
- Cada resultado exibe:
  - Título com link
  - Resumo (primeiros 150 caracteres)
  - Autor
  - Data de publicação
  - Contagem de visualizações

## 🌐 Linguagem

### 100% em Português Europeu/Brasileiro
- Menu: Início, Painel, Novo Artigo, Entrar, Registrar, Sair
- Botões: Entrar, Registrar, Curtir, Seguir, Buscar
- Mensagens: Carregando, Erro, Sucesso
- Rótulos: Email, Senha, Confirmar Senha, etc.

**Observação**: Alguns valores como datas usam localização Portuguesa (pt-BR)

---

## 💡 Exemplos de Fluxos de Uso

### Fluxo 1: Explorar e Curtir Artigos
```
1. Acesse Página Inicial
2. Navegue por artigos
3. Clique em ❤️ Curtir para artigos que gosta
4. Receba notificação de rácio de likes
5. Veja atualização de contadores
```

### Fluxo 2: Seguir Comunidade
```
1. Acesse perfil de alguém
2. Clique em "Seguir"
3. Receba notificação quando publicar artigo
4. Acompanhe seus seguidores no painel
```

### Fluxo 3: Gerenciar Artigos
```
1. Vá para Painel (Dashboard)
2. Veja todos seus artigos
3. Clique "Ver" para visualizar
4. Clique "Editar" para modificar
5. Use "Publicar/Despublicar" para controlar visibilidade
6. "Apagar" para remover artigo
```

### Fluxo 4: Ficar Atualizado
```
1. Clique no sino 🔔 no header
2. Veja notificações de likes e seguidores
3. Clique em notificação para ir direto ao artigo/perfil
4. Marque como lida quando visto
```

---

## ⚙️ Configurações Técnicas

### Locais de Armazenamento
- **Token JWT**: `localStorage.token`
- **Notificações**: Carregadas a cada 30seg automaticamente
- **Likes**: Armazenados em cache na sessão do React

### URLs Úteis
- Homepage: `/`
- Perfil: `/profile/:username`
- Artigo: `/articles/:slug`
- Painel: `/dashboard`
- Novo: `/new-article`
- Editar: `/edit-article/:id`
- Login: `/login`
- Registrar: `/register`

### Endpoints API Principais
```
Authentication:
POST   /api/auth/login
POST   /api/auth/register

Articles:
GET    /api/articles
POST   /api/articles
GET    /api/articles/:slug
PUT    /api/articles/:id
DELETE /api/articles/:id

Likes:
POST   /api/likes/articles/:articleId
DELETE /api/likes/articles/:articleId
GET    /api/likes/articles/:articleId/liked

Followers:
POST   /api/followers/users/:userId
DELETE /api/followers/users/:userId
GET    /api/followers/users/:userId/followers

Notifications:
GET    /api/notifications
GET    /api/notifications/unread-count
PUT    /api/notifications/:id/read
```

---

## 🎨 Design e Responsividade

### Breakpoints Implementados
- **Desktop**: 1024px+ (layout completo)
- **Tablet**: 768px-1023px (layout adaptado)
- **Mobile**: <768px (layout vertical)

### Componentes Responsivos
- NotificationsBell: Muda para modal em mobile
- Botões: Redimensionam em telas pequenas
- Grid de Artigos: 1 coluna em mobile, 2-3 em desktop

---

## ❓ Troubleshooting

### Botão de Curtida Não Funciona
- ✓ Verifique se está logado
- ✓ Verifique console para erros
- ✓ Recargue a página (F5)

### Notificações Não Aparecem
- ✓ Verifique se está logado
- ✓ Clique no sino para forçar refresh
- ✓ Aguarde 30 segundos para auto-update

### Botão Seguir Não Funciona
- ✓ Não pode seguir a si mesmo
- ✓ Verifique conectividade
- ✓ Tente novamente após alguns segundos

### Artigos Não Salvam
- ✓ Título e conteúdo são obrigatórios
- ✓ Verifique se está logado
- ✓ Veja error message que aparece na forma

---

**Última atualização**: {{DATE}}
**Versão**: BlogHub 2.0 Social Edition
