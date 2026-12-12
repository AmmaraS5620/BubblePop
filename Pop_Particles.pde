//Fun pop animation :9
class PopParticle {
  PVector position;
  PVector velocity; 
  PVector acceleration;
  
  float size;
  float alpha;
  color particleColour;
  
  // for setting up the burst animation
  PopParticle(float x, float y, color c) { // This will make the particles match the bubbles colour
  position = new PVector(x, y);
  float angle = random(TWO_PI);
  float speed = random(1, 5); 
  velocity = new PVector(cos(angle) * speed, sin(angle) * speed);
  acceleration = new PVector(0, 0.1);
  
  size = random(1, 5);
  alpha = 255;
  particleColour = c;
  }
  void update() {// for making the particles disappear slowly
    velocity.add(acceleration);
    position.add(velocity);
    alpha -= 10;
  }
  
  void display() {
    noStroke();
    fill(particleColour, alpha);
    ellipse(position.x, position.y, size, size);
  }
  
  boolean isFinished() {
    return alpha <= 0;
  }
}
