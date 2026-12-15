

class Steak {

  PVector position;
  PVector originalPosition;

  PImage rawImg;
  PImage cookedImg;
  PImage currentImg;

  boolean dragging = false;
  boolean cooking = false;

  int cookingStartTime;
  int cookingTime = 0;

  int cookedTime = 10000;
  int burnedTime = 20000;
  int fullyBurnedTime = 30000;

  float brightness = 255;

  Steak(float x, float y, PImage rawImg, PImage cookedImg) {

    position = new PVector(x, y);
    originalPosition = new PVector(x, y);

    this.rawImg = rawImg;
    this.cookedImg = cookedImg;

    currentImg = rawImg;
  }

  void update() {

    if (dragging) {
      position.x = mouseX - currentImg.width / 2.0;
      position.y = mouseY - currentImg.height / 2.0;
    }

    if (cooking) {
      cookingTime = millis() - cookingStartTime;
    }

    if (cookingTime > burnedTime) {

      currentImg = cookedImg;

      brightness = map(cookingTime,
                       burnedTime, fullyBurnedTime,
                       255, 0);

      brightness = constrain(brightness, 0, 255);

      burn = true;
      raw = false;

    } else if (cookingTime >= cookedTime) {

      currentImg = cookedImg;
      brightness = 255;

      burn = false;
      raw = false;

    } else {

      currentImg = rawImg;
      brightness = 255;

      burn = false;
      raw = true;
    }
  }

  void display() {

    tint(brightness);
    image(currentImg, position.x, position.y);
    noTint();
  }

  boolean isMouseOver() {

    return mouseX > position.x &&
           mouseX < position.x + currentImg.width &&
           mouseY > position.y &&
           mouseY < position.y + currentImg.height;
  }

  void startDragging() {

    if (isMouseOver() && !cooking) {
      dragging = true;
    }
  }

  void stopDragging() {

    if (dragging) {

      dragging = false;

      if (pan.isInside() && pan.hasOil) {

        position.x = pan.center.x - currentImg.width / 2.0;
        position.y = pan.center.y - currentImg.height / 2.0;

        cookingStartTime = millis();
        cooking = true;

      } else {

        position.set(originalPosition);
      }
    }
  }

  void submit() {

    if (cooking) {

      cookingTime = millis() - cookingStartTime;

      cooking = false;
      dragging = false;

      update();
      stateCheck();
    }
  }

  void reset() {

    position.set(originalPosition);

    dragging = false;
    cooking = false;

    cookingStartTime = 0;
    cookingTime = 0;

    currentImg = rawImg;
    brightness = 255;

    raw = true;
    burn = false;
  }
}
