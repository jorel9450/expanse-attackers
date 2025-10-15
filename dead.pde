void endscreen() { // End screen function
  if (end) { // If the end screen is true
    game = false; // Turn off the game screen
    reset();

    background(0); // Set the background
    textSize(height/6); // Size for Game Over
    text("Game Over", width/2-300, 200); // Game over Text
    fill(255, 255, 255); // Colour For Rectangles
    rect(width/4-200, 400, 400, 100, 15); // Menu Button
    rect(width/2+200, 400, 400, 100, 15); // Exit Button
    textSize(height/9); // Text Size for Menu/Exit
    fill(0); // Colour for Menu/Exit
    text("Menu", width/4-200, 490, 10); // Menu Button Text
    text("Exit", width/2+200, 490, 10); // Exit Button Text

    if (mousePressed && buttonready) { // Button Pressed only if on End Screen
      if ((mouseX>=width/2+200 && mouseX<=width/2+600) && (mouseY>=400 && mouseY<=500)) { // Button for Exit
        exit(); // Exit game
      }
      if ((mouseX>=width/4-200 && mouseX<=width/4+200) && (mouseY>=400 && mouseY<=500)) { // Button for Menu
        end = false; // Off End Screen
        start = true; // Go to Start Screen
      }
      buttonready = false;
    }
    if (!mousePressed) {
      buttonready = true;
    }
  }
}
