#!/bin/bash

OUTPUT=$("$PHP_BINARIES" -r '
echo 1;
foreach(["webrtc", "mongodb"] as $ext){
	if(!extension_loaded($ext)){
		fwrite(STDERR, "Missing required extension: $ext\n");
		exit(1);
	}
}
')

if [ "$OUTPUT" != "1" ]; then
	exit 1
fi

exit 0