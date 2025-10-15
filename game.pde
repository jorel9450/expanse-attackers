PImage SIS; // Ship image variable
PImage alien; // ALien imag variable
PFont font;

Ship [] ships; // Array for ship
int numShips= 1; // Number of ships
boolean shiphit = false;

ArrayList<Bullet> bullets = new ArrayList<Bullet>(); // Array list for bullets
boolean hit = false;
boolean automatic = false;

Enemy [] enemies; // Array for enemies
int numEnemies = 70; // Number of enemies
int cols = 14;         // number of columns in grid
int spacingX = 60;     // horizontal space between enemies
int spacingY = 40;     // vertical space between enemies
int startX;       // left margin
int startY = 50;       // top margin
int direction = 1; // 1 = right, -1 = left
int stepX = 5;     // how much to move sideways each frame
int stepY = 30;    // how much to move down when changing direction
boolean allgone;

int[] rectX = new int[4];
float[] rectY = new float[4];
int rectW;
int rectH = 25;
int spacing;

boolean start = true; // Start Screen
boolean game = false; // Game On Screen
boolean end = false; // End Screen
boolean difficulty = false; // Difficulty screen
boolean waveCleared = false;
int wave = 1; // starts at wave 1


boolean powerupActive = false;
int StartTime3s = 0;           // When the power-up was collected
int Duration3s = 3000;         // Duration in milliseconds (3 seconds)
float powerupX, powerupY;
float powerupSize = 20;
float powerupSpeed = 3;

boolean easy = false; // Easy game mode
boolean norm = false;
boolean hard = false; // Hard game mode

boolean buttonready = true; // Check if the button is ready
boolean leftPressed = false;
boolean rightPressed = false;
boolean spacePressed = false;

int score = 0; // Score
int lives = 3; // lives

void setup() {
  fullScreen(); // Fullscreen

  SIS = loadImage("SIS.png"); // Link image path to ship variable
  alien = loadImage("alien.png"); // Link alien path to alien variable

  font = createFont("Lucida Console", 32);

  textFont(font);

  ships = new Ship[numShips]; // Start ship class
  for (int i = 0; i < numShips; i++) { // Repeat for amount of ships
    int randomx = width/2-50; // ship location X
    int randomy = height-100; // ship location Y
    ships[i]=new Ship(randomx, randomy); // Set ship location
  }
  int gridWidth = cols * spacingX;
  startX = (width - gridWidth) / 2;
  enemies = new Enemy[numEnemies]; // Start enemies class
  for (int i = 0; i < numEnemies; i++) { // Repeat for amount of enemies
    int col = i % cols;           // column number
    int row = i / cols;           // row number
    int x = startX + col * spacingX;
    
    int y = startY + row * spacingY;
    enemies[i] = new Enemy(x, y);
  }

  bullets = new ArrayList<Bullet>(); // Start bullet array list
}

void draw() {
  background(0); // Set background colour

  endscreen(); // End screen function
  score(); // Score function
  powerup(); // powerup function
  startscreen(); // Startscreen function
  diffmenu(); // Difficulty screen function
  printstuff(); // Printstuff function
  rectobs(); // rectangle obstacle functions

  for (int i = 0; i < numShips; i++) { // Call class functions for each ship
    ships[i].displayship(); // Display ship class function
    ships[i].moveship(); // Move ship class function
    ships[i].checkedges(); // Ship cant go off class screen function
  }
  for (int i = 0; i < numEnemies; i++) { // Call class functions for each enemy
    enemies[i].displayenemy(); // Display Enemy class function
    enemies[i].moveenemy(); // Move enemy class function
    enemies[i].checkcollision(); // Check collision class function (enemy)
    enemies[i].checkedges(); // Check edges class function (enemy)
  }
  checkEnemies(); // Check if enemies gone function
  for (int i = bullets.size() - 1; i >= 0; i--) { // Call functions for all bullets
    Bullet b = bullets.get(i); // Retrieve the bullet from the bullet list
    b.displaybullet(); // Display bullets
    b.movebullet(); // Move bullets
    b.checkcollision(); // Collision bullets

    // Remove bullet if it's off-screen
    if (hit || b.bullety + b.bulletsizey < 0) { // if the bullet hits enemy or is off screen
      bullets.remove(i); // remove the bullet from the array
      hit = false; // reset the bullet hit status
    }
  }
}

void powerup() { // powerup function
  if (powerupActive) { // if there is a power up orb
    fill(0, 255, 0); // colour of orb
    ellipse(powerupX, powerupY, powerupSize, powerupSize); // Draw power-up
    powerupY += powerupSpeed; // Move down


    // Check collision with each ship in the array
    for (int i = 0; i < numShips; i++) { // Repeat for the amount of ships
      Ship s = ships[i];  // Access the ship from the array

      if (powerupX > s.shipx && powerupX < s.shipx + s.shipsizeX && 
        powerupY > s.shipy && powerupY < s.shipy + s.shipsizeY) { // If the power up touches the ship 
        StartTime3s = millis();  // Record the time when collected
        powerupActive = false; // Remove the power up orb from screen
        automatic = true; // Turn on the power up (automatic firing)
      }
    }
    if (powerupY > height) { // If the power up goes off the screen
      powerupActive = false; // Remove the power up orb
    }
  }
  if (automatic) { // If the power up is collected
    pushStyle(); // Temporary style begin
    fill(0, 255, 0); // Green
    textAlign(CENTER); // Centre text
    textSize(24); // Text size
    text("AUTOMATIC FIRING 3 SECONDS ... HOLD SPACE", width / 2, height / 2); // Text for powerup
    popStyle(); // End the style
    if (millis() - StartTime3s >= Duration3s) {    // Check if 3 seconds passed
      automatic = false; // TUrn off the powerup
    }
  }
}

