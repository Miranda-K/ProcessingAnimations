void setup(){
size(400,400);
frameRate(60);

for (int i = 0; i < 400; i = i + 40){
  
  for (int j = 0; j < 400; j = j + 40){
    fill(200-j/5, 0, j/1.57);
    rect(i,j,30,30);
  }
}
}
