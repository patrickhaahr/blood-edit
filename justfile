default:
    @just --list

check:
    blood check
    blood lint --fix src/*.blood
    blood lint src/*.blood
    blood test
    just build

test-one name:
    blood test -k "{{name}}" --show-output

build:
    blood build blood_edit.main -o out/blood-edit
