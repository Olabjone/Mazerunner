class Sprite {
    int x, y;
    Cell startCell;
    Cell currentCell;
    int size;
    int col;
    ArrayList<Cell> options = new ArrayList<Cell>();
    boolean[][] seenCells;
    boolean reachedGoal = false;
    LinkedList<Cell> pathToGoal = new LinkedList<Cell>();

    Sprite(int x, int y, int size, int col, Cell[][] grid) {
        this.x = x;
        this.y = y;
        this.size = size;
        this.col = col;
        this.currentCell = grid[x][y];
        this.startCell = currentCell;


        seenCells = new boolean[grid.length][grid[0].length];
        for (int i = 0; i < grid.length; i++) {
            for (int j = 0; j < grid[0].length; j++) {
                seenCells[i][j] = false;
            }
        }
        seenCells[x][y] = true;
    }

    void display(int cellSize) {
        fill(col);
        ellipse(
        x * cellSize + cellSize/2,
        y * cellSize + cellSize/2,
        size,
        size
        );
        for (int i = 0; i < options.size(); i++) {
            noStroke();
            Cell option = options.get(i);
            fill(0, 200, 0, 200);
            rect(option.x * cellSize, option.y * cellSize, cellSize, cellSize);
        }
        for (int i = 0; i < seenCells.length; i++) {
            for (int j = 0; j < seenCells[0].length; j++) {
                if (seenCells[i][j]) {
                    noStroke();
                    fill(255, 255, 0, 100);
                    rect(i * cellSize, j * cellSize, cellSize, cellSize);
                }
            }
        }
        if (reachedGoal) {
            noStroke();
            fill(255, 0, 255, 150);
            for (Cell cell : pathToGoal) {
                rect(cell.x * cellSize, cell.y * cellSize, cellSize, cellSize);
            }
        }
    }

    ArrayList<Cell> findOptions(Maze maze) {
        options = maze.getConnectingNeighbors(currentCell);
        println("Options: " + options.size());
        for (int i = 0; i < options.size(); i++) {
            println("Option: " + options.get(i).x + ", " + options.get(i).y);
            Cell option = options.get(i);
            seenCells[option.x][option.y] = true;
        }
        return options;
    }

    Cell getNextMove(Maze maze) {
        if (reachedGoal) return currentCell;
        findOptions(maze);
        for (int i = 0; i < options.size(); i++) {
            Cell option = options.get(i);

            if (option.isGoal) {
                return option;
            }
        }
        if (options.size() == 0) return currentCell;
        return findClosestUnvisitedOption(maze);
        
    }
    
    Cell findClosestUnvisitedOption(Maze maze) {
        
        LinkedList<Cell> queue = new LinkedList<Cell>();
        HashSet<Cell> visited = new HashSet<Cell>();
        HashMap<Cell, Cell> parent = new HashMap<Cell, Cell>();

        queue.add(currentCell);
        visited.add(currentCell);

        Cell target = null;

        while (!queue.isEmpty()) {
            Cell cell = queue.poll();

            if (!seenCells[cell.x][cell.y]) {
                target = cell;
                break;
            }

            for (Cell neighbor : maze.getConnectingNeighbors(cell)) {
                if (!visited.contains(neighbor)) {
                    visited.add(neighbor);
                    queue.add(neighbor);
                    parent.put(neighbor, cell);
                }
            }
        }
        if (target == null) return options.get(0);

        LinkedList<Cell> path = new LinkedList<Cell>();
        Cell step = target;
        while (step != currentCell) {
            path.addFirst(step);
            step = parent.get(step);
        }
        return path.poll();
    }

    void reachGoal() {
        reachedGoal = true;
        pathToGoal = findPathToGoal(maze);
    }

    LinkedList<Cell> findPathToGoal(Maze maze) {
        LinkedList<Cell> queue = new LinkedList<Cell>();
        HashSet<Cell> visited = new HashSet<Cell>();
        HashMap<Cell, Cell> parent = new HashMap<Cell, Cell>();

        queue.add(startCell);
        visited.add(startCell);

        Cell target = null;

        while (!queue.isEmpty()) {
            Cell cell = queue.poll();

            if (cell.isGoal) {
                target = cell;
                break;
            }

            for (Cell neighbor : maze.getConnectingNeighbors(cell)) {
                if (!visited.contains(neighbor)) {
                    visited.add(neighbor);
                    queue.add(neighbor);
                    parent.put(neighbor, cell);
                }
            }
        }
        LinkedList<Cell> path = new LinkedList<Cell>();
        if (target == null) return path;

        Cell step = target;
        while (step != currentCell) {
            path.addFirst(step);
            step = parent.get(step);
        }
        return path;
    }


    Cell move(Maze maze) {
        if (options.size() == 0) {findOptions(maze);}
        Cell next = getNextMove(maze);
        x = next.x;
        y = next.y;
        currentCell = next;
        findOptions(maze);
        return currentCell;
    }
}