FROM codercom/code-server:latest
RUN sudo apt-get update && \
    sudo apt-get install -y --no-install-recommends g++ gcc gdb make python3 time valgrind vim && \
    sudo apt-get autoremove --purge -y && \
    sudo rm -rf /var/lib/apt/lists/*
