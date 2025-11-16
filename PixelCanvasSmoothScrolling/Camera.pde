


class Camera
{
  protected PMatrix matrix = new PMatrix2D();
  
  
  public void translate( float x, float y )
  {
    matrix.preApply( 1f, 0f, -x, 0f, 1f, -y );
  }  
  
  
  public void rotate( float angleRadians )
  {
    PMatrix left = new PMatrix2D();
    left.rotateZ( -angleRadians );
    matrix.preApply( left );
  }
  
  
  public void scale( float s )
  {
    matrix.preApply( 1f/s, 0f, 0f, 0f, 1f/s, 0f );
  }
  
  
  public PMatrix getMatrix()
  {
    return matrix.get();
  }
  
  
  
}
