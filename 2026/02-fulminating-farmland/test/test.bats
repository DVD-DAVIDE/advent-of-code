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

@test "First: runs" {
	echo "" | first
}

@test "Second: runs" {
	echo "" | second
}

@test "First: examples correct" {
	run first <<< "roygbv"
	[ "$output" = "Travelled 11" ]

	run first <<< "vbgyor"
	[ "$output" = "Travelled 30" ]

	run first <<< "vvvvvv"
	[ "$output" = "Travelled 35" ]
}

@test "Second: examples correct" {
	run second <<< "vrvbvg"
	[ "$output" = "Travelled 33" ]

	run second <<< "groovyyoyo"
	[ "$output" = "Travelled 55" ]

	run second <<< "roygbvroygbvroygbv"
	[ "$output" = "Travelled 103" ]
}
