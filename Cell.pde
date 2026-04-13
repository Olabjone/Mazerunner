class Cell {

    int x, y;
    int cellSize;

    boolean topWall = true;
    boolean rightWall = true;
    boolean bottomWall = true;
    boolean leftWall = true;

    boolean visited = false;
    boolean runned = false;
    boolean isGoal = false;

    Cell(int x, int y, int cellSize) {
        this.x = x;
        this.y = y;
        this.cellSize = cellSize;
    }

    void highlight() {
        int xPos = x * cellSize;
        int yPos = y * cellSize;

        noStroke();
        fill(255, 0, 0, 100);
        rect(xPos, yPos, cellSize, cellSize);
    }
    void highlightPink() {
        int xPos = x * cellSize;
        int yPos = y * cellSize;

        noStroke();
        fill(255, 0, 255, 100);
        rect(xPos, yPos, cellSize, cellSize);
    }

    void setGoal() {
        isGoal = true;
    }

    void display() {
        int xPos = x * cellSize;
        int yPos = y * cellSize;


        if (visited) {
            noStroke();
            fill(122, 180, 200);
            rect(xPos, yPos, cellSize, cellSize);
        }
        stroke(0);
        strokeWeight(2);

        if (topWall) line(xPos, yPos, xPos + cellSize, yPos);
        if (rightWall) line(xPos + cellSize, yPos, xPos + cellSize, yPos + cellSize);
        if (bottomWall) line(xPos, yPos + cellSize, xPos + cellSize, yPos + cellSize);
        if (leftWall) line(xPos, yPos, xPos, yPos + cellSize);
        }
}