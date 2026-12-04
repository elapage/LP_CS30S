/* Changes the colour of the box if the mouse is inside the box
 */

final int RECT_SIZE = 100;
final color FILL1 = #56869A;
final color FILL2 = #C17173;


void setup()
{
  size(200, 300);
  pixelDensity(1);
  rectMode(CENTER);
  noStroke();
  surface.setTitle("In or Out");
}

void draw()
{
  //these do not need to be global! Not tracking the change
  //just holding information
  color bg;
  color fill;

  //simplify my boolean expression using constants
  final float LEFT_EDGE = width/2 - RECT_SIZE/2;
  final float RIGHT_EDGE = width/2 + RECT_SIZE / 2;
  final float TOP_EDGE = height/2 - RECT_SIZE/2;
  final float BOTTOM_EDGE = height/2 + RECT_SIZE/2;

  //check whether the mouse is "inside" (within the bounds) of the rectangle
  if (mouseX > LEFT_EDGE && mouseX < RIGHT_EDGE && mouseY > TOP_EDGE && mouseY < BOTTOM_EDGE)
  {
    //inside the bounds
    bg = FILL1;
    fill = FILL2;
  } //end of if
  else
  {
    //outside
    fill = FILL1;
    bg = FILL2;
  }  //end of else

  //set the colours
  background(bg);
  fill(fill);

  //draw the rectangle
  rect(width/2, height/2, RECT_SIZE, RECT_SIZE);
}//end of draw
