PShape s;
PFont font;
PImage star, star300, star400;
int i = 1;
int ran1, ran2, ran3, count;

void setup(){
  star = loadImage("star.png");
  star300 = loadImage("star300.png");
  star400 = loadImage("star400.png");
  font = loadFont("ShorelinesScriptBold.vlw");
  ran1 = 600;
  ran2 = 300;
  ran3 = 400;
  background(255, 255, 255);
  size(1170, 2532);
  }
  
 void draw(){
   //saveFrame();
   frameRate(64);
   if(i<125){
      noStroke();
      fill(255-i*1.04, 255-i*0.72, 255-i*0.48);
      circle(585, 1266, 2400-i*17.6);
      for(int i = 0;i<50;i++){
        miffy(800, 1500, int(250-i/1.5),205+i);
      }
      star.resize(600,600);
      image(star, 0, 900);
      image(star300, 250, 700);
      image(star400, 750, 850);
      fill(255);
      textSize(60);
      textFont(font);
      text("but you're here,", 200, 1700,480,1800);
      text("that's the thing", 400, 1800,480,2000);
      i++;
   }
   else{
     count++;
     circ(2400, 585, 1266);
     fill(255);
     text("but you're here,", 200, 1700,480,1800);
     text("that's the thing", 400, 1800,480,2000);
     for(int i = 0;i<50;i++){
        miffy(800, 1500, int(250-i/1.5),205+i);
      }
     if(count%6==1||count%14==1){
     ran1 = int(random(500,700));
     }
     if(count%9==4||count%12==5){
     ran2 = int(random(200,400));
     }
     if(count%8==2||count%8==7){
     ran3 = int(random(300,500));
     }
     star.resize(ran1,0);
     image(star, (0-(ran1-600)/2), (900-(ran1-600)/2));
     star300.resize(ran2,0);
     image(star300, (250-(ran2-300)/2), (700-(ran2-300)/2));
     star400.resize(ran3,0);
     image(star400, (750-(ran3-400)/2), (850-(ran3-400)/2));
   }
   
 }
    

void circ(int d, int x, int y){
  noStroke();
  for(int i = 1; i<=d-400;i++){
    fill(255-i*0.065, 255-i*0.045, 255-i*0.03);
    circle(x, y, d-i*1.1);
    
  }
}

void miffy(int x,int y,int xs,int c){
  fill(c);
  noStroke();
  ellipse(x-xs/4, y-xs/1.5, xs/2.5, xs/1.1);
  ellipse(x+xs/4, y-xs/1.5, xs/2.5, xs/1.1);
  ellipse(x, y, xs*1.2, xs);
  fill(0);
  strokeWeight(6);
  circle(x-0.3*xs, y+0.08*xs, xs/15);
  circle(x+0.3*xs, y+0.08*xs, xs/15);
  stroke(50);
  line(x-0.08*xs, y+0.15*xs, x+0.08*xs, y+0.25*xs);
  line(x+0.08*xs, y+0.15*xs, x-0.08*xs, y+0.25*xs);
}
