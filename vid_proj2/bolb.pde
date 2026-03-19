public class bolb{
  public int x;
  public int y;
  public int distortion;
  public Rectangle rect;
  
  public bolb(Rectangle r){
    rect = r;
    x = r.x+r.width/2;
    y = r.y+r.height/2;
    distortion = 2;
  }
  
  void fatten(){
    distortion ++;
  }
  
  
  
}
