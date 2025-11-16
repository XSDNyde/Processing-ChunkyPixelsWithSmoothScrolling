


class CameraSubPixelAccuracy extends Camera
{
  float xRemainder = 0f;
  float yRemainder = 0f;
  
  private final int pixelSize;
  
  
  CameraSubPixelAccuracy( int pixelSize )
  {
    this.pixelSize = pixelSize;
  }
  
  
  @Override
  public void translate( float x, float y )
  {
    float xInteger = round( x + xRemainder ); 
    float yInteger = round( y + yRemainder );
    
    super.translate( xInteger, yInteger );
    
    xRemainder += x - xInteger;
    yRemainder += y - yInteger;
  }
  
  
  // returns the number of subpixel that are present
  public int getFinePixelOffsetX()
  {
    return round( xRemainder * pixelSize );
  }
  
  
  // returns the number of subpixel that are present
  public int getFinePixelOffsetY()
  {
    return round( yRemainder * pixelSize );
  }
}
