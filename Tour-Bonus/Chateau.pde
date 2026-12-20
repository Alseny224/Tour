void chateau() {
  // Château : 4 tours aux coins d'un carré, reliées par une enceinte
  float d = 500;
  int lt = 11;
  int ht = 60;
  for (int sx = -1; sx <= 1; sx += 2) {
    for (int sz = -1; sz <= 1; sz += 2) {
      pushMatrix();
      translate(sx * d/2, 0, sz * d/2);
      tour(lt, ht);
      popMatrix();
    }
  }
  enceinte(lt, ht - 10, d);
}
