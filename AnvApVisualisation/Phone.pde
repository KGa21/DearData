// Phone Superclass.
class Phone {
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
  }

  void displayPhones() {
    fill(phoneColour);
    noStroke();
    rect(xPos, yPos, phoneWidth, phoneHeight, cornerRoundness);
  }
}
