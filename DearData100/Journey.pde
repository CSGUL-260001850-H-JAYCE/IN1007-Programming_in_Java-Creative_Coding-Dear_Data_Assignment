// defines a new class called Journey, containing following components

class Journey
{
  String date;
  String time;
  String lightConditions;
  String weather;
  int darkCount;
  int brightCount;
  
  // when new object of this class is instantiated, apply values passed to instance's fields ("this")
  Journey(String date, String time, String lightConditions, String weather, int darkCount, int brightCount)
  {
    this.date = date;
    this.time = time;
    this.lightConditions = lightConditions;
    this.weather = weather;
    this.darkCount = darkCount;
    this.brightCount = brightCount;
  }
  
  // Progress check: method that returns a value. Also following value is needed for graphical parts of sketch
  float proportionDark ()
  {
    return (float) darkCount/(darkCount+brightCount);
  }
}
