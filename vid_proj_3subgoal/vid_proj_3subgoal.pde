//Subgoal 3: shift the pixels with altering amounts
import processing.video.*;

Capture video;

void setup() {
  size(640, 480);
  
  video = new Capture(this, 640, 480, Capture.list()[0]);
  video.start();
}

int width = 640;
int height = 480;
int[] arr = {20, 15, 10, 5, 0, 0, 5, 10, 15, 20};

void draw() {
  loadPixels();
  if (video.available()) {
    video.read();
    video.loadPixels();
    
    int[] tempPixels = new int[width * height];  // temp array to store the shifted pixels
    arrayCopy(pixels, tempPixels);  // copy current frame to temp array
    
    for (int y = 0; y < height; y++) {
      for (int x = 20; x < width - 20; x++) {
        int c = video.pixels[y * video.width + x];

        for (int i = 0; i < 10; i++) {
          if (y % 50 == i * 5 || y % 50 == i * 5 + 1 || y % 50 == i * 5 + 2 || y % 50 == i * 5 + 3 || y % 50 == i * 5 + 4) {
            int move = x + arr[i];
            if (move >= 0 && move < width) {
              tempPixels[y * width + move] = c | 255;  // blue tint
            }
          }
        }
      }
    }

    arrayCopy(tempPixels, pixels);  // copy back to main array
  }
  updatePixels();
}
