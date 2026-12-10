// Variables
int score = 0; //for keeping score
int hearts = 5; //there will 5 five hearts representing the lives
int gameState = 0; //playing or game over
boolean playerWin = false; D

int maxhearts = 5; // 5 lives for the player
int winscore = 15; //gain 15 pts to win

// Array lists
ArrayList<NormalBubble> normalBubbles; //for the blue 1pts bubble
ArrayList<GoldBubble> goldBubbles; //for the bubbles rewarding 2pts
ArrayList<DarkBubble> darkBubbles; //for the bubbles that take hp
ArrayList<PopParticle> particles; //for little droplets!


void setup(){
  size(400,400);
  background(255);
}

void draw(){
  
}
