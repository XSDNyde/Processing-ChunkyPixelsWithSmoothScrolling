


abstract class Canvas implements Renderable
{
  PGraphics buffer;
  private color colorToClearTo = color( 127, 127, 255 );
  
  private boolean isDrawing = false;
  
  
  Canvas( int width, int height )
  {
    buffer = createGraphics( width, height );
  }
  
  
  void beginDraw()
  {
    assert ! isDrawing : this.getClass().getSimpleName() + ": beginDraw() was called twice without endDraw() in between!";
    
    isDrawing = true;
    
    buffer.beginDraw();
    buffer.background( colorToClearTo );
  }
  
  
  void endDraw()
  {
    assert isDrawing : this.getClass().getSimpleName() + ": endDraw() was called without calling beginDraw() first!";
    
    buffer.endDraw();
    
    isDrawing = false;
  }
  
  
  protected void resetView()
  {
    buffer.resetMatrix(); //<>//
    // standard setting: moves [0,0] in center of canvas
    buffer.translate( buffer.width / 2, buffer.height / 2 );
  }
  
  
  protected void viewThrough( Camera c )
  {
    assert c != null;
    
    this.resetView(); //<>//
    buffer.applyMatrix( c.getMatrix() );
  }
  
  
  public void setActiveCamera( Camera c )
  {
    this.viewThrough( c );
  }
  
  
  @Override
  abstract public void renderOnto( PGraphics g );
}
