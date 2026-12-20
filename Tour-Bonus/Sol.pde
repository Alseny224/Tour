void sol(float l, float p) {
  // Sol plat, posé juste sous la première rangée de briques
  float epaisseur = 2;

  pushMatrix();
  pushStyle();

  translate(0, hb/2 + epaisseur/2, 0);
  fill(10, 130, 0);
  noStroke();
  box(l, epaisseur, p);

  popStyle();
  popMatrix();
}
