const http = require("http")

let count = 0

const server = http.createServer(
    (req, res)=>{
        log(count)
        res.statusCode = 200
        res.setHeader("Content-Type", "text/plain")
        res.write("hello, my first node code!\n")
        setTimeout(
            ()=>{
                res.end("Node.js")
            }
        ,3000)
    }
)

function log(){
    console.log(count +=1)
}

server.listen(3000, () => {
    console.log("Server running at http://localhost:3000")
})