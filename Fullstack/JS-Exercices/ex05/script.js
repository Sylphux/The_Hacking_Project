const books = [
  { title: 'Gatsby le magnifique', id: 133712, rented: 39 },
  { title: 'A la recherche du temps,perdu', id: 237634, rented: 28 },
  { title: 'Orgueil & Préjugés', id: 873495, rented: 67 },
  { title: 'Les frères Karamazov', id: 450911, rented: 55 },
  { title: 'Dans les forêts de Sibérie', id: 8376365, rented: 15 },
  { title: 'Pourquoi j\'ai mangé mon père', id: 450911, rented: 45 },
  { title: 'Et on tuera tous les affreux', id: 67565, rented: 36 },
  { title: 'Le meilleur des mondes', id: 88847, rented: 58 },
  { title: 'La disparition', id: 364445, rented: 33 },
  { title: 'La lune seule le sait', id: 63541, rented: 43 },
  { title: 'Voyage au centre de la Terre', id: 4656388, rented: 1 },
  { title: 'Guerre et Paix', id: 748147, rented: 19 }
];

console.log("\n Est-ce que tous les livres ont été au moins empruntés une fois ?");

let unrented = 0;

for(let index in books){
    if(books[index].rented == 0){
        unrented++;
    }
}

if(unrented === 0){
    console.log("All books rented.")
} else {
    console.log("Some books unrented.")
}


console.log("\n Quel est livre le plus emprunté ?");

let biggestIndex = {index: 0, rented: 0};

for(let index in books){
    if(books[index].rented > biggestIndex.rented){
        biggestIndex.index = index;
        biggestIndex.rented = books[index].rented
    }
}

console.log("The most rented book is " + books[biggestIndex.index].title + " with " + biggestIndex.rented + " rents.")


console.log("\n Quel est le livre le moins emprunté ?");

let lowestIndex = {index: 0, rented: 10000000};

for(let index in books){
    if(books[index].rented < lowestIndex.rented){
        lowestIndex.index = index;
        lowestIndex.rented = books[index].rented
    }
}

console.log("The less rented book is " + books[lowestIndex.index].title + " with " + lowestIndex.rented + " rents.")


console.log("\n Trouve le livre avec l'ID: 873495");

for(let index in books){
    if(books[index].id == 873495){
        console.log(books[index].title + " is the book number 873495")
    }
}

console.log("\n Supprime le livre avec l'ID: 133712");

let newBooks = []

for(let index in books){
    if(books[index].id != 133712){
        newBooks.push(books[index].title)
        console.log(books[index].title + " id: " + books[index].id)
    }
}

console.log("\n Trie les livres par ordre alphabétique (sans celui avec l'ID 133712 car il est supprimé).");

for(let index in newBooks.sort()){
    console.log(newBooks[index])
}