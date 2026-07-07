# Build Seed7

git clone https://github.com/ThomasMertes/seed7.git
cd seed7/src
make clean
make depend
make
make s7c
make test
make utils
sudo make install
