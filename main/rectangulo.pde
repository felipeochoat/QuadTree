class Rectangulo {

  float cx, cy;   // Centro del rectángulo
  float mw, mh;   // Mitad del ancho y alto

  Rectangulo(float cx, float cy, float mw, float mh) {
    this.cx = cx;
    this.cy = cy;
    this.mw = mw;
    this.mh = mh;
  }

  // ¿El punto está dentro de este rectángulo?
  boolean contiene(Punto p) {
    return (p.x >= cx - mw && p.x <= cx + mw &&
            p.y >= cy - mh && p.y <= cy + mh);
  }

  // Dibuja el borde del cuadrante en pantalla
  void dibujar() {
    noFill();
    stroke(0, 180, 216, 180);   // Cyan semitransparente
    strokeWeight(0.8);
    rectMode(CENTER);
    rect(cx, cy, mw * 2, mh * 2);
  }
}
