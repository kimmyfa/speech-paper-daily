# 2026-12-04 语音论文速递

**共收录**: 13 篇 | **语音大模型**: 10 篇 | **语音前端**: 3 篇

> 目标日期 2026-12-04（北京时间）arXiv 语音相关论文共命中 13 篇（已剔除双耳渲染、文本到音频基准、听觉生物物理与音乐 QA 各 1 篇与全部替换投稿。）
> 以下是按评分排序的结果。

---
## 语音大模型

## [1] Heard but Not Spoken: Locating and Mitigating the Paralinguistic Bottleneck in Spoken Language Models

**arXiv ID**：2612.05670 | **方向**：语音大模型

**作者**：Hsiao-Ying Huang, Abdelrahman Mohamed, Hung-yi Lee

**机构**：国立台湾大学（NTU）

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05670 | **PDF**：https://arxiv.org/pdf/2612.05670.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
Spoken LM 在语音对话中常"听得懂却说不恰当"。本文把该失败拆解为感知、决策、实现三个环节，诊断出副语言信息在隐层可线性解码（第24层 macro AUC 0.798–0.991），但在语音生成末层坍缩、提示引导也无法修复，即瓶颈在"实现"。据此提出 Warning-Elicited DPO：用行为警示提示激化模型自身更优回复作为偏好对训练 Step-Audio2-mini，单轮推理即在 SpeechParaling-Bench 达 58.1% 胜率（基线 37.0%）、EchoMind 53.6%（基线 33.2%），且 VoiceBench 通用能力不降。

### 🔧 技术方案

**问题背景：** 现有 SLM 具备副语言感知能力，但生成响应时内容与语气均欠适配；此前工作未定位失败发生在哪个功能环节，也未区分"决策"与"实现"各自的缺陷，导致提示与训练手段收效有限。

**模型架构：** 骨干为 Step-Audio2-mini（音频-文本统一 LM，每解码层含七个线性投影）。诊断模块：对 51 组属性对比样本做隐层线性探针、显式识别测试与分通道余弦距离/KL 分离度测量。训练数据无现成可控语料，作者按 Emotion(8)/Attitude(6)/Age(4)/Sarcasm(2)/Gender(2) 五维构造 3038 条训练句（LLM 生成文本 + 指令 TTS 合成语音），另 97 条验证。

**核心创新：** (1) 三段式瓶颈诊断：发现文本通道分离度随层深上升（21.1→66.1）而语音通道坍缩（7.8→0.3×10⁻⁴），证明"实现"环节独立失效；警示提示可提升决策内容（2.42/3）却提不动语气投递（1.54/3）。(2) 自举式偏好数据构造：将开发集失败归纳为六种互斥失效机制形成行为警示准则，用 +Warn/+Warn+Plan rollout 生成 chosen、原始 prompt 生成 rejected，把提示增益蒸馏进权重。(3) 测试时单轮推理即超越两轮提示源：副语言对齐提升 +0.20/+0.13 而内容几乎持平，证明针对"投递"的改进无法由提示本身达成。

**训练策略：** 标准 DPO 损失，β=0.1，学习率 1e-6，LoRA rank 64/α=128 作用于每解码层全部七个线性投影，训练 1 epoch 共 379 步，无 dropout。chosen/rejected 均在 plain prompt 下打分，保证推理无额外开销。

### 📊 实验结果
**数据集**：自建 3038 句副语言可控语料；评测 SpeechParaling-Bench 与 EchoMind，gemini-3.1-pro 作 0–3 分制三维裁判，三种子平均，对照固定参考 gemini-2.5-flash-audio。

**主要指标**：
- SpeechParaling-Bench 总胜率：WE-DPO(Mixed) 58.1%，对比 Base 37.0%、最强 +Warn+Plan 提示 52.1%（+6.0）
- EchoMind 总胜率：53.6% vs Base 33.2%；WE-SFT 41.4%、WE-OPSD 40.5% 均不及其提示源
- 绝对分：副语言 1.45→1.92（SB）、0.88→1.36（EM）；语音通道有效 KL 0.335→0.461（×10⁻³）
- 通用能力：VoiceBench 66.14 vs 65.76；未见维度（非语言发声）+21.3
- 准则可迁移：+Warn 使 GLM-4-Voice、Kimi-Audio、Qwen2.5-Omni 提升 7.5–13.1 点

**是否开源**：论文未提供代码或 Demo 链接，未声明开源计划

### ⭐ 评分：8/10
评分理由：诊断部分层次清晰，用分离度度量把"感知-决策-实现"解耦，定位到以往被混为一谈的实现瓶颈，方法论价值高。训练方案简洁、可复现要素较全，单轮推理超越两轮提示、不伤通用能力、跨骨干与跨基准泛化均有数据支撑。不足在于后训练实验仅用 Step-Audio2-mini 一个骨干、语料为 TTS 合成、实现层诊断依赖分布度量而非声学直接验证，实验充分性距顶会最优尚有差距。

## [2] Long-Form Joint Speech and Gesture Synthesis from Text with Diffusion Forcing

**arXiv ID**：2612.05689 | **方向**：语音大模型

**作者**：Sen Yan, Éva Székely, Jonas Beskow, Gustav Eje Henter

**机构**：瑞典皇家理工学院（KTH）语音、音乐与听觉系

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05689 | **PDF**：https://arxiv.org/pdf/2612.05689.pdf | **代码**：暂无 | **Demo**：https://yansen0508.github.io/Mahjong-project-page/

### 📌 简介
KTH团队提出Mahjong，首个从文本直接联合生成长段落语音音频与3D手势的框架，解决现有SDG/TTSG方法只能生成短片段、分块续写易漂移且不连续的问题。方案为统一流匹配模型：Ph-DiT预测音素时长，MM-DiT以三段式Diffusion Forcing噪声调度实现稳定的逐块自回归生成，并可用约5秒参考数据克隆音色与手势风格。BEAT2上FGD达0.138（Gelina为2.833、DualTrack为6.889），WER 3.07，主观真实度Elo 1075接近动捕真值1103，36-145秒长链中质量指标保持稳定。

### 🔧 技术方案

**问题背景：** SDG与TTSG均以短片段为目标，分块续写易累积漂移、段间跳变；尚无工作实现文本驱动的长时程语音+3D手势联合生成。

**模型架构：** 总参约306.5M，两个联合训练的流匹配DiT。Ph-DiT（2层、hidden 256）在Box-Cox空间预测音素时长（≤384）；MM-DiT（12层、hidden 768、12头）维护语音流（512维Mimi连续latent，12.5Hz）与手势流（319维SMPL-H特征：52关节6D旋转+根部速度+脚部接触），每块含联合自注意力+音素交叉注意力+共享FFN；条件为124词表eSpeak-NG音素与192维ReDimNet-M嵌入。

**核心创新：** (1) 三段式Diffusion Forcing：训练窗含干净参考段（不计损失）、历史段（t_H以75%概率从U(0,0.25)采样、其余U(0,1)，段内跨模态共享噪声）与目标段（标准流匹配）；推理时历史重加噪至t_H=0.15后与新目标联合去噪，边界插入6个无文本junction帧（0.48s）。(2) 语音-手势双向联合建模：两模态经联合自注意力互相调节，交叉注意力共享音素，时间轴RoPE同步节奏。(3) 内嵌式CFG：按Improved MeanFlow直接预测引导后速度场，语音/手势逐样本独立采样ω~U(1,4)，推理无需额外前向。

