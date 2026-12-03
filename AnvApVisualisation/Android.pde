// Inheriting the properties of Phone Superclass.
class Android extends Phone {
  Android(float xPos, float yPos) {
    super(xPos, yPos);  // Running Phone's constructor
    cornerRoundness = 3;
  }
}
