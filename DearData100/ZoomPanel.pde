
class ZoomPanel
{

  // main display controls
  void display(Day d)
  {
    drawFrame();
    drawDate(d.date);
    drawJourney(d.dayJourneys.get(0), step*1, 0); // draw outbound journey
    drawJourney(d.dayJourneys.get(1), step*4.5, 3); // draw return journey
    drawJourneyInfo(d.dayJourneys.get(0), step*9, height*0.65);
    drawJourneyInfo(d.dayJourneys.get(1), step*9, height*0.75);
  }




  void drawFrame() // draw zoomed in date box
  {
    fill(#FCABD8);
    rect(step*0.5, height*0.4, step*8, height*0.55);
    fill(#FFFFFF);
    rect(step*1, height*0.47, step*7, height*0.45);
    line(step*4.5, height*0.47, step*4.5, height*0.92);
    textSize(step*0.4);
    textAlign(CENTER);
    fill(#151515);
    text("Outbound Journey", step*2.75, height*0.5);
    text("Return Journey", step*6.25, height*0.5);
  }



  // date parser
  void drawDate(LocalDate date)
  {
    int dayNum = date.getDayOfMonth();
    int year = date.getYear();
    String dayFirstLetter = date.getDayOfWeek().toString().substring(0, 1);
    String dayOtherLetters = date.getDayOfWeek().toString().substring(1).toLowerCase();
    String fullDay = dayFirstLetter + dayOtherLetters;
    String monthFirstLetter = date.getMonth().toString().substring(0, 1);
    String monthOtherLetters = date.getMonth().toString().substring(1).toLowerCase();
    String fullMonth = monthFirstLetter + monthOtherLetters;
    // render day/date
    if (dayNum == 1 || dayNum == 21 || dayNum == 31)
    {
      text(fullDay + " the " + dayNum + "st of " + fullMonth + " " + year, step*4.5, height*0.45);
    } else if (dayNum == 2 || dayNum == 22)
    {
      text(fullDay + " the " + dayNum + "nd of " + fullMonth + " " + year, step*4.5, height*0.45);
    } else if (dayNum == 3 || dayNum == 23)
    {
      text(fullDay + " the " + dayNum + "rd of " + fullMonth + " " + year, step*4.5, height*0.45);
    } else
    {
      text(fullDay + " the " + dayNum + "th of " + fullMonth + " " + year, step*4.5, height*0.45);
    }
  }


  // find largest square cell size that fits n items into a w x h box
  float cellSize(int n, float w, float h)
  {
    float totalArea = w*h; // find area of provided space
    float idealCellArea = totalArea/n; // how much space would each item take
    float idealCellSides = sqrt(idealCellArea); // find the length of the sides of the cell from area
    int cols = ceil(w/idealCellSides); // how many idealised cells fit across the width of the total space, rounded up
    int rows = ceil((float) n/cols); // how many columns it takes to fit all items n
    return min(w/cols, h/rows); // the smaller of the two is chosen to prevent cell size running over
  }




  void drawJourney(Journey j, float startLine, int offset)
  {
    int obsTotal = j.darkCount + j.brightCount;
    float boxW = step*3.5;
    float boxH = height*0.4;
    float cSize = cellSize(obsTotal, boxW, boxH);
    int cols = floor(boxW/cSize);
    
    for (int i = 0; i < obsTotal; i++) // zero to how many observation objects there are
    {
      int col = i%cols; // take modulo result of current observation number module columns, e.g. i%cols == 1, then 2, then 3, going across the row. When i%cols == 0, signals new line
      int row = i/cols; // current row is current object divided by how many total columns there should be, e.g. if total columns is 4 and object is 1, the int division rounds it down to zero, the first column. If 4th ojbect, 4/4 = 1, the 2nd column
      float x = startLine + (col*cSize); // x position calculated by the starting line plus how many columns current ojbect has been through
      float y = (height*0.52) + (row * cSize); // y position calculated by start of box, plus 
      
      
      if (i < j.darkCount)
      {
        tint(0);
      } else tint(190);
      
      int currentScribble = (i + offset + frameCount/12) % scribbles.length;  
      image(scribbles[currentScribble], x, y, cSize, cSize);
    }
    noTint();
  }
  
  
  void drawJourneyInfo(Journey j, float startX, float startY)
  {
    textAlign(LEFT);
    textSize(step*0.4);
    fill(0);
    text("The journey starting at " + j.time + " had " + j.darkCount + " commuters wearing dark clothes, \n and " + j.brightCount + " commuters wearing bright clothes. It was " + j.lightConditions + " and " + j.weather + ".", startX, startY);
  }
}
