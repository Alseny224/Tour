// dimensions d'une brique
float lb = 12;   // longueur
float hb = 5;    // hauteur
float pb = 5;    // profondeur

void mur(int l, int h, int[][] ouvertures) {
  // Mur de l briques sur h rangées, une rangée sur deux décalée d'une demi-brique, percé des ouvertures données

  for (int i = 0; i < h; i++) {

    pushMatrix();
    translate(0, -hb*i, 0);

    // Rangées impaires
    if (i % 2 != 0) {

      // Première demi-brique
      pushMatrix();
      translate(-lb/4, 0, 0);
      box(lb/2, hb, pb);
      popMatrix();

      // Rangée impaire
      pushMatrix();
      translate(lb/2, 0, 0);
      rangee(l - 1, lb, hb, pb, i, 0.5, ouvertures);
      popMatrix();

      // Dernière demi-brique
      pushMatrix();
      translate(lb * (l - 0.75), 0, 0);
      box(lb/2, hb, pb);
      popMatrix();
    } else {

      // Rangée paire
      rangee(l, lb, hb, pb, i, 0, ouvertures);
    }

    popMatrix();
  }
}

void rangee(int n, float l, float h, float p,
  int i, float decalage, int[][] ouvertures) {
  // Rangée de n briques : chacune est posée, réduite à une demi-brique au bord d'une ouverture, ou supprimée si elle tombe dedans

  for (int j = 0; j < n; j++) {

    float x = j + decalage;
    float longueur = l;
    float position = j * l;

    boolean dessiner = true;

    for (int[] o : ouvertures) {

      int xo = o[0];
      int yo = o[1];
      int lo = o[2];
      int ho = o[3];

      if (i >= yo && i < yo + ho) {

        // Bord gauche
        if (x == xo - 0.5) {
          longueur = l/2;
          position -= l/4;
        }

        // Bord droit
        else if (x == xo + lo - 0.5) {
          longueur = l/2;
          position += l/4;
        } else if (x > xo - 0.5 && x < xo + lo - 0.5) {
          dessiner = false;
          break;
        }
      }
    }

    if (dessiner) {
      pushMatrix();
      translate(position, 0, 0);
      box(longueur, h, p);
      popMatrix();
    }
  }
}



void creneaux(int l) {
  // Créneaux : une brique sur deux le long d'un mur de l briques
  for (int i = 0; i < l; i += 2) {
    pushMatrix();

    translate(i * lb, 0, 0);
    box(lb, hb, pb);

    popMatrix();
  }
}
