void drawHouse(int x, int y, int r, int g, int b){  
  fill(r,g,b);
  rect(x, y, 400, 200);
  triangle(x-50,y,x+200, y-200, x+450, y);
}

int pithagorien(int a, int b){
  triangle(200, 200, a*100+200, 200, 200, b*100+200);
  return (int)(Math.sqrt(a*a+b*b));
}


void setup(){
  size(1000, 1000);
  //drawHouse(200, 300, 255, 255, 255);
  /*for(int i = 1;i<=4;i++){
    drawHouse(i*150, i*150, 157, 200, 100+(i *40));
  }*/
  println(pithagorien(3, 4));
}
