void setup(){
size(500,500);
//changes the size of the screen

for (int i = 0; i < 501; i = i + 50){
  ellipse(i,i,50,50); //each time draws an eclipse the for loop runs (for loop runs 10 times)
}
}

float a = 100; //initialize variable
float b = 100;
float c = 100;
float d = 100;
float colour= 0;

void draw(){
   a = a + 1;  
   b = b + random(-10,10); //gives the b value a random height between 110 & 90
   c = c*0.99;
   d = c;
  colour = random(0, 255);
fill(255,0,255,2); //this is the colour & transparency of the fill
stroke(0,colour,0); // this is the colour of the outline
strokeWeight(3); // this is the tickness of the sstroke
rect(a,b,c,d); // this is the rectangle, a is the x location, b is the y location, c= height, d = width)

}

//the draw has a delay so it can be animated while the setup draws everything at the beginning
