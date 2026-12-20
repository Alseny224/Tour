void enceinte(int l, int h, float d) {
  // Enceinte de h rangées entre 4 tours de largeur l, espacées de d. Chaque mur va du bord d'une tour au bord de la suivante
  float cote = l * lb - pb;
  float longueurMur = d - cote;

  int nbBriques = round(longueurMur / lb);

  // Dimensions de la porte
  int loPorte = max(1, nbBriques / 4);
  int hoPorte = max(2, h / 2);

  if ((nbBriques - loPorte) % 2 != 0) {
    loPorte++;
  }

  int xoPorte = (nbBriques - loPorte) / 2;

  int[][] ouvertureAvant = {
    {xoPorte, 0, loPorte, hoPorte}
  };

  int[][] sansOuverture = new int[0][4];


  float depart = -((nbBriques - 1) * lb) / 2;

  // Construction des 4 murs
  for (int i = 0; i < 4; i++) {
    pushMatrix();

    rotateY(i * HALF_PI);
    translate(depart, 0, -d / 2);


    if (i == 2) {
      mur(nbBriques, h, ouvertureAvant);
    } else {
      mur(nbBriques, h, sansOuverture);
    }

    // Créneaux
    pushMatrix();
    translate(0, -hb * h, 0);
    creneaux(nbBriques);
    popMatrix();

    popMatrix();
  }
}
