/**
 * An example of using an if-statement
 * Wrapping a moving object back around the screen
 * Nov 25 2026
 */

int wrapCircleX;  //used for the circle that wraps
int bounceCircleX;  //used for the bounces
int bounceSpeed;    //the direction/speed for the bounce circle

final int CIRCLE_SIZE = 25;
final int SPEED = 2;

void setup()
{
  size(400, 200);
  pixelDensity(1);
  
  wrapCircleX = 0;
  bounceCircleX = 0;
  
  bounceSpeed = SPEED;  //start moving to the right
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
  bounceCircleX += bounceSpeed;
  
  //!!!!CHECK!!!! to see if x is past the right boundary
  //(IE x is bigger than width)
  if (wrapCircleX > width+CIRCLE_SIZE/2)
  {
    //(stuff you want to have happen if it is past the right boundary)
    wrapCircleX = -CIRCLE_SIZE/2;  //reset back to the left
  }
  
  //check to see if the second circle is past the
  //right boundary OR the left boundary
  if (bounceCircleX > width  || bounceCircleX < 0)
  {
    //what does it mean to bounce?
    //the direction (ie our speed variable) flips signs
    //so that it can subtract or add
    bounceSpeed *= -1;
  }
  
}
