//These are bubbles you want to avoid, they take away 1 life
class DarkBubble {
  PVector position;
  PVector velocity;
  PVector acceleration; 
  
  float radius;
  color bubbleColour;
  int spawnTime;
  int lifespan; 
  
  DarkBubble() {
    radius = random(30, 40);
    float x = random(radius + 20, width - radius - 20);
    float y = random(height * 0.45, height - radius - 20);
    
    position = new PVector(x, y);
    velocity = new PVector(random(-1.4, 1.4), random(-0.6, -1.6));
    acceleration = new PVector(0, -0.2);
    
    bubbleColour = color(20, 20, 20);
    spawnTime = millis();
    lifespan = 3500;
  }
  void update() {//sets up the bubble movement
    acceleration.x = random(-0.05, 0.05);
    velocity.add(acceleration);
    velocity.limit(3.0);
    position.add(velocity);
    
    if (position.x - radius < 0) {
      position.x = radius;
      velocity.x *= -1;
    }
    else if (position.x + radius > width) {
       position.x = width - radius;
      velocity.x *= -1;
    }
      if (position.y - radius < 70) {
      position.y = 70 + radius;
      velocity.y *= -0.8;
    } 
    else if (position.y + radius > height) {
      position.y = height - radius;
      velocity.y *= -0.8;
    }
  }

  void display() {//draw dark bubble
    fill(bubbleColour);
    stroke(220, 90, 90);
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
