# 🔌 API Reference - BlogHub v2

## 📋 Visão Geral da API

**Base URL**: `http://localhost:5000/api`
**Porta**: 5000
**Documentação Interativa**: `http://localhost:5000/api-docs`

### Autenticação
Todos os endpoints que exigem autenticação usam:
```
Authorization: Bearer <JWT_TOKEN>
```

Token obtido:
- POST `/auth/login` → retorna `token`
- POST `/auth/register` → retorna `token`

---

## 🔐 Authentication Endpoints

### 1. Register (Registrar)
```
POST /auth/register
Content-Type: application/json

{
  "username": "string",
  "email": "string@example.com",
  "password": "string"
}

Response 201:
{
  "token": "jwt_token...",
  "user": {
    "id": 1,
    "username": "username",
    "email": "email@example.com"
  }
}
```

### 2. Login (Entrar)
```
POST /auth/login
Content-Type: application/json

{
  "email": "string@example.com",
  "password": "string"
}

Response 200:
{
  "token": "jwt_token...",
  "user": {
    "id": 1,
    "username": "username",
    "email": "email@example.com"
  }
}
```

### 3. Get Profile (Meu Perfil)
```
GET /auth/me
Authorization: Bearer <token>

Response 200:
{
  "id": 1,
  "username": "username",
  "email": "email@example.com",
  "followers_count": 5
}
```

---

## 📝 Articles Endpoints (Existentes)

### 1. List Articles
```
GET /articles?page=1&limit=12

Response 200:
{
  "articles": [
    {
      "id": 1,
      "title": "Article Title",
      "slug": "article-title",
      "excerpt": "...",
      "content": "...",
      "author_id": 1,
      "author_username": "username",
      "published": true,
      "published_at": "2024-01-01T10:00:00Z",
      "created_at": "2024-01-01T10:00:00Z",
      "updated_at": "2024-01-01T10:00:00Z",
      "views_count": 100,
      "likes_count": 5
    }
  ],
  "total": 50,
  "page": 1,
  "limit": 12
}
```

### 2. Get Article by Slug
```
GET /articles/:slug

Response 200:
{
  "id": 1,
  "title": "Article Title",
  "slug": "article-title",
  "content": "...",
  "author_id": 1,
  "author_username": "username",
  "published_at": "2024-01-01T10:00:00Z",
  "views_count": 100,
  "likes_count": 5
}
```

### 3. Create Article
```
POST /articles
Authorization: Bearer <token>
Content-Type: application/json

{
  "title": "My Article",
  "content": "Article content...",
  "excerpt": "Short summary...",
  "published": false
}

Response 201:
{
  "id": 3,
  "title": "My Article",
  "slug": "my-article",
  "content": "...",
  "author_id": 1,
  "published": false,
  "created_at": "2024-01-01T10:00:00Z"
}
```

### 4. Update Article
```
PUT /articles/:id
Authorization: Bearer <token>
Content-Type: application/json

{
  "title": "Updated Title",
  "content": "Updated content...",
  "excerpt": "Updated summary...",
  "published": true
}

Response 200:
{
  "id": 1,
  "title": "Updated Title",
  ...
}
```

### 5. Delete Article
```
DELETE /articles/:id
Authorization: Bearer <token>

Response 204: No Content
```

---

## 🏷️ Tags Endpoints (NOVO)

### 1. List All Tags
```
GET /tags

Response 200:
[
  {
    "id": 1,
    "name": "JavaScript",
    "slug": "javascript",
    "created_at": "2024-01-01T10:00:00Z"
  },
  {
    "id": 2,
    "name": "React",
    "slug": "react",
    "created_at": "2024-01-01T10:00:00Z"
  }
]
```

### 2. Create Tag
```
POST /tags
Authorization: Bearer <token>
Content-Type: application/json

{
  "name": "JavaScript",
  "slug": "javascript"
}

Response 201:
{
  "id": 1,
  "name": "JavaScript",
  "slug": "javascript",
  "created_at": "2024-01-01T10:00:00Z"
}
```

### 3. Get Articles by Tag
```
GET /tags/:tagId/articles?page=1&limit=12

Response 200:
{
  "articles": [
    {
      "id": 1,
      "title": "JavaScript Tips",
      "slug": "javascript-tips",
      ...
    }
  ],
  "total": 5,
  "page": 1
}
```

### 4. Add Tag to Article
```
POST /tags/:tagId/articles/:articleId
Authorization: Bearer <token>

Response 201 ou 200:
{
  "message": "Tag added to article"
}
```

