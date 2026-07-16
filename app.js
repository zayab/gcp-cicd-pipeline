const http = require("http");
const server = http.createServer((req, res) => {
  res.writeHead(200, {"Content-Type": "text/html"});
  res.end("<h1>CI/CD Pipeline App</h1><p>Version 1.0 - Auto deployed!</p>");
});
server.listen(8080, () => console.log("Running on 8080"));
