# Leovim

- 备份你当前的 Neovim 文件：

    ```bash
    # 必须
    mv ~/.config/nvim{,.bak}

    # 可选但推荐
    mv ~/.local/share/nvim{,.bak}
    mv ~/.local/state/nvim{,.bak}
    mv ~/.cache/nvim{,.bak}
    ```

- 克隆本仓库：

    ```bash
    git clone https://github.com/leohe888/Leovim.git ~/.config/nvim
    ```

- 删除 .git 文件夹，以便添加到您自己的仓库：

    ```bash
    rm -rf ~/.config/nvim/.git
    ````

- 启动 Neovim：

    ```bash
    nvim
    ```

