void sol(float l, float p) {
  
  float epaisseur = 2; 
  
  pushMatrix();
  pushStyle();

  translate(0, hb/2 + epaisseur/2, 0);
  fill(100, 150, 70);
  noStroke();
  box(l, epaisseur, p);

  popStyle();
  popMatrix();
}
