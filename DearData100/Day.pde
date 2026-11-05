// define new Class "Day" which is a box in a calendar

class Day
{
  // pink larger calendar boxes
  float rectStartX;
  float rectStartY;
  float boxSize;
  LocalDate date;

  // when new Object of Class "Day" is instantiated apply values passed to instance, to be the starting point of the rect)
  Day(float rectStartX, float rectStartY, float boxSize, LocalDate date)
  {
    this.rectStartX = rectStartX;
    this.rectStartY = rectStartY;
    this.boxSize = boxSize;
    this.date = date;
  }

  // draw this box
  void display()
  {
    fill(#FCABD8);
    rect(rectStartX, rectStartY, boxSize, boxSize, boxSize*0.05);
    fill(#FFFFFF);
    // smaller white box inside overall date box, calculated as a fraction of overall box size
    rect(rectStartX+(boxSize*0.04), rectStartY+(boxSize*0.25), boxSize*0.92, boxSize*0.67);
  }
}
