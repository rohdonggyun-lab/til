function createBankAccount(initialBalance){
    let balance = initialBalance;

    return {
        deposit(amount){
            balance += amount
            return balance
        },
        withdraw(amount){
            if(amount > balance){
                console.log('잔액 부족')
            }
            balance -= amount
            return balance
        },
        getbalance(){return balance}
    };
}

const account = createBankAccount(10000)
account.deposit(5000)

console.log(account.getbalance())

account.withdraw(9000)

console.log(account.getbalance())