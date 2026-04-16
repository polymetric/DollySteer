Eye e1, e2, e3, e4;

int dollyWidth = 80;
int dollyLength = 120;
int wheelSize = 20;
float targetX = 0;
float targetY = 0;
enum Mode {
  FRONT,
  REAR,
  CRAB,
  ROUNDIE
}

Mode mode = Mode.ROUNDIE;

void setup() {
  size(1920, 1080);
  noStroke();
  e1 = new Eye(width/2-dollyWidth/2, height/2-dollyLength/2);
  e2 = new Eye(width/2-dollyWidth/2, height/2+dollyLength/2);
  e3 = new Eye(width/2+dollyWidth/2, height/2-dollyLength/2);
  e4 = new Eye(width/2+dollyWidth/2, height/2+dollyLength/2);
}

void draw() {
  background(0);
  
  noStroke();
  // crab
  fill(255, 0, 0);
  rect(0, 0, width, e1.y);
  // roundie
  fill(0, 127, 0);
  rect(0, e1.y, width, dollyLength);
  
  targetX = map(mouseX, 0, width, -1, 1); //convert from screen space (0, width) to view space (-1, 1)
  if (mouseY > e1.y && mouseY < e2.y) {
    mode = Mode.ROUNDIE;
  } else if (mouseY > height/4 && mouseY < height/2) {
    mode = Mode.FRONT;
  } else if (mouseY > height/2 && mouseY < 3*height/4) {
    mode = Mode.REAR;
  } else {
    mode = Mode.CRAB;
  }
  if (targetX > 0) {
    targetX -= 1;
  } else {
    targetX += 1;
  }
  targetX *= -1;
  targetX = pow(targetX, 3);
  //targetX = tan(targetX);
  //targetX = .05/targetX;
  println(targetX);
  targetX = map(targetX, -1, 1, 0, width);
  fill(255);
  textSize(64);
  textAlign(CENTER);
  switch (mode) {
  case ROUNDIE:
    targetY = height/2;
    text("ROUNDIE", width/2, height/8);
    break;
  case FRONT:
    targetY = e2.y;
    text("FRONT", width/2, height/8);
    break;
  case REAR:
    targetY = e1.y;
    text("REAR", width/2, height/8);
    break;
  case CRAB:
    targetX = mouseX;
    targetY = height/2;
    text("CRAB", width/2, height/8);
    break;
  }
  stroke(255);
  strokeWeight(10);
  point(targetX, targetY);
  
  e1.update(mouseX, mouseY);
  e2.update(mouseX, mouseY);
  e3.update(mouseX, mouseY);
  e4.update(mouseX, mouseY);

  e1.display();
  e2.display();
  e3.display();
  e4.display();
}

class Eye {
  int x, y;
  float angle = 0.0;
  
  Eye(int tx, int ty) {
    x = tx;
    y = ty;
 }

  void update(int mx, int my) {
    if (mode == Mode.CRAB) {
      angle = map(mouseX, 0, width, -PI/2, PI/2);
    } else {
      angle = atan2(targetY-y, targetX-x);
    }
  }
  
  void display() {
    pushMatrix();
    translate(x, y);
    rotate(angle);
    stroke(255);
    strokeWeight(10);
    line(0, -wheelSize/2, 0, wheelSize/2);
    popMatrix();
  }
}
