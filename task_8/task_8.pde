void setup(){
  size(400,400);
  translate(width/2,height/2); //shifts the origin
  circle(0,0,30);
  
  for(int i = 0;i<=1000;i+=20){
  fill(255,0,i/4);
  rotate(1);
  text("Fly, You Fools!",0,0);
  }
  
}
