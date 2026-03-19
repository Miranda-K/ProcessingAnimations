PImage sun, earth, uranus, saturn, mars,head,cover;
PVector center;
float angle, angle2,angle3, angle4;
float radius;
int count = 0;

void setup(){
  size(828,1792);
  background(0);
  //size(800,800);
  sun = loadImage("hamilton.png");
  mars = loadImage("mars.png");
  uranus = loadImage("uranus.png");
  earth = loadImage("earth.png");
  saturn = loadImage("saturn.png");
  head = loadImage("head.png");
  cover = loadImage("hamiltonblack.png");
  center = new PVector(width/2, height/2);
  //int k = 100;
  //get the initial point
  //for you, this would be the initial location of the object
 // PVector point = new PVector(width/2+k, height/2+k);
  PVector point = new PVector(width/2+100, height/2+100);
  //find the angle between the points
  float deltaX = center.x - point.x;
  float deltaY = center.y - point.y;
  angle = atan2(deltaX, deltaY);
  angle2 = atan2(deltaX, deltaY);
  angle3 = atan2(deltaX, deltaY);
  angle4 = atan2(deltaX, deltaY);

  //find the radius of the circle
  radius = dist(center.x, center.y, point.x, point.y);
}

void draw(){
  count++;
  frameRate(64);
  //background(0);
  image(cover, -100, 700);
  noFill();
  stroke(255);
  strokeWeight(2);
  ellipse(414, 1000, 700, 250);
  ellipse(414, 1000, 600, 200);
  ellipse(414, 1000, 500, 150);
  ellipse(414, 1000, 400, 100);
  image(sun, 80, 800);
  arc(414, 1000, 700, 250, 0, PI);
  arc(414, 1000, 600, 200, 0, PI);
  arc(414, 1000, 500, 150, 0, PI);
  arc(414, 1000, 400, 100, 0, PI);

    //find the point based on the angle
  float x = center.x + cos(angle)*radius;
  float y = center.y + sin(angle)*radius;
  float x2 = center.x + cos(angle2)*radius;
  float y2 = center.y + sin(angle2)*radius;
  float x3 = center.x + cos(angle3)*radius;
  float y3 = center.y + sin(angle3)*radius;
  float x4 = center.x + cos(angle4)*radius;
  float y4 = center.y + sin(angle4)*radius;
  
  //draw the traveling point
  image(mars, (x-120)/0.75, y/3 + 670);
  image(saturn, (x2-200)/0.58, (y2/1.8)+480);
  image(uranus, (x4-230)/0.48, (y4/1.4)+320);
  image(earth, (x3-260)/0.4, (y3/1.08)+140);
  image(head, 80, 800);
  //increment the angle to move the pointg
  angle += PI/120;
  angle2 += PI/100;
  angle3 += PI/140;
  angle4 += PI/180;
  if(count==6){
    star(100,150,60, int(random(100, 255)));
    star(200,100,40, int(random(100, 255)));
    star(720,350,80, int(random(100, 255)));
    plus(400, 1600, 20, int(random(100, 255)));
    circ(600,80, 15, int(random(100, 255)));
    plus(680, 440, 15, int(random(100, 255)));
    star(50,720,40, int(random(100, 255)));
    star(220,400,40, int(random(100, 255)));
    star(550,700,100, int(random(100, 255)));
    plus(130, 620, 25, int(random(100, 255)));
    circ(780,600, 15, int(random(100, 255)));
    star(90,1600,60, int(random(100, 255)));
    circ(150,1700, 10, int(random(100, 255)));
    plus(650, 1320, 20, int(random(100, 255)));
    star(700,1720,80, int(random(100, 255)));
    circ(160,1200, 15, int(random(100, 255)));
    count = 0;
  }
  fill(255);
  textSize(25);
  text("Believe, breathe, atmosphere, internal and external gestures, find the meaning: YOU ARE TALENTED", 200, 1400,480,1200);
}

void star(int x, int y, int s, int brightness){
  noStroke();
  fill(brightness);
  ellipse(x, y, s/1.5, s);
  fill(0);
  ellipse(x-s/3, y-s/2, s/1.5, s);
  ellipse(x-s/3, y+s/2, s/1.5, s);
  ellipse(x+s/3, y+s/2, s/1.5, s);
  ellipse(x+s/3, y-s/2, s/1.5, s);
}
void circ(int x, int y, int s, int brightness){
  noStroke();
  fill(brightness);
  circle(x, y, s);
}
void plus(int x, int y, int s, int brightness){
  strokeWeight(3);
  stroke(brightness);
  line(x, y-s/4, x, y+s*1.25);
  line(x-s/2, y+s/2, x+s/2, y+s/2);
}
