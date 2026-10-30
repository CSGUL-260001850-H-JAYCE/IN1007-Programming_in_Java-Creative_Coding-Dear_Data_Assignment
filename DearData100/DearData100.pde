// defines new resizeable array containing objects of "Journey" class
ArrayList<Journey> journeys = new ArrayList<Journey>();
// testing "Day" object calendar display
Day testDay;

void setup()
{
  size(1200,600);
  
  // set variables and instantiate for testDay
  testDay = new Day(50,50);
  
  // tabulate imported data, top row is header not data
  Table table = loadTable("data.csv", "header");
  
  // for every table row, creates new Journey class object as variable j, populates data required by Journey class with data from table row
  for (TableRow row: table.rows())
  {
    Journey j = new Journey(
    row.getString("Date"),
    row.getString("Time"),
    row.getString("Light Conditions"),
    row.getString("Weather"),
    row.getInt("Dark Count"),
    row.getInt("Bright Count")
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
}

void draw()
{
  // paper yellow background for sketch look
  background(#F7EA9D);
  
  // draws testDay according to instantiated values and display instructions from Day Class
  testDay.display();
}