**训练策略：** 两阶段：先在Seamless Interaction（2187.8小时、约80万段）训练，再混入BEAT2英语（14.5小时）微调；片段4-15秒（目标约10秒），质量过滤剔除22%-28%数据。损失为自适应加权联合损失+0.1时长损失，AdamW优化；时长自一致课程于步数45000/6000引入；有干净参考时说话人嵌入以0.775概率丢弃。推理Euler步数16/32、CFG语音6/手势2。

### 📊 实验结果
**数据集**：BEAT2英语（1093/106/265条录音）+ Seamless Interaction（测试139人，其中128人未见）

**主要指标**：
- FGD：0.138（conti），对比TTSG基线Gelina 2.833、DualTrack 6.889，及最优SDG SemanticGesticulator 0.473
- 语音：WER 3.07、NISQA 4.637、SpkSim 0.692（真值2.45/4.411/0.720）
- 主观：真实度Elo 1075（动捕1103、Seamless 1096），手势风格模仿偏好率0.728
- 段边界抖动PJ：0.127，去除junction帧则恶化至0.512
- 长时程：701条36-145秒生成链中WER、UTMOS、说话人相似度逐段稳定

**是否开源**：项目页含音频/视频Demo，代码暂未开源

### ⭐ 评分：8/10
评分理由：首次系统定义并解决文本驱动的长时程语音+手势联合生成，将Diffusion Forcing创造性移植到多模态流匹配，三段噪声调度与junction帧设计针对性强。评测覆盖9个SDG、2个TTSG基线及GENEA主观协议，未见说话人上的风格克隆可信。不足是学习率等训练细节披露不全、手势分布距离仍逊真值、时长低估与残余漂移待解。

## [3] TurnBench (v1) Can Be Solved Without Predicting Turn-Taking: Lessons for Turn-Taking Benchmarking

**arXiv ID**：arXiv:2612.05869 | **方向**：语音大模型

**作者**：Gabriel Skantze

**机构**：KTH Royal Institute of Technology（瑞典皇家理工学院）

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05869 | **PDF**：https://arxiv.org/pdf/2612.05869.pdf | **代码**：https://github.com/gabriel-skantze/turnbench-shortcuts | **Demo**：暂无

### 📌 简介
本文质疑语音对话轮次基准 TurnBench v1 的有效性：作者证明不用任何轮次预测模型，仅凭因果语音活动（VAD）规则即可在该基准上拿到接近满分的分数——在 FPR≤0.15 的约束下，纯规则在开发集留出评估中 eot 召回达 0.979、int 召回达 0.987，而真正的预测模型 VAP 仅分别为 0.838/0.965。论文剖析了 v1 计分的五个漏洞（反应式窗口、重复预测不罚、假阳上限、公开标签调阈、延迟不计分），提出以固定决策时刻、统一类别过滤、连续输出与 AUC 排序为核心的"决策点协议"。TurnBench 官方确认问题并将其采纳为 v2 评分方案。

### 🔧 技术方案

**问题背景：** TurnBench v1 以"限定误报上限内的召回率"排名轮次结束（eot）与打断（int）检测系统，但其窗口允许在对方开口后最长 3 秒内继续判分，且一个窗口内仅最早预测计分、负面区间内多次预测只算一次误报，等于接受"看到结果再补预测"。开发集 68% 的 eot 正例在说话人停止时对方已发声，反应式规则天然占优。

**模型架构：** 本文非模型论文而是评测审计。攻击系统为基于 Silero VAD v5（32ms 帧、因果二值化、可调滞回：起始阈值 0.3–0.8、hangover 0–0.4s）的因果规则族：eot 规则含静音超时（0.1–1.5s）、对方触发、回退超时（最长 3.0s）、重叠触发与话轮保持；int 规则为"听者发声达最小时长 0.1–2.0s"加间隙桥接与不应期。防守方为官方发布的 VAP 模型 50Hz 逐帧概率，规则与 VAP 取并集形成组合系统。

**核心创新：** (1) 系统枚举 v1 五类计分捷径并量化其贡献：最佳 eot 规则预测仅 14%、int 规则仅 5% 命中真实正例，其余靠反应与回退得分；0.15 的 FPR 上限本身是在公开标签上调出来的，奖励"贴着上限设工作点"。(2) 提出决策点协议四原则：在可观察锚点（说话人结束/听者起始）后固定偏移 d 处读取输出；两类样本用同一过滤条件（eot 要求双方至 t+d 静音，int 要求双方至 o+d 仍发声）；系统提交逐帧连续概率、测试决策点保密；以阈值无关的 AUC 为主指标、校准另以声明阈值下的平衡准确率衡量。(3) 揭示"更严格变体"仍有新捷径：干净轮末前 0.3s 无对方声音、而 46% 被计分的句中停顿有，故一个 VAD 门控可把 VAP 的 eot LWR 从 0.099 虚增到 0.202——这是类别选择伪影而非预测力提升。

**训练策略：** 无需训练。规则阈值在数据上网格搜索，以 200 次随机划分做留出验证区分样本内与泛化性能；决策点实验在 d∈{0, 200, 500}ms 下评测，eot+500ms 仅保留双方静音≥500ms 的 462 项。

### 📊 实验结果
**数据集**：TurnBench（Sesame 发布），154 段双通道录音棚双人对话约 30 小时，每通道 3 名标注员、边界容差 0.2s；开发集 7.3 小时（1904 eot 正例、347 int 正例）、测试集 22.9 小时。

**主要指标**：
- v1 计分（FPR≤0.15，留出规则）：eot 召回 0.979 / int 召回 0.987，逼近榜首 0.983/0.991；VAP 单独仅 0.838/0.965
- 规则加 VAP 后召回不变，但 eot 中位延迟从 633ms 降至 375ms，说明 VAP 的增益在时序而非命中
- 决策点协议（+200ms 留出 AUC）：VAP 0.80/0.76，概率 VAD 0.74/0.75，二值 VAD 0.63/0.57，时长基线 0.58/0.53——当前语音活动接近随机，VAP 仍最优，证明新协议恢复了区分度
- FPR≤0.08 严格档规则仍有 eot 0.965，捷径非阈值依赖

**是否开源**：分析代码开源 @ https://github.com/gabriel-skantze/turnbench-shortcuts；TurnBench v1/v2 代码在 https://github.com/SesameAILabs/turnbench，排行榜 https://turnbench.sesame.com/ 保留为 legacy 赛道并致谢本文。

### ⭐ 评分：8/10
评分理由：这是一篇高价值的基准审计工作：结论尖锐且可复现——不预测轮次即可刷满 TurnBench v1，五个漏洞均有量化证据，且直接推动官方采纳决策点协议升级为 v2，实用影响罕见地经由第三方确认。局限是单作者、仅评了 VAP 一个模型、结论限于开发集，标签记录"说话人做了什么"而非"可以何处结束"使 AUC 天花板未知。对做对话评测与全双工语音大模型的团队是必读的避坑文献。

## [4] Fast Training, Faster Inference: Mask-Driven Multi-Token Prediction for Speech LLMs

**arXiv ID**：2612.06192 | **方向**：语音大模型

**作者**：Haoning Xu, Zhaoqing Li, Shuang Liu, Huimeng Wang, Youjun Chen, Wenqian Cui, Jiajun Deng, Tianzi Wang, Wang Geng, Xiang Wen, Xunying Liu

