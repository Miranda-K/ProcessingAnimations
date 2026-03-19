void setup(){
  background(255, 255, 255);
  size(1000,600);
  circrowa(300, 800);
  circrowb(300, 600);
  circrowa(300, 400);
  circrowb(300, 200);
  circrowa(300, 0);
  

  }
void circ(int d, int x, int y){
  noStroke();
  for(int i = 1; i<=d-50;i++){
    fill(255-i*0.3, 255-i*0.15, 255);
    circle(x, y, d-i);
  }
}
void circrowa(int d, int y){
  circ(d, 1000, y);
  circ(d, 800, y);
  circ(d, 600, y);
  circ(d, 400, y);
  circ(d, 200, y);
  circ(d, 0, y);
}
void circrowb(int d, int y){
  circ(d, 0, y);
  circ(d, 200, y);
  circ(d, 400, y);
  circ(d, 600, y);
  circ(d, 800, y);
  circ(d, 1000, y);
}
