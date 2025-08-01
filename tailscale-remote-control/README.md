# tailscale-remote-control

iCloudの所定の場所に特定のファイルが配置された際、
`Tailscale`をMacで起動する仕組み。

## make（.scptファイルの作成 ※`applescript`を更新したら実行）

```bash
# trigger_tailscale.scpt が生成される
tailscale-remote-control % make
```

## install

```bash
# tailsceledコマンドをsudo実行時にパスワード不要にする
tailscale-remote-control % bash setup-sudo-tailscale.bash
```

## memo

- iCloud上のパスを指定するとエラーでる？ので凍結
