void startscreen() { // start screen function
  if (start) { // if the start screen is on
    background(0); // set background

    // ---------- TITLE ----------
    String title = "expanse attacker"; // title string
    textSize(height / 7); // size of title
    fill(255); // colour of title text
    float titleWidth = textWidth(title); // width of title
    text(title, (width - titleWidth) / 2, height / 4); // display title text

    // ---------- BUTTON SETTINGS ----------
    float buttonWidth = 400; // width of button
    float buttonHeight = 100; // height of button
    float buttonX = (width - buttonWidth) / 2; // button X pos
    float startButtonY = height / 2; // Start button y pos
    float exitButtonY = startButtonY + buttonHeight + 30; // exit button y pos

    // ---------- DRAW BUTTONS ----------
    fill(255); // colour of buttons
    rect(buttonX, startButtonY, buttonWidth, buttonHeight, 15); // start button
    rect(buttonX, exitButtonY, buttonWidth, buttonHeight, 15); // exit button

    // ---------- BUTTON TEXT ----------
    textSize(height / 15); // button text size
    fill(0); // button text colour
    String startText = "Start"; // start string
    String exitText = "Exit"; // exit string

    float startTextWidth = textWidth(startText); // width of start text
    float exitTextWidth = textWidth(exitText); // width of exit text

    text(startText, (width - startTextWidth) / 2, startButtonY + buttonHeight / 1.6); // display start text
    text(exitText, (width - exitTextWidth) / 2, exitButtonY + buttonHeight / 1.6); // display exit text

    // ---------- BUTTON LOGIC ----------
    if (mousePressed && buttonready) { // if the button is ready and on start screen
      // Start button
      if (mouseX >= buttonX && mouseX <= buttonX + buttonWidth &&
        mouseY >= startButtonY && mouseY <= startButtonY + buttonHeight) { // mouse over button
        start = false; // turn off start screen
        difficulty = true; // go to difficulty selector
        //  reset();
      }

      // Exit button
      if (mouseX >= buttonX && mouseX <= buttonX + buttonWidth &&
        mouseY >= exitButtonY && mouseY <= exitButtonY + buttonHeight) { // mouse over button
        exit(); // close the game
      }
      buttonready = false;
    }
    if (!mousePressed) {
      buttonready = true;
    }
  }
}
