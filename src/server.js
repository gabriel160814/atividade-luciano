require("dotenv").config();
const app = require("./app");
const connectDB = require("./database/db");

connectDB();

app.listen(process.env.PORT, () => {
  console.log("Servidor rodando");
});
