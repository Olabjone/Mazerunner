import java.util.LinkedList;
class Maze {

    int cols;
    int rows;
    int cellSize;
    Cell[][] grid;
    boolean generated = false;
    LinkedList<Cell> frontierCells;
    Cell current;
    Cell next;

    Maze(int size, int cellSize) {
        this.cellSize = cellSize;
        this.cols = size / cellSize;
        this.rows = size / cellSize;

        grid = new Cell[cols][rows];

        for (int x = 0; x < cols; x++) {
        for (int y = 0; y < rows; y++) {
            grid[x][y] = new Cell(x, y, cellSize);
        }
        }
        Cell start = grid[0][0];
        start.visited = true;
        frontierCells = new LinkedList<Cell>();
        addFrontier(start);
    }

    ArrayList<Cell> getConnectingNeighbors(Cell cell) {
        ArrayList<Cell> neighbors = new ArrayList<Cell>();

        int x = cell.x;
        int y = cell.y;

        if (!cell.topWall && y > 0) neighbors.add(grid[x][y - 1]);
        if (!cell.rightWall && x < cols - 1) neighbors.add(grid[x + 1][y]);
        if (!cell.bottomWall && y < rows - 1) neighbors.add(grid[x][y + 1]);
        if (!cell.leftWall && x > 0) neighbors.add(grid[x - 1][y]);

        return neighbors;
    }

    void addFrontier(Cell cell) {
        int x = cell.x;
        int y = cell.y;

        if (x > 0 && !grid[x-1][y].visited && !frontierCells.contains(grid[x-1][y])) frontierCells.add(grid[x-1][y]);
        if (x < cols - 1 && !grid[x + 1][y].visited && !frontierCells.contains(grid[x + 1][y])) frontierCells.add(grid[x + 1][y]);
        if (y > 0 && !grid[x][y - 1].visited && !frontierCells.contains(grid[x][y - 1])) frontierCells.add(grid[x][y - 1]);
        if (y < rows - 1 && !grid[x][y + 1].visited && !frontierCells.contains(grid[x][y + 1])) frontierCells.add(grid[x][y + 1]);
    }

    Cell takeRandomFrontier() {
        if (frontierCells.size() == 0) return null;
        return frontierCells.remove((int) random(frontierCells.size()));
    }
    boolean generateMaze() {
        if (generated) return true;

        current = takeRandomFrontier();
        if (current == null) {
            generated = true;
            return true;
        }

        Cell neighbor = getVisitedNeighbor(current);

        if (neighbor != null) {
            current.visited = true;
            next = neighbor;
            removeWalls(current, neighbor);
            addFrontier(current);
        }
        
        return false;

    }
    Cell getVisitedNeighbor(Cell cell) {
        ArrayList<Cell> neighbors = new ArrayList<Cell>();

        int x = cell.x;
        int y = cell.y;

        if (y > 0 && grid[x][y - 1].visited) neighbors.add(grid[x][y - 1]);
        if (x < cols - 1 && grid[x + 1][y].visited) neighbors.add(grid[x + 1][y]);
        if (y < rows - 1 && grid[x][y + 1].visited) neighbors.add(grid[x][y + 1]);
        if (x > 0 && grid[x - 1][y].visited) neighbors.add(grid[x - 1][y]);

        if (neighbors.size() == 0) return null;
        return neighbors.get((int) random(neighbors.size()));
    }
    void removeWalls(Cell a, Cell b) {
        int x = a.x - b.x;
        if (x == 1) {
            a.leftWall = false;
            b.rightWall = false;
        } else if (x == -1) {
            a.rightWall = false;
            b.leftWall = false;
        }

        int y = a.y - b.y;
        if (y == 1) {
            a.topWall = false;
            b.bottomWall = false;
        } else if (y == -1) {
            a.bottomWall = false;
            b.topWall = false;
        }
    }

    void display() {
        for (int x = 0; x < cols; x++) {
        for (int y = 0; y < rows; y++) {
            grid[x][y].display();
        }
        }
    }
    }