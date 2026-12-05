# 封存文件

這裡的文件描述的是**已取消的架構**，只保留作歷史參考，內容不再維護，也不代表目前的 App 行為。

2026-12-05（Phase 7）起，專案改為原生 App（iOS 為主，另含 iPadOS、macOS、Android、Windows）：

- 取消 Flutter Web 版
- 移除端上 LLM（llama.cpp／Gemma）與遠端 LLM

現況請看 [../native_app_plan.md](../native_app_plan.md) 與根目錄的 [README.md](../../README.md)。

| 文件 | 封存原因 |
|------|----------|
| `deployment.md` | Web 版部署（Vercel／GitHub Pages）已取消 |
| `quick-start-*.md`（14 種語系） | 以瀏覽器開啟網頁版為前提，並提到 LLM 報告 |
| `faq-en.md`、`troubleshooting-en.md` | 以網頁版與瀏覽器問題為主 |
| `TRANSLATION-PLAN.md`、`MULTILINGUAL_BATCH_GENERATION.sh` | 上述使用指南的翻譯計畫與產生腳本 |
| `llm_platform.md`、`llm_platform_setup.md`、`llm_model_hosting.md` | 端上 LLM（llama.cpp／Gemma）已移除 |
| `remote_llm_setup.md` | 遠端 LLM API 已移除（App Store 準則 5.1.2(i)） |
| `model_integration_testing.md` | 以 Web 開發伺服器與 LLM 模型為測試對象 |

使用指南日後若要重寫，應以原生 App 的操作流程為準，並放回 `docs/`。
