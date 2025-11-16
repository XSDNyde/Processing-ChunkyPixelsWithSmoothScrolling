import java.util.List;



class SceneDemo
{
  Camera cameraSubPixelAccuracy;
  Canvas canvasCoarsePixel;
  
  List<Renderable> objects = new ArrayList<>();


  SceneDemo( PGraphics renderTarget, int pixelScale )
  {
    cameraSubPixelAccuracy = new CameraSubPixelAccuracy( pixelScale );
    canvasCoarsePixel = new CanvasCoarsePixel( renderTarget.width, renderTarget.height, pixelScale, (CameraSubPixelAccuracy) cameraSubPixelAccuracy );
    
    objects.add( new EntityDemo( 0, 0 ) );
    objects.add( new EntityDemo( 50, 100 ) );
  }


  public void renderOnto( PGraphics g )
  {
    canvasCoarsePixel.beginDraw();
    canvasCoarsePixel.setActiveCamera( cameraSubPixelAccuracy );
    for( Renderable obj : objects )
    {
      obj.renderOnto( canvasCoarsePixel.buffer );
    }
    canvasCoarsePixel.endDraw();
    
    canvasCoarsePixel.renderOnto( g );
  }
  
  
  public void translateView( float x, float y )
  {
    cameraSubPixelAccuracy.translate( x, y );
  }
  
  
  public void rotateView( float a )
  {
    cameraSubPixelAccuracy.rotate( a );
  }
  
  
  public void scaleView( float s )
  {
    cameraSubPixelAccuracy.scale( s );
  }
}