**机构**：香港中文大学, 腾讯混元, 华为

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.06192 | **PDF**：https://arxiv.org/pdf/2612.06192.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
语音大模型的自回归解码逐 token 生成，推理延迟高；已有 MTP 方案（TiDAR、YLKF）需把训练序列扩为 2×/N+1×，训练开销大且推理依赖草稿-验证两阶段。本文提出 MSMTP：训练时把连续 N 个语音 token 原位替换为 mask token，序列长度保持 1×；推理时丢弃辅助头，仅用原生输出头对末尾追加的 K 个 mask 探针并行预测并直接提交至多 K+1 个 token，无验证阶段。VocalNet-8B 上 4 轮训练仅耗 116 GPU 小时（TiDAR 161、YLKF 467），WER 2.816%；CosyVoice 2 在 SEED-TTS 上端到端加速 1.71–1.77×，英文 WER 仅退化 0.25 个百分点。

### 🔧 技术方案

**问题背景：** 语音 codec token 序列长，AR 解码是 SLM 交互延迟主瓶颈；现有扩散式或扩展式 MTP 要么改写序列结构、抬高训练成本，要么仍需额外验证前向，收益被抵消。

**模型架构：** 在基础语音解码器上引入 Decoupled Head Routing：主头 W_real（由预训练 NTP 头初始化）负责真实 token 位置，辅助头 W_mask^n 负责 mask 位置，概率经 Softmax(W_mask^n·Norm(h)) 计算；块内 mask 可选双向注意，整体保持因果。

**核心创新：** (1) 原位掩码扩容：Dynamic Block Replacement 按全局比例 ρ 将连续 N token 块原位换成 [M]，绝对位置与序列长度不变，训练 FLOPs 大幅低于 2×/N+1× 扩展布局，且不破坏预训练位置先验。 (2) 免验证原生头推理：推理时辅助头全部弃用，K 个 mask 探针经同一 W_real 并行投影出 x_{t+2..t+K+1}，直接提交；每步删除 mask 条目的 KV cache（回滚），K=0 时同一 checkpoint 即退化为普通 AR。 (3) 训练目标与头分工解耦：L_Total = L_NTP + λ_MTP·L_MTP，消融显示改用共享原生头训练 WER 从 3.22% 恶化到 4.73%，推理端启用辅助头更劣化至 5.90%，证明"训掩分离"是必要设计。

**训练策略：** VocalNet-1B/8B 用 Voice-Assistant+Ultra-Chat 约 6000 小时、冻结 LLM 仅调 projector 与解码器，lr 2e-4、4 轮、N=5、ρ=30%、λ=0.1；CosyVoice 2/3（0.5B）与 Step-Audio 2 mini、GLM-4-Voice 在 LibriTTS 55 小时上 10 轮（LoRA rank 16/32）；8×A800 训练，H800/L20X 计时，BF16。

### 📊 实验结果
**数据集**：SEED-TTS（英/中）、LibriTTS、OpenAudioBench（2499 问）

**主要指标**：
- 训练效率：VocalNet-8B 4 轮 116.04 GPU 小时，较 TiDAR 省 28%、较 YLKF 省 75%，且 WER 最低（2.816% vs 3.012%/3.285%）
- 端到端加速：K=2 时 CosyVoice 2 英文 1.71×、中文 1.77×，CosyVoice 3 为 1.34/1.45×；talker 侧最高 2.57×（GLM-4-Voice）
- 质量代价：CV2 英文 WER 2.389→2.643%（+0.25pp）、中文 CER 1.330→1.429%；自然度 MOS 4.40–4.95/5
- 同宽度对比：3 token/步下 MSMTP 1.43 s/utt，快于 FlashTTS 1.87 s 与 PARD 系 1.47–2.51 s
- 消融：ρ=30%、N=5 最优；K=4 时 WER 升至 3.94%，外推能力有限
- 机制分析：MSMTP 对损坏历史保留 53% 干净准确率（扩展布局约 43%），跨模态注意比例 0.107 高于各基线

**是否开源**：暂无

### ⭐ 评分：8/10
评分理由：将 MTP 从"序列扩展+草稿验证"重构为原位掩码+原生头免验证提交，思路干净且训练/推理两端同时获益，在五个骨干上验证一致，机制分析深入，已被 AAAI 2027 接收。不足是 K 增大时质量退化明显（CV3 英文 K=2 WER 达 2.87%），缺客观一致性验证与开源发布，工程复现门槛偏高。

## [5] EduCS: A Mandarin-English Code-Switched Educational Corpus with IPA Annotations for Speech Generation

**arXiv ID**：2612.05123 | **方向**：语音大模型

**作者**：Chang Liu, Yuan-Jie Dong, Rui Song, Ya-Jun Hu, Lei Sun, Jian-Qing Gao

**机构**：iFLYTEK Research（合肥）

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05123 | **PDF**：https://arxiv.org/pdf/2612.05123.pdf | **代码**：暂无 | **Demo**：https://ryuclc.github.io/EduCS-demo/

### 📌 简介
针对LLM式TTS缺乏高质量中英码切换训练数据的问题，科大讯飞从真实双语课堂长录音构建1456.65小时教育语料EduCS：306,055条语句、21位说话人、码切换占比83.55%，并首创IPA音标注释维度（29,029条含119,510个IPA片段）。配套EduCS-eval与EduCS-eval-IPA两套生成评测集。微调CosyVoice3与dots.tts-soar后，码切换测试集WER从3.632%降至2.461%，IPA发音准确率由开源基线的13–25%跃升至87–93%。

### 🔧 技术方案

**问题背景：** 现有码切换语料（TALCS、CS-Dialogue）主要面向ASR，语句短、缺标点与音标注释；而双语教学要求单句内完成中文讲解、英文示例到IPA发音示范的自然切换，现有数据无法支撑生成模型学习过渡、停顿重音与准确音素发音。

**模型架构：** 资源型论文，不提出新模型，核心为EduCS-Pipe三段流水线：(1)预处理：长视频转24kHz单声道，Mel-Band RoFormer分离人声，MOSS-Transcribe-Diarize做说话人日志与转写，保留主说话人，停顿上限1秒合并，产出4–30秒语句；(2)上下文感知标注：Gemini 3.7 Flash以音频加同一录音全部前文转写为上下文逐条转写，区分英文词、逐字母拼读与音标示范；(3)ASR交叉过滤：FireRedASR2-AED独立转写，去除IPA/标点/空格并归一大小写后按r(u,v)=2M/(|u|+|v|)（SequenceMatcher匹配字符数）计算一致性，低于0.7的样本丢弃。

**核心创新：** (1)首个含IPA音标注释的码切换语料，音标以ASCII斜杠包裹，覆盖9.48%语句而TALCS为零，且保留真实口读形式与字母拼读大写。(2)标点反映语调停顿（逗号98.18%、句号88.86%、问号56.87%），契合生成模型韵律建模需求。(3)构造EduCS-eval（1,439条文英混测文本）与EduCS-eval-IPA（697条、1,252个IPA片段），给出码切换可懂度与自然度、发音准确性的公开评测口径。

**训练策略：** 分别全参数微调离散FSQ token的CosyVoice3与连续VAE表征的dots.tts-soar，训练1个epoch，学习率1e-5，每batch 0.5小时音频；时长对齐比较采用555小时EduCS-sub子集对照TALCS。

### 📊 实验结果
**数据集**：EduCS（1,456.65小时、306,055条、21人、DNSMOS 3.701）vs TALCS（555.93小时、DNSMOS 3.238）；外部测试用Seed-TTS-Eval。

**主要指标**：
- EduCS-eval WER：CosyVoice3官方3.632%，+TALCS 3.333%，+EduCS-sub 2.604%，全量2.461%；等时长对比优于TALCS 0.729个百分点
- SeedTTS-zh WER：1.222→1.105（全量EduCS），TALCS反而劣化至1.435
- IPA发音准确率（听测）：基线13–25%，CosyVoice3+EduCS为87%，dots.tts-soar+EduCS为93%
- MUSHRA主观（15人）：EduCS-sub偏好率59.07% vs TALCS 17.20%
- 短板：微调后SIM降至0.776，SeedTTS-en WER普遍升高

