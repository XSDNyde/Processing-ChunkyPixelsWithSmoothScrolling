final int PIXEL_SCALE = 4;

SceneDemo scene;


void setup()
{
  size( 800, 800 );
  surface.setLocation( 700, 0 );
  surface.setAlwaysOnTop( true );
  noSmooth();
    
  scene = new SceneDemo( this.g, PIXEL_SCALE );
}



void draw()
{
  // update inputs
  // move camera
  
  // easy to see magenta color, for finding errors
  background( color( 255, 0, 255 ) );
  
  scene.renderOnto( this.g );
}



void keyPressed( KeyEvent kE )
{
  //println( "keyCode: " + kE.getKeyCode() );
  
  if( keyCode == UP || key == 'w' || key == 'W' )
    scene.translateView( 0f, -0.1f );
  if( keyCode == DOWN || key == 's' || key == 'S' )
    scene.translateView( 0f,  0.1f );
  if( keyCode == LEFT || key == 'a' || key == 'A' )
    scene.translateView( -0.1f, 0f );
  if( keyCode == RIGHT || key == 'd' || key == 'D' )
    scene.translateView(  0.1f, 0f );
  if( key == 'e' || key == 'E' )
    scene.rotateView( radians( 2.1f ) );
  if( key == 'q' || key == 'Q' )
    scene.rotateView( radians( -2.1f ) );
}



void mouseWheel( MouseEvent event )
{
  float cnt = event.getCount();
  if( cnt > 0 )
    scene.scaleView( 2f );
  if( cnt < 0 )
    scene.scaleView( 0.5f );
}



void mouseDragged()
{
  scene.translateView( incrementalMouseSpeed( mouseX - pmouseX ), incrementalMouseSpeed( mouseY - pmouseY ) );
}



float incrementalMouseSpeed( float in )
{
  if( abs( in ) <= 2 )
    return 0.31f * Math.signum( in );
  if( abs( in ) < 10 )
    return in;
  else
    return 10f * Math.signum( in );
}
