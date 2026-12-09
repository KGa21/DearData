// Phone Superclass.
class Phone {
  FBox body;  // Fisica tweaks normal x and y positions.
  float startX, startY;  // Starting positions for fisica to remember where to put phones back after reset.
  float hopOffset = 0;  // This gives a little jump. 0 means the phone is resting in slot.
  float xPos, yPos;
  float phoneWidth = 38;
  float phoneHeight = 72;
  color phoneColour;
  float cornerRoundness; // Controlling how round phone corners are.
  // Sharp for Androids, rounded for IOS.

  String hand;
  String location;
  String notes;
  String date;

  // Setting starting position of phone object.
  Phone(float startingX, float startingY, String hand, String location, String notes, String date) {
    xPos = startingX;
    yPos = startingY;
    this.hand = hand;
    this.location = location;
    this.notes = notes;
    this.date = date;

    // Saving the phone's start position (and dividing by 2, because fisica uses CENTER).
    startX = startingX + phoneWidth / 2;
    startY = startingY + phoneHeight / 2;

    // Physics box and adding it to the sketch.
    body = new FBox(phoneWidth, phoneHeight);
    // Fisica uses centre, but rect uses topleft, so coordinates have to be moved a little.
    body.setPosition(startingX + phoneWidth / 2, startingY + phoneHeight / 2);
    body.setRestitution(0.4);  // Makes the phones bounce when they hit edges.
    body.setFriction(0.5);  // Makes sure phones won't inifintely slide.
    world.add(body);   // Adds the phone.
  }

  // Reset Method
  void resetPosition() {
    hopOffset = 0;
    body.setPosition(startX, startY);
    body.setRotation(0);
    body.setVelocity(0, 0);
    body.setAngularVelocity(0);
  }

  void jump() {
    // A small side nudge (-50 to 50) and an upwards thrust
    hopOffset = -18;  // Makes the phone jump up 16 pixels.
  }
  // Checking whether the cursor is over a phone or not.
  boolean isMouseOver() {
    return world.getBody(mouseX, mouseY) == body;
  }

  void displayPhones() {
    // Smoothly eases hopOffset back to 0 every frame.
    // lerp is the linear interpolation built in function that calculates numbers between two values to create smooth movement.
    hopOffset = lerp(hopOffset, 0, 0.2);

    pushMatrix();  // Saves current g
    // Moves and rotates the drawing canvas to draw each rectangle, then snap back.
    // Using getters.
    translate(body.getX(), body.getY() + hopOffset);
    rotate(body.getRotation());

    fill(phoneColour);
    noStroke();

    // Highlighting the Phone if the cursor is hovering over it, or clicked on it.
    if (isMouseOver() || this == selectedPhone) {
      stroke(40);
      strokeWeight(2.5);
    } else {
      noStroke();
    }

    // The grid is moved to the centre due to translate()
    rectMode(CENTER);
    rect(0, 0, phoneWidth, phoneHeight, cornerRoundness);
    rectMode(CORNER);
    popMatrix();
  }
}
