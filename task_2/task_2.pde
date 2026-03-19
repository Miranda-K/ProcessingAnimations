void setup(){
  size(800, 600);
  miffy(299, 200, 100, 168);
  miffy(600, 300, 200, 255);
  miffy(200, 300, 50, 200);
}

void miffy(int x,int y,int xs, int colour){
  fill(colour);
  strokeWeight(2);
  ellipse(x-xs/4, y-xs/2, xs/2.5, xs/1.1);
  ellipse(x+xs/4, y-xs/2, xs/2.5, xs/1.1);
  ellipse(x, y, xs*1.2, xs);
  noStroke();
  ellipse(x-xs/4, y-xs/2, xs/2.7, xs/1.3);
  ellipse(x+xs/4, y-xs/2, xs/2.7, xs/1.3);
  fill(0);
  circle(x-0.3*xs, y+0.08*xs, xs/12);
  circle(x+0.3*xs, y+0.08*xs, xs/12);
  stroke(0);
  line(x-0.08*xs, y+0.15*xs, x+0.08*xs, y+0.25*xs);
  line(x+0.08*xs, y+0.15*xs, x-0.08*xs, y+0.25*xs);
  
}
