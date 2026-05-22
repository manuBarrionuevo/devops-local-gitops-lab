const express = require("express");

const app = express();

const port = process.env.PORT || 3000;
const appEnv = process.env.APP_ENV || "local";
const appVersion = process.env.APP_VERSION || "1.0.0";

app.get("/", (req, res) => {
  res.json({
    app: "devops-local-gitops-lab",
    status: "running",
    environment: appEnv,
    version: appVersion,
    message: "Hello Manu, your local DevOps GitOps lab is working"
  });
});

app.get("/health", (req, res) => {
  res.status(200).json({
    status: "healthy"
  });
});

app.listen(port, () => {
  console.log(`App running on port ${port}`);
});
