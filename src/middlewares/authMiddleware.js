const jwt = require("jsonwebtoken");
const authConfig = require("../config/auth");

module.exports = (req, res, next) => {
  const token = req.headers.authorization;

  if (!token) {
    return res.status(401).json({ error: "Token não fornecido" });
  }

  const [, tokenValue] = token.split(" ");

  try {
    const decoded = jwt.verify(tokenValue, authConfig.secret);
    req.userId = decoded.id;
    return next();
  } catch {
    return res.status(401).json({ error: "Token inválido" });
  }
};
