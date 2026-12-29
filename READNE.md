NixOS + Home Manager + Niri + Noctalia

系统构建完整流程
cd ~/nixos
sudo nixos-rebuild switch --flake ~/nixos#nixos #构建系统
niri msg action load-config-file # 手动重载Niri配置
git status --short # 查看仓库改动
git add .
git commit -m "更新NixOS配置"
git push

清理代际
sudo nixos-rebuild list-generations # 查看现有代际
sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations # 代际编号
sudo /nix/var/nix/profiles/system/bin/switch-to-configuration boot # 刷新启动项
nix-collect-garbage -d # 执行垃圾回收

# 清空回收站中的文件和元数据
rm -rf ~/.local/share/Trash/files/*
rm -rf ~/.local/share/Trash/info/*

重装系统
git clone git@github.com:uwuhz/nixos.git ~/nixos #克隆NixOS配置仓库

steam移除不需要的游戏：
帮助-客服-输入游戏名字，有移除选项


