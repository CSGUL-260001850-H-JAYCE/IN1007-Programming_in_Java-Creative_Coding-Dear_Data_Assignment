// define new Class "Day" which is a box in a calendar

class Day
{
  // declare variables for pink calendar boxes
  float rectStartX;
  float rectStartY;
  float boxSize;
  LocalDate date;
  ArrayList<Journey> dayJourneys = new ArrayList<Journey>(); // Each Calendar box may also be associated with Journey Class Objects
  int currentScribble = 0;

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
    if (frameCount % 12 == 0)
    {
      currentScribble = int(random(scribbles.length));
    }
    
    
    fill(#FCABD8);
    rect(rectStartX, rectStartY, boxSize, boxSize, boxSize*0.05);
    fill(#FFFFFF);
    // smaller white box inside overall date box, calculated as a fraction of overall box size
    rect(rectStartX+(boxSize*0.04), rectStartY+(boxSize*0.25), boxSize*0.92, boxSize*0.67);

    // display day and day number
    String dayName = date.getDayOfWeek().toString().substring(0, 3); // e.g Monday --> Mon
    int dayNumber = date.getDayOfMonth();
    fill(0);
    textSize(boxSize*0.25);
    textAlign(CENTER, CENTER);
    text(dayName, rectStartX+(boxSize*0.5), rectStartY+(boxSize*0.12));
    textAlign(RIGHT, TOP);
    text(dayNumber, rectStartX+(boxSize*0.9), rectStartY+(boxSize*0.25));


    // if in future, fade out box
    if (isFuture())
    {
      fill(#F7EA9D, 160);
      rect(rectStartX, rectStartY, boxSize, boxSize);
    }
    // else if Journey data exists, find avg Value of HSV "V" value of observations, use to shade in white box, text changes to white if value is dark -- PLACEHOLDER, will change to scribble type shape for Dear Data aesthetics later, placeholder to validate logic
   // else if (hasData())
    //{
      //fill(255-dayProportionDark()*255);
      //rect(rectStartX+(boxSize*0.04), rectStartY+(boxSize*0.25), boxSize*0.92, boxSize*0.67);
      //if (dayProportionDark() > 0.5) fill(255);
      //else fill(0);
      //textAlign(RIGHT, TOP);
      //text(dayNumber, rectStartX+(boxSize*0.9), rectStartY+(boxSize*0.25));
    //}
    
    // else if Journey data exists, find avg Value find avg Value of HSV "V" value of observations, use to tint scribble image
    else if (hasData())
    {
      tint(255-dayProportionDark()*255);
      image(scribbles[currentScribble], rectStartX+(boxSize*0.01), rectStartY+(boxSize*0.38), boxSize*0.90, boxSize*0.6);
      noTint();
    }
      
    // else write no data
    else
    {
      fill(0);
      textSize(boxSize*0.25);
      textAlign(CENTER, CENTER);
      text("No Data", rectStartX+(boxSize*0.5), rectStartY+(boxSize*0.6));
    }
  }

  // check if Day box is associated with any journeys
  boolean hasData()
  {
    boolean hasData = false;
    if (this.dayJourneys.size() > 0)
    {
      hasData = true;
    }
    return (boolean) hasData;
  }

  // check if Day box's date is associated with a future date
  boolean isFuture()
  {
    boolean isFuture = false;
    if (this.date.isAfter(fakeToday))
    {
      isFuture = true;
    }
    return (boolean) isFuture;
  }

  // get proportion of dark as a percentage of total observations for both outbound and inbound journeys 
  float dayProportionDark()
  {
    int totalDark = 0;
    int totalPeople = 0;
    for (Journey j : dayJourneys)
    {
      totalDark = totalDark + j.darkCount;
      totalPeople = totalPeople + (j.darkCount + j.brightCount);
    }
    return (float) totalDark/totalPeople;
  }
  
  // detect if mouseover
  boolean isMouseOver()
  {
    return rectStartX <= mouseX && mouseX <= rectStartX+boxSize && rectStartY <= mouseY && mouseY <= rectStartY + boxSize;
  }
  
}
