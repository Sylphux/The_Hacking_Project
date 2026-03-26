function facto(inputNumber) {
let n = inputNumber;
let res = 1;
while(n > 1){
    res = res * n;
    n = n - 1;
}
return("Le factoriel de " + inputNumber + " est " + res)
}

console.log(facto(prompt("Quel nombre avoir au factoriel ?")))