PImage myImage;

void setup(){
  size(1116,724);
  //Add comments here
  myImage = loadImage("abc.png");
  //Add comments
  myImage.loadPixels();
  
  //Add comment here 
  loadPixels();
  
  //Add comment here 
  for (int y = 0; y < myImage.height; y++){
    for(int x = 0; x< myImage.width; x++){
     
     //Add comment here
     int c = myImage.pixels[y*myImage.width+x];
     //upleft
     
     pixels[y*width+x] = c|127<<16|127<<8|127; 
     
  
     
     //upright
     pixels[(myImage.height-y)*(width) +x+width/2] = c;
     
     if(y%50==0||y%50==1||y%50==2||y%50==3||y%50==4){
       pixels[(myImage.height-y+10)*(width) +x+20+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     if(y%50==5||y%50==6||y%50==7||y%50==8||y%50==9){
       pixels[(myImage.height-y+10)*(width) +x+15+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     if(y%50==10||y%50==11||y%50==12||y%50==13||y%50==14){
       pixels[(myImage.height-y+10)*(width) +x+10+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     if(y%50==15||y%50==16||y%50==17||y%50==18||y%50==19){
       pixels[(myImage.height-y+10)*(width) +x+5+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     if(y%50==20||y%50==21||y%50==22||y%50==23||y%50==24){
       pixels[(myImage.height-y+10)*(width) +x+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     if(y%50==25||y%50==26||y%50==27||y%50==28||y%50==29){
       pixels[(myImage.height-y+10)*(width) +x+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];pixels[(myImage.height-y+10)*(width) +x+20+width/2] 
       = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     if(y%50==30||y%50==31||y%50==32||y%50==33||y%50==34){
       pixels[(myImage.height-y+10)*(width) +x+5+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     if(y%50==35||y%50==36||y%50==37||y%50==38||y%50==39){
       pixels[(myImage.height-y+10)*(width) +x+10+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];pixels[(myImage.height-y+10)*(width) +x+20+width/2] 
       = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     if(y%50==40||y%50==41||y%50==42||y%50==43||y%50==44){
       pixels[(myImage.height-y+10)*(width) +x+15+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     if(y%50==45||y%50==46||y%50==47||y%50==48||y%50==49){
       pixels[(myImage.height-y+10)*(width) +x+20+width/2] = pixels[(myImage.height-y)*(width) +x+width/2];
     }
     
     

     
     //downleft
     pixels[(y+height/2)*width+x] = c|255;
     
     //downright

     pixels[(y+height/2)*width+x+width/2] = ~c|(255<<24);
    // for (int i=0; i<pixels.length; i++) {

    //// divide the brightness by the range size (gets 0-rangeSize), then
    //// multiply by the rangeSize to step by that value; set the pixel!
    //int bright = int(brightness(pixels[i])/rangeSize) * rangeSize;
    //pixels[i] = color(bright); }
  
    }
  } 
  //Add comment here 
  updatePixels();
}
