# 🔥 devops-prometheus — Prometheus Metrics Execution Repository

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Learning Hub](https://img.shields.io/badge/DevOps-Learning%20Hub-blue.svg)](https://github.com/shubhu-io/devops-learning)

Production Prometheus metrics collection and alerting setup covering `prometheus.yml` configuration, alerting rules, Node Exporter, and config validation scripts.

---

## ⚡ Quick Start

```bash
git clone https://github.com/shubhu-io/devops-prometheus.git
cd devops-prometheus
chmod +x setup.sh
./setup.sh          # Installs Prometheus + Node Exporter
```

Access Prometheus UI at: `http://YOUR_SERVER_IP:9090`

---

## 📂 Repository Structure

```
devops-prometheus/
├── setup.sh                         # Prometheus + Node Exporter installer
├── uninstall.sh                     # Remove Prometheus
├── scripts/
│   └── validate-config.sh           # Validate prometheus.yml with promtool
└── config/
    ├── prometheus.yml               # Main Prometheus scrape configuration
    └── alert-rules.yml             # Alerting rules (CPU, memory, disk, service down)
```

---

## 🛠️ Scripts & Config Reference

| File | Description |
|------|-------------|
| `config/prometheus.yml` | Scrape intervals, job targets (Node Exporter, K8s, app metrics) |
| `config/alert-rules.yml` | Alerts for CPU > 80%, memory < 10%, instance down, disk > 85% |
| `scripts/validate-config.sh` | Run `promtool check config` + `check rules` |

---

## 📊 Useful PromQL Queries

```promql
# CPU usage %
100 - (avg by (instance) (irate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)

# Memory available
node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes * 100

# Disk usage %
(node_filesystem_size_bytes - node_filesystem_free_bytes) / node_filesystem_size_bytes * 100

# HTTP request rate
rate(http_requests_total[5m])

# Service up/down
up{job="node-exporter"}
```

---

## 📚 Learning Hub

For Prometheus architecture, PromQL, recording rules, and monitoring theory, visit the [DevOps Learning Hub](https://github.com/shubhu-io/devops-learning).

---

## 📄 License

Licensed under [MIT](LICENSE).
