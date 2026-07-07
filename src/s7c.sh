bin="../bin"
lib="-l parse_argv"
prg="archiver7"
src="main"

s7c -O3 -oc3 -w0 $lib $src.sd7
mkdir -p $bin ; mv $src $bin/$prg
