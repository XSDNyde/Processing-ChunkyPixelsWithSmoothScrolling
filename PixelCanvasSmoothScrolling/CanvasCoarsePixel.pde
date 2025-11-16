


class CanvasCoarsePixel extends Canvas
{
  // e.g. 4 means 1 pixel in this PGraphics will be displayed as 4x4 pixels on screen
  private final int pixelSize;  // think twice before making this a float
  // this type of Canvas needs at least one pixel of padding around the actual screen
  private static final int paddingLeft   = 1;
  private static final int paddingRight  = 1;
  private static final int paddingTop    = 1;
  private static final int paddingBottom = 1;

  private CameraSubPixelAccuracy camera;


  // width and height correspond to the finer resolution
  CanvasCoarsePixel( float targetCanvasWidth,  float targetCanvasHeight, int pixelScale, CameraSubPixelAccuracy camera )
  {
    super( paddingLeft + ceil( targetCanvasWidth / pixelScale ) + paddingRight,
           paddingTop + ceil( targetCanvasHeight / pixelScale ) + paddingBottom );
    super.buffer.noSmooth();
    
    this.camera = camera; 
    this.pixelSize = pixelScale;
  }


  @Override
  void beginDraw()
  {
    super.beginDraw();
    
    this.viewThrough( camera );
  }
  
  
  @Override
  public void setActiveCamera( Camera c )
  {
    assert c.equals( camera ) : "[WARNING]["+this.getClass().getSimpleName()+"] CanvasCoarsePixel was created for a certain, different camera. It cannot be set to another!";
  }
  
  
  @Override
  public void renderOnto( PGraphics target )
  {
    assert target.width != buffer.width * pixelSize || target.height > buffer.height * pixelSize :
      "[WARNING]["+this.getClass().getSimpleName()+"] Blitting PixelCanvas onto PGraphics target with unequal size!";
    
    final float offsetX = 0f, offsetY = 0f;
    // Blit the buffer, scaled by pixelSize, onto target.
    // Buffer is padded in every direction. We move the left and top padded area outside the target window.
    target.image(
                  buffer,
                  
                  // the padding of the canvas needs to be converted to target's units and moved off the screen to the left and the top
                  offsetX - paddingLeft * pixelSize - camera.getFinePixelOffsetX(), offsetY - paddingTop * pixelSize - camera.getFinePixelOffsetY(),
                  
                  // this will draw the enlarged version. However, if the target PGraphics is larger, empty spots would appear
                  buffer.width * pixelSize, buffer.height * pixelSize
                );
  }
  
  
  public Camera getCamera() { return camera; }
}
