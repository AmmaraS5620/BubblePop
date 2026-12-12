//These bubbles give 2 points
class GoldBubble {
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  float radius;
  color bubbleColour;
  int spawnTime;
  int lifespan;
  
  GoldBubble() { //setting up the constructor for the bubble
    radius = random(30, 40);
    float x = random(radius + 20, width - radius - 20);
    float y = random(height * 0.45, height - radius - 20);
    
    position = new PVector(x, y);
    velocity = new PVector(random(-1.5, 1.5), random(0.8, -1.8));
    acceleration = new PVector (0, 0.05);
    
    bubbleColour = color(232, 224, 139);
    spawnTime = millis();
    lifespan = 3200;
  }
  
  void update() {//this portion is for setting  up the bubbles movement
    acceleration.x = random(-0.05, 0.05);
    velocity.add(acceleration);
    velocity.limit(3.0);
    position.add(velocity);
    
    if (position.x - radius < 0) {
      position.x = radius;
      velocity.x *= -1;
    }
    else if (position.x + radius > width) {
      position.x = width - radius; velocity.x *= -1;
    }
    if (position.y - radius < 70) { 
      position.y = 70 + radius;
      velocity.y *= -0.08;
    }
    else if (position.y + radius > height) {
      position.y = height - radius;
      velocity.y *= -0.8;
    }
  }
  
  void display() {//creates the drawing of the bubbles
    fill(bubbleColour, 210);
    stroke(255, 240, 150);
    strokeWeight(2);
    ellipse(position.x, position.y, radius * 2, radius * 2);
  }
  
  boolean isExpired() {
    return millis() - spawnTime >= lifespan;
  }
  
  boolean isClicked(float mx, float my) {
    return dist(mx, my, position.x, position.y) <= radius;
  }
}
