/**
 * 螺旋を描画する
 */
void setup() {
  size(800, 800);

  float cx = width / 2;
  float cy = height / 2;

  background(255);
  Spiral asprl = new Spiral(cx, cy, 20, 10, Spiral.Type.ARCHIMEDEAN);

  for (int i = 0; i < 36; i++) {
    float r = PI / 6;
    Pixel[] rotated = asprl.rotate(r * i);
    for (Pixel p : rotated) {
      point(p.x, p.y);
    }
  }

  // save("../works/log-spirals-rotated-by-a-quarter-of-pi.png");
}