void checkEnemies() { // Check if the enemies are gone
  allgone = true; // Reset boolean before checking 
  for (int i = 0; i < enemies.length; i++) { // Repeat for the number of enemies
    if (enemies[i].visible) { // Check if there are any enemies
      allgone = false; // Enemies are still there
      break; // End the loop
    }
  }

  if (allgone && !waveCleared) { // Check if the enemies are gone and the wave is not cleared
    waveCleared = true; // Set the wave is cleared to true.
    StartTime3s = millis();  // Start the 3s timer
  }

  if (waveCleared) { // If the wave is cleared
    pushStyle(); // Start temporary style
    fill(0, 255, 0); // Green
    textAlign(CENTER); //centre text
    textSize(24); //text size
    text("WAVE CLEARED ... ENEMIES INCOMING", width / 2, height / 2); // wave text
    popStyle(); // end style

    if (millis() - StartTime3s >= Duration3s) { // set timer for 3 seconds
      waveCleared = false;      // Reset for next wave
      allgone = false;          // Allow game to continue checking again
      respawnEnemies();         // Spawn next wave
    }
  }
}
void respawnEnemies() { // respawn enemies function
  wave++; // increase wave count
  int gridWidth = cols * spacingX; // grid width
  startX = (width - gridWidth) / 2; // enemies starting spawn point 

  for (int i = 0; i < numEnemies; i++) { // repeat for enemies
    int col = i % cols; // Column number
    int row = i / cols; // ROw number
    int x = startX + col * spacingX; // Enemy in grid formation (columns)
    int y = startY + row * spacingY; // Enemy in grid formation (row)

    Enemy e = new Enemy(x, y); // Spawn enemies

    // Increase enemy speed based on wave
    e.speedx += wave * 0.3f;   // horizontal speed
    e.speedx2 += wave * 0.3f;  // harder mode speed too
    e.speedy += wave * 0.1f;   // optional: vertical drop increase
    enemies[i] = e;
  }
}


void rectobs() { // Obstacle function
  fill(128); // Grey

  if (norm) { // Normal gamemode
    for (int i = 0; i < 4; i++) { // repeat for 4 rectangles
      spacing = width / 8; // spacing between rectangles
      rectW = 100; // width of rectangle
      int startX = width / 6; // starting pos of rectangles
      float y = width / 2.5f; // Y of rectangles
      rectX[i] = startX + i * (rectW + spacing); // Set
      rectY[i] = y;
      rect(rectX[i], rectY[i], rectW, rectH);
    }
  }
  if (hard) { // hard gamemode
    for (int i = 0; i < 4; i++) { // 
      spacing = width / 10;
      rectW = 175;
      int startX = width / 10;
      float y =width / 2.5f; // single shared y value
      rectX[i] = startX + i * (rectW + spacing);
      rectY[i] = y;
      rect(rectX[i], rectY[i], rectW, rectH);
    }
  }
}

void keyPressed() {
  if (key == ' ' && !spacePressed) {
    // Fire bullet once per press
    for (int i = 0; i < numShips; i++) {
      float bulletX = ships[i].shipx + ships[i].shipsizeX / 2 - 4;
      float bulletY = ships[i].shipy;
      bullets.add(new Bullet(bulletX, bulletY));
    }
    if (!automatic) {
      spacePressed = true;
    }
  }

  if (keyCode == LEFT) {
    leftPressed = true;
  }
  if (keyCode == RIGHT) {
    rightPressed = true;
  }
}

void keyReleased() {
  if (keyCode == LEFT) {
    leftPressed = false;
  }
  if (keyCode == RIGHT) {
    rightPressed = false;
  }
  if (key == ' ') {
    spacePressed = false;
  }
  buttonready = true; // only for menus
}



void score() { // Score function
  textSize(height/15); // Size for Game Over
  text("Score:" + score, 15, 40); // Game over Text
  text("Wave:" + lives, width-200, 40);
}

void reset() {
  score = 0; // Reset the score
  easy = false;
  hard = false;
}

void printstuff() { // Print variables
  print("EASY:");
  print(easy); // Print easy status
  print("  HARD:");
  print(hard); // Print hard status
  print("  HIT:");
  print(hit); // Print hard status
  print("  ENEMIES:");
  print(allgone); // Print hard status
  print("  BUTTONREADY:");
  print(buttonready);
  print("  MOUSEPRESSED:");
  print(mousePressed);
  println(); // Next line
}