### 5. Remove Tag from Article
```
DELETE /tags/:tagId/articles/:articleId
Authorization: Bearer <token>

Response 204: No Content
```

---

## ❤️ Likes Endpoints (NOVO)

### 1. Like Article
```
POST /likes/articles/:articleId
Authorization: Bearer <token>

Response 201:
{
  "message": "Article liked"
}

// Cria notificação para author se não é ele mesmo
```

### 2. Unlike Article
```
DELETE /likes/articles/:articleId
Authorization: Bearer <token>

Response 204: No Content
```

### 3. Get User Liked Articles
```
GET /likes/liked
Authorization: Bearer <token>

Response 200:
{
  "likedArticles": [1, 5, 23],  // Array de IDs
  "count": 3
}
```

### 4. Check if Article is Liked
```
GET /likes/articles/:articleId/liked
Authorization: Bearer <token>

Response 200:
{
  "isLiked": true,
  "likesCount": 5
}
```

---

## 👥 Followers Endpoints (NOVO)

### 1. Follow User
```
POST /followers/users/:userId
Authorization: Bearer <token>

Response 201 ou 200:
{
  "message": "User followed"
}

// Cria notificação para user sendo seguido
// Incrementa followers_count em users table
```

### 2. Unfollow User
```
DELETE /followers/users/:userId
Authorization: Bearer <token>

Response 204: No Content

// Decrementa followers_count
```

### 3. Get User Followers
```
GET /followers/users/:userId/followers?page=1&limit=10

Response 200:
[
  {
    "id": 1,
    "username": "john_doe",
    "followers_count": 15,
    "created_at": "2024-01-01T10:00:00Z"
  }
]
```

### 4. Get User Following
```
GET /followers/users/:userId/following?page=1&limit=10

Response 200:
[
  {
    "id": 2,
    "username": "jane_smith",
    "followers_count": 8,
    "created_at": "2024-01-01T10:00:00Z"
  }
]
```

### 5. Check if User is Followed
```
GET /followers/users/:userId/is-followed
Authorization: Bearer <token>

Response 200:
{
  "isFollowed": true
}
```

---

## 🔔 Notifications Endpoints (NOVO)

### 1. Get Notifications
```
GET /notifications?unread=false
Authorization: Bearer <token>

Query Parameters:
- unread: boolean (optional) - Filtrar só não lidas

Response 200:
[
  {
    "id": 1,
    "type": "like",
    "title": "João curtiu seu artigo",
    "message": "João curtiu 'Meu Primeiro Artigo'",
    "related_user_id": 2,
    "related_article_id": 5,
    "is_read": false,
    "created_at": "2024-01-01T10:30:00Z"
  },
  {
    "id": 2,
    "type": "follow",
    "title": "João começou a te seguir",
    "message": null,
    "related_user_id": 2,
    "related_article_id": null,
    "is_read": true,
    "created_at": "2024-01-01T10:00:00Z"
  }
]
```

### 2. Get Unread Count
```
GET /notifications/unread-count
Authorization: Bearer <token>

Response 200:
{
  "unreadCount": 3
}
```

### 3. Mark Notification as Read
```
PUT /notifications/:id/read
Authorization: Bearer <token>

Response 200:
{
  "message": "Notification marked as read"
}
```

### 4. Mark All Notifications as Read
```
PUT /notifications/read-all
Authorization: Bearer <token>

Response 200:
{
  "message": "All notifications marked as read"
}
```

### 5. Delete Notification
```
DELETE /notifications/:id
Authorization: Bearer <token>

Response 204: No Content
```

---

## 💬 Comments Endpoints (Existentes)

### 1. Get Comments
```
GET /comments/articles/:articleId

Response 200:
[
  {
    "id": 1,
    "content": "Great article!",
    "user_id": 2,
    "username": "reader",
    "article_id": 5,
    "created_at": "2024-01-01T10:00:00Z"
  }
]
```

### 2. Create Comment
```
POST /comments/articles/:articleId
Authorization: Bearer <token>
Content-Type: application/json

{
  "content": "Great article!"
}

Response 201:
{
  "id": 1,
  "content": "Great article!",
  "user_id": 1,
  "article_id": 5,
  "created_at": "2024-01-01T10:00:00Z"
}
```

### 3. Delete Comment
```
DELETE /comments/:id
Authorization: Bearer <token>

Response 204: No Content
```

---

## 📊 Endpoints por Feature

### Authentication (Existente)
- POST /auth/register
- POST /auth/login
- GET /auth/me

### Articles (Existente)
- GET /articles
- GET /articles/:slug
- POST /articles
- PUT /articles/:id
- DELETE /articles/:id

