---
name: commercial-audit
description: 商业核验默认技能。所有开发任务开工/交稿/提交前自动用：代码库字体图片图标音频数据集生图商标逐项核授权证据原件，工具扫描+人工核例外，拿不出证据=FAIL，空架子厚度撑不起价格=FAIL。
---
# 商业核验 · 默认硬闸
来源：GitHub核查2026-12-27。rseng-license-compliance（fdiblen/rseng-agent-skills，MIT/CC-BY-4.0，references/留原文+LICENSE）；ScanCode Toolkit（aboutcode-org，Apache-2.0，2400+许可证文件级检测）；OSS Review Toolkit（Apache-2.0，依赖政策流水线）；REUSE（fsfe，GPL-3.0工具本身不进包）；pip-licenses（MIT）。商业工具FOSSA/BlackDuck不用（付费）。
## 流程（缺一FAIL）
1. 清单：全部第三方（代码/库/字体/图片/图标/音频/数据集/题库/生图/商标）逐项登记来源链接版本用途。
2. 证据原件：每项附LICENSE原文或授权页截图+链接；只有结论无原件=FAIL；MIT/Apache必须核例外（第三方代码/独立素材/随包字体各算各的，第三方动效库定版只借手感素材全换）。
3. 工具扫描：~/workspace/tools/commercial-audit/scan.sh <项目目录> 输出inventory（pip-licenses/reuse/文件级LICENSE grep/字体图片音频清单）；深扫用ScanCode（pip scancode-toolkit或Docker ghcr.io/aboutcode-org/scancode.io）。
4. 分类裁决：可用（MIT/Apache/BSD/ISC/CC0/CC-BY留声明）/有义务（LGPL/MPL/CC-BY-SA逐项核）/禁用（GPL/AGPL/CC-BY-NC/SSPL/BSL/无许可证/爬取/商业字体打包/影视动漫形象/大厂商标logo）。
5. 生图：登记模型+商用条款+生成记录；字体：逐个授权拿不准换开源或自设计；内容：公版或原创，题库真题原文禁抄。
6. 厚度对价：内容实数表对价格，空架子=FAIL。
7. 落地：THIRD_PARTY_LICENSES.md+APP致谢许可证页截图进证据包；互联审计按此审，缺证据整包FAIL。
