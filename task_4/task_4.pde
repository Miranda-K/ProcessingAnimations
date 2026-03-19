void setup(){
size(500,500);
frameRate(64); //slows down
}

float x = 500;
float y = 500;
float x_move = 2;
float y_move = 5;

void draw(){
fill(0,0,0,30); //alters transparency
rect(0,0,width,height); //they are variables 
//the rectangle covers previous circles and gives it a black background

fill(0,255,0);
ellipse(x,y,20,20);

x = x - x_move;
y = y - y_move;
if(y>500||y<0){
y_move*=-1; 
}


if(x<0||x>500){
x_move*=-1; 
}
}
