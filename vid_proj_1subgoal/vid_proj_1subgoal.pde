//Subgoal 1: get the camera to work, copy the video data onto the screen and create a blue tint 
import processing.video.*;

Capture video;
int index = 0;

void setup() {
  size(640, 480);
  
  video = new Capture(this, 640, 480, Capture.list()[0]);
  video.start();
}

int width = 640;
int height = 480;

void draw() {
  loadPixels();
  if (video.available()) {
    video.read();
    video.loadPixels();
    
    for (int y = 0; y < height; y++) {
      for (int x = 20; x < width - 20; x++) {
        int c = video.pixels[y * video.width + x];
        pixels[y * width + x] = c | 255;  // blue tint
            
          
        
      }
    }

  }
  updatePixels();
}
