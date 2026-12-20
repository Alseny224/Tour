
QueasyCam cam;

void setup() {
  size(1000, 800, P3D);

  cam = new QueasyCam(this);
  cam.speed = 2;
  cam.sensitivity = 0.5;
  cam.position = new PVector(0, -400, 900);
  cam.pan = -HALF_PI;
  cam.tilt = atan(350.0 / 900);
  perspective(PI/4, (float) width / height, 0.1, 5000);
}


void draw() {
  background(0, 255, 255);
  lights();

  fill(200, 200, 200);
  stroke(70);
  strokeWeight(0.5);
  sol(1100, 1100);
  chateau();
}
