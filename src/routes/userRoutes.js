const express = require("express");
const UserController = require("../controllers/UserController");
const authMiddleware = require("../middlewares/authMiddleware");

const router = express.Router();

router.post("/register", UserController.register);
router.post("/login", UserController.login);

// rota protegida
router.get("/profile", authMiddleware, (req, res) => {
  return res.json({ message: "Rota protegida", userId: req.userId });
});

module.exports = router;
