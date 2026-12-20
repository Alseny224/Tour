// Tour carrée de l x l briques et h rangées
void tour(int l, int h) {

  if (l % 2 == 0) {
    l++;
  }

  float cote = l * lb - pb;  // Distance entre deux murs opposés
  int lo = max(1, l/4);   // Dimensions de la porte
  int ho = max(2, h/6);

  if ((l - lo) % 2 != 0) {
    lo++;
  }

  // Position de la porte
  int xo = (l - lo)/2;
  int yo = 0;

  // Dimensions des meurtrières
  int lm = 1;

  int hm = max(1, h/10);


  int xm = (l - lm)/2;

  // Positions verticales
  int ym1 = h/3;
  int ym2 = 2*h/3;


  int[][] ouverturesAvant = { // Ouvertures : {colonne de départ, rangée de départ, largeur, hauteur}
    {xo, yo, lo, ho},
    {xm, ym1, lm, hm},
    {xm, ym2, lm, hm}
  };

  int[][] ouverturesAutres = {
    {xm, ym1, lm, hm},
    {xm, ym2, lm, hm}
  };

  for (int i = 0; i < 4; i++) {
    pushMatrix();

    rotateY(i * HALF_PI);
    translate(-(l - 1) * lb / 2, 0, cote / 2);

    // Construction du mur avec ses ouvertures
    if (i == 0) {
      mur(l, h, ouverturesAvant);
    } else {
      mur(l, h, ouverturesAutres);
    }

    // Créneaux
    pushMatrix();
    translate(0, -hb*h, 0);
    creneaux(l);
    popMatrix();

    popMatrix();
  }
}
