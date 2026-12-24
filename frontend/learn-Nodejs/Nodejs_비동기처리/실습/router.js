const http = require('http')
const url = require('url')

http.createServer(
    (req,resp)=>{
        const path = url.parse(req.url, true).pathname
        resp.setHeader('Content-Type', 'text/html')
        if(path === '/user'){
            resp.end("[user] name : dg, message : 'hi")
        } else if (path === '/feed') {
            resp.end(
                `<ul>
                    <li> americano</li>
                    <li> latte</li>
                    <li> crape</li>
                </ul>`
                
            )
        } else {
            resp.statusCode = 404
            resp.end('404 page not found!')
        }
    }
    
).listen('3000', ()=> console.log('router server ok!'))