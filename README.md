# API Node.js com MVC

API completa com autenticação JWT, criptografia de senha com bcrypt e validação com Yup.

## 🚀 Começando

### Instalação de dependências

```bash
npm install
```

### Executar em desenvolvimento

```bash
npm run dev
```

### Executar em produção

```bash
npm start
```

## 📋 Endpoints

### 📌 Cadastro
- **POST** `/register`
```json
{
  "name": "Gabriel",
  "email": "gabriel@email.com",
  "password": "123456"
}
```

### 📌 Login
- **POST** `/login`
```json
{
  "email": "gabriel@email.com",
  "password": "123456"
}
```

### 📌 Rota Protegida
- **GET** `/profile`
- Header: `Authorization: Bearer SEU_TOKEN`

## 🔧 Configuração

Crie um arquivo `.env` na raiz do projeto:

```
PORT=3000
JWT_SECRET=segredo_super
```

## 📁 Estrutura

```
src/
 ├── controllers/
 │    └── UserController.js
 ├── models/
 │    └── User.js
 ├── routes/
 │    └── userRoutes.js
 ├── middlewares/
 │    ├── authMiddleware.js
 │    └── validateMiddleware.js
 ├── config/
 │    └── auth.js
 ├── database/
 │    └── db.js
 ├── app.js
 └── server.js
```

## ⚡ Tecnologias

- **Express** - Framework web
- **MongoDB** - Banco de dados
- **Mongoose** - ODM para MongoDB
- **bcrypt** - Criptografia de senhas
- **JWT** - Autenticação via tokens
- **Yup** - Validação de dados
- **dotenv** - Variáveis de ambiente
