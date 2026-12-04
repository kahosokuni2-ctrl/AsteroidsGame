class Bullet extends Floater{
  public Bullet(Spaceship theShip){
    myCenterX = theShip.getCenterX();
    myCenterY = theShip.getCenterY();
    myXspeed = theShip.getmyXspeed();
    myYspeed = theShip.getmyYspeed();
    myPointDirection = theShip.getmyPointDirection();
  }
  public void show(){
    ellipse((float)myCenterX,(float)myCenterY,10,10);
  }
  //public void move(){
  //  myCenterX += myXspeed;    
  //  myCenterY += myYspeed;   
  //}
  public double getCenterX(){
      return myCenterX;
    }
    public double getCenterY(){
      return myCenterY;
    }
    public void setCenterX(double centerX){
      myCenterX = centerX;
    }
    public void setCenterY(double centerY){
      myCenterY = centerY;
    }
    public double getmyXspeed(){
      return myXspeed;
    }
    public double getmyYspeed(){
      return myYspeed;
    }
    public void setXspeed(double x){
      myXspeed = x;
    }
    public void setYspeed(double y){
      myYspeed = y;
    }
}
