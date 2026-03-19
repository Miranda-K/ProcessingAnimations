//Subgoal 2: successfully divide the image pixels into rows of 5, repeating every 50 pixels 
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

        for (int i = 0; i < 10; i++) {
          if (y % 50 == i * 5 || y % 50 == i * 5 + 1 || y % 50 == i * 5 + 2 || y % 50 == i * 5 + 3 || y % 50 == i * 5 + 4) {
             pixels[y * width + x] = c | 255;  // Apply blue tint to the shifted pixel
            
          }
        }
      }
    }

  }
  updatePixels();
}
