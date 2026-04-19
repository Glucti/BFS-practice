const moves = [
  [-2, 1], [-2, -1],
  [ 2, 1], [ 2, -1],
  [-1, 2], [-1, -2],
  [1, -2], [ 1,  2]
];

const N = 6;
const board = [];

for (let i = 0; i < N; i++) {
  board[i] = new Array(N).fill(0);
}

let search = function(row, col, move_num) {

  board[row][col] = move_num;

  if (move_num == N * N) {
    return true;
  }

  for (const [rm, cm] of moves) {
    const new_row = row + rm;
    const new_col = col + cm;

    const in_bounds = new_row >= 0 && new_row < N && new_col >= 0 && new_col < N;
    const is_empty = board[new_row]?.[new_col] === 0;

    if (in_bounds && is_empty) {
      if (search(new_row, new_col, move_num + 1)) {
	return true;
      }
    }
  }

  board[row][col] = 0;
  return false;
}

const result = search(0, 0, 1);

board.forEach(row => console.log(row.join("	")))






















