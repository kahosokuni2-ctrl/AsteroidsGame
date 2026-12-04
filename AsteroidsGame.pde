//your variable declarations here
Spaceship bob = new Spaceship();

ArrayList <Asteroid> rocks;

ArrayList<Bullet> ammo = new ArrayList<Bullet>();

Star [] nightSky = new Star[200];

public void setup() 
{
  //your code here
  size(400,400);
  for (int i = 0; i<nightSky.length; i++){
    nightSky[i] = new Star();
  }
  rocks = new ArrayList<Asteroid>();
  for (int i = 0; i<10; i++){
    rocks.add(new Asteroid());
  }

  
}
public void draw() 
{
  //your code here
  background(0);
  bob.show();
  for (int i = 0; i<nightSky.length; i++){
    nightSky[i].show();
  }
   bob.move();
   bob.show();
   for (int i = 0; i<rocks.size(); i++){
     rocks.get(i).show();
     rocks.get(i).move();
     float d = dist((float)bob.getCenterX(), (float)bob.getCenterY(), (float)rocks.get(i).getCenterX(), (float)rocks.get(i).getCenterY());
     if (d<15){
      rocks.remove(i);
      i-=1;
     }
   }
   for (int i = 0; i<rocks.size(); i++){
     for (int j = 0; j<ammo.size();j++){
       float r = dist((float)ammo.get(j).getCenterX(), (float)ammo.get(j).getCenterY(), (float)rocks.get(i).getCenterX(), (float)rocks.get(i).getCenterY());
       if (r<15){
         rocks.remove(i);
         i-=1;
         ammo.remove(j);
         j-=1;
         break;
       }
     }

   }
   for (int i = 0; i<ammo.size(); i++){
     ammo.get(i).move();
     ammo.get(i).show();
     ammo.get(i).accelerate(6);
   }
      
}
public void keyPressed() {
  if (key == 'h' || key=='H'){ //hyperspace
     bob.setXspeed(0);
     bob.setYspeed(0);
     bob.setCenterX((int)(Math.random()*400));
     bob.setCenterY((int)(Math.random()*400));
     bob.setMyDirection(Math.random()*360);
   }
   if (key == 'd'|| key=='D'){
     bob.turn(10);
     }
   if (key=='a'|| key=='A'){
     bob.turn(-10);
     }
   if (key == 'w'|| key=='W'){
     bob.accelerate(1);
     }
   if (key =='r' || key == 'R'){
     ammo.add(new Bullet(bob));
   }
     
 }
