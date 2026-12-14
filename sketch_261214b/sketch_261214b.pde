
boolean burn = false;
boolean raw = true; 
boolean gameOver = false;
boolean win = false;

void setup(){size(400,400);}

void stateCheck(){ 
if(!burn && !raw){ win = true; } 
else { win = false ;}

gameOver = true;
}

void restartGame() {
burn = false;
raw = true; 
gameOver = false;
win = false;

}


void draw() {
 
 if (!gameOver){background(#CBCBB7);}
 else if (win){background(#7DDB56);}
 else { background(#CE383D);}
 
}
