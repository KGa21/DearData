// Inheriting the properties of Phone Superclass.
class IOS extends Phone {
  IOS(float xPos, float yPos) {
    super(xPos, yPos);  // Running Phone's constructor
    cornerRoundness = 12;
  }
}
