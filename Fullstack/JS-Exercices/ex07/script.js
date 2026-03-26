while(true){
    ask = prompt("Tu dis : ")

    if(!ask){
        console.log("T'es en PLS ?")
        continue
    } else if(ask.toLowerCase().indexOf("fortnite") >= 0){
        console.log("on s' fait une partie soum-soum ?")
        continue
    } else if(ask === ask.toUpperCase()){
        console.log("Pwa, calme-toi...")
        continue
    } else if(ask[ask.length - 1] == "?"){
        console.log("Ouais Ouais...")
        continue
    } else if(ask == "exit"){
        break
    } else {
        console.log("balek.")
    }
}