**是否开源**：demo、语料、评测集与模型见项目页 https://ryuclc.github.io/EduCS-demo/，许可证未声明。

### ⭐ 评分：7/10
评分理由：资源型论文按资源价值评。EduCS在时长规模（约TALCS的2.6倍）与标注维度（独有IPA与富标点）上同时补位，上下文感知LLM标注加ASR交叉过滤的流水线工程扎实可复用，等时长公平对比与主客观评测较充分，IPA准确率从13–25%升至87–93%直接证明数据价值。扣分点：仅21位说话人多样性不足，微调后相似度退化与英文泛化损失未解决，IPA评测缺自动化指标，语料许可不明。

## [6] Paxa PoopeyASR: A Syllable-Rate Speech Recognizer for Thai and English

**arXiv ID**：2612.05198 | **方向**：语音大模型

**作者**：Pakorn Nathong, Phatrasek Jirabovonvisut, Chompakorn Chaksangchaichot

**机构**：Paxa Labs, VISAI AI

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05198 | **PDF**：https://arxiv.org/pdf/2612.05198.pdf | **代码**：https://huggingface.co/paxalabs/paxa-poopeyasr-50m | **Demo**：暂无

### 📌 简介
泰语ASR目前被0.6B–1.7B多语言大模型主导，它们在公开泰语榜上精度不及百兆级FastConformer，且CPU推理慢一至两个数量级。本文提出50.5M参数的音节级识别器PoopeyASR：帧编码器以50Hz运行，大容量音节编码器只在约4.4Hz的音节率上计算，经无词表CTC解码输出泰文与拉丁文本。借助对Qwen3-ASR-1.7B的表示蒸馏、三阶段训练与GRPO强化，其泰语加权CER达13.33，优于所有开源模型（含337M OpenSpeech与1.7B Typhoon），计算量仅2.0 GFLOP/s，8线程CPU实时率161倍（int8达394倍）。

### 🔧 技术方案

**问题背景：** 大模型微调路线在泰语上精度与效率双输；50Hz帧率计算对信息密度有限的语音音节冗余，论文追求最小计算量与向大教师学习两条路径。

**模型架构：** 128维log-mel（100Hz）经两层stride卷积进入帧编码器F（8层Transformer、宽384、14.2M）产出50Hz帧状态；音节边界由phone CTC头（训练）或1.31M边界分类器（推理）判定；可学习注意力查询加时长嵌入将段内帧池化为音节向量；音节编码器G（10层、宽512、31.8M，占63%参数却仅14%计算）以约4.4Hz运行；2层字符解码器（宽256）将每个音节向量展开到多位置，以CTC写出泰文/拉丁。

**核心创新：** (1) 音节率计算分配：音节编码器只在边界处运行，相比12.5Hz方案省21%计算且指数更低；相比同规模帧率CTC，索引相对下降13.0%并省39%计算。(2) 自预测边界：phone头按泰语声调符与英语音节收尾规则预测边界，训练使用模型自身预测的边界，发布版边界分类器与phone头差距≤0.08 CER。(3) 早期限量蒸馏：线性头将学生对齐冻结Qwen3-ASR-1.7B教师的第8/16帧层与第24音节层表示（L1+余弦距离），仅前20000小时启用；50.5M学生（13.33）反超教师（22.86）及其微调版（19.32）。

**训练策略：** 单张RTX 5090三阶段共训164,609小时：主阶段41,753小时泰/英转写（公开+专有），前20000小时加蒸馏；finish阶段低学习率训精选子集；GRPO阶段每条采样8个转写、奖励为1减参考错误率、优势按条内归一化并冻结帧编码器。损失为字符+phone+音节+蒸馏四项，三阶段CER演进15.30→13.85→13.38。

### 📊 实验结果

**数据集**：泰语基准6组38,493条/31.76小时（加权），英语FLEURS/LibriSpeech/VoxPopuli，另含4,298行语码转换数据。

**主要指标**：
- 泰语加权CER：13.33，优于337M OpenSpeech（13.48）、114M FastConformer（16.61）与1.7B Qwen-ASR微调（19.32），比最强LLM基线少34倍参数领先6.0点
- 效率：2.0 GFLOP/s，8线程CPU 161倍实时（22.3秒/小时），int8达394倍；流式640ms块、单块延迟中位24ms，端点640–1280ms出终稿
- 英语WER：LibriSpeech clean 10.4/other 19.8，VoxPopuli 15.9；语码转换CER电视场景5.9
- 消融：去蒸馏索引19.9→19.7（相对1.2%）；流式CER 13.84

**是否开源**：权重（CC BY-SA 4.0）与推理代码（Apache-2.0）发布于HuggingFace

### ⭐ 评分：7/10
评分理由：音节率计算分配的设计优雅，且以对照实验量化了每一组件的贡献，为端侧低资源语言ASR给出"小模型+蒸馏+RL"的有效范式。局限在于部分训练数据专有不可复现、六个测试组中五个与训练语料重叠、基准由作者方维护且最强竞品作者即本文作者之一，英语能力仅属中游，故为高质量增量贡献而非突破。

## [7] Reveal Time Distribution Distillation: Accelerating Masked Diffusion Text to Speech

**arXiv ID**：2612.05282 | **方向**：语音大模型

**作者**：Akash Paswan, Srinivasan Umesh

**机构**：SPRING Lab, Indian Institute of Technology Madras

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05282 | **PDF**：https://arxiv.org/pdf/2612.05282.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
掩码离散扩散TTS少步推理存在不可逆承诺问题：每次call按置信度排序永久commit一批cell且不回头，砍步数使每组承诺更多、决策更早，质量崩塌（OmniVoice由32步WER 1.526%恶化到4步7.733%）。本文提出RTD：从教师32步轨迹提取每个cell的异步reveal时间与commit前软后验作为蒸馏目标，训练仅0.054%可训参数的LoRA学生。结果8步WER降至1.604%（保留3.36倍加速）、4步2.318%（5.82倍加速），且英语adapter可零微调迁移至Hindi与Tamil。

### 🔧 技术方案

**问题背景：** 连续流匹配TTS加速靠剪solver步数即可，而掩码离散解码器还必须决定"哪些类别预测已成熟可定稿"。commit数量由固定schedule aN(k)（shift参数δ=0.1）决定，减少N会放大每组承诺规模并提前不可逆决策，这是少步退化的根源，单纯减步无法解决。

**模型架构：** 基座为OmniVoice（613M参数、多语言多码本离散扩散TTS），声学表示为8×T的RVQ token矩阵。教师与学生共享冻结base权重；学生仅在最后8层Transformer的Q/V投影上加rank-8 LoRA，可训参数327,680。训练时每个stage从同一mask画布由frozen teacher做32-call rollout，记录每个masked cell的reveal call r_i及其commit前软后验；推理时教师完全移除，沿用原始置信排序、RVQ penalty、Gumbel扰动与t_shift=0.1，精确执行N=4/8个call。

**核心创新：** (1) 异步reveal-time目标：以cell特异的时间r_i取代全局统一步调，主损失用温度τ=2软化的reverse KL匹配教师软后验而非硬标签，让学生对难cell自然推迟决策；因初始教师分布等于学生分布，同状态蒸馏起初无梯度，恰使信号集中于真正需要改时序的cell。(2) 双损失约束：L_RT按码本加权求和，anchor损失L_A以T=1的初始教师后验限制漂移，总目标0.63·L_RT+0.10·L_A（λ=0.7、β=0.1），保证仅2000步更新下的稳定性。(3) 极低开销与跨语言可迁移：无需教师副本或多阶段训练，区别于consistency/progressive蒸馏，且仅50小时英语数据训练的adapter对Hindi/Tamil依然有效。

