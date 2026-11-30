/**
 * An example of using an if-statement
 * Wrapping a moving object back around the screen
 * Nov 25 2026
 */

int x;

final int CIRCLE_SIZE = 25;
final int SPEED = 1;

void setup()
{
  size(400, 200);
  
  x = 0;
}

void draw()
{
  background(204);
  
  //draw circle
  circle(x, height/2, CIRCLE_SIZE);
  
  //move the circle to the right
  x += SPEED;  //equivalent: x = x + SPEED
  
  //!!!!CHECK!!!! to see if x is past the right boundary
  //(IE x is bigger than width)
  if (x > width+CIRCLE_SIZE/2)
  {
    //(stuff you want to have happen if it is past the right boundary)
    x = -CIRCLE_SIZE/2;  //reset back to the left
  }
}
