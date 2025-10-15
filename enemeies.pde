class Enemy { // enemy class
  float enemyx; // enemy x pos
  float enemyy; // enemy y pos
  float speedx; // enemy speed
  float speedx2; // enemy speed
  float speedy; // enemy speed
  float enemycolourR; // enemy colour (RED)
  float enemycolourG; // enemy colour (GREEN)
  float enemycolourB; // enemy colour (BLUE)
  float enemysize; // Size of enemy
  float leftbounce;
  float rightbounce;
  float bounce1 = random(0, width);
  float bounce2 = random(0, width);
  boolean visible; // Enemy showing

  Enemy(int tempenemyx, int tempenemyy) { // Constructor.  Gives all the variables a value
    enemyx = tempenemyx;
    enemyy = tempenemyy;
    speedx = 2;
    speedx2 = 3;
    speedy = 0.5;
    enemysize = 50;
    visible = true;
  }

  void displayenemy() { // DIsplay enemies
    if (game && visible) { // If the enemy is visible
      image(alien, enemyx, enemyy, enemysize, enemysize); // Make the alien image
    }
  }

  void checkcollision() { // collision function
    if (visible && game) {
      for (int i = 0; i < numShips; i++) {
        Ship e = ships[i]; // Interact with ship clas
        // if (!e.visible) continue; // if ship is visible continue the if statement

        float halfEnemy = enemysize / 2; // Half of enemy
        float halfShip = e.shipsizeX / 2; // Half of ship

        // Center positions
        float enemyCentreX = enemyx + halfEnemy;
        float enemyCentreY = enemyy + halfEnemy;
        float shipCentreX = e.shipx + halfShip;
        float shipCentreY = e.shipy + halfShip;

        float distance = dist(enemyCentreX, enemyCentreY, shipCentreX, shipCentreY); // Enemy and ship distancing
        if (distance < halfShip + halfEnemy) { // If enemy collides with ship
        game = false;
        end = true;
        }
      }
    }
  }

  void moveenemy() { // Move enemy function
    if (visible && easy || norm) { // If the enemies are visible and game is on
      // enemyy = enemyy + speedy;
      enemyx = enemyx + speedx;
      if (enemyx >= width || enemyx < -enemysize) {
        speedx *= -1; // Reverse direction
        enemyy = enemyy+enemysize;
      }
    }
    if (visible && hard) { // If the enemies are visible and game is on
      enemyx = enemyx + speedx2;
      if (enemyx >= width || enemyx < 0) {
        speedx2 *= -1; // Reverse direction
        enemyy = enemyy+(enemysize*2);
      }
    }
  }
  void checkedges() { // Check edges function
    if (visible && game) { // If enemies are visible and the game is on
      if ((enemyy > height-enemysize/2) || (enemyy < enemysize/2)) { // If the enemy reaches the bottom of the screen
        enemyx = 0; // Set random enemy x pos
        enemyy =  0; // set random enemy y pos
      }
    }
  }
}
