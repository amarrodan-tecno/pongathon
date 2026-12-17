float pilotaX, pilotaY;
float velocitatX = 4;
float velocitatY = 3;
float raquetaY;
int score = 0; // Emmagatzema la puntuació del joc

void setup() {
  size(600, 400);
  rectMode(CENTER);
  noStroke(); // Sense vores negres
  pilotaX = width / 2;
  pilotaY = height / 2;
}

void draw() {
  background(11, 61, 35); // Verd avet

  // Crea la pilota i mou-la
  pilotaX += velocitatX;
  pilotaY += velocitatY;
  fill(255, 255, 255); // Blanc
  ellipse(pilotaX, pilotaY, 20, 20);

  // Crea i mou la raqueta (seguint el ratolí)
  raquetaY = constrain(mouseY, 40, height - 40);
  fill(200, 30, 45); // Vermell
  rect(30, raquetaY, 15, 80);

  // Rebota la pilota al topar amb les parets
  if (pilotaY < 10 || pilotaY > height - 10) {
    velocitatY *= -1;
  }
  if (pilotaX > width - 10) {
    velocitatX *= -1;
  }

  // Rebota la pilota al topar amb la raqueta
  if (pilotaX < 47 && abs(pilotaY - raquetaY) < 40) {
    velocitatX = abs(velocitatX); // Assegura el moviment de la pilota
  }

  // Si la pilota s'escapa, torna a començar
  if (pilotaX < 0) {
    pilotaX = width / 2;
    pilotaY = height / 2;
  }
   // Missatge de Nadal
  fill(255); // Blanc
  textSize(32);
  textAlign(CENTER);
  text("Bon Nadal!", width / 2, 40);
}
