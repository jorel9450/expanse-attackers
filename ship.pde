class Ship { // Names the class
  float shipx; // ship x pos
  float shipy; // ship y pos
  float speedx; // ship x speed
  float shipsizeX; // Ship X size
  float shipsizeY; // Ship Y size


  Ship(int tempshipx, int tempshipy) { // Constructor.  Gives all the variables a value
    shipx = tempshipx;
    shipy = tempshipy;
    speedx = 8;
    shipsizeX = 100;
    shipsizeY = 100;
  }

  void displayship() { // display ship function
    if (game) { // if the game screen is on
      image(SIS, shipx, shipy, shipsizeX, shipsizeY); // ship image
    }
  }

  void moveship() { // move ship function
    if (game) { // if the game is on
      if (leftPressed) {
        shipx -= speedx; // move left
      }
      if (rightPressed) {
        shipx += speedx; // move right
      }
      //  shipx = mouseX; // set ship to follow the mouse x
    }
  }
  void checkedges() { // check edged function
    if (game) { // if the game is on
shipx = constrain(shipx, -20, width - shipsizeX+20);

    }
  }
}
