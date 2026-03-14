CXX      = g++
CXXFLAGS = -std=c++11 -O3 -Wall -Wextra
TARGET   = NanoChessTurbo
SRC      = NanoChessTurbo.cpp

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) -o $@ $<

clean:
	rm -f $(TARGET) $(TARGET).exe
