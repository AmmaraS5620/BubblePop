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
  size(500, 500);
  
  //initializing the array lists
  normalBubbles = new ArrayList<NormalBubble>();
  goldBubbles = new ArrayList<GoldBubble>();
  darkBubbles = new ArrayList<DarkBubble>(); 
  particles = new ArrayList<PopParticle>();
  
  replayX = width / 2.0;
  replayY = height /2.0 + 75;
  
  resetGame();
  
}

void draw(){
  background(174, 139, 199);
  
  if (gameState == 0) {
    runPlayingState();
  } 
  else if (gameState == 1) {
    runGameOverState();
  }
}

void runPlayingState() {//plays the frames while refreshing to see if the win/loo conditions are met
  spawnBubbles();
  updateNormalBubble();
  updateGoldBubbles();
  updateDarkBubbles();
  updateParticles();
  drawHUD ();
  
  if (score >= winscore) {
    playerWin = true;
    gameState = 1;
  }
  else if (hearts <= 0) {
    hearts = 0;
    playerWin= false;
    gameState = 1;
  }
}
  
  //Spawns bubbles onto random locations on the map
  void spawnBubbles() {
    if (millis() - lastSpawnTime> spawnInterval) {
      float chance = random(1.0);
      
       if (chance < 0.18) {
      goldBubbles.add(new GoldBubble()); // Gold: +2 points
    } else if (chance < 0.45) {
      darkBubbles.add(new DarkBubble());         // Dark: -1 life if clicked
    } else {
      normalBubbles.add(new NormalBubble());   // Blue: +1 point if clicked
    }

    lastSpawnTime = millis();
  }
}

void updateNormalBubble() {//creates the normal bubbles on the screen
  for(int i = normalBubbles.size() -1; i >= 0; i--) {
    NormalBubble nb = normalBubbles.get(i);
    nb.update();
    nb.display();
    
       if (nb.isExpired()) {
      hearts--;
      normalBubbles.remove(i);
    }
  }
}

void updateGoldBubbles() {//creates gold bubbles and removes the ones that ran out of time
  for (int i = goldBubbles.size() - 1; i >= 0; i--) {
    GoldBubble gb = goldBubbles.get(i);
    gb.update();
    gb.display();

    if (gb.isExpired()) {
      goldBubbles.remove(i);
    }
  }
}

void updateDarkBubbles() {//creates dark bubbles that take lives
  for (int i = darkBubbles.size() - 1; i >= 0; i--) {
    DarkBubble db = darkBubbles.get(i);
    db.update();
    db.display();

    if (db.isExpired()) {
      darkBubbles.remove(i);
    }
  }
}

void updateParticles() {//creates particles that appear after you pop a bubble
  for (int i = particles.size() - 1; i >= 0; i--) {
    PopParticle p = particles.get(i);
    p.update();
    p.display();

    if (p.isFinished()) {
      particles.remove(i);
    }
  }
}

void runGameOverState() { //creating the gameover screen to occur in the centre
  float cx = width / 2.0;
  float cy = height / 2.0 - 55;
  
  if (playerWin) {
    fill(0, 255, 38);//you win!!! so now its green
  } else {
    fill(255, 0, 0);
  }
  noStroke();
  ellipse(cx, cy, 90, 90);// you lost :( so its red
  
  //creates text showing your score after the game is over
    fill(255);
  textAlign(CENTER, CENTER);
  textSize(25);
  text(score + " / " + winscore, width / 2.0, height / 2.0 + 12);
  
  //creates the replay button
  fill(133, 111, 124);
  stroke(220);
  strokeWeight(2);
  ellipse(replayX, replayY, replaySize, replaySize);
}

//creates a progress bar to show how many bubbles you have popped and how much is left
void drawHUD() {
  float barX = 20;
  float barY = 20;
  float barW = 160;
  float barH = 18;
  float progress = constrain(score / (float) winscore, 0, 1);

//colours for the bar
  fill(133, 111, 124);
  noStroke();
  rect(barX, barY, barW, barH, 9);

  fill(255, 0, 151);
  rect(barX, barY, barW * progress, barH, 9);
  
  //text showing how many you have out of 15
  fill(255);
  textAlign(LEFT, CENTER);
  textSize(16);
  text(score + "/" + winscore, barX + barW + 10, barY + barH / 2.0);
  
   for (int i = 0; i < maxhearts; i++) {
    float cx = width - 135 + (i * 26);
    float cy = 29;
    if (i < hearts) {
      fill(255, 75, 95);
    } else {
      fill(65, 82, 104);
    }
    noStroke();
    ellipse(cx, cy, 18, 18);
  }
}

void mousePressed() {//for clicking the bubbles, keeps track of if you clicked bubbles or not
  if (gameState == 0) {
    if (checkGoldClicks()) return;
    if (checkNormalClicks()) return;
    checkDarkClicks();
  } else if (gameState == 1) {
    if (dist(mouseX, mouseY, replayX, replayY) <= replaySize / 2.0) {
      resetGame();
    }
  }
}

// Checks if you clicked a gold bubble, if you did you win
boolean checkGoldClicks() {
  for (int i = goldBubbles.size() - 1; i >= 0; i--) {
    GoldBubble gb = goldBubbles.get(i);
    if (gb.isClicked(mouseX, mouseY)) {
      score += 2;
      spawnBurst(gb.position.x, gb.position.y, gb.bubbleColour, 12);
      goldBubbles.remove(i);
      return true;
    }
  }
  return false;
}

// checks if you clicked a blue bubble, if you did you gain a point
boolean checkNormalClicks() {
  for (int i = normalBubbles.size() - 1; i >= 0; i--) {
    NormalBubble nb = normalBubbles.get(i);
    if (nb.isClicked(mouseX, mouseY)) {
      score += 1;
      spawnBurst(nb.position.x, nb.position.y, nb.bubbleColour, 10);
      normalBubbles.remove(i);
      return true;
    }
  }
  return false;
}

// Checks to see if you clicked a dark bubble, if you did you lose a heart
boolean checkDarkClicks() {
  for (int i = darkBubbles.size() - 1; i >= 0; i--) {
    DarkBubble db = darkBubbles.get(i);
    if (db.isClicked(mouseX, mouseY)) {
      hearts--;
      spawnBurst(db.position.x, db.position.y, color(120), 12);
      darkBubbles.remove(i);
      return true;
    }
  }
  return false;
}

//Restarts the game if you click the screen or R
void keyPressed() {
  if (gameState == 1 && (key == 'r' || key == 'R')) {
    resetGame();
  }
}

// creates particle burst for when you pop the bubbles
void spawnBurst(float x, float y, color c, int count) {
  for (int i = 0; i < count; i++) {
    particles.add(new PopParticle(x, y, c));
  }
}

//resets the game and begins a new round
void resetGame() {
  score = 0;
  hearts = maxhearts;
  playerWin = false;

  normalBubbles.clear();
  goldBubbles.clear();
  darkBubbles.clear();
  particles.clear();

  normalBubbles.add(new NormalBubble());
  lastSpawnTime = millis();
  gameState = 0;
}
