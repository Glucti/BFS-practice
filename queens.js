const N = 4;

let board = [];

for (let i = 0; i < N; i++) {
  board[i] = new Array(N).fill(0);
}

let cols = new Set();
let diagLR = new Set();
let diagRL = new Set();

let solve = function(row) {
  if (row === N) return true;

  for (let col = 0; col < N; col++) {
    const safe = !cols.has(col) && !diagLR.has(row - col) && !diagRL.has(row + col);

    if (safe) {
      board[row][col] = 1;
      cols.add(col);
      diagLR.add(row - col);
      diagRL.add(row + col);

      if (solve(row + 1)) {
	return true;
      }

      board[row][col] = 0;
      cols.delete(col);
      diagLR.delete(row - col);
      diagRL.delete(row + col);
    }
  }
  return false;
}

let solved = solve(0);

board.forEach(row => console.log(row.join(" ")));

  
