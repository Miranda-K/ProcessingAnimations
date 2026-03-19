//Subgoal 6: make the tint interactive so that each keyboard key (of 6 total keys)  responds to a different coloured tint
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
int[] arr = {20, 15, 10, 5, 0, 0, 5, 10, 15, 20, 20, 15, 10, 5, 0, 0, 5, 10, 15, 20, 20, 15, 10, 5, 0, 0, 5, 10, 15, 20};
int colour = 0;

void draw() {
  loadPixels();
  if (video.available()) {
    video.read();
    video.loadPixels();
    
    int[] tempPixels = new int[width * height];  // Temporary array to store the shifted pixels
    arrayCopy(pixels, tempPixels);  // Copy the current frame to the temporary array
    
    for (int y = 0; y < height; y++) {
      for (int x = 20; x < width - 20; x++) {
        int c = video.pixels[y * video.width + x];

        for (int i = 0; i < 10; i++) {
          if (y % 50 == i * 5 || y % 50 == i * 5 + 1 || y % 50 == i * 5 + 2 || y % 50 == i * 5 + 3 || y % 50 == i * 5 + 4) {
            int move = x + arr[i + index/6];
            if (move >= 0 && move < width) {
              tempPixels[y * width + move] = c | colour;  // Apply blue tint to the shifted pixel
            }
          }
        }
      }
    }

    arrayCopy(tempPixels, pixels);  // Copy the modified pixels back to the main pixels array
  }
  updatePixels();

  if (index >= 60) index = 0;
  else index++;
}

void keyPressed() {
  //red
  if(key==('r')){
    colour = 255<<16;
  }
  //green
  if(key==('g')){
    colour = 200<<8;
  }
  //blue
  if(key==('b')){
    colour = 255;
  }
  //orange
  if(key==('o')){
    colour = (255<<16)+(127<<8);
  }
  //yellow
  if(key==('y')){
    colour = (200<<16)+(200<<8);
  }
  //purple
  if(key==('p')){
    colour = (170<<16)+255;
  }
  //no colour tint
  if(key==('x')){
    colour = 0;
  }
  
}
