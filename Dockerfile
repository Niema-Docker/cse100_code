FROM codercom/code-server:latest
RUN sudo apt-get update && \
    # install dependencies
    sudo apt-get install -y --no-install-recommends g++ gcc gdb make python3 time valgrind vim && \

    # configure VS Code (disable AI features and Workspace Trust)
    mkdir -p /home/coder/.local/share/code-server/User && \
    echo '{"chat.disableAIFeatures": true, "chat.commandCenter.enabled": false, "workbench.settings.showAISearchToggle": false, "workbench.secondarySideBar.defaultVisibility": "hidden", "security.workspace.trust.enabled": false}' > /home/coder/.local/share/code-server/User/settings.json && \

    # clean things up
    sudo apt-get autoremove --purge -y && \
    sudo rm -rf /var/lib/apt/lists/*
