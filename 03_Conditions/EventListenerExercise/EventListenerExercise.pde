/**
 * Drawing with methods
 * Lesson - using the keyPressed with the key variable
 */
 
final color BG_COLOUR = #E7E8E8;
final color FILL_COLOUR = #4C4D53;
PFont font;

void setup()
{
  pixelDensity(1);
  size(400, 400);
  background(BG_COLOUR);
  
  //set everything for the text
  fill(FILL_COLOUR);
  textSize(48);
  
  //set the title displayed
  surface.setTitle("Alphabet Soup");
}

void draw() {}

void mousePressed()
{
  //reset the background
  background(BG_COLOUR);
}

void keyPressed()
{
  //the key using a random number that corresponds
  //to the position of the screen
  text(key, random(width), random(height));
}
