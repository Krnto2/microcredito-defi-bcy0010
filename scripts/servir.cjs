// Servidor estático mínimo para probar web/ en http://127.0.0.1:8080 (sin dependencias).
const http = require("http");
const fs = require("fs");
const path = require("path");
const raiz = path.join(__dirname, "..", "web");
const tipos = { ".html": "text/html; charset=utf-8", ".js": "text/javascript", ".css": "text/css", ".png": "image/png" };
http
  .createServer((req, res) => {
    const ruta = decodeURIComponent(req.url.split("?")[0]);
    const archivo = path.join(raiz, ruta === "/" ? "index.html" : ruta);
    if (!archivo.startsWith(raiz)) return res.writeHead(403).end();
    fs.readFile(archivo, (err, data) => {
      if (err) return res.writeHead(404).end("No encontrado");
      res.writeHead(200, { "Content-Type": tipos[path.extname(archivo)] || "application/octet-stream" });
      res.end(data);
    });
  })
  .listen(8080, "127.0.0.1", () => console.log("Sirviendo web/ en http://127.0.0.1:8080"));
