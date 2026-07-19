all: check test

check:
	v fmt -w .
	v vet .

test:
	v -enable-globals test .

clean:
	rm -rf *_test *.dSYM
