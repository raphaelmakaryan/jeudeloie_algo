// Vérifier si a l'interieur d'un tab y'a une valeur précise
boolean isInArray(int value, int[] array) {
  for (int i = 0; i < array.length; i++) {
    if (array[i] == value) return true;
  }
  return false;
}

//Avoir longueur du message
int stringWaist(String message) {
  String maChaine = message;
  int longueur = maChaine.length();
  return longueur;
}

boolean conditionHotel(String raison) {
  switch (raison) {
    // Si il vien de rentrer dans la case Hotel
  case "dedans":
    return hotelArray[whoPlay] == 100;
  case "dehors":
    // Si il vien de sortir de la case Hotel
    whoIsInHotel[whoPlay] = false;
    hotelArray[whoPlay] = 101;
    return true;
  case "peutJouer":
    // Si il peut jouer
    return !whoIsInHotel[whoPlay];
  case "reset":
    // Reset apres etre sorti de la case
    if (hotelArray[whoPlay] == 101) {
      hotelArray[whoPlay] = 100;
    }
    return true;
  case "toujoursBloque":
    // Si il est  toujours dans la case Hotel
    return hotelArray[whoPlay] > 0 && whoIsInHotel[whoPlay];
  default:
    return true;
  }
}

boolean conditionPuit(String raison) {
  switch (raison) {
  case "dedans":
    // Si il vien de rentrer dans la case puit
    if ( puitArray[whoPlay] == 100 ||puitArray[whoPlay] == 0) {
      return true;
    } else {
      return false;
    }
  case "peutJouer":
    // Si il peut jouer
    switch (puitArray[whoPlay]) {
    case 1:
      return false;
    default:
      return true;
    }
  case "toujoursBloque":
    // Si il est  toujours dans la case Puit
    return puitArray[whoPlay] == 1 ;

  default:
    return true;
  }
}

boolean conditionPrison(String raison) {
  switch (raison) {
  case "dedans":
    // Si il vien de rentrer dans la case prison
    if ( prisonArray[whoPlay] == 100 || prisonArray[whoPlay] == 0) {
      return true;
    } else {
      return false;
    }
  case "peutJouer":
    // Si il peut jouer
    switch (prisonArray[whoPlay]) {
    case 1:
      return false;
    default:
      return true;
    }
  case "toujoursBloque":
    // Si il est  toujours dans la case Puit
    return prisonArray[whoPlay] == 1;
  default:
    return true;
  }
}

void textFunction(String message, int X, int Y) {
  text(message, X - (stringWaist(message)*5), Y);
}

void positionAndTurn() {
  whoPlay = (whoPlay + 1) % players.length;
  fill(colorForPlayers[whoPlay]);
  textFunction("TOUR DU JOUEUR " + (whoPlay +1), posCaseSpeX, (posCaseSpeY /2) - 50 );
  rect(players[whoPlay] * forCase[0], forCase[1], forCase[2], forCase[3]);
}

void callPlayers() {
  if (players.length ==2 ) {
    playerOne();
    playerTwo();
  } else  if (players.length ==3 ) {
    playerOne();
    playerTwo();
    playerThree();
  } else  if (players.length ==4 ) {
    playerOne();
    playerTwo();
    playerThree();
    playerFour();
  }
}

void playerOne() {
  fill(colorForPlayers[0]);
  rect(players[0] * forCase[0], forCase[1], forCase[2], forCase[3]);
}

void playerTwo() {
  fill(colorForPlayers[1]);
  rect(players[1] * forCase[0], forCase[1], forCase[2], forCase[3]);
}

void playerThree() {
  fill(colorForPlayers[2]);
  rect(players[2] * forCase[0], forCase[1], forCase[2], forCase[3]);
}

void playerFour() {
  fill(colorForPlayers[3]);
  rect(players[3] * forCase[0], forCase[1], forCase[2], forCase[3]);
}

void playerToPosition(int nbreJ, int position) {
  cantChooseTeam = true;
  players[nbreJ-1] = position;
}

void bugOies(int position) {
  if (position == 54) {
    if ( bugOiesArray[whoPlay] < 3) {
      bugOiesArray[whoPlay] =   bugOiesArray[whoPlay] + 1;
    } else {
      players[whoPlay] =  players[whoPlay]  - 1;
      bugOiesArray[whoPlay] = 0;
      textFunction("LE JOUEUR" + (whoPlay + 1) + " A ETE DEPLACER D'UNE CASE", posCaseSpeX, (posCaseSpeY /2) - 50 );
    }
  }
}
