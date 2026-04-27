class QuadTree {

  Rectangulo limite;     // El área que cubre este nodo
  int capacidad;         // Máximo de puntos antes de subdividir
  ArrayList<Punto> puntos; // Puntos almacenados aquí
  boolean dividido;      // ¿Ya se subdividió este nodo?

  // Los 4 hijos (cuadrantes)
  QuadTree noroeste, noreste, suroeste, sureste;

  // Constructor
  QuadTree(Rectangulo limite, int capacidad) {
    this.limite    = limite;
    this.capacidad = capacidad;
    this.puntos    = new ArrayList<Punto>();
    this.dividido  = false;
  }

  // ----------------------------------------------------------
  //  INSERTAR un punto en el árbol
  // ----------------------------------------------------------
  boolean insertar(Punto p) {

    // Paso 1: ¿El punto está dentro de este nodo?
    if (!limite.contiene(p)) {
      return false;   // No nos pertenece
    }

    // Paso 2: ¿Hay espacio en este nodo?
    if (puntos.size() < capacidad) {
      puntos.add(p);
      return true;   // Lo guardamos aquí directamente
    }

    // Paso 3: No hay espacio → subdividir si aún no lo hemos hecho
    if (!dividido) {
      subdividir();
    }

    // Paso 4: Intentar insertar en alguno de los 4 hijos
    if (noroeste.insertar(p)) return true;
    if (noreste.insertar(p))  return true;
    if (suroeste.insertar(p)) return true;
    if (sureste.insertar(p))  return true;

    return false;   // No debería pasar
  }

  // ----------------------------------------------------------
  //  SUBDIVIDIR este nodo en 4 cuadrantes hijos
  // ----------------------------------------------------------
  void subdividir() {
    float cx = limite.cx;
    float cy = limite.cy;
    float mw = limite.mw / 2;   // La mitad del ancho se parte a la mitad
    float mh = limite.mh / 2;   // Idem para el alto

    // Creamos los 4 hijos con sus respectivos centros
    noroeste = new QuadTree(new Rectangulo(cx - mw, cy - mh, mw, mh), capacidad);
    noreste  = new QuadTree(new Rectangulo(cx + mw, cy - mh, mw, mh), capacidad);
    suroeste = new QuadTree(new Rectangulo(cx - mw, cy + mh, mw, mh), capacidad);
    sureste  = new QuadTree(new Rectangulo(cx + mw, cy + mh, mw, mh), capacidad);

    dividido = true;
  }

  // ----------------------------------------------------------
  //  DIBUJAR: el rectángulo del nodo y todos sus puntos
  // ----------------------------------------------------------
  void dibujar() {

    // Dibuja el borde de este cuadrante
    limite.dibujar();

    // Dibuja cada punto almacenado en este nodo
    for (Punto p : puntos) {
      p.dibujar();
    }

    // Si está dividido, dibuja también los 4 hijos (recursivo)
    if (dividido) {
      noroeste.dibujar();
      noreste.dibujar();
      suroeste.dibujar();
      sureste.dibujar();
    }
  }

  // ----------------------------------------------------------
  //  CONTAR cuántos puntos hay en total en el árbol
  // ----------------------------------------------------------
  int contarPuntos() {
    int total = puntos.size();
    if (dividido) {
      total += noroeste.contarPuntos();
      total += noreste.contarPuntos();
      total += suroeste.contarPuntos();
      total += sureste.contarPuntos();
    }
    return total;
  }
}
