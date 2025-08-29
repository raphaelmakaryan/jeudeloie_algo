int[] forCase = {15, 80, 15, 75}; // Dimension pour les cases
int[] puitArray = {100, 100, 100, 100}; // Valeur des puits de tout les joueurs
int[] prisonArray = {100, 100, 100, 100};  // Valeur des prisons de tout les joueurs
int[] hotelArray = {100, 100, 100, 100};  // Valeur des hotels de tout les joueurs
int[] colorForPlayers = {#0eacf9, #e11d1d, #007101, #E1CC42};  // Couleur de tout les joueurs
int[] bugOiesArray = {0, 0, 0, 0};
int position = 0, roll1, roll2, end = 63, tempsDeJouer = 1000, windowWidth = 1200, windowHeight = 500, posCaseSpeX = windowWidth/2, posCaseSpeY = windowHeight, whoPlay = 100, firstJet = players.length;
boolean win = false, loose = false, cantChooseTeam = false;
boolean[] whoIsInHotel = {false, false, false, false};  // Valeur verification de tout les joueurs si ils sont dans hotel
color caseGame = color(204, 153, 0), oies = color(238, 226, 226), hotel = color (0, 255, 0), puit = color (0, 255, 255), Labyrinthe = color (128, 128, 128), prison = color(255, 192, 203), tetedemort = color (0, 0, 0);
//numberPlayers(2);
