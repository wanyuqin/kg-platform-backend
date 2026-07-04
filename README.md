# kg-platform-backend

知识管理平台后端：FastAPI Gateway（`/v1/*`）+ 控制台 API（`/api/*`）+ 流水线 + scheduler。

配套前端仓库：[kg-platform-frontend](https://github.com/wanyuqin/kg-platform-frontend)

## 本地启动

```bash
# 1. 中间件（PG :5433 + Redis :6379 + OpenViking :1933）
cp openviking/ov.conf.example openviking/ov.conf   # 填入模型配置
docker compose -f docker-compose.dev.yml up -d

# 2. 后端
cp .env.example .env
uv sync
uv run alembic upgrade head
uv run uvicorn app.main:app --reload --port 8000
# 可选：uv run python -m app.scheduler.main
```

验证：`curl http://localhost:8000/healthz` · 接口文档 http://localhost:8000/docs

## 测试

```bash
uv run pytest
```

设计文档与 ADR 见 [doc/](doc/README.md)。
