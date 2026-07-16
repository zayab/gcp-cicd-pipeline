const http = require("http");
const server = http.createServer((req, res) => {
  res.writeHead(200, {"Content-Type": "text/html"});
});
server.listen(8080, () => console.log("Running on 8080"));