**训练策略：** LibriSpeech train-clean-100固定50小时子集；5×A6000、2000次BF16更新、batch预算2048 token、LoRA学习率2e-5；在disjoint dev-clean上选checkpoint；4-call与8-call adapter分别训练，比较取3个匹配推理种子均值。

### 📊 实验结果
**数据集**：LibriSpeech-PC test-clean（1,127对）、Seed-TTS-en（1,088对）；跨语言用IndicTestSets的Hindi/Tamil；ASR评测为Faster-Whisper large-v3与Indic-Conformer-600M，SIM用WavLM+ECAPA，UTMOS22

**主要指标**：
- LibriSpeech-PC WER：RTD-8为1.604%（OmniVoice-8为2.332%，改善0.73pp，逼近32步教师1.526%）；RTD-4为2.318%（OmniVoice-4为7.733%，改善5.42pp）
- Seed-TTS-en：RTD-8 WER 1.421%，四项英语指标全面优于MaskGCT与F5-TTS且RTF更低；RTD-4 WER 2.132%
- 加速与音质：8步/4步相对32步加速3.360倍/5.819倍；RTD-8 UTMOS恢复至4.254（教师4.291，裸OmniVoice-8仅4.123）
- 消融（Seed-TTS-en, 8-call）：硬标签微调反而恶化至2.281%，全局中位reveal时间（Global Future KD）1.662%，去anchor 1.482%，完整RTD 1.421%；机制上RTD对hard四分位cell的KL降幅13.40%（easy仅4.26%），证实收益集中在早期困难决策

**是否开源**：暂无（论文未提供代码或demo，仅附ASR模型与测试集外部链接）

### ⭐ 评分：7/10
评分理由：对掩码扩散"不可逆承诺"的问题切入精准，cell级异步reveal时间蒸馏思路新颖，hard标签vs软后验、全局vs cell特异时间、分层KL三组消融完整闭环了机制验证，5.8倍加速且几乎无损，工程价值明确。不足在于每配置仅一次训练、统计稳健性弱，未与consistency/progressive蒸馏正式对比，未开源，且结论限于50小时数据与OmniVoice单一基座。

## [8] Learning to Speak Before Learning to Read: Conversational Speech Pretraining for Text-to-Speech

**arXiv ID**：2612.05410 | **方向**：语音大模型

**作者**：Bagzhan Karl

**机构**：Manifestro

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05410 | **PDF**：https://arxiv.org/pdf/2612.05410.pdf | **代码**：https://github.com/Manifestro/caesura | **Demo**：https://manifestro.io/models/caesura

### 📌 简介
针对传统TTS训练语料以朗读式语音为主、缺乏真实对话的填充词、停顿与韵律节奏的问题，本文提出Caesura：先在约96k小时无标注对话语音的codec token上自监督预训练515M循环transformer，再以零初始化方式接入文本分支，在7053小时转录语音上微调，使"读"延续"说"的时序先验。实验显示预训练版较同预算从零训练版降低codebook 1-7声学损失0.86 nats，UTMOS提升约0.9（3.76对2.84），best-of-5 WER为0.016接近ElevenLabs eleven_v4（0.014），生成语速0.40秒/词与真实口语一致。

### 🔧 技术方案

**问题背景：** 朗读式语料使零样本TTS语调生硬、缺少对话节奏；现有语音预训练多面向理解任务或仍受文本监督约束，纯音频对话预训练能否直接惠及TTS生成此前缺乏受控验证。

**模型架构：** 语音表示取Mimi codec（24kHz、12.5帧/秒）前8个codebook，0号载内容、1-7号载声学细节并延迟一帧，每帧输入为8路embedding求和。515M主干为循环transformer：2层prelude+4层core×4次循环+2层coda（8个独立层、20次应用），宽2048，16头GQA（4 KV头），SwiGLU宽5632，RoPE与QK-norm；另用6层宽1024的深度transformer按序生成codebook 1-7。阅读阶段（621M）为前缀语言模型，序列为[语境轮][声音prompt][文本][目标语音]，文本用GPT-2 BPE（词表50257），可选2层音素编码器，损失为CE(codebook0)+0.15×ΣCE(codebook1-7)+1e-4 z-loss。

**核心创新：** (1) 会说再会读的curriculum：预训练完全不用文本，阅读阶段新增输入一律零初始化，微调从"说"的先验出发；与同预算从零模型对照验证增益。(2) 对话语境与声音prompt的前缀条件化：训练时对语境轮50%、prompt 25%随机丢弃，并对一半prompt做混响/噪声/带限/Opus压缩失真增强，提升克隆鲁棒性。(3) manner风格等级与推理引导：按逐字转录的填充词+重复密度分3级并以零初始化向量注入，推理采用u+g(c−u)引导（默认level1、g=3），使填充词率从0.54升至2.44/100词而WER不升；另设0.56秒停顿上限抑制长静音。

**训练策略：** 预训练14300步（约44小时，单张RTX PRO 6000 96GB），batch 128个2048帧窗口，AdamW峰值LR 3e-4，WSD调度，bf16。阅读阶段388万条clip训1个epoch共39.6k步，batch 96条≤576帧序列，新参数LR 3e-4、预训练参数5e-5，随后依次续训音素编码器、文本规范化、生动子集（147万条）、prompt失真与manner标注（287k条Whisper large-v3-turbo逐字转录）。推理T=0.8、top-k 250，best-of-5以Whisper评分择优。

### 📊 实验结果

**数据集**：预训练约96k小时多说话人播客对话；阅读阶段7053小时英文自发语音（388万条目标clip，prompt与目标同人、cos≥0.86），留出验证75k条。

**主要指标**：
- UTMOS：预训练版3.76/3.21 对从零版2.84/2.46（比较集/留出集），自然度约+0.9。
- Codebook 1-7交叉熵：3.80 对 4.66（−0.86 nats）。
- 与商用对比（30条文本）：best-of-5 WER 0.016，vs ElevenLabs eleven_v4 0.014、OpenAI gpt-4o-mini-tts 0.002；单次0.025；基频动态范围4.5半音高于gpt-4o-mini-tts的3.0。
- 语速0.40秒/词接近真人；首包102ms、RTF 0.35。
- 消融：文本规范化使疑难专名召回0.63→0.81、WER 0.093→0.055。

**是否开源**：代码与权重Apache-2.0开源（GitHub、Hugging Face caesura-0.6B/0.5B-pretrain、PyPI caesura-tts）。

### ⭐ 评分：7/10
评分理由：以严格对照实验回答"纯音频对话预训练能否帮助TTS"这一清晰问题，零初始化注入与前缀条件设计扎实，且代码权重全部开源，对个人工作而言完成度罕见。但评估仅自动指标且单随机种子，缺人工听测，WER准确率未超商用系统，仅覆盖英文与窄带音频，结论普适性受限；属有实质启发的增量贡献。

## [9] EmoPilot: Label-Free Emotion Cue Prediction for Zero-Shot Text-to-Speech

**arXiv ID**：arXiv 2612.05671 | **方向**：语音大模型

**作者**：Yiyang Chen, Tianze Xu, Aref Farhadipour, Volker Dellwo, Srikanth Madikeri, Petr Motlicek, Sergio Burdisso, Pawel Cyrta, Ricard Marxer

