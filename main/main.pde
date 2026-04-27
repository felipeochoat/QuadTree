QuadTree qt;

void setup() {
  size(600, 600);

  Rectangulo limite = new Rectangulo(300, 300, 300, 300);

  // Capacidad máxima por nodo antes de subdividir
  qt = new QuadTree(limite, 4);
}

void draw() {
  background(15, 27, 45);   // Fondo oscuro

  // Si el mouse está presionado, insertamos un punto aleatorio
  // cerca del cursor para que sea más visual
  if (mousePressed) {
    float px = mouseX + random(-15, 15);
    float py = mouseY + random(-15, 15);
    Punto p = new Punto(px, py);
    qt.insertar(p);
  }

  // Dibujamos el árbol: sus divisiones y sus puntos
  qt.dibujar();

  // Info en pantalla
  fill(255);
  textSize(13);
  text("Mantén presionado para añadir puntos", 10, 20);
  text("Puntos: " + qt.contarPuntos(), 10, 40);
}
