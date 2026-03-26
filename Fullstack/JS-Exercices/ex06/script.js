ask = prompt("Ton ARN ?").split("-").join("").split(" ").join(""); //split join au cas où on rentre avec des tirets ou des espaces

let arnIndex = 0;
let result = [];

while(ask[arnIndex]){
    let part = ask.slice(arnIndex, arnIndex + 3) //set la part en train d'être analysée. l'index est incrémenté de 3 every tiume

    if(part == "UCU" || part == "UCC" || part == "UCA" || part == "UCG" || part == "AGU" || part == "AGC"){
        result.push("Sérine");
    }
    if(part == "CCU" || part == "CCC" || part == "CCA" || part == "CCG"){
        result.push("Proline");
    }
    if(part == "UUA" || part == "UUG"){
        result.push("Leucine");
    }
    if(part == "UUU" || part == "UUC"){
        result.push("Phénylalanine");
    }
    if(part == "CGU" || part == "CGC" || part == "CGA" || part == "CGG" || part == "AGA"|| part == "AGG"){
        result.push("Arginine");
    }
    if(part == "UAU" || part == "UAC"){
        result.push("Tyrosine");
    }
    arnIndex = arnIndex + 3
}

console.log(result.join("-"))