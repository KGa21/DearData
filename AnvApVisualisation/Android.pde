// Android Subclass inherits the properties of Phone Superclass.
class Android extends Phone {
  Android(float startingX, float startingY, String hand, String location, String notes, String date) {
    // Running the Phone Superclass' constructor by passing the 6 parameters to it.
    super(startingX, startingY, hand, location, notes, date);
    
    // Android specificities.
    phoneColour = color(#3DDC84); // Beautiful android green.
    cornerRoundness = 1;  // Sharp corners for sharply dressed android phones!
  }
}
