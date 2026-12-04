setup() {
    # load 'test_helper/bats-support/load'
    # load 'test_helper/bats-assert/load'
    # get the containing directory of this file
    # use $BATS_TEST_FILENAME instead of ${BASH_SOURCE[0]} or $0,
    # as those will point to the bats executable's location or the preprocessed file respectively
    DIR="$( cd "$( dirname "$BATS_TEST_FILENAME" )" >/dev/null 2>&1 && pwd )"
    # make executables in src/ visible to PATH
    PATH="$DIR/../build:$PATH"
}

# {{{ First Part

@test "First: runs" {
	echo "" | first
}

@test "First: examples - 1 square" {
	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#...#
.....
.....
.....
#...#
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "1 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
.#..#
.....
.....
.#..#
.....
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "1 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
.....
.....
.##..
.##..
.....
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "1 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#.###
.##.#
##.##
.#.#.
.##.#
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "1 squares" ]

}

@test "First: examples - 2 squares" {
	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#..#
.##.
.##.
#..#
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "2 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#...#
.....
..#.#
.....
#.#.#
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "2 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#...#..
.......
..#...#
.......
#...#..
.......
..#...#
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "2 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
.##..
.##.#
.....
#.##.
..##.
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "2 squares" ]

}

@test "First: examples - 5 squares" {
	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#.#.#
.....
#.#.#
.....
#.#.#
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "5 squares" ]
}

@test "First: examples - 30 squares" {
	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#####
#####
#####
#####
#####
EOF
	run first < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "30 squares" ]
}

# }}}

# {{{ Second Part
@test "Second: runs" {
	echo "" | second
}

@test "Second: examples - 1 square" {
	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#...#
.....
.....
.....
#...#
EOF
	run second < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "1 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
.#...
....#
.....
#....
...#.
EOF
	run second < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "1 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
..#..
.....
#...#
.....
..#..
EOF
	run second < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "1 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
....#..
.......
#......
.......
......#
.......
..#....
EOF
	run second < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "1 squares" ]

}

@test "Second: examples - 6 squares" {
	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#..#..#
.......
.......
#..#..#
.......
.......
#..#..#
EOF
	run second < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "6 squares" ]

	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
EOF
	run second < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "6 squares" ]
}

@test "Second: examples - 5 squares" {
	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#.###
.##.#
##.##
.#.#.
.##.#
EOF
	run second < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "5 squares" ]
}

@test "Second: examples - 196 squares" {
	cat > "$BATS_TEST_TMPDIR/input.txt" <<'EOF'
#######
#######
#######
#######
#######
#######
#######
EOF
	run second < "$BATS_TEST_TMPDIR/input.txt"

	[ "$status" -eq 0 ]
	[ "$output" = "196 squares" ]
}
# }}}
