void encouarge(String name){
 println("Hey!"); 
 println(name); 
 println("You are doing a great job today!"); 
}
//////////////////////////////////////////////
boolean EvenCheck(float x){
boolean test = (x%2 == 0);
  return test;
}
//////////////////////////////////////////////
void target(float x,float y){
  ellipse(x,y,50,50);
  ellipse(x,y,25,25);
  ellipse(x,y,10,10);
}
//////////////////////////////////////////////
void setup(){
  encouarge("Kelly");
  println(EvenCheck(8));
  target(50,50);
}
//////////////////////////////////////////////
//Look in the void setup(). What are the 4 "functions" being called.
//For the encourage function: What is the input? Output? Action? 
//For the EvenCheck function: What is the input? Output? Action? 
//For the target function: What is the input? Output? Action? 
