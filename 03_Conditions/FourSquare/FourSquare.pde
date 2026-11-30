/**
 *  The colour of the quadrants (represented by rectangles) change
 *  based on the position of the mouse
 */

final color LIME = #dee34e;
final color PURPLE = #815EA7;
final color BLUE = #B1DCC3;
final color POPPY = #F16838;

void setup()
{
  size(480, 270);
  
  noStroke(); 
}

void draw()
{
  //fill and draw each quadrant rectangle
  fill(LIME);
  rect(0, 0, width/2, height/2);
  
  fill(PURPLE);
  rect(width/2, 0, width/2, height/2);
  
  fill(BLUE);
  rect(0, height/2, width/2, height/2);
  
  fill(POPPY);
  rect(width/2, height/2, width/2, height/2);
}
