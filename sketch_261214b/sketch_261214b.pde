String result;
boolean burn = false;
boolean raw = true; 
boolean gameOver = false;
boolean win = false;
KitchenUtensil oil;
Pan pan;

void setup(){size(400,400);


PImage oilImage = loadImage("oil.png");
oilImage.resize(30,0);
oil = new KitchenUtensil(50,220,oilImage);
PImage panImage = loadImage("pan.png");
panImage.resize(180, 0);

PImage oiledImage = loadImage("pan_oiled.png");
oiledImage.resize(180, 0);

pan = new Pan(100,100,panImage,oiledImage,75);



}

void stateCheck(){ 
if(!burn && !raw){ win = true; } 
else { win = false ;}

gameOver = true;
}

void restartGame() {
  pan.hasOil = false;
burn = false;
raw = true; 
gameOver = false;
win = false;

}




void draw() {
  if (!gameOver) {
    background(#CBCBB7);

    pan.display();

    oil.update();
    oil.display();
  }
  else {
    gameOverScreen();
  }
}





 
void gameOverScreen(){
if (win){ background(#7DDB56);
result = "YOU WIN!";
}
else{ background(#CE383D);
result = "YOU LOSE";}




fill(255);
textAlign(CENTER,CENTER);
textSize(32);
text(result,200,150);


fill(255);
rect(120,220,160,50);


fill(0);
textSize(20);
text("Restart",200,245);
}


void keyPressed() {
  if (!gameOver) {
    if (key == '1') {
      raw = true;
      burn = false;
    } else if (key == '2') {
      raw = false;
      burn = false;
    } else if (key == '3') {
      raw = false;
      burn = true;
    } else if (key == 'w') {
      stateCheck();
    }
  } else if (key == 'r') {
    restartGame();
  }
}









void mousePressed() {
  if (gameOver) {
    if (mouseX >= 120 && mouseX <= 280 &&
        mouseY >= 220 && mouseY <= 270) {
      restartGame();
    }
  }
  
  if (!gameOver && mouseButton == LEFT) {
    oil.startDragging();
  }
}






void mouseReleased() {
  if (mouseButton == LEFT) {
    oil.stopDragging();
  }
}
