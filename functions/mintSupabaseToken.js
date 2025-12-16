const { onRequest } = require("firebase-functions/v2/https");
const admin = require("firebase-admin");
const jwt = require("jsonwebtoken");

if (!admin.apps.length) {
  admin.initializeApp();
}

function generateJwt(userId, role = "authenticated") {
  const nowSec = Math.floor(Date.now() / 1000);
  const expSec = nowSec + 2 * 60 * 60;

  const payload = {
    sub: userId,
    user_id: userId,
    iss: "supabase",
    role: role,
    iat: nowSec,
    exp: expSec,
  };

  return jwt.sign(payload, process.env.SUPABASE_JWT_SECRET, {
    algorithm: "HS256",
  });
}

exports.mintSupabaseToken = onRequest(async (req, res) => {
  // CORS
  res.set("Access-Control-Allow-Origin", "*");
  res.set("Access-Control-Allow-Headers", "Content-Type, Authorization");
  res.set("Access-Control-Allow-Methods", "POST, OPTIONS");

  if (req.method === "OPTIONS") {
    return res.status(204).send("");
  }

  if (req.method !== "POST") {
    return res.status(405).json({ error: "Use POST" });
  }

  const { token, userId } = req.body;

  if (!token || !userId) {
    return res.status(400).json({ error: "token and userId are required" });
  }

  // Verify Firebase token
  let decoded;
  try {
    decoded = await admin.auth().verifyIdToken(token);
  } catch (err) {
    return res.status(401).json({ error: "Invalid Firebase token" });
  }

  // Generate supabase token
  const supaToken = generateJwt(decoded.uid, "authenticated");

  return res.json({
    data: {
      access_token: supaToken,
    },
  });
});