**机构**：苏黎世大学、Idiap 研究所、Stenograf、法国南图卢兹大学 CNRS-ILLS/LIS

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05671 | **PDF**：https://arxiv.org/pdf/2612.05671.pdf | **代码**：暂无 | **Demo**：https://emopilot-demo.pages.dev/

### 📌 简介
零样本 TTS 可克隆音色，但情感控制仍需为每句话手工挑选参考语音提示，而离散情感标签或 VAD 数值会把声学上细腻有别的表达压进同一类别。本文提出 EmoPilot：一个凭目标文本单独或加说话人提示预测 TTS 后端嵌入空间中情感线索向量的前置模块，监督信号仅来自配对音频的情感嵌入，无需情感标注，支持检索真实提示与直接条件化两种推理模式。在 MSP-Podcast 与 IndexTTS2 上，最佳免标签检索系统达 Prompt-CoS 0.81、G-MOS 3.42，逼近真值情感提示 3.67 的 oracle 上限。

### 🔧 技术方案

**问题背景：** 长文本合成的情感表达需逐句更换情感提示，人工选择成本高；现有自动方法将文本映射为符号标签或 VAD 维度再检索，类别抽象丢失细微韵律差异。论文指出 F5-TTS 对情感副语言细节控制有限，CosyVoice3 在文本与目标情感无关时准确率下降。

**模型架构：** EmoPilot 由冻结的 Qwen3-Embedding-0.6B 文本编码器（d_t=1024）与冻结的 IndexTTS2 情感编码器（d_a=1280）构成，预测 1280 维情感线索。两类预测器：L0-RET-FFN 为两层 MLP（隐藏层 1024、dropout 0.1），仅用文本；L0-TTF 为 4 层 Text-Prompt Transformer（d_model=512、8 头），以说话人提示情感嵌入 e_A 与文本嵌入 t_B 为条件。推理两路：RET 模式从池中检索真实提示，兼容支持音频提示的后端；DIR 模式把预测向量直接注入潜情感接口，绕过库覆盖限制。

**核心创新：** (1) 免标签连续情感线索监督：唯一监督目标是配对目标音频的冻结 IndexTTS2 情感嵌入，类别与 VAD 均不参与监督或推理，规避符号抽象的信息瓶颈与标注成本。(2) 说话人提示条件化：纯文本 FFN 的 Prompt-CoS 仅 0.45，注入同说话人参考情感嵌入后 TTF 升至 0.81，表明说话人表达风格上下文是预测关键。(3) 探针分析验证：Embedding-to-VAD 探针确认 IndexTTS2 情感空间富情感信息且 Speaker-ID top-1 仅 0.38%（随机基线约 0.05%），近无说话人偏置，为免标签监督提供依据。

**训练策略：** 数据为同说话人有序对（u,v, u≠v），按 60/20/20 划分得 520,353/173,451/173,452 对。FFN 用 batch 内 InfoNCE 损失（τ=0.07），batch 256，AdamW lr 2e-4、wd 1e-2，最多 100 epoch；TTF 用余弦对齐损失（1-sim_cos），batch 512，AdamW lr 1e-4、wd 1e-4，训练 100 epoch。VAD 标注仅用于测试桶均衡与探针评估。

### 📊 实验结果
**数据集**：MSP-Podcast（96 句、覆盖 27 个粗粒度 VAD 桶的均衡测试集；检索库 148,911 条且与测试说话人不相交；后端 IndexTTS2；主观评测 20 名英语母语者共 1600 条评分）

**主要指标**：
- Prompt-CoS：L0-RET-TTF 0.81±0.14，高于 VAD 条件 VTF 0.66、纯文本 FFN 0.45、LLM-VAD 0.40、随机 0.39
- Gen-CoS：L0-DIR-TTF 0.77、L0-RET-TTF 0.75，对比说话人仅提示基线 0.64 提升 0.13，oracle 0.84；EmoSphere++ 诊断仅 0.31
- G-MOS：L0-RET-TTF 3.42±0.23（DIR 3.43），逼近 oracle 3.67，显著超出说话人仅提示 2.90 与 LLM-VAD 2.13
- 探针：情感嵌入 V/A/D 分类准确率 0.820/0.846/0.845（emotion2vec+ 仅 0.48/0.45/0.53）
- 质量与开销：SS 0.94、WER 4.35%（DIR），检索单句耗时 0.054s（H100）

**是否开源**：代码暂未开源；论文仅提供音频展示页（见头部 Demo 链接）与主观评测界面 emopilot-mos-eval.pages.dev

### ⭐ 评分：7/10
评分理由：以配对音频嵌入为唯一监督的思路简洁有效，消融清晰证明说话人条件化的必要性，探针分析为嵌入空间的富情感、无说话人偏置提供了直接证据。但实验局限于 96 句测试集与单一 IndexTTS2 后端，主观样本少，跨后端与跨数据集泛化未验证，属扎实但偏增量的贡献。

## [10] Global Patterns of English: Accent Variation and Language Relationships in Self-Supervised Speech Models

**arXiv ID**：arXiv:2612.05214 | **方向**：语音大模型

**作者**：Tuukka Törö, Antti Suni, Juraj Šimko

**机构**：University of Helsinki

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05214 | **PDF**：https://arxiv.org/pdf/2612.05214.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
本文追问自监督语音模型的潜空间是否编码了全球英语口音间的结构化关系。作者以Speech Accent Archive固定同一段落（91个L1语言，每语言至少5名说话人）与Common Voice 16.1测试集为素材，从MMS-1b及两个LID微调模型逐层提取表征，计算语种间余弦距离矩阵，与地理、ASJP词汇、GeLaTo人类遗传（FST）距离矩阵做Pearson相关分析。最优第28层表征与三类外部距离显著相关， 合并后遗传相关达0.76；UPGMA聚类得到7个口音簇，与南亚、东亚等地理大区高度吻合，且预训练模型整体优于LID微调模型，表明中间层自发涌现出受区域接触驱动的全球口音结构。

### 🔧 技术方案

**问题背景：** 已有工作证明LID模型可兼作口音分类器，但全球L2英语口音间的相互关系能否纯靠声学信号、在无文本与说话人元数据条件下被梳理出来仍是空白；传统方言学依赖Kachru三圈模型等先验框架，类似结构能否从端到端表征自发涌现未经检验。

**模型架构：** 纯分析型研究，不提出新模型。基于三个48层Wav2Vec2.0架构模型——MMS-1b（1406种语言/49.1万小时预训练）、MMS-lid-256与MMS-lid-4017，从CNN输出及每个Transformer块输出提取1280维嵌入，共49个层位。

**核心创新：** (1) 提出"表征距离—外部距离"逐层相关框架：表征时间均值池化后逐维z-score，按语种聚合余弦距离矩阵，与Glottolog地理、ASJP词汇、GeLaTo遗传距离逐层求相关；发现口音与语言表征主要在第13-28层相关，且语种级口音聚类比L1聚类更内聚。(2) 多粒度聚类验证：UPGMA层次聚类在2至15类划分间以轮廓系数、ARI、NMI联合评估，7类为最优划分，簇对应区域接触地带而非严格语系谱系，亚区域标签匹配略优于语族标签。(3) 音素级因果归因：Whisper large-v2转写加MFA强制对齐后提取音素中点表征，定位各簇主导音素——南亚卷舌/t/、东亚/l/、欧洲罗曼语/I/、中东北非与撒哈拉以南非洲/a/，把宏观簇落到具体音系迁移。

