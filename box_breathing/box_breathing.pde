int boxSize = 100; // Size of the breathing box
int duration = 60; // Duration in frames for each phase
int phase = 0; // Current phase of the breathing cycle
float dotX, dotY; // Coordinates of the dot

void setup() {
  size(400, 400);
  frameRate(40);
  dotX = width / 2;
  dotY = height / 2;
}

void draw() {
  background(255);

  // Calculate the position and size of the breathing box
  float boxX = width / 2 - boxSize / 2;
  float boxY = height / 2 - boxSize / 2;

  // Draw the breathing box
  fill(255);
  rect(boxX, boxY, boxSize, boxSize);

  // Draw the dot tracing the outline of the box
  fill(138, 154, 91);
  ellipse(dotX, dotY, 10, 10);

  // Draw the text indicating the current phase
  fill(0);
  textSize(20);
  textAlign(CENTER, CENTER);
  String phaseText = getPhaseText();
  text(phaseText, width / 2, height - 30);

  // Update the phase of the breathing cycle
  if (frameCount % duration == 0) {
    phase = (phase + 1) % 4;
  }

  // Update dot position based on the current phase
  updateDotPosition(boxX, boxY, boxSize);
}

void updateDotPosition(float boxX, float boxY, float boxSize) {
  float progress = (frameCount % duration) / (float) duration;

  switch (phase) {
    case 0: // Inhale
      dotX = lerp(boxX, boxX + boxSize, progress);
      dotY = boxY;
      break;
    case 1: // Hold
      dotX = boxX + boxSize;
      dotY = lerp(boxY, boxY + boxSize, progress);
      break;
    case 2: // Exhale
      dotX = lerp(boxX + boxSize, boxX, progress);
      dotY = boxY + boxSize;
      break;
    case 3: // Hold
      dotX = boxX;
      dotY = lerp(boxY + boxSize, boxY, progress);
      break;
  }
}

String getPhaseText() {
  switch (phase) {
    case 0:
      return "Inhale";
    case 1:
      return "Hold";
    case 2:
      return "Exhale";
    case 3:
      return "Hold";
    default:
      return "Unknown";
  }
}
