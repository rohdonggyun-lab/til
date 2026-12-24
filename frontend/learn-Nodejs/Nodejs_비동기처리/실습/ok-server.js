const http = require("http")

let count = 0

const server = http.createServer(
    (req, res)=>{
        log(count)
        res.statusCode = 200
        res.setHeader("Content-Type", "text/plain")
        res.end('ok!')
    }
)

function log(){
    console.log(count +=1)
}

server.listen(3000, () => {
    console.log("Server running at http://localhost:3000")
})