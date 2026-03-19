  int day =  1;
  int[] moods = {0,0,0,0,0};
  int[] angles = new int[5];
  int total=1;
  

void setup(){
  size(800, 800);
  rect(175, 50, 50, 50);
  rect(275, 50, 50, 50);
  rect(375, 50, 50, 50);
  rect(475, 50, 50, 50);
  rect(575, 50, 50, 50);
  
}

void draw(){
  frameRate(40);
  text(day, 20, 20);
  pieChart(200,angles);
}


void pieChart(float diameter, int[] data) {
  noStroke();
  float lastAngle = 0;
  for (int i = 0; i < data.length; i++) {
    float gray = map(i, 0, data.length, 0, 255);
    fill(gray);
    arc(width/2, height/2, diameter, diameter, lastAngle, lastAngle+radians(data[i]));
    lastAngle += radians(data[i]);
  }
  fill(255, 255, 255);
  circle(200, 0, 0);
}


void mouseClicked(){
  if(mouseX > 175 && mouseX < 225 &&
      mouseY > 50 && mouseY < 100){
        moods[0]++;
      }
  if(mouseX > 275 && mouseX < 325 &&
      mouseY > 50 && mouseY < 100){
        moods[1]++;
      }
  if(mouseX > 375 && mouseX < 425 &&
      mouseY > 50 && mouseY < 100){
        moods[2]++;
      }
  if(mouseX > 475 && mouseX < 525 &&
      mouseY > 50 && mouseY < 100){
        moods[3]++;
      }      
  if(mouseX > 575 && mouseX < 625 &&
      mouseY > 50 && mouseY < 100){
        moods[4]++;
      }     
  total = moods[0]+moods[1]+moods[2]+moods[3]+moods[4];
  angles[0] = (moods[0]/total)*360;
  angles[1] = (moods[1]/total)*360;
  angles[2] = (moods[2]/total)*360;
  angles[3] = (moods[3]/total)*360;
  angles[4] = (moods[4]/total)*360;
}

void keyPressed(){
  day++;
}
