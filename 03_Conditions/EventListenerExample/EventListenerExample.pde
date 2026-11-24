
/**
 * a very simple example of using an event listener
 * Whenever the mouse is pressed on the screen,
 * switch the colour from black to white, etc
 */

//the background colour changes based on a mouse clicked
color currentBG;

void setup()
{
  currentBG = 0;
}

void draw()
{
  //constantly draw the current background colour
  //better to put this processing in draw() to get
  //use better prepared for more complex problems
  background(currentBG);
}

void mousePressed()
{
  //the variable is being changed (flip between
  //255 and 0)
  currentBG = 255 - currentBG;
  
  //we could draw the background here but no point
  //since the draw() in background makes sure
  //that the current colour is always being drawn
  // background(currentBG);
}
