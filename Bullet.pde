class Bullet { // Bullets //<>//
  float bulletx; // Bullet X pos
  float bullety; // Bullet Y pos
  float speedy; // Bullet Speed
  float bulletcolourR; // Bullet colour RED
  float bulletcolourG; // Bullet colour GREEN
  float bulletcolourB; // Bullet colour BLUE
  float bulletsizex; // Bullet size width
  float bulletsizey; // Bullet size height

  Bullet(float tempbulletx, float tempbullety) { // Constructor gives all the variables a value
    bulletx = tempbulletx;
    bullety = tempbullety;
    bulletcolourR = 255;
    bulletcolourG = 0;
    bulletcolourB = 0;
    speedy = -5;
    bulletsizex = 8;
    bulletsizey = 30;
  }



  void displaybullet() { // Display bullet
    if (game) { // Game screen is on
      fill(bulletcolourR, bulletcolourG, bulletcolourB); // Bullet colour (red)
      rect(bulletx, bullety, bulletsizex, bulletsizey); // Bullet size
    }
  }

  void movebullet() { // Move bullet
    bullety += speedy; // Set the speed of bullet going up
  }

  void checkcollision() { // check bullet collision
    if (game) { // If on the game screen
      for (int i = 0; i < numEnemies; i++) { // Repeat for all enemies
        Enemy e = enemies[i]; // Interact with enemies class
         if (!e.visible) continue;
        float halfBullet = bulletsizex / 2; // Half of the bullet
        float halfEnemy = e.enemysize / 2; // Half of the enemy

        // Center positions
        float bulletCenterX = bulletx + halfBullet;
        float bulletCenterY = bullety + halfBullet;
        float enemyCenterX = e.enemyx + halfEnemy;
        float enemyCenterY = e.enemyy + halfEnemy;

        float distance = dist(bulletCenterX, bulletCenterY, enemyCenterX, enemyCenterY); // Bullet and enemy distancing
        if (distance < halfBullet + halfEnemy) { // If the bullet reaches the enemy
          e.visible = false; // Hide the enemy
          score = score+1; // Increase the score
          hit = true;
          if (!powerupActive && random(1) < 0.05) { // 5% chance to spawn
          // set power spawn
            powerupX = e.enemyx;
            powerupY = e.enemyy;
            powerupActive = true;
          }
        }

        for (int x = 0; x < 4; x++) { // repeat for rectangles
          if (bulletx + bulletsizex > rectX[x] && bulletx < rectX[x] + rectW &&
            bullety + bulletsizey > rectY[x] && bullety < rectY[x] + rectH) { // if bullet hits rectangle
            hit = true;
          }
        }
      }
    }
  }
}
