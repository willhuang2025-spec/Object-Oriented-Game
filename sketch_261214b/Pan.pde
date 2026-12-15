class Pan {
  
  PVector center;
  PVector position; 
  PImage img;
  PImage oiledImg;
  float radius;
  
 
boolean hasOil = false;

Pan(float x, float y, PImage image, PImage oiledImg, float radius) {
  center = new PVector(x + 90, y + 90);
  position = new PVector(x, y);

  this.img = image;
  this.oiledImg = oiledImg;
  this.radius = radius;
}


void display() {
  if (hasOil) {
    image(oiledImg, position.x, position.y);
  }
  else {
    image(img, position.x, position.y);
  }
}



boolean isInside() {
  return dist(mouseX, mouseY, center.x, center.y) < radius;
}

}
