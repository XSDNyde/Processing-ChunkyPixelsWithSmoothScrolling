


class EntityDemo implements Renderable
{
  PVector position;
  

  EntityDemo( float x, float y )
  {
    position = new PVector( x, y );
  }


  @Override
  public void renderOnto( PGraphics g )
  {
    g.fill( 255, 127, 127 );
    g.rectMode( CENTER );
    g.rect( position.x, position.y, 30, 30, 5 );
  }
}