### Comments (Existente)
- GET /comments/articles/:articleId
- POST /comments/articles/:articleId
- DELETE /comments/:id

### Tags (NOVO)
- GET /tags
- POST /tags
- GET /tags/:tagId/articles
- POST /tags/:tagId/articles/:articleId
- DELETE /tags/:tagId/articles/:articleId

### Likes (NOVO)
- POST /likes/articles/:articleId
- DELETE /likes/articles/:articleId
- GET /likes/liked
- GET /likes/articles/:articleId/liked

### Followers (NOVO)
- POST /followers/users/:userId
- DELETE /followers/users/:userId
- GET /followers/users/:userId/followers
- GET /followers/users/:userId/following
- GET /followers/users/:userId/is-followed

### Notifications (NOVO)
- GET /notifications
- GET /notifications/unread-count
- PUT /notifications/:id/read
- PUT /notifications/read-all
- DELETE /notifications/:id

---

## 🧪 Exemplos de Uso com cURL

### Register
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "email": "john@example.com",
    "password": "SecurePassword123"
  }'
```

### Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "SecurePassword123"
  }'
# Retorna token - copie-o para próximas requisições
```

### Get Profile
```bash
curl -X GET http://localhost:5000/api/auth/me \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Create Article
```bash
curl -X POST http://localhost:5000/api/articles \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "My First Post",
    "content": "This is my first blog post",
    "excerpt": "A short summary",
    "published": true
  }'
```

### Like Article
```bash
curl -X POST http://localhost:5000/api/likes/articles/1 \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Follow User
```bash
curl -X POST http://localhost:5000/api/followers/users/2 \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Get Notifications
```bash
curl -X GET http://localhost:5000/api/notifications \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

---

## 📱 Frontend Integration Examples

### Isso é para referência dos serviços já criados

```javascript
// Em frontend/src/services/index.js

// Likes
await likesService.likeArticle(articleId);
const isLiked = await likesService.isArticleLiked(articleId);
const likedArticles = await likesService.getUserLikes();
await likesService.unlikeArticle(articleId);

// Followers
await followersService.followUser(userId);
const isFollowed = await followersService.isUserFollowed(userId);
const followers = await followersService.getFollowers(userId);
const following = await followersService.getFollowing(userId);
await followersService.unfollowUser(userId);

// Notifications
const notifications = await notificationsService.getNotifications();
const unreadCount = await notificationsService.getUnreadCount();
await notificationsService.markAsRead(notificationId);
await notificationsService.markAllAsRead();
await notificationsService.deleteNotification(notificationId);

// Tags
const tags = await tagsService.getTags();
const tag = await tagsService.createTag(name, slug);
const articles = await tagsService.getArticlesByTag(tagId);
await tagsService.addTagToArticle(tagId, articleId);
await tagsService.removeTagFromArticle(tagId, articleId);
```

---

## ⚠️ Error Responses

Todos os endpoints podem retornar erros:

### 400 Bad Request
```json
{
  "error": "Invalid input"
}
```

### 401 Unauthorized
```json
{
  "error": "Token missing or invalid"
}
```

### 403 Forbidden
```json
{
  "error": "You don't have permission"
}
```

### 404 Not Found
```json
{
  "error": "Resource not found"
}
```

### 409 Conflict
```json
{
  "error": "Resource already exists"
}
```

### 500 Internal Server Error
```json
{
  "error": "Internal server error"
}
```

---

## 🚀 Status Codes

| Code | Situação |
|------|----------|
| 200 | OK - Sucesso |
| 201 | Created - Criado com sucesso |
| 204 | No Content - Sucesso, sem conteúdo (DELETE) |
| 400 | Bad Request - Dados inválidos |
| 401 | Unauthorized - Sem autenticação |
| 403 | Forbidden - Sem permissão |
| 404 | Not Found - Recurso não encontrado |
| 409 | Conflict - Conflito (ex: já seguindo) |
| 500 | Internal Server Error - Erro do servidor |

---

## 📚 OpenAPI/Swagger Docs

Quando o servidor está rodando:
```
http://localhost:5000/api-docs
```

Você pode:
- Ver todos os endpoints
- Ver parâmetros necessários
- Ver exemplos de resposta
- **Testar requisições direto na interface**

---

## 🔐 Rate Limiting (Implementado)

Limite de requisições:
- Por IP: 100 requisições/minuto
- Por token: 1000 requisições/minuto

Quando exceder:
```json
{
  "error": "Too many requests"
}
```
Resposta: 429 Too Many Requests

---

*API Reference para BlogHub v2*
*Última atualização: Dezembro 2024*
