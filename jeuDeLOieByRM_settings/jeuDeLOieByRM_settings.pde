void setup() {
  //playerToPosition(1, 52);
}

void settings() {
  //Taille de la fenetre
  size(windowWidth, windowHeight);
}

void draw() {
  if (!win && !loose && specialCase() && verifPlayers()) {
    initBoard(); // initation du tableau
    callPlayers(); // Appel les joueurs pour les afficher dans le jeu
    whoPlayFirst("rng"); // Qui joue en premier
    specialDice(); // Prend en compte les dés spécial
    sameBox(players.length); // REgarde si ils sont dans la meme case
    runGame(); // lancement du jeu
    textPosition(); // modification du texte d'affichage de la position
  }
}

boolean verifPlayers() {
  textSize(50);
  fill(colorForPlayers[1]);
  if (players.length < 2) {
    textFunction("Il doit y avoir au minimum deux joueurs !", posCaseSpeX / 2, (posCaseSpeY /2) - 50 );
    return false;
  }
  if (players.length > 4) {
    textFunction("Il doit y avoir au maximum 4 joueurs !", posCaseSpeX / 2, (posCaseSpeY /2) - 50 );
    return false;
  }
  return true;
}

void rules() {
  // création des régle pour les cases spé
  fill(226);
  textSize(20);
  text("Oies", 20, windowHeight / 2);

  fill(hotel);
  textSize(20);
  text("Hotel", 20, (windowHeight / 2) + 25 );

  fill(puit);
  textSize(20);
  text("Puit", 20, (windowHeight / 2) + 50 );

  fill(Labyrinthe);
  textSize(20);
  text("Labyrinthe", 20, (windowHeight / 2) + 75);

  fill(prison);
  textSize(20);
  text("Prison", 20, (windowHeight / 2) + 100);


  fill(tetedemort);
  textSize(20);
  text("Tete de mort", 20, (windowHeight / 2) + 125);
}



boolean specialCase() {
  if (whoPlay == 100) return true;
  int position = players[whoPlay];
  int[] oiesPositions = {9, 18, 27, 36, 45, 54};

  if (isInArray(position, oiesPositions)) {
    bugOies(position);
    oiesCase();
    return false;
  } else {
    switch (position) {
    case 19:
      // Hotel
      hotelCase();
      return true;
    case 3:
      puitCase();
      return true;
    case 42:
      labyCase();
      return false;
    case 52:
      prisonCase();
      return true;
    case 58:
      TDMCase();
      return false;
    default:
      return true;
    }
  }
}

void specialDice() {
  if (firstJet != 0) {
    if ( roll1 == 6 && roll2 ==3 || roll1 == 3 && roll2 == 3) {
      textFunction("LE JOUEUR " + (whoPlay+1) + " A FAIS UN 9 ! DIRECTION CASE 26", posCaseSpeX, (posCaseSpeY /2) - 25);
      firstJet--;
      players[whoPlay] = 26;
    } else if ( roll1 == 4 && roll2 ==5 || roll1 == 5 && roll2 == 4) {
      textFunction("LE JOUEUR " + (whoPlay+1) + " A FAIS UN 9 ! DIRECTION CASE 53", posCaseSpeX, (posCaseSpeY /2) - 25);
      firstJet --;
      players[whoPlay] = 53;
    } else if (roll1 + roll2 == 6) {
      textFunction("LE JOUEUR " + (whoPlay+1) + " A FAIS UN 6 ! DIRECTION CASE 12", posCaseSpeX, (posCaseSpeY /2) - 25);
      firstJet --;
      players[whoPlay] = 12;
    } else {
      firstJet--;
    }
  }
}


void whoPlayFirst(String version) {
  if (whoPlay == 100 && version == "rng") {
    int calcul = int(random(0, players.length));
    whoPlay = players[calcul];
  } else if (version == "order") {
    whoPlay = players[0];
  }
}

void initBoard() {
  background(255);
  rules();

  for (int i = 1; i <= end; i++) {
    int x = i * forCase[0];
    int y = forCase[1];
    int w = forCase[2];
    int h = forCase[3];
    color currentFill = caseGame;
    if (i == 3) {
      currentFill = puit;
    } else if (i == 19) {
      currentFill = hotel;
    } else if (i == 42) {
      currentFill = Labyrinthe;
    } else if (i == 52) {
      currentFill = prison;
    } else if (i == 58) {
      currentFill = tetedemort;
    } else if (i % 9 == 0 && i <= 54) {
      currentFill = oies;
    }

    fill(currentFill);
    rect(x, y, w, h);
  }
}
