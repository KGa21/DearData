// Creating an array of objects containing the .csv file.
// ArrayLists can be resized.
ArrayList<Phone> phones = new ArrayList<Phone>();

void setup() {
  // Setting the size of the window
  size(1500, 1000);

  String[] lines = loadStrings("Android vs iPhone Sightings - FinalCSV2.csv");

  // Starts at 1 to skip headers.
  for (int count = 1; count < lines.length; count++) { 
    // Skipping blank lines.
    if (lines[count].trim().length() == 0) continue;
    // Making a tokens array from the splits at every "," to create values.
    String[] tokens = split(lines[count], ",");

    String type = tokens[1].trim();
    String hand = tokens[2].trim();
    String location = tokens[3].trim();
    String notes = tokens[4].trim();
    String date = tokens[5].trim();

    // Creating the original grid layout.
    // 16 x 8 = 128, so 16 across, 8 down.
    int index = phones.size();   // Size for length of ArrayList.
    float numberOfX = 80 + (index % 16) * 70;   // Horizontal Spacing. % Wraps back to the start.
    float numberOfY = 80 + (index / 16) * 90;   // Vertical Spacing. / Designates phones to rows.

    // Sorting into Androids and iPhones.
    if (type.equals("Android")) {
      phones.add(new Android(numberOfX, numberOfY, hand, location, notes, date));
    } else if (type.equals("iPhone")) {
      phones.add(new IOS(numberOfX, numberOfY, hand, location, notes, date));
    }
  }

  // Debugging line for phones loaded in console/terminal.
  println("Loaded " + phones.size() + " phones!");
}

void draw() {
  // Setting the background colour
  background(#FFF8DC);
  // For each loop to loop through the ArrayList.
  for (Phone phoneObject : phones) {
    phoneObject.displayPhones();
  }
}
