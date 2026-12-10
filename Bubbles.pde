//These are the bubbles you want to pop to earn 1 point
class NormalBubble {
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  float radius;
  color bubbleColour;
  int spawnTime;
  int lifespan;

NormalBubble() {
  radius = random(30, 50);
  float x = random(radius + 20, width - radius - 20);
  float y = random(height * 0.45, height - radius - 20);
  
  position = new PVector(x, y);
  velocity = new PVector(random(-1.2, 1.2), random(0.5, -1.4));
  acceleration = new PVector(0, -0.02);
  
  bubbleColour = color(187, 211, 255);
  spawnTime = millis();
  lifespan = 3200; //3 second spawn time before a bubbles disappears
}
  void update() {
    velocity.add(acceleration);
    velocity.limit(3.5);
    position.add(velocity);
    
    if (position.x - radius < 0) {
      position.x = radius;
      velocity.x *= -1;
    }
    else if (position.x + radius > width) {
      position.x = width - radius;
      velocity.x *= -1;
    }
    if (position.y - radius < 68) {
      position.y = 68 + radius;
      velocity.y *= -0.8;
    }
    else if (position.y + radius > height) {
      position.y = height - radius;
      velocity.y *= -0.8;
    }
  }
  
  void display() {

    //normal bubble 
    fill(bubbleColour, 155);
    stroke(255);
    ellipse(position.x, position.y, radius * 2, radius * 2);
    //bubble highlight
    fill(255, 255, 255, 110);
    ellipse(position.x - radius * 0.3, position.y - radius * 0.3, radius * 0.55, radius * 0.38);
  }
  boolean isClicked(float mx, float my) {
    return dist(mx, my, position.x, position.y) <= radius;
  }
  boolean isExpired() {
    return millis() - spawnTime >= lifespan;
  }
}
