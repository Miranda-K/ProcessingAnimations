//Variable Definitions
float x = -10.5;                          //Floating point decimal number
int y = 10;                               //integer number
float z;                                   //Floating point number, no value YET
boolean alive = true;                     //Boolean (true or fals)
String name = "T'Challa";                  //String, a series of characters
String[] months = new String[12];        //Array of Integers

//Setup and Basic Operations
void setup() {            //All the static/set-up elements of the program
 
  size(400,400);          //Gives the size of the screen
  frameRate(60);           //Sets the frame rate of animations 
 
  println(name);          //Prints the variable "name" to the screen

  z = x + y;              //Sets Z to the sum of x and y 
  println(z);             //Prints Z to the screen 
  
  months[3] = "March";    //Sets the elements in the array in spot 3 (4th element) to "March"
  println(months[3]);     //Gives the size of the screen
  
//For Loops + Drawing Circles 
for (int i = 0; i < 10; i +=1){
fill(255,255,0);                 //Sets the colour to yellow
ellipse(40*i, 200, 50,50);       //Uses a for-loop to repeated draw circles every 40 pixels of size 50
}

//While Loops  + Drawing Lines 
int q = 0;
while (q < 85) {        //only run the following code when q is below 85
  line(30, q, 80, q);   //Draws a line. The x values are alwasy 30 and 80, the y values increase by 5 each time.
  q = q + 5;            //updates/increases teh variable q
} 

for (int i = 100; i < height; i += 50) {   //loops 6 times, drawing 6 rectangles.

  if (i > 200 && i<300) {  // When 'i' is less than 300 AND more than 200. This is only true when i = 250.
    stroke(0,0,0);
    fill(255,255,255);   //Sets the outline to white and the colour to black.
  }
  else {
    stroke(255,255,255);   //Sets the outline to black and the colour to white.
    fill(0,0,0);
  }
  rect(i, 30, i+50, 30); //Draws the rectangle , the y-position is always the same, x position increases by 50
}

//These functions are run here, but defined below. First two write to console, next two draw faces.
println(is_it_even(4));
println(is_it_even(5));
happy_face(50,300);
happy_face(50,350);

//This section draws a CURVE, known as a Bezier Curve  
noFill();
stroke(255, 102, 0);
line(285, 100, 210, 90);
line(290, 170, 215, 160);
stroke(0, 0, 0);
bezier(285, 100, 210, 90, 290, 170, 215, 160); //this actually draws the curve

}// This is the end of the setup

//Draw Loops for all Animations
void draw(){
stroke(255,255,255); 
ellipse(300,300,40,random(5,50));  //Redraws the circle over and over again with random height
}


//Create your own function with output. This function returns TRUE if a number is even, and FALSE if it is odd. 
boolean is_it_even(int number){
  boolean answer;
  if(number%2 ==0){    //the %2  gives the remainder when the number is divided by 2
    answer = true;
  }
  else {
    answer = false;
  }
  return answer;
}

//Create your own function to draw, with no output
void happy_face(float xcoord, float ycoord){  //This is a parametric drawing of a happy faced, all based on the input values given to the function
fill (255,255,0,50);
  ellipse(xcoord, ycoord, 50,50);
  fill(0,0,0);
  ellipse(xcoord+10, ycoord-5, 10,10);
  ellipse(xcoord-10, ycoord-5, 10,10);
arc(xcoord, ycoord+10, 10, 10, 0, PI, CHORD);
}

//Using the Mouse , there must also be a draw loop for this to run
void mouseClicked() {
triangle(mouseX,mouseY,mouseX,mouseY+20, mouseX +20, mouseY); //Draws a triangle where the mouse is when clicked. 
}
