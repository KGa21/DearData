// Phone superclass.
class Phone {
  float xPos, yPos;
  float width = 10;
  float height = 30;
  color phoneColour;
  float cornerRoundness; // Controlling how round phone corners are.
  // Sharp for androids, rounded for ios.
  
  // Setting starting position of phone object.
  Phone(float startingX, float startingY) {
    xPos = startingX;
    yPos = startingY;
  }
  
  void displayPhone() {
    fill(phoneColour);
    noStroke();
    rect(xPos, yPos, width, height, cornerRoundness);
  }  
}
