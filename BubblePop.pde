// Variables
int gameState = 0; //playing or game over
boolean playerWin = false;

int score = 0; //for keeping score
int hearts = 5; // there will be 5 hearts
int maxhearts = 5; // 5 lives for the player
int winscore = 15; //gain 15 pts to win

// Array lists (Declaing the arraylists
ArrayList<NormalBubble> normalBubbles; //for the blue 1pts bubble
ArrayList<GoldBubble> goldBubbles; //for the bubbles rewarding 2pts
ArrayList<DarkBubble> darkBubbles; //for the bubbles that take hp
ArrayList<PopParticle> particles; //for little droplets!

//setting up the time intervals between each bubble
int lastSpawnTime = 0;
int spawnInterval = 1000; //1000 so that a new bubble spawns every 1.0 seconds

//Creating variables for the Game Over screen
float replayX;
float replayY;
float replaySize = 80;

void setup(){
  size(700, 700);
  
  //initializing the array lists
  normalBubbles = new ArrayList<NormalBubble>();
  goldBubbles = new ArrayList<GoldBubble>();
  darkBubbles = new ArrayList<DarkBubble>(); 
  particles = new ArrayList<PopParticle>();
}

void draw(){
  background(200, 224, 206);
}
