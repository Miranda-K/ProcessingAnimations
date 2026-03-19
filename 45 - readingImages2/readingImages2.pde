// we start by defining an image datatype called PImage
// this datatype stores an image in Processing, we name this myImage
PImage myImage;

int pix,temp;
int num;
float circleSize;
float circleSizeFactor;
int currentBright;

void setup(){
  // setting the canvas to the same size as the image
  size(542,783);
  // we can use the loadImage() function to load an image, and save it in myImage
  myImage = loadImage("woodCut.jpg");
  // display the image at the top left corner
  image(myImage,0,0);
  // load the pixel colour information into an array
  // this array is called "pixels" and is 424386 elements long
  loadPixels();
  for(int i = 0;i<783/2;i++){
    for(int j = 0;j<542;j++){
      temp = pixels[i*542+j];
      pixels[i*542+j] = pixels[(782-i)*542+j];
      pixels[(782-i)*542+j] = temp;
    }
  }
  //*******
  //change the x and y values choose a new pixel
  //*******


  updatePixels();

}
