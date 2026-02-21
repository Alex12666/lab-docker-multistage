const express = require('express');
const app = express();
const port = 3000;

app.get('/', (req, res) => {
	  res.send('API Node.js - Multi-stage e Graceful Shutdown!');
});

const server = app.listen(port, () => {
	  console.log(`App rodando em http://localhost:${port}`);
});

// Tratamento de encerramento (O "End" do processo)
// process.on('SIGINT', () => {
//   console.log('Encerrando o servidor de forma limpa...');
//     server.close(() => {
//         console.log('Servidor finalizado.');
//             process.exit(0);
//               });
//               });
