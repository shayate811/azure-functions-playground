# Azure Functions Playground

AzureとTerraformを用いたクラウドネイティブアーキテクチャの学習・検証用リポジトリ。

最小構成のサーバーレスアプリケーションから始め、段階的に分散システムの設計・実装・運用を検証する。

## Objectives

- Azureのリソース構造と認証・認可の理解
- TerraformによるInfrastructure as Codeの習得
- サーバーレスアーキテクチャの構築
- 分散システムにおける設計上のトレードオフの検証

## Technology Stack

- Microsoft Azure
- Terraform
- Python
- Azure CLI
- Azure Functions Core Tools

## Roadmap

### v0.1 — Hello World

- [x] ローカル開発環境の構築
- [x] Azure認証・Subscription設定
- [x] Terraform Provider設定
- [x] Resource Group
- [x] Storage Account
- [x] Blob Container
- [ ] Flex Consumption Plan
- [ ] Function App
- [ ] HTTP Triggerの実装
- [ ] アプリケーションのデプロイ
- [ ] 動作確認

### v0.2 — Asynchronous Processing

- [ ] Azure Service Bus
- [ ] Producer / Consumer
- [ ] ジョブの状態管理
- [ ] 非同期API

### v0.3 — Resilience

- [ ] Retry / Timeout
- [ ] Dead Letter Queue
- [ ] 冪等性
- [ ] 障害注入・復旧検証

### v0.4 — Security & Networking

- [ ] Microsoft Entra ID
- [ ] Managed Identity
- [ ] RBAC
- [ ] VNet / Subnet / NSG
- [ ] Private Endpoint

### v0.5 — Observability

- [ ] Application Insights
- [ ] OpenTelemetry
- [ ] 分散トレーシング
- [ ] 構造化ログ
- [ ] メトリクス・アラート

### v0.6 — CI/CD

- [ ] GitHub Actions
- [ ] Terraform Remote State
- [ ] OIDCによる認証
- [ ] インフラ・アプリケーションのデプロイ自動化

## Design Principles

- Start Small
- Infrastructure as Code
- Security by Design
- Observability
- YAGNI

技術の採用自体を目的とせず、設計判断の背景とトレードオフを理解する。

## Infrastructure Lifecycle

構築：

```bash
cd infra
terraform init
terraform plan
terraform apply
```

削除：

```bash
terraform plan -destroy
terraform destroy
```
