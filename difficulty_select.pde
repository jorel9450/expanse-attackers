void diffmenu() { // Difficulty select function
  if (difficulty) { // If the difficulty is true
    background(0); // Black background

    // Title
    String title = "Select Difficulty"; // title string
    textSize(height / 7); // same size as startscreen title
    fill(255); // white text
    float titleWidth = textWidth(title);
    text(title, (width - titleWidth) / 2, height / 4); // same Y pos as startscreen title

    // Button Settings
    float buttonWidth = 400;
    float buttonHeight = 100;
    float buttonX = (width - buttonWidth) / 2;
    float easyButtonY = height / 2.5; // aligned with startscreen start button Y
    float normButtonY = easyButtonY + buttonHeight + 30; // same spacing as startscreen buttons
    float hardButtonY = normButtonY + buttonHeight + 30; // same spacing as startscreen buttons

    // Draw Buttons
    fill(255);
    rect(buttonX, easyButtonY, buttonWidth, buttonHeight, 15);
    rect(buttonX, normButtonY, buttonWidth, buttonHeight, 15);
    rect(buttonX, hardButtonY, buttonWidth, buttonHeight, 15);

    // Button text
    textSize(height / 15); // same size as startscreen button text
    fill(0);
    String easyText = "Easy";

    String normText = "Normal";
    String hardText = "Hard";

    float easyTextWidth = textWidth(easyText);
    float normTextWidth = textWidth(normText);

    float hardTextWidth = textWidth(hardText);

    text(easyText, (width - easyTextWidth) / 2, easyButtonY + buttonHeight / 1.6);
    text(normText, (width - normTextWidth) / 2, normButtonY + buttonHeight / 1.6);

    text(hardText, (width - hardTextWidth) / 2, hardButtonY + buttonHeight / 1.6);

    // Button Logic
    if (mousePressed && buttonready) {
      // easy mode buttons pressed
      if (mouseX >= buttonX && mouseX <= buttonX + buttonWidth) {
        if (mouseY >= easyButtonY && mouseY <= easyButtonY + buttonHeight) {
          difficulty = false;
          game = true;
          easy = true;
        }
              // normal mode buttons pressed

        if (mouseY >= normButtonY && mouseY <= normButtonY + buttonHeight) {
          difficulty = false;
          game = true;
          norm = true;
        }
              // hard mode buttons pressed

        if (mouseY >= hardButtonY && mouseY <= hardButtonY + buttonHeight) {
          difficulty = false;
          game = true;
          hard = true;
        }
      }
      buttonready = false;
    }
    if (!mousePressed) {
      buttonready = true;
    }
  }
}
