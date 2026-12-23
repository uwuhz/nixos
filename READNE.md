NixOS + Home Manager + Niri + Noctalia

系统构建完整流程
cd ~/nixos
git status --short # 查看仓库改动 
git add .或git add -A # 添加新文件到Git
sudo nixos-rebuild switch --flake ~/nixos#nixos #构建系统
niri msg action load-config-file # 手动重载 Niri 配置
git status --short # 确认没有遗漏
git add -A #
git commit -m "描述改动"
git push origin main

清理代际
sudo nixos-rebuild list-generations # 查看现有代际
sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations # 代际编号
sudo /nix/var/nix/profiles/system/bin/switch-to-configuration boot # 刷新启动项
nix-collect-garbage -d # 执行垃圾回收

# 清空回收站中的文件和元数据
rm -rf ~/.local/share/Trash/files/*
rm -rf ~/.local/share/Trash/info/*
