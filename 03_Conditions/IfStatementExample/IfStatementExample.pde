/**
 * An example of using an if-statement
 * Wrapping a moving object back around the screen
 * Nov 25 2026
 */

int wrapCircleX;  //used for the circle that wraps
int bounceCircleX;  //used for the bounces

final int CIRCLE_SIZE = 25;
final int SPEED = 2;

void setup()
{
  size(400, 200);
  pixelDensity(1);
  
  wrapCircleX = 0;
  bounceCircleX = 0;
}

void draw()
{
  background(204);
  
  //draw circles
  circle(wrapCircleX, height/4, CIRCLE_SIZE);
  circle(bounceCircleX, height*3/4, CIRCLE_SIZE);
  
  //move the circle to the right
  wrapCircleX += SPEED;  //equivalent: x = x + SPEED
  
  //move the circle to the right
  bounceCircleX += SPEED;
  
  //!!!!CHECK!!!! to see if x is past the right boundary
  //(IE x is bigger than width)
  if (wrapCircleX > width+CIRCLE_SIZE/2)
  {
    //(stuff you want to have happen if it is past the right boundary)
    wrapCircleX = -CIRCLE_SIZE/2;  //reset back to the left
  }
  
  //check to see if the second circle is past the
  //right boundary
  if (bounceCircleX > width)
  {
    //what does it mean to bounce?
    bounceCircleX -= SPEED;
  }
  println(bounceCircleX);
  
}
