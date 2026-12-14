class KitchenUtensil{
  
PVector position;
PVector originalPosition;
PVector velocity;

float returnSpeed = 5;

PImage img;
boolean shaking = false;
boolean dragging = false;
boolean returning = false;





KitchenUtensil(float x, float y, PImage img) {
  position = new PVector(x, y);
  originalPosition = new PVector(x, y);
  velocity = new PVector(0, 0);

  this.img = img;
}





void display() {
  image(img, position.x, position.y);
}


boolean isMouseOver() {
  return mouseX >= position.x &&
         mouseX <= position.x + img.width &&
         mouseY >= position.y &&
         mouseY <= position.y + img.height;
}



void startDragging() {
  if (isMouseOver() && !returning && !shaking) {
    dragging = true;
  }
}

void stopDragging() {
  if (dragging) {
    dragging = false;
    returning = true;
  }
}




void update(){

  if (dragging) {
    position.x = mouseX - img.width / 2.0;
    position.y = mouseY - img.height / 2.0;
  }

  else if (returning) {

    if (PVector.dist(position, originalPosition) <= returnSpeed) {
      position.set(originalPosition);
      returning = false;
      velocity.set(0, 0);
    }
    else {
      velocity = PVector.sub(originalPosition, position);
      velocity.normalize();
      velocity.mult(returnSpeed);
      position.add(velocity);
    }
  }
}
}
