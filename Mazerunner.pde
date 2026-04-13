import java.util.HashSet;
Maze maze;
boolean generated = false;
Sprite runner;
Cell goal;
int cellSize = 50;
boolean resetting = false;
int timeout = 0;

HashSet<Cell> visitedCells = new HashSet<Cell>();

    void setup() {
    size(900, 900);
    frameRate(60);
    reset();
    }

    void draw() {
        if (resetting && millis() - timeout < 1000) {
            return;
        }
        if (generated && millis() - timeout < 100) {
            return;
        }
        

        updateMaze();
        
        goal.highlightPink();
        
        updateRunner();
        updateVictoryMessage();

        if (resetting && millis() - timeout >= 1000) {
            resetting = false;
            reset();
        }
        timeout = millis();
    }



    void updateMaze() {
        generated = maze.generated = maze.generateMaze();
        maze.display();
        if (!generated) {
            maze.current.highlight();
            maze.next.highlight();
        }
    }

    void updateRunner() {
        if (generated) {
            runner.move(maze);
            if (runner.currentCell.isGoal) {
                runner.reachGoal();
            }
            runner.display(cellSize);
        }
    }

    void updateVictoryMessage() {
        if (runner.reachedGoal) {
            resetting = true;
            textSize(32);
            fill(255, 60, 0);
            textAlign(CENTER, CENTER);
            text("Goal Reached!", width/2, height/2);
        }
    }

    void reset() {
        background(0);
        maze = new Maze(width, cellSize);
        runner = new Sprite(0, 0 , cellSize/2, color(255, 0, 0), maze.grid);
        goal = maze.grid[maze.cols - 1][maze.rows - 1];
        goal.setGoal();
        visitedCells.clear();
        visitedCells.add(maze.grid[0][0]);
    }

    void drawMaze() {
        generated = maze.generateMaze();
        maze.display();
        if (!generated) {
            maze.current.highlight();
            maze.next.highlight();
        }
}