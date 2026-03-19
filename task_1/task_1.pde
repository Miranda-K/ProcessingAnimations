int x = 400;
int y = 300;
void setup(){

  size(800, 600);
  fill(100,150,200);
stroke(60,60,100);
strokeWeight(5);
//rectangel
rect(x,y, 200, 100);

//line

line(700,200,700,500);


//circle
ellipse(200,400,200,200); 

//arc
arc(400,450,200,200, 0, 2);
//Start and stop should be between 0 and 6.283


//triangle
triangle(254,67,100,245,400,245);

//quandratiral
quad(500,67,450,50,471,246,600, 235);

//curve
//Note: These ones are hard and take some practice. 
//This tool can help you determine appropriate numbers  
noFill();
bezier(85, 20, 10, 10, 90, 90, 15, 80);

//dot
strokeWeight(10);
point(600,500);
}
