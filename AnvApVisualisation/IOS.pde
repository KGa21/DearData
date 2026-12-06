// IOS Subclass inherits the properties of Phone Superclass.
class IOS extends Phone {
  IOS(float startingX, float startingY, String hand, String location, String notes, String date) {
    // Running the Phone Superclass' constructor by passing the 6 parameters to it.
    super(startingX, startingY, hand, location, notes, date);  // Running Phone's constructor
    
    // iPhone specificities.
    phoneColour = (#8E8E93);  // Apple's favourite grey.
    cornerRoundness = 4;      // Always found iPhones rounder, this is to show that.
  }
}
