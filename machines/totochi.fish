# totochi (2025-08-11)
# このPCの固有設定

# 例: このPCだけのPATH
# fish_add_path /specific/path/for/totochi

# 例: このPCだけの環境変数
# set -gx MACHINE_SPECIFIC_VAR value


# /mnt/box (Box Drive) が外れていたらシェル起動時に自動再マウント（chiikawa.fish と同じ）
# - fstab の元パス C:\Users\motoki\Box は C:\Users\enpla への junction 経由
# - /mnt/c/Users/.../Box 直読みは I/O error になるので drvfs で別マウントしている
if status is-interactive
    if not mountpoint -q /mnt/box
        if sudo mount /mnt/box 2>/dev/null
            echo "[info] /mnt/box を再マウントしました"
        else
            echo "[warn] /mnt/box をマウントできません (Box Drive が起動しているか確認)"
        end
    end
end
