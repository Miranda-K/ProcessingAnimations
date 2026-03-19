//creates integer arrays of x and y values for each dot
int[] x = new int[20];
int[] y = new int[20];
//creates a 2d array of the pos & neg directions with one 
//row for x values and the second row for y
int[][] move = new int[20][2];

void setup(){
  //sets the screen size
  size(1000,600);
  //for each point...
  for(int i = 0;i<20;i++){
    //starting x and y values are randomized
    x[i] = int(random(0,1001));
    y[i] = int(random(0,601));
    //move direction is randomized (either -1 or 1)
    move[i][0] = int(random(-2,2));
    move[i][1] = int(random(-2,2));
    //a point is drawn with the randomized x and y
    point(x[i], y[i]);
  }
}
void draw(){
  //background to cover previous animation frames
  background(255);
  //for each point...
  for(int i = 0;i<20;i++){
    //if the point moves outside of the screen, reverse the move directions
    if(x[i]>=1000||x[i]<=0||y[i]>=600||y[i]<=0){
      move[i][0]*=-1;
      move[i][1]*=-1;
    }
    //increment the x y values
    x[i] += move[i][0];
    y[i] += move[i][1];
    //actually move the dots (draw a new dot in a shifted position)
    point(x[i], y[i]);
  }
  //for each point... 
  for(int i = 0;i<20;i++){
    //for each other point...
    for(int j = i+1; j<20;j++){
      //draw a line in between the points
      line(x[i], y[i], x[j], y[j]);
    }
  }
}
