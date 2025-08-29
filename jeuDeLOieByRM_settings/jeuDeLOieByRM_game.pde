void runGame() {
  if (players[whoPlay] == end ) {
    // si egale a 63
    winGame();
  } else if (players[whoPlay] > end) {
    // si superieur a 63
    backGame();
  } else {
    // lance les dés
    runRoll();
  }
}

void runRoll() {
  if (conditionPuit("peutJouer") && conditionPrison("peutJouer") && conditionHotel("peutJouer") ) {
    conditionHotel("dehors");
    roll1 = 0;
    roll2 = 0;
    int forRoll1 = int(random(1, 6));
    int forRoll2 = int(random(1, 6));
    roll1 = forRoll1;
    roll2 = forRoll2;
    players[whoPlay] = players[whoPlay] + (roll1 + roll2);
    positionAndTurn();
  } else {
    if (conditionPuit("toujoursBloque")) {
      fill(colorForPlayers[whoPlay]);
      textFunction("LE JOUEUR " + (whoPlay+1) + " est toujours bloqué au puit !", posCaseSpeX, (posCaseSpeY /2) - 25);
    } else if (conditionPrison("toujoursBloque")) {
      fill(colorForPlayers[whoPlay]);
      textFunction("LE JOUEUR " + (whoPlay+1) + " est toujours bloqué dans la prison !", posCaseSpeX, (posCaseSpeY /2) - 25);
    } else if ( conditionHotel("toujoursBloque")) {
      fill(colorForPlayers[whoPlay]);
      hotelArray[whoPlay]  = hotelArray[whoPlay] - 1;
      textFunction("LE JOUEUR " + (whoPlay +1) + " se repose a l'hotel !", posCaseSpeX, (posCaseSpeY /2) - 25);
      conditionHotel("reset");
    }
    positionAndTurn();
  }
}


void textPosition() {
  for (int i = 0; i < players.length && i < 4; i++) {
    fill(colorForPlayers[i]);
    textSize(20);
    String message = "Position du joueur " + (i + 1) + " = " + players[i] ;
    int x = (i % 2 == 0) ? 20 : windowWidth - (stringWaist(message) *10) ;
    int y = (i < 2) ? 20 : 55;

    text(message, x, y);
  }

  int startTime = millis();
  while (millis() - startTime < tempsDeJouer) {
  }

  loop();
}


void oiesCase() {
  fill(oies);
  textFunction("CASE OIES TOUCHER PAR LE JOUEUR " + (whoPlay+1), posCaseSpeX, posCaseSpeY /2);
  int calcul = (roll1 + roll2) * 2;
  players[whoPlay]  = players[whoPlay]  + calcul;
}

void hotelCase() {
  fill(hotel);
  textFunction("CASE HOTEL TOUCHER PAR LE JOUEUR "+ (whoPlay+1) + (whoPlay+1), posCaseSpeX, posCaseSpeY /2 + 25);
  if (conditionHotel("dedans") && whoIsInHotel[whoPlay] == false) {
    whoIsInHotel[whoPlay] = true;
    hotelArray[whoPlay] = 2;
  }
}

void puitCase() {
  fill(puit);
  textFunction("CASE PUIT TOUCHER PAR LE JOUEUR "+ (whoPlay+1), posCaseSpeX, posCaseSpeY /2 + 50);
  if (conditionPuit("dedans")) {
    puitArray[whoPlay] = 1;
  }
}

void labyCase() {
  fill(Labyrinthe);
  textFunction("CASE LABYRINTHE TOUCHER PAR LE JOUEUR "+ (whoPlay+1), posCaseSpeX, posCaseSpeY /2 + 75);
  players[whoPlay] = 30;
}

void prisonCase() {
  fill(prison);
  textFunction("CASE PRISON TOUCHER PAR LE JOUEUR "+ (whoPlay+1), posCaseSpeX, posCaseSpeY /2 + 100);
  if (conditionPrison("dedans")) {
    prisonArray[whoPlay] = 1;
  }
}

void TDMCase() {
  fill(tetedemort);
  textFunction("CASE TETE DE MORT TOUCHER PAR LE JOUEUR "+ (whoPlay+1), posCaseSpeX, posCaseSpeY /2 + 125);
  players[whoPlay]  = 0;
}

void winGame() {
  win = true;
  fill(colorForPlayers[whoPlay]);
  textFunction("VOUS AVEZ GAGNÉ JOUEUR " + (whoPlay+1), posCaseSpeX, posCaseSpeY /2 + 50);
}

void gameOver() {
  loose = true;
  fill(colorForPlayers[whoPlay]);
  textFunction("VOUS AVEZ TOUS PERDU", posCaseSpeX, (posCaseSpeY /2) - 50);
}

boolean checkFinDuJeu() {
  int nombreDeJoueursDansPuit = 0;
  for (int i = 0; i < puitArray.length; i++) {
    if (puitArray[i] == 1) {
      nombreDeJoueursDansPuit++;
    }
  }

  int nombreDeJoueursDansPrison = 0;
  for (int i = 0; i < prisonArray.length; i++) {
    if (puitArray[i] == 1) {
      nombreDeJoueursDansPrison++;
    }
  }
  if (nombreDeJoueursDansPrison >= players.length) {
    return true;
  } else if (nombreDeJoueursDansPuit >= players.length) {
    return true;
  } else {
    return false;
  }
}

void backGame() {
  // retour en arriere
  int calcul = players[whoPlay] - (roll1 + roll2);
  players[whoPlay] = calcul;
}


void sameBox(int nbJoueurs) {
  //boolean debugOies; // VAriable de test dans les cases d'oies
  for (int i = 0; i < nbJoueurs; i++) {
    for (int j = i + 1; j < nbJoueurs; j++) {
      if (players[i] == players[j] && players[i] != 0) {
        //debugOies = players[i] != 0 && players[j] == 3 || players[i] != 0 && players[j] == 19 || players[i] != 0 && players[j] == 42 || players[i] != 0 && players[j] == 58;
        textFunction("Les joueurs " + (i +1) + " et " + (j+1) + " ont la même position !", posCaseSpeX, (posCaseSpeY /2) - 200 );
        if ( players[i] != 0 && players[j] == 3) {
          for (int k = 0; k < puitArray.length; k++) {
            if (puitArray[k] == 1 && puitArray[k] == j) {
              //println("suis dans un puit");
              puitArray[k] = 0;
            }
          }
        } else if ( players[i] != 0 && players[j] == 52) {
          for (int k = 0; k < prisonArray.length; k++) {
            // println(prisonArray);
            if (prisonArray[k] == 1 && prisonArray[k] == j) {
              // println("suis dans une prison");
              prisonArray[k] = 0;
            }
          }
        } else {
          players[j] = players[j] + players.length - 1;
        }
      } else if (checkFinDuJeu()) {
        gameOver();
      }
    }
  }
}
