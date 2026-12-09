import fisica.*;

// Creating an array of objects containing the .csv file.
// ArrayLists can be resized.
ArrayList<Phone> phones = new ArrayList<Phone>();
Phone selectedPhone = null;  // Tracks the phone that's been clicked.
FWorld world;
boolean gravityActive = false;

void setup() {
  // Setting the size of the window
  size(1500, 1000);
  Fisica.init(this);
  world = new FWorld();  // Initialises fisica for this program.
  world.setEdges();  // Creates the edges at the border of the window for the phones to fall on.
  world.setGravity(0, 800);  // For downward gravity.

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
    // .equals() is used here since we're checking characters part of strings.
    if (type.equals("Android")) {
      phones.add(new Android(numberOfX, numberOfY, hand, location, notes, date));
    } else if (type.equals("iPhone")) {
      phones.add(new IOS(numberOfX, numberOfY, hand, location, notes, date));
    }
  }

  // Debugging line for phones loaded in console/terminal.
  println("Loaded " + phones.size() + " phones!");
  world.step(0);   // Keeps all phone hitboxes active from the beginning.
}

void draw() {
  // Setting the background colour
  background(#FFF8DC);

  // Only starting gravity after spacebar is pressed.
  if (gravityActive) {
    world.step();
  }

  // For each loop to loop through the ArrayList.
  for (Phone phoneObject : phones) {
    phoneObject.displayPhones();
  }

  if (selectedPhone != null) {
    displayInformationCard(selectedPhone);
  }
  displayLegend();
}

void mousePressed() {
  selectedPhone = null; // Deselecting if the background is clicked.

  for (Phone phoneObject : phones) {
    if (phoneObject.isMouseOver()) {
      selectedPhone = phoneObject;
      phoneObject.jump();
      break;  // Stops when clicked phone has been identified.
    }
  }
}

// Info Card Code.
void displayInformationCard(Phone phoneObject) {
  float cardX = 1080;
  float cardY = 60;

  // Card Box.
  fill(255);
  stroke(180);
  strokeWeight(1.5);
  rect(cardX, cardY, 380, 260, 12);

  // Card Text.
  fill(30);
  textAlign(LEFT, TOP);
  textSize(22);
  // instanceof checks whether the phoneObject was created part of the Android class,
  // else the program treats it as an iPhone.
  String phoneType;
  if (phoneObject instanceof Android) {
    phoneType = "Android";
  } else {
    phoneType = "iPhone";
  }

  text(phoneType + " Sighting", cardX + 24, cardY + 24);

  textSize(16);
  text("Date: " + phoneObject.date, cardX + 24, cardY + 75);
  text("Location: " + phoneObject.location, cardX + 24, cardY + 110);
  text("In Hand: " + phoneObject.hand, cardX + 24, cardY + 145);

  String displayNotes;
  if (phoneObject.notes.length() > 0) {
    displayNotes = phoneObject.notes;
  } else {
    displayNotes = "None";
  }

  text("Notes: " + displayNotes, cardX + 24, cardY + 180, 330, 60);
}

void keyPressed() {
  if (key == ' ') {
    gravityActive = true;  // Turns on the gravity, dropping the phones.
  } else if (key == 'r' || key == 'R') {
    gravityActive = false; // Removing gravity until space is pressed again.
    selectedPhone = null; // Closes the information card.
    // For each phoneObject in phones, reset their position.
    for (Phone phoneObject : phones) {
      phoneObject.resetPosition();
    }
  }
}

void displayLegend() {
  float xLegend = 1200;
  float yLegend = 820;

  textAlign(LEFT, TOP);
  fill(80);
  textSize(15);

  text("Click: Inspect", xLegend, yLegend);
  text("SPACE: GRAVITY MODE", xLegend, yLegend + 25);
  text("Drag: Throw phones around (turn on GRAVITY)", xLegend, yLegend + 50);
  text("R: Reset Grid", xLegend, yLegend + 75);
}