**训练策略：** 作者不做任何训练或微调，全部为推理分析。SAA按每语言至少5名说话人筛得91种语言（音素实验剔除WER超5%后余73种）；CV每语言最多采样100条，与SAA重叠50种；t-SNE/UMAP可视化前对两空间分别做均值中心化。

### 📊 实验结果
**数据集**：Speech Accent Archive（全球L1者朗读英语，固定同一段落，91语言）；Common Voice 16.1测试集（与SAA重叠50语言）；外部参照Glottolog、ASJP、GeLaTo

**主要指标**：
- 层间相关峰值：预训练模型第28层、LID-256第20层；LID模型第16-17层后与外部距离相关转为负值
- 池化相关（第28层）：遗传0.76、地理0.64、词汇0.51；对照外部基准间地理-词汇相关仅0.49
- 7簇轮廓系数：南亚0.652最高，撒哈拉以南非洲0.452、东亚/东南亚0.386、中东北非0.348、欧洲罗曼语0.230
- LID将SAA识别为英语：80.73%（256语言版）/76.86%（4017语言版）
- 音素级：表征轮廓系数约0.73；单音素相关最佳/a/ 0.48、最差/ʒ/ 0.09

**是否开源**：未发布代码与Demo；数据与距离矩阵均公开（accent.gmu.edu、glottolog.org、asjp.clld.org），模型来自Meta MMS。

### ⭐ 评分：6/10
评分理由：论文是扎实的表现分析工作，引入人类遗传距离作对照的视角新颖，逐层、聚类、音素三种粒度在多模型上的交叉印证较有说服力，中间层自发编码全球口音结构的结论对语音大模型口音研究有参考价值。但证据全部来自单一段朗读语料，无显著性检验与人工评估，语系偏印欧且未开源，生态效度受限，属增量型高参考价值实证。

---

## 语音前端

## [11] 2D Learned Speech Compression with Content-Adaptive Time-Frequency Modeling

**arXiv ID**：2612.04940 | **方向**：语音前端（学习编码/时频建模）

**作者**：Yuhan Liu, Jun Xu, Fengxi Zhang, Zhengxue Cheng, Li Song

**机构**：上海交通大学信息与电子工程学院

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.04940 | **PDF**：https://arxiv.org/pdf/2612.04940.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
现有神经音频编解码器普遍按一维时序潜变量建模，频率只是随表示变化的维度，切换采样率往往要调整帧率、下采样率甚至重训。本文提出CA2D，把复数STFT时频平面当作二维空间场（对数幅度+实部+虚部三通道），复用学习图像压缩工具箱，并引入内容自适应Mamba序列化、全似然可靠熵跳过与比特流合并。单个69M模型原生覆盖16/24/48kHz，约800bps即超越BigCodec（159M，1040bps），48kHz MUSHRA达93.39分（789bps）。

### 🔧 技术方案

**问题背景：** SoundStream/EnCodec/BigCodec等RVQ方法沿时间轴组织潜变量序列，采样率变化难以原生迁移；ECC类方法在masked-likelihood训练下码率不稳定；CompressAI式多路算术编码流带来显著固定开销，在1kbps级系统中占比可观。

**模型架构：** 沿用CMIC框架：卷积组件做局部空间变换，内容自适应Mamba块建模长程依赖。输入为复数STFT三通道场，频率分辨率约31.3Hz、帧移10ms，FFT/帧移按采样率取(510,160)/(766,240)/(1534,480)，频率轴长度随采样率自然增长。分析网络编码、量化、熵模型后，合成网络逆STFT还原波形，共69M参数，无速率特定分支。

**核心创新：** (1) 内容自适应序列化：可训练码本为每个潜变量元素匹配最近码字生成内容相关置换，Mamba在置换序列上处理后逆置换还原，规避固定光栅扫描在时频轴不对称、频率长度随采样率变化时的次优问题。(2) 可靠熵跳过：σ_n≤τ的位置残差直接由解码端置零（约98%元素被跳过），无需传输掩码；训练始终按全似然计算所有位置，跳过仅在比特流构造时生效，配合"先泛化后跳过"微调，根治ECC式masked训练停用跳过后码率从约3kbps暴涨到23kbps的失配问题。(3) 比特流合并：将11路独立算术编码流与32bit头合并为单流8bit头，2.55秒16kHz片段的固定开销从约138bps（占1kbps码流13.8%）降至约3.14bps。

**训练策略：** 损失L=R+λD+0.1·L_ortho；D=时域L1+多尺度对数功率/Mel谱损失+铰链对抗+特征匹配，权重1.0/1.0/(1/9)/(100/9)；λ∈{0.08,0.15,0.2,0.3}生成不同码率点；多尺度STFT判别器，Adam（lr 3e-4，β=(0.5,0.9)）。先在LibriTTS上16kHz预训练400k迭代，再多速率联合训练90k，跳过微调30k；码率一律按真实算术编码比特流长度计。

### 📊 实验结果
**数据集**：训练LibriTTS（16/24kHz）与VCTK（48kHz）；测试为8,866条LibriTTS整句及每速率1,000条2.55s片段，另测2.55–7.67s时长鲁棒性。基线含DAC、ECC、EnCodec、WavTokenizer、MimiCodec、MagiCodec、FocalCodec、FlowDec、MDCTCodec。

**主要指标**：
- PESQ（16kHz）：约0.5kbps达2.2、约1kbps达2.6；相对DAC锚点PESQ口径码率降81.37%、ViSQOL-S口径降75.66%；832bps的F0指标已胜过约3.6倍码率的DAC
- 48kHz：978bps达ViSQOL-A 4.154、2fmodel 52.91，全面优于FlowDec 3–7.5kbps各工作点，以约六分之一码率逼近MDCTCodec
- MUSHRA（10人）：16/24/48kHz分别92.50（837.6bps）/91.92（853.5bps）/93.39（789bps），24kHz大幅领先MimiCodec（75.22）
- 消融：内容自适应较固定序在同等质量下省约95bps（724 vs 819bps）；跳过开关仅改变约1%码率、质量几乎不变

**是否开源**：论文未提供代码与demo，暂无。

### ⭐ 评分：8/10
评分理由：把学习图像压缩范式真正落到语音编码，三项改动动机清晰且各有消融支撑，对masked-likelihood码率失稳的剖析具有工程复用价值；69M单模型覆盖三采样率、以真实比特流计价的低码率结果与MUSHRA表现均较有说服力。不足是未开源、缺时延与流式评估，MUSHRA仅10人×4条样本，2D框架向通用音频扩展的效果仍待验证。

## [12] Listen, Then Resynthesize: Streaming Target Speaker Extraction with Target-Aware Semantic Conditioning

**arXiv ID**：arXiv:2612.05293 | **方向**：语音前端（流式目标说话人提取）

**作者**：Xu Li, Yanglin Zhang, Mingdong Yu, Zhizheng Wu

**机构**：香港中文大学（深圳）；Amphion Technology

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05293 | **PDF**：https://arxiv.org/pdf/2612.05293.pdf | **代码**：https://github.com/AmphionTeam/Listen-Then-Resynthesize | **Demo**：暂无

### 📌 简介
流式生成式目标说话人提取（TSE）难兼顾低延迟与可懂度，且已有方法绑定固定块长。本文提出Thinker-Talker两阶段架构：Thinker由Qwen3-ASR-0.6B初始化，逐块完成目标说话人语音识别并输出目标感知语义特征；Talker由Qwen3-TTS-12Hz-0.6B初始化，在识别文本、语义特征与codec token联合条件下逐帧重合成目标语音。单一模型统一支持80ms至2s六种块长及离线模式。Libri2Mix上560ms块WER达9.1%，优于此前流式生成式TSE，块长从2s压至80ms时DNSMOS OVL仅降0.020，单卡RTF 0.318-0.676。

