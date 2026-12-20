
QueasyCam cam;

void setup() {
  size(1000, 800, P3D);

  cam = new QueasyCam(this);
  cam.speed = 2;
  cam.sensitivity = 0.5;
  cam.position = new PVector(0, -100, 450);
  cam.pan = -HALF_PI;
  cam.tilt = 0;
}


void draw() {
  background(100, 180, 220);
  lights();

  fill(210, 195, 150);
  stroke(70);
  strokeWeight(0.5);
  sol(600, 600);
  tour(15, 30);
}


void tour(int l, int h) {
  
  // La largeur est arrondie à l'impair pour centrer
  // les ouvertures et avoir un créneau à chaque coin.
  if (l % 2 == 0) {
    l++;
  }

  float cote = l * lb - pb;
  int lo = max(1, l/4);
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
  
  // Position horizontale : centrée
  int xm = (l - lm)/2;
  
  // Positions verticales
  int ym1 = h/3;
  int ym2 = 2*h/3;


int[][] ouverturesAvant = {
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
