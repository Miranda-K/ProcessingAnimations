//Subgoal 5: create a delayed motion blur effect through storing an array of 20 previous frames, and merging the furthest with the current video display
import processing.video.*;

Capture video;
int index = 0;
int delayIndex = 0;
int width = 640;
int height = 480;
int[] arr = {20, 15, 10, 5, 0, 0, 5, 10, 15, 20, 20, 15, 10, 5, 0, 0, 5, 10, 15, 20, 20, 15, 10, 5, 0, 0, 5, 10, 15, 20};
int[][] delayedPixels = new int[20][width*height];

void setup() {
  size(640, 480);
  
  video = new Capture(this, 640, 480, Capture.list()[0]);
  video.start();
}

public int[] merge(int[] currentFrame, int[] delayedFrame){
  int[] mergedFrame = new int[currentFrame.length];
  float alpha = 0.5; // alpha level for delayed frame

  for (int i = 0; i < currentFrame.length; i++) {
    //current frame
    int cr = (currentFrame[i] >> 16) & 0xFF;
    int cg = (currentFrame[i] >> 8) & 0xFF;
    int cb = currentFrame[i] & 0xFF;

    //delayed frame
    int dr = (delayedFrame[i] >> 16) & 0xFF;
    int dg = (delayedFrame[i] >> 8) & 0xFF;
    int db = delayedFrame[i] & 0xFF;

    //blend
    int rr = (int) (cr * (1 - alpha) + dr * alpha);
    int rg = (int) (cg * (1 - alpha) + dg * alpha);
    int rb = (int) (cb * (1 - alpha) + db * alpha);

    // combine colours into one integer
    mergedFrame[i] = color(rr, rg, rb);
  }

  return mergedFrame;

}

void draw() {
  loadPixels();
  if (video.available()) {
    video.read();
    video.loadPixels();
    
    int[] tempPixels = new int[width * height];  // temp array to store shifted pixels
    arrayCopy(pixels, tempPixels);  // copy current frame to the temporary array
    
    for (int y = 0; y < height; y++) {
      for (int x = 20; x < width - 20; x++) {
        int c = video.pixels[y * video.width + x];

        for (int i = 0; i < 10; i++) {
          if (y % 50 == i * 5 || y % 50 == i * 5 + 1 || y % 50 == i * 5 + 2 || y % 50 == i * 5 + 3 || y % 50 == i * 5 + 4) {
            int move = x + arr[i + index/6];
            if (move >= 0 && move < width) {
              tempPixels[y * width + move] = c | 255;  // blue tint to shifted pixel
            }
          }
        }
      }
    }
    arrayCopy(tempPixels, delayedPixels[delayIndex]);
    
    //merge the prev delayed frame w main pixels array
    if(delayIndex<19){
    arrayCopy(merge(tempPixels,delayedPixels[delayIndex+1]), tempPixels);
    }
    else{
    arrayCopy(merge(tempPixels,delayedPixels[0]), tempPixels);
    }
    

    arrayCopy(tempPixels, pixels);  // copy the modified pixels back to the main pixels array
  }
  updatePixels();

  if (index >= 60) index = 0;
  else index++;
  
  if(delayIndex >= 19) index = 0;
  else delayIndex++;
}
