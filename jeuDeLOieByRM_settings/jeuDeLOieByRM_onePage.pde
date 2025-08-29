/*
int[] forCase = {15, 80, 15, 75};
 int[] players = {0, 0};
 int [] puitArray = {100, 100, 100, 100};
 int [] prisonArray = {100, 100, 100, 100};
 int [] hotelArray = {100, 100, 100, 100};
 int[] colorForPlayers = {#0eacf9, #e11d1d, #007101, #fdff35};
 int position = 0, roll1, roll2, end = 63, tempsDeJouer = 2000, windowWidth = 1200, windowHeight = 500, posCaseSpeX = windowWidth/2, posCaseSpeY = windowHeight, whoPlay = 100, firstJet = players.length;
 boolean win = false, loose = false, inHotel = false;
 color caseGame = color(204, 153, 0), oies = color(238, 226, 226), hotel = color (0, 255, 0), puit = color (0, 255, 255), Labyrinthe = color (128, 128, 128), prison = color(255, 192, 203), tetedemort = color (0, 0, 0);
 boolean[] whoIsInHotel = {false, false, false, false};  // Valeur verification de tout les joueurs si ils sont dans hotel
 void settings() {
 //Taille de la fenetre
 size(windowWidth, windowHeight);
 }
 
 void draw() {
 if (!win && !loose && specialCase() && verifPlayers()) {
 initBoard(); // initation du tableau
 whoPlayFirst(); // Qui joue en premier
 specialDice();
 sameBox(players.length);
 runGame(); // lancement du jeu
 textPosition(); // modification du texte d'affichage de la position
 }
 }
 
 boolean verifPlayers() {
 if (players.length < 2) {
 println("Il doit y avoir au minimum deux joueurs !");
 return false;
 }
 if (players.length > 4) {
 println("Il doit y avoir au maximum 4 joueurs !");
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
 String message = "LE JOUEUR " + (whoPlay+1) + " A FAIS UN 9 ! DIRECTION CASE 26";
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 25 );
 firstJet--;
 players[whoPlay] = 26;
 } else if ( roll1 == 4 && roll2 ==5 || roll1 == 5 && roll2 == 4) {
 String message = "LE JOUEUR " + (whoPlay+1) + " A FAIS UN 9 ! DIRECTION CASE 53";
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 25 );
 firstJet --;
 players[whoPlay] = 53;
 } else if (roll1 + roll2 == 6) {
 String message = "LE JOUEUR " + (whoPlay+1) + " A FAIS UN 6 ! DIRECTION CASE 12";
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 25 );
 firstJet --;
 players[whoPlay] = 12;
 } else {
 firstJet--;
 }
 }
 }
 
 
 void whoPlayFirst() {
 if (whoPlay == 100) {
 int calcul = int(random(1, players.length));
 whoPlay = players[calcul];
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
 if (puitArray[whoPlay] != 1 && prisonArray[whoPlay] != 1 && !whoIsInHotel[whoPlay]) {
 if (hotelArray[whoPlay] == 101) {
 hotelArray[whoPlay] = 100;
 }
 roll1 = 0;
 roll2 = 0;
 int forRoll1 = int(random(1, 6));
 int forRoll2 = int(random(1, 6));
 roll1 = forRoll1;
 roll2 = forRoll2;
 players[whoPlay] = players[whoPlay] + (roll1 + roll2);
 positionAndTurn();
 } else {
 if (puitArray[whoPlay] == 1) {
 String message = "LE JOUEUR " + (whoPlay+1) + " est toujours bloqué au puit !";
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 25  );
 } else if (prisonArray[whoPlay] == 1 ) {
 String message = "LE JOUEUR " + (whoPlay+1) + " est toujours bloqué dans la prison !";
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 25  );
 } else if (hotelArray[whoPlay] > 0 && whoIsInHotel[whoPlay]) {
 hotelArray[whoPlay]  = hotelArray[whoPlay] - 1;
 String message = "LE JOUEUR " + (whoPlay +1) + " se repose a l'hotel !";
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 25  );
 if (hotelArray[whoPlay] == 0) {
 whoIsInHotel[whoPlay] = false;
 hotelArray[whoPlay] = 101;
 }
 }
 positionAndTurn();
 }
 }
 
 void PositionPlayer() {
 pushMatrix();
 fill(colorForPlayers[whoPlay]);
 rect(players[whoPlay] * forCase[0], forCase[1], forCase[2], forCase[3]);
 popMatrix();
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
 String message = "CASE OIES TOUCHER PAR LE JOUEUR " + (whoPlay+1);
 text(message, posCaseSpeX - (stringWaist(message)*5), posCaseSpeY/2);
 int calcul = (roll1 + roll2) * 2;
 players[whoPlay]  = players[whoPlay]  + calcul;
 }
 
 void hotelCase() {
 fill(hotel);
 String message = "CASE HOTEL TOUCHER PAR LE JOUEUR "+ (whoPlay+1);
 text(message, posCaseSpeX - (stringWaist(message)*5), posCaseSpeY/2 + 25);
 if (conditionHotel() && whoIsInHotel[whoPlay] == false) {
 whoIsInHotel[whoPlay] = true;
 hotelArray[whoPlay] = 2;
 }
 }
 
 void puitCase() {
 fill(puit);
 String message = "CASE PUIT TOUCHER PAR LE JOUEUR "+ (whoPlay+1);
 text(message, posCaseSpeX - (stringWaist(message)*5), posCaseSpeY/2 +50);
 if (puitArray[whoPlay] == 100 || puitArray[whoPlay] == 0) {
 puitArray[whoPlay] = 1;
 }
 }
 
 void labyCase() {
 fill(Labyrinthe);
 String message = "CASE LABYRINTHE TOUCHER PAR LE JOUEUR "+ (whoPlay+1);
 text(message, posCaseSpeX - (stringWaist(message)*5), posCaseSpeY/2 + 75);
 players[whoPlay] = 30;
 }
 
 void prisonCase() {
 fill(prison);
 String message = "CASE PRISON TOUCHER PAR LE JOUEUR "+ (whoPlay+1);
 text(message, posCaseSpeX - (stringWaist(message)*5), posCaseSpeY/2 +50);
 if (prisonArray[whoPlay] == 100 || prisonArray[whoPlay] == 0) {
 prisonArray[whoPlay] = 1;
 }
 }
 
 void TDMCase() {
 fill(tetedemort);
 String message = "CASE TETE DE MORT TOUCHER PAR LE JOUEUR "+ (whoPlay+1);
 text(message, posCaseSpeX - (stringWaist(message)*5), posCaseSpeY/2 + 100);
 players[whoPlay]  = 0;
 }
 
 void winGame() {
 win = true;
 fill(colorForPlayers[whoPlay]);
 String message = "VOUS AVEZ GAGNÉ JOUEUR " + (whoPlay+1);
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 50);
 }
 
 void gameOver() {
 loose = true;
 fill(colorForPlayers[whoPlay]);
 String message = "VOUS AVEZ TOUS PERDU ";
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 50);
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
 
 void turnPlay() {
 whoPlay = (whoPlay + 1) % players.length;
 fill(colorForPlayers[whoPlay]);
 String message = "TOUR DU JOUEUR " + (whoPlay + 1);
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 50 );
 }
 
 
 void sameBox(int nbJoueurs) {
 for (int i = 0; i < nbJoueurs; i++) {
 for (int j = i + 1; j < nbJoueurs; j++) {
 if (players[i] == players[j] && players[i] != 0) {
 String message = "Les joueurs " + (i +1) + " et " + (j+1) + " ont la même position !";
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 25  );
 if (players[i] != 0 && players[j] == 3 || players[i] != 0 && players[j] == 19 || players[i] != 0 && players[j] == 42 || players[i] != 0 && players[j] == 58 ) {
 for (int k = 0; k < puitArray.length; k++) {
 if (puitArray[k] == 1 && puitArray[k] == j) {
 puitArray[k] = 0;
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
 
 boolean isInArray(int value, int[] array) {
 for (int i = 0; i < array.length; i++) {
 if (array[i] == value) return true;
 }
 return false;
 }
 
 int stringWaist(String message) {
 String maChaine = message;
 int longueur = maChaine.length();
 return longueur;
 }
 
 boolean conditionHotel() {
 switch (hotelArray[whoPlay]) {
 case 100:
 return true;
 default:
 return false;
 }
 }
 
 void positionAndTurn() {
 whoPlay = (whoPlay + 1) % players.length;
 fill(colorForPlayers[whoPlay]);
 pushMatrix();
 rect(players[whoPlay] * forCase[0], forCase[1], forCase[2], forCase[3]);
 popMatrix();
 String message = "TOUR DU JOUEUR " + (whoPlay + 1);
 text(message, posCaseSpeX - (stringWaist(message)*5), (posCaseSpeY /2) - 50 );
 }
 
 
 */
