# Blog Platform - Professional Project

A full-stack blog platform built with modern web technologies. Features user authentication, article management, comments system, and a responsive UI.

## 🚀 Features

- **User Authentication** - JWT-based authentication
- **Article Management** - Create, read, update, delete articles
- **Comments System** - Users can comment on articles
- **Pagination** - Efficient pagination for articles
- **API Documentation** - Swagger/OpenAPI documentation
- **Responsive Design** - Works on desktop, tablet, and mobile
- **Database** - PostgreSQL with relational schema
- **Professional Structure** - Clean code organization and best practices

## 🛠️ Tech Stack

### Backend
- **Node.js** + Express.js
- **PostgreSQL** - Relational Database
- **JWT** - Authentication
- **bcryptjs** - Password hashing
- **Swagger** - API documentation

### Frontend
- **React 18** - UI Library
- **Vite** - Build tool
- **React Router** - Client-side routing
- **Axios** - HTTP client
- **CSS 3** - Styling

## 📋 Prerequisites

- Node.js 18+ or higher
- PostgreSQL 13+ or Docker & Docker Compose
- npm or yarn

## 🚀 Quick Start

### 1. Start PostgreSQL with Docker

```bash
docker-compose up -d
```

Or use your local PostgreSQL installation. Make sure the database is running on `localhost:5432`.

### 2. Setup Backend

```bash
cd backend

# Install dependencies
npm install

# Create .env file
cp .env.example .env

# Start development server
npm run dev
```

The API will be available at `http://localhost:5000`

API Documentation: `http://localhost:5000/api-docs`

### 3. Setup Frontend

```bash
cd frontend

# Install dependencies
npm install

# Start development server
npm run dev
```

The frontend will be available at `http://localhost:3000`

## 📖 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/profile` - Get current user profile (requires auth)

### Articles
- `GET /api/articles` - Get all published articles
- `POST /api/articles` - Create new article (requires auth)
- `GET /api/articles/:slug` - Get article by slug
- `PUT /api/articles/:id` - Update article (requires auth)
- `DELETE /api/articles/:id` - Delete article (requires auth)

### Comments
- `GET /api/comments/:articleId` - Get comments for an article
- `POST /api/comments` - Create new comment (requires auth)
- `DELETE /api/comments/:id` - Delete comment (requires auth)

## 📁 Project Structure

```
projeto/
├── backend/
│   ├── src/
│   │   ├── config/           # Database configuration
│   │   ├── controllers/      # Route controllers
│   │   ├── middleware/       # Authentication middleware
│   │   ├── routes/           # API routes
│   │   ├── utils/            # Utilities (JWT, etc)
│   │   └── server.js         # Main server file
│   ├── package.json
│   ├── .env.example
│   └── .gitignore
│
├── frontend/
│   ├── src/
│   │   ├── components/       # React components
│   │   ├── pages/            # Page components
│   │   ├── services/         # API services
│   │   ├── styles/           # CSS files
│   │   ├── App.jsx
│   │   └── main.jsx
│   ├── index.html
│   ├── vite.config.js
│   ├── package.json
│   └── .gitignore
│
├── docker-compose.yml
└── README.md
```

## 🔧 Environment Variables

### Backend (.env)

```
DB_HOST=localhost
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=postgres
DB_NAME=blog_db

JWT_SECRET=your_secret_key_change_me_in_production
JWT_EXPIRE=7d

PORT=5000
NODE_ENV=development
```

## 🔐 Security Notes

- Always change the JWT_SECRET in production
- Use strong passwords for database
- Enable HTTPS in production
- Implement rate limiting
- Validate all user inputs
- Use environment variables for sensitive data

## 📝 Usage Examples

### Register a new user

```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Create an article

```bash
curl -X POST http://localhost:5000/api/articles \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{
    "title": "My First Article",
    "content": "This is the article content...",
    "excerpt": "Short summary"
  }'
```

## 🧪 Testing the Application

1. Register a new account at `http://localhost:3000/register`
2. Login with your credentials
3. Create a new article from dashboard
4. Visit the home page to see published articles
5. Click on an article to view details and comments
6. Leave a comment on any article

## 🚀 Deployment

### Backend (on Heroku, Railway, Render, etc.)
- Set environment variables via platform dashboard
- Ensure PostgreSQL is configured
- Deploy from git

### Frontend (on Vercel, Netlify, GitHub Pages, etc.)
- Build: `npm run build`
- Deploy the `dist` folder
- Set API URL via environment variable

## 📚 Additional Resources

- [Express.js Documentation](https://expressjs.com/)
- [React Documentation](https://react.dev/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [JWT Authentication](https://jwt.io/)

## 📄 License

MIT License - Thiago

## 🤝 Contributing

Contributions are welcome! Feel free to submit issues and pull requests.

## 📧 Support

For issues and questions, please open an issue on GitHub.

---

**Happy blogging!** 📝✨
