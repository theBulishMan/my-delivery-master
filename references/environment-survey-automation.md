# 环境调查自动化指引（可选增强）

目标：减少手工填写偏差，优先用命令采集环境信息。

## 启用条件
- Route Result = B 或 C
- Complexity = Standard 或 Strict
- 或用户要求硬件/运行时精确报告

## 建议采集项
- OS/内核
- CPU 型号与核心数
- GPU 型号与显存
- 内存与磁盘可用空间
- 关键运行时版本（node/python/java 等）

## 命令示例（按系统选择）
- macOS：`sw_vers`、`sysctl -n machdep.cpu.brand_string`、`system_profiler SPDisplaysDataType`
- Linux：`uname -a`、`lscpu`、`nvidia-smi`、`free -h`、`df -h`

## 输出要求
- 采集结果写入环境调查模板。
- 记录采集时间与命令来源。
- 采集失败时回退为手工填写并标注不确定项。
