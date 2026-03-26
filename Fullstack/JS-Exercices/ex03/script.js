ask = Number(prompt("Combien d'étages pour la pyramide ?"));

let state = 0;
let line = "";

while(state < ask) {
    line = ""
    for(count = 0; count <= (ask - state); count++){
        line = line + " ";
    }
    for(count = 0; count <= state; count++){
        line = line + "#";
    }
    console.log(line);
    state++
}