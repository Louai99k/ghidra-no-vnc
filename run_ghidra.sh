#!/bin/bash
export DISPLAY=:1
export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH
export LD_LIBRARY_PATH=""
export HOME=/home/ghidra

mkdir -p $HOME/.ghidra

echo "Starting Ghidra..."

/ghidra/ghidraRun > /tmp/ghidra.log 2>&1

echo "ghidraRun script returned. Waiting for Java process..."