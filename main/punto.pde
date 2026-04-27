class Punto {

  float x, y;   // Coordenadas del punto

  // Constructor: recibe la posición
  Punto(float x, float y) {
    this.x = x;
    this.y = y;
  }

  // Dibuja el punto como un pequeño círculo rosado
  void dibujar() {
    fill(247, 37, 133);   // Rosa/magenta
    noStroke();
    ellipse(x, y, 6, 6);
  }
}
