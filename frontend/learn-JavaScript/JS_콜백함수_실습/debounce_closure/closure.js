function outer(){
    const message = '안녕하세요';
    function inner(){
        console.log(message);
    }
    return inner
}
let greet = outer();

// const hi = outer();
// console.log(greet);
// console.log(hi);
greet();