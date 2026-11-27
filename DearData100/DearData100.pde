import java.time.*;

// simulated frozen date of 23/11/2026 in order to showcase future date rendering not matter when sketch is viewed
LocalDate fakeToday = LocalDate.of(2026, 11, 23);

// defines new resizeable array containing objects of "Journey" class
ArrayList<Journey> journeys = new ArrayList<Journey>();

// testing "Day" object calendar display
//Day testDay;

//Create new array containing Objects of "Day" Class
ArrayList<Day> days = new ArrayList<Day>();

// initialize global variables
float step, gap, boxSize, margin, monthGap, blockTop, blockLeft;

// declare 24 images
PImage[] scribbles = new PImage[24];

ZoomPanel zoom;

PFont inkFree;

int totalObservations = 0;


void setup()
{
  size(1200, 600);

  // set variables and instantiate for testDay
  //testDay = new Day(50,50);

  // sets value for the size of the calendar boxes and gap between them, the gap between month blocks, and the margin between left edge and start of calendar
  step = (width/25); // step splits the width into 25 sections, everything else is parameterized around it
  gap = (step*0.12);
  boxSize = (step-gap);
  monthGap = (boxSize); // although same as boxSize, remains a seperate variable for human readability/understanding
  margin = (step); // althought same as step, remains a sperate variable for human readability/understanding


  // sets timeframe for when calendar is to be drawn
  LocalDate start = LocalDate.of(2026, 10, 12);
  LocalDate end = LocalDate.of(2026, 12, 13);

  // Sets simulation date to value defined in start variable above, defines variable "blockTop" to be used for gaps between months in calendar, sets current row and last column of calendar to be drawn at zero
  LocalDate date = start;
  blockLeft = margin;
  blockTop = (boxSize*1.5);
  int row = 0;

  // While loop, walks through the dates, until the date reaches end date.
  while (!date.isAfter(end))
  {
    int col = date.getDayOfWeek().getValue() -1; //calendar uses 0 for first column, so day of week value must be -1


    if (date.getDayOfMonth() == 1) // if first day of new month
    {
      blockLeft = blockLeft + 7*(step) + monthGap; // if first day of new month, all the space to the left before planting new boxes is current gap plus move seven days to the right, plus a gap for space between months
      row = 0;
    }
    // in the days array, add new "Day" Class object using the parameters for placement as defined by the date being walked through
    days.add(new Day(blockLeft + col*(step), blockTop + row*(step), boxSize, date));

    if (col == 6) row++;
    date = date.plusDays(1);
  }



  // tabulate imported data, top row is header not data
  Table table = loadTable("data.csv", "header");

  // for every table row, creates new Journey class object as variable j, populates data required by Journey class with data from table row
  for (TableRow tableRow : table.rows())
  {
    Journey j = new Journey(
      tableRow.getString("Date"),
      tableRow.getString("Time"),
      tableRow.getString("Light Conditions"),
      tableRow.getString("Weather"),
      tableRow.getInt("Dark Count"),
      tableRow.getInt("Bright Count")
      );
    // adds this object, defined earlier as j, to the journeys list
    journeys.add(j);
  }

  // for every Journey class j variable object in journeys array, print its values one line per object
  for (Journey j : journeys)
  {
    println(j.date + " " + j.time + " " + j.lightConditions + " " + j.weather + " Dark Clothes Count:" + j.darkCount + " Bright Clothes Count:" + j.brightCount + " " + " Proportion of Dark Clothes:" + j.proportionDark());
  }
  // fetch total size of journeys array, print
  println("Journeys loaded: " + journeys.size());

  // associate Journey class objects with Day class objects
  for (Journey j : journeys)
  {
    for (Day d : days)
    {
      if (d.date.equals(LocalDate.parse(j.date)))
      {
        d.dayJourneys.add(j);
      }
    }
  }

  // initialize scribbles images
  for (int i = 0; i < scribbles.length; i++)
  {
    scribbles[i] = loadImage("scribbles/scribble" + i + ".png");
  }

  println(days.get(0).dayJourneys.size()); // test: print how many Journeys associated with day zero

  // test if given day has journey data
  println(days.get(0).hasData());

  // test if given day is in future
  println(days.get(0).isFuture());

  // test day's combined avg between outbound and inbound journeys to get proportion for shading
  println(days.get(0).dayProportionDark());
  
  zoom = new ZoomPanel();
  
  inkFree = createFont("Inkfree.ttf", 48);
  textFont(inkFree);
  
  for (Journey j : journeys)
  {
    totalObservations = totalObservations + j.darkCount + j.brightCount;
  }
}




void draw()
{
  // paper yellow background for sketch look
  background(#F7EA9D);

  // draws testDay according to instantiated values and display instructions from Day Class
  //testDay.display();

  // for every "Day" Class Object, label it d and run the display method in "Day" Class according to values of objects in array
  for (Day d : days)
  {
    d.display();
  }

  // month headers, centred over the middle box of each month block
  fill(0);
  textSize(step);
  textAlign(CENTER);
  text("October", (step*4.5), height/12);
  text("November", (step*12.5), height/12);
  text("December", (step*20.5), height/12);

  Day hovered = null;

  for (Day d : days)
  {
    if (d.hasData() && d.isMouseOver())
    {
      hovered = d;
    }
  }

  // disappear instructions if mouseover on day with journey data
  if (hovered==null)
  {
    textAlign(LEFT);
    textSize(step*0.4);
    text("Do Londoners prefer wearing dark clothes?", (step*0.5), height*0.4);
    text("The hypothesis tested", (step*0.5), height*0.45);
    text(totalObservations + " observations across " + journeys.size() + " journeys", step*0.5, height*0.5);
    text("HSV 'Hue' not recorded, only HSV 'Value'", step*0.5, height*0.6);
    text("'Value' over 60% counted as 'bright'", step*0.5, height*0.65);
    text("Each shape shaded in the average HSV 'V' Value", step*0.5, height*0.75);
    text("of the day's observations.", step*0.5, height*0.80);
    textSize(step*0.8);
    fill(#FF0522);
    text("Mouse over any day with observations for a more in depth look", step*0.5, height*0.9);
    fill(#FB24FF);
    textSize(step);
    text("Creative Coding, Dear Data", width*0.45, height*0.6);
    fill(0);
    textSize(step*0.4);
    textAlign(CENTER);
    text("(The simulated date for the sketch has been frozen at 23/11/2026 \n to showcase the method by which future dates are rendered)", step*17, height*0.65); 
  }


  // during mouseover
  if (hovered!=null)
  {
    zoom.display(hovered);
  }
}
