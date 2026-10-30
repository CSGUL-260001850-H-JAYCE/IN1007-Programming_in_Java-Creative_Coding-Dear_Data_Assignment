// define new Class "Day" which is a box in a calendar

class Day
{
  float rectStartX;
  float rectStartY;
  
  // when new Object of Class "Day" is instantiated apply values passed to instance, to be the starting point of the rect)
  Day(float rectStartX, float rectStartY)
  {
    this.rectStartX = rectStartX;
    this.rectStartY = rectStartY;
  }
  
  // draw this box
  void display()
  {
  fill(#FCABD8);
  rect(rectStartX,rectStartY,100,100,5);
  fill(#FFFFFF);
  rect(rectStartX+4,rectStartY+25,92,67);
  }
}
