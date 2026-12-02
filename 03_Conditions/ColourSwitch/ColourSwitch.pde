/*
 *  A program that cuts the surface in half and switches the colour
 *  depending on which side you click on.
 */

//the two fill colours
final color FILL1 = #ADC2A0;
final color FILL2 = #353E4C;

//the colour of each "side" is CHANGING
color leftSideColour;
color rightSideColour;

void setup()
{
  size(400, 200);

  //set left and right colours as defaults
  leftSideColour = FILL1;
  rightSideColour = FILL2;

  noStroke();
}

void draw()
{
  //draw the rectangles
  fill(leftSideColour);
  rect(0, 0, width/2, height);
  fill(rightSideColour);
  rect(width/2, 0, width/2, height);
}

void mousePressed()
{
  //if the mouse position is less than the middle of the screen
  //then we're on the left side, otherwise we're on the right
  if (mouseX < width/2)  //left side
  {
    //change the colour
    leftSideColour = FILL1;
    rightSideColour = FILL2;
  } else
  {
    leftSideColour = FILL2;
    rightSideColour = FILL1;
  }
}