### 🔧 技术方案

**问题背景：** 判别式掩码法感知质量受限，生成式重合成上限更高，但现有流式方案绑定固定块长，且识别误差会沿管线传入生成分支。

**模型架构：** Thinker含运行统计归一化的log-mel分块前端、注册条件编码器（取注册语音前5s，段向量+层级掩码，训练与增量推理严格对齐）与交错音频-文本LLM（每块生成文本+⟨eoc⟩）；语义特征F_k拼接编码器输出与第14层隐态（2048维）。Talker每帧输入为上一帧16个codec嵌入之和、文本FIFO嵌入、F_k投影与混合codec嵌入（投影零初始化）；冻结因果codec为12.5Hz/16码本，首码本自回归、余下MTP并行预测。

**核心创新：** (1) 目标感知语义条件化：生成分支除文本外还接收融合注册信息与历史块上下文的F_k；消融显示去掉后dWER由6.5%升至17.3%，证明纯文本条件不足。(2) 单模型多块长：每步在6种块长与离线间均匀采样且无块长标签；160ms档1帧前瞻使dWER降35%（14.7%→9.5%）。(3) 三阶段训练与抗ASR误差课程：Stage1训Thinker（20k步）；Stage2冻结Thinker训Talker，文本源按0.1空/0.45预测/0.45真值混合；Stage3以L_tts+0.5L_asr联合微调10k步，去掉则dWER升至11.8%。

**训练策略：** LibriSpeech-460+LibriTTS按LibriMix配方在线混音，响度U(-33,-25)LUFS，注册取目标另一句前5s。AdamW（β=0.9/0.98，wd=0.01，clip=1.0），bf16，4×A800；新投影层lr=2e-4、其余2e-5、Stage3中Thinker降至5e-6；warmup 500-1000步后余弦衰减；按padded时长组批600s/300s/GPU。

### 📊 实验结果
**数据集**：Libri2Mix clean min模式（随LauraTSE发布），目标为s1，注册语音用官方辅助句。

**主要指标**：
- 560ms块：WER 9.1%，dWER 6.5%，DNSMOS OVL 3.327，NISQA 4.130，SpeechBERTScore 0.918，WeSpeaker SIM 0.875
- 对比流式基线StarTSE（560ms）：WER低4.7pp，SpeechBERT高0.071；缩块至80ms自身OVL仅降0.020而StarTSE降1.367
- 对比离线LauraTSE：2s块dWER 4.5%优于其流式7.0%与离线6.0%；离线模式dWER 4.0%，较SoloSpeech 6.8%相对降41%
- 实时性：RTF 0.318（2s块）至0.676（80ms块），80ms档首包延迟0.208s，比等待4s的LauraTSE-streaming早2.592s出声

**是否开源**：代码已开源 @ https://github.com/AmphionTeam/Listen-Then-Resynthesize

### ⭐ 评分：8/10
评分理由：系统贡献扎实，首次让单一生成式TSE模型覆盖全延迟谱系并保持可懂度领先，F_k与联合训练消融归因清晰，训练推理一致性设计严谨且已开源。不足在于未报SI-SDR类波形保真指标，离线NISQA与说话人相似度仍逊于扩散式SoloSpeech，80ms端dWER高达22.6%，且评测仅限Libri2Mix单一语料。

## [13] When the Output Goes Silent: Diagnosing Temporal Readout Mismatch in Streaming Sortformer

**arXiv ID**：arXiv:2612.05889 | **方向**：语音前端

**作者**：Wenxuan He, Zewei Li, Yongke Yang, Yunpeng Li, Yuze Li, Yin Cao, Shan Liang

**机构**：西交利物浦大学人工智能与先进技术学院、中国科学院声学研究所

**发布日期**：2026-12-04 | **论文**：https://arxiv.org/abs/2612.05889 | **PDF**：https://arxiv.org/pdf/2612.05889.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对流式端到端说话人日志中"全槽抑制"失效模式——单人语音时四个说话人槽全部被判为不活跃、占基线漏检时间48.2%——本文对Streaming Sortformer读出机制作机理诊断，发现pre-head表征仍保留可区分"被抑制语音"与"真静音"的证据，可经有序时序上下文读出。据此提出HTR（隐证据Top-Slot恢复）：一个挂在冻结骨干上的轻量因果读出器，无需重训练。在0.32s/1.04s/10s三个运行点将池化DER降低4.08–4.64点（10s配置21.91%→17.28%），显著优于全局阈值重调与logits时序建模两种对照。

### 🔧 技术方案

**问题背景：** Streaming Sortformer的speaker head将每帧隐状态独立映射为四槽活跃分数，单人语音下会出现全零输出；漏检究竟源于表征丢失语音信息还是读出层未利用已保留信息并不清楚，现有补救手段（调阈值、重训练）未触及根因。

**模型架构：** 基线为Streaming Sortformer v2.1，编码器输出192维80ms帧级隐状态。HTR读出器由layer norm、64→192 ReLU投影、64维单向GRU和线性输出组成，输入冻结的pre-head表征序列。仅当基线四槽全不活跃且读出分数q_t≥阈值θ时，按原后验排序激活排名第一的槽，其后验置max(p, 0.99)；恢复路径引入固定0.48s（6帧）决策延迟，不访问未来状态。

**核心创新：** (1) 提出"时序读出失配"概念并给出机理证据：76.9%的被抑制帧中正确说话人仍是最高分槽（远高于按频率先验的43.4%），诊断读出器区分抑制语音与静音的AUROC达0.768–0.792，说明信息保留在表征中而非丢失。(2) 证明循环时序上下文暴露额外证据：因果读出器AUROC 0.861–0.881，比Linear/Instant高约0.11，打乱前32个隐状态后降至约0.82，说明顺序本身携带信息。(3) HTR以"当前帧是否有语音"二值目标训练，不用说话人身份标签，骨干与原始后验全冻结，只修读出接口而免重训，工程代价低。

**训练策略：** 以二元交叉熵训练any-speech指示目标；415条录音按373/42划分拟合与checkpoint选择，另用35条开发集为每个运行点选恢复阈值；Sortformer骨干、speaker head与原始后验全程冻结。论文未给出优化器与学习率等超参数。

### 📊 实验结果

**数据集**：域内AISHELL-4、AliMeeting、AMI SDM、DiPCo，域外CHiME-6、RAMC；DER零collar、含重叠、逐录音映射；训练415条录音。

**主要指标**：
- 池化DER（0.32s/1.04s/10s）：23.41→19.33、23.50→18.86、21.91→17.28，降4.08–4.64点
- 关键对比：Global-Threshold重调落后HTR 2.89–3.36点，Temporal-Logits落后2.39–2.61点；抑制帧漏检削减91.2%–92.0%，配对置信区间均不含零
- 域外泛化：CHiME-6降DER 2.14–3.02点、RAMC降2.42–2.89点、DiPCo降2.18–2.62点，且不做逐语料重调

**是否开源**：暂无（论文未提供代码链接）

### ⭐ 评分：7/10
评分理由：论文价值重在机理诊断——用轻量实验把全槽抑制定位为"读出问题"而非"表征问题"，对照设计（阈值重调、logits时序建模、状态打乱消融）干净充分，结论对同类架构有普适指导意义。HTR免重训、域外稳健，工程落地成本低。不足是仅针对单人不重叠语音的抑制场景，额外0.48s延迟，且训练超参披露不全，复现性受限。

---

*Generated on 2026-12-08*
