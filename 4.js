import { createServer } from 'node:http';

const host = '127.0.0.1';
const port = 3000;

const server = createServer((request, response) => {
    const url = request.url;
    const method = request.method;

    response.setHeader('Content-Type', 'text/html; charset=utf-8');

    const menu = `
        <a href="/">Главная страница</a> |
        <a href="/second">Вторая страница</a>
    `;

    if (url === '/' && method === 'GET') {
        response.statusCode = 200;
        response.end(menu + '<div class="one">Добро пожаловать на главную страницу.</div>');
    } 
    else if (url === '/second' && method === 'GET') {
        response.statusCode = 200;
        response.end(menu + '<div class="one">Добро пожаловать на вторую страницу.</div>');
    } 
    else {
        response.statusCode = 404;
        response.end(menu + '<div class="one">Ошибка 404: страница не найдена.</div>');
    }
});

server.listen(port, host, () => {
    console.log(`Сервер запущен по следующему адресу: http://${host}:${port}/`);
});