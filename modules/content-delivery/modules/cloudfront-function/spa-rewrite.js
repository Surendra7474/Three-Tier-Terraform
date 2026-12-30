function handler(event) {

    var request = event.request;
    var uri = request.uri;

    // Do not rewrite backend API requests
    if (uri === '/api' || uri.startsWith('/api/')) {
        return request;
    }

    // Rewrite frontend routes to index.html
    if (uri.endsWith('/') || !uri.split('/').pop().includes('.')) {
        request.uri = '/index.html';
    }

    return request;
}