# OpenUR Third-Party Dependencies Mirror (`openur-deps-mirror`)

本倉庫為 [OpenUR](https://github.com/ourmetas/OpenUR) 的**外部第三方依賴永久鏡像歸檔庫**，採用「**輕量 Git 清單 + GitHub Releases 附件存儲**」方案：
- **Git 倉庫本體**：僅保存 `README.md`、`SHA256SUMS.txt` 與發布腳本（不將幾百 MB 的壓縮包提交進 Git 歷史）。
- **GitHub Releases Assets**：存放通過 SHA-256 校驗的原始歸檔包（單檔上限 2 GB、免 `git-lfs` 客戶端、公網免費直連下載、100% 適配 CI/CD）。

## 快速上傳為 GitHub Release Assets

1. 確認本機已安裝並登入 GitHub CLI（`gh auth login`）。
2. 執行腳本將 `assets/` 下所有歸檔與 `SHA256SUMS.txt` 一次性發布為指定標籤的 Release：

```bash
./publish_release.sh v2026.12
```

3. 發布後即可透過以下永久直連 URL 在 `CMake` / `CI` 中無縫替換上游下載網址：
   `https://github.com/houston33853/openur-deps-mirror/releases/download/v2026.12/<filename>`

## 授權聲明（License）

- 本倉庫自身的腳本與清單（`README.md`、`publish_release.sh`、`SHA256SUMS.txt`）採用 **MIT License**（見 [LICENSE](LICENSE)）。
- 所有 **GitHub Releases 附件** 均為未經修改之上游原生歸檔包，各自保留並受其原始開源協議約束（例如 Google Filament / Cesium Native 為 Apache-2.0，RmlUi 為 MIT，FreeType 為 FTL / GPL-2.0）。
