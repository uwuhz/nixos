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

重装系统后恢复密钥
1、mkdir -p ~/.ssh
chmod 700 ~/.ssh
2、cp /mnt/data2/ssh-backup/id_ed25519 \ #这里的data2视实际盘符而定
   /mnt/data2/ssh-backup/id_ed25519.pub \
   /mnt/data2/ssh-backup/known_hosts \
   ~/.ssh/
3、chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
chmod 600 ~/.ssh/known_hosts
4、ls -la ~/.ssh/
5、ssh -T git@github.com #首次可能需要输入私钥的 passphrase（口令）
6、echo "$SSH_AUTH_SOCK"
ssh-add -l #正常显示/run/user/1000/gcr/ssh
7、git clone git@github.com:uwuhz/nixos.git ~/nixos #克隆NixOS配置仓库

steam移除不需要的游戏：
帮助-客服-输入游戏名字，有移除选项

查看密码
age -d -i ~/.ssh/id_ed25519_age /home/user/nixos/secrets/firefox-master.age
age -d -i ~/.ssh/id_ed25519_age /home/user/nixos/secrets/thunderbird-master.age