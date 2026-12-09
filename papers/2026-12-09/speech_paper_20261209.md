# 2026-12-09 语音论文速递

**共收录**: 17 篇 | **语音大模型**: 13 篇 | **语音前端**: 4 篇

> 本页批次标签为 Wednesday, 9 December 2026（页读数为唯一准）。已剔除音乐/钢琴/坎普流行、量子媒体、仿生耳廓、安装艺术、地理定位与稀疏注意力等 10 篇。
> 以下是按评分排序的结果。

---
## 语音大模型

## [1] fihrIA-ASR: State-of-the-Art Speech Recognition and Semantic Evaluation for Moroccan Darija

**arXiv ID**：arXiv:2612.11785 | **方向**：语音大模型

**作者**：Anas Belfadil, Ismail Berrada

**机构**：fihrIA | Barcelona Supercomputing Center (BSC) | Universitat Politècnica de Catalunya (UPC) | Mohammed VI Polytechnic University (UM6P)

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.11785 | **PDF**：https://arxiv.org/pdf/2612.11785 | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对摩洛哥Darija（逾3500万使用者、阿法英混用、无标准正字法）的建模与评测困境：通用分词器切碎方言词致解码低效，WER把正字法变体与识别错误混为一谈。本文协同设计两端：在1.51M清洗片段（约10000小时）上微调fihrIA-ASR（0.6B/1.7B），配套89K方言分词器使子词fertility降42%、推理提速1.65倍；提出母语者验证的span级LLM-SER指标，与人工判断ρ=0.71、校准误差仅为WER的1/7。1.7B四评审均值SER 6.09%，超越Voxtral Mini 4B且快7.1倍，4-bit 0.6B笔记本CPU上5.98倍实时。

### 🔧 技术方案

**问题背景：** 高资源标准语言的ASR已趋成熟，无标准正字法的混用方言却很脆弱：Qwen3-ASR基础152K词表把Darija词平均切碎为2.29个子词，解码延迟随输出token数线性膨胀；WER/CER又把附缀拆分、借词跨脚本转写、数字展开等合法变体与真实误识同等惩罚，评测失真。

**模型架构：** 基于Qwen3-ASR开权重encoder-decoder：音频编码器对16kHz波形单次前向且全程冻结，0.6B/1.7B解码器自回归生成双脚本文本；词表替换为89K Darija字节级BPE，33,762个共享token继承预训练嵌入、55,238个新方言token均值初始化。

**核心创新：** (1) 方言适配分词器：Darija转写加法英辅文训练89K BPE，fertility从2.29降至1.32 tokens/词；对照实验证明替换因果性带来1.65-1.67倍加速且精度不变（ΔWER≤0.3pp）。(2) 双语正字法约定：训练转写强制Darija/阿拉伯词用阿拉伯文、法英语保留拉丁文，避免同一声学输入的概率质量分散到跨脚本token序列。(3) span级SER：LLM评审按Darija标注规则输出结构化JSON跨度对齐，区分零罚分的可接受变体（方言拼写、附缀、跨脚本借词、数字等价）与计罚的语义错误，对称公式SER=100×(n_err,R+n_err,H)/(W_R+W_H)∈[0,100]。

**训练策略：** 460个摩洛哥YouTube频道36,657小时音频经VAD切段，保留[3,30]秒、剔除循环伪迹长转录，严格视频级去污染（删除1,848条评测源片段）后得1,508,646条样本。两阶段微调：阶段一仅训练嵌入矩阵2,000步纯文本warm-up；阶段二冻结音频编码器、全解码器≤5 epochs，lr 1e-4，4×H100、每GPU batch 20，在线噪声/音乐增强。

### 📊 实验结果

**数据集**：held-out集508条（约2.05小时，人工转录）；外部DarijaCS基准Prism（357条）与Probe（109条）；人评集2,006条母语者标注（7人、5系统）。

**主要指标**：
- 四评审均值SER（held-out）：1.7B 6.09%、0.6B 7.11%、Voxtral 4B 8.35%、MoulSot 11.15%；闭源Gemini 3.8 Flash居首4.95%
- DarijaCS CER：1.7B在Prism/Probe上6.24%/8.71%，优于Voxtral发表值6.68%/9.69%
- LLM-SER对人工：ρ=0.71、校准MAE 4.8pp（WER为33.2pp）；10组系统对排序误差MAE 1.09pp，全面胜过12个对比指标
- 效率：H100吞吐243倍实时（Voxtral的7.1倍）；4-bit 0.6B笔记本CPU 5.98倍实时、仅721MB，量化CER损失<0.6pp

**是否开源**：0.6B/1.7B模型权重与508条held-out基准随论文发布，训练语料、转录与标注记录不开源。

### ⭐ 评分：8/10
评分理由：建模与评测协同设计是实质贡献：分词器消融有对照、SER验证基于2,006条人评并用四个异构评审交叉、bootstrap下系统排序100%复现，证据链完整；端侧部署数据具体可复现。局限在于训练转录依赖Gemini教师存在幻觉继承风险、双语正字法约定未单独消融、人评仅单标注员无标注者间一致性上限。对未标准化方言的低资源ASR提供了可迁移蓝图，实用价值高。

## [2] SkyAudio-V1: Full-Scene Audio Understanding, Generation, and Editing

**arXiv ID**：2612.11830 | **方向**：语音大模型

**作者**：SkyAudio Team

**机构**：Skywork AI（昆仑万维）

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.11830 | **PDF**：https://arxiv.org/pdf/2612.11830.pdf | **代码**：https://github.com/SkyworkAI/SkyAudio-V1 | **Demo**：https://github.com/SkyworkAI/SkyAudio-V1

### 📌 简介
该工作针对现有音频模型在语音、音乐、音效与混合场景上理解、生成、编辑能力割裂且缺乏系统编辑基准的问题，提出统一模型SkyAudio-V1。其核心是任务感知的连续音频tokenizer与基于Transfusion的MoE混合Transformer骨干，支持400余种语言与26种中文方言、3秒至5分钟生成及70余类编辑任务，并发布SkyAudio-EditBench。实验中Seed-TTS合成平均错误率0.56%、克隆SIM达79.75，MMAU-Pro理解得分74.67%，混合场景与编辑多项指标领先专家级级联方案。

### 🔧 技术方案

**问题背景：** 现有音频系统多为单任务专家，语音、音乐、音效分开建模，难以在混合场景中联合完成理解、生成与局部编辑，且缺少覆盖单/多音频、多域的公开编辑基准。

**模型架构：** 前端为任务感知连续tokenizer：共享编码器采用Transformer Resampling Blocks，输出25Hz、128维连续潜变量（约40ms/token），配语义（Qwen3-8B初始化）、生成（无条件流匹配，EMA稳定）与重建三解码器，无向量量化、无KL正则。骨干为Transfusion式Mixture-of-Transformers：预训练MoE LLM中文本走MoE通路、音频走稠密模态专属参数并共享全局注意力，采用块间因果/块内双向注意力，多模态RoPE与时间RoPE并行，AdaLN注入流匹配时间步。

**核心创新：** (1) 连续潜空间任务解耦：以重建、语义、生成三损失联合约束单一连续表征，绕开离散码本信息瓶颈。(2) MoT双通路：文本沿用预训练MoE、音频走独立稠密参数，一套权重统一T2A/A2A/A2T。(3) SkyAudio-EditBench：按编辑对象与条件参考两类输入角色组织任务，覆盖语音/音效/音乐及混合场景。

**训练策略：** 三阶段课程：PT超500万小时（T2A/A2A/A2T约90/5/5，LR 2e-4，22500步）；CPT新增50万小时（60/20/20，LR 1e-4，31000步，引入长音频）；SFT约50万小时高质量数据（70/15/15，LR 5e-5，16000步）。Muon+AdamW、batch 512包、BF16前向/FP32梯度归约；tokenizer与文本MoE骨干全程冻结，仅训稠密音频通路；标注用领域captioner与视觉引导caption。

### 📊 实验结果
**数据集**：训练源约500万小时；评测含Seed-TTS、InstructTTS-eval、WildSongBench、MMAG、SpeechEditBench、MMAU-Pro、KeSpeech等。

**主要指标**：
- 合成：Seed-TTS英文WER 0.66%、中文CER 0.46%，均值0.56%超ElevenLabs v4；克隆SIM 79.75居首。
- 指令控制：APS 98.97%、DSD 98.72%最佳；语速控制误差0.385%（次优3.310%）。
- 编辑：音效删除FD 6.886/CLAP 0.239全优；语音插入8.82% vs dots.tts.edit 16.95%；SpeechEditBench联合成功率44.80%最高。
- 理解与短板：MMAU-Pro加权74.67%超全部基线；MMAG WER最低0.0238；KeSpeech CER 13.78%落后。

**是否开源**：代码与SkyAudio-EditBench已开源 @ https://github.com/SkyworkAI/SkyAudio-V1

### ⭐ 评分：8/10
评分理由：统一理解、生成与编辑的全场景框架具实质创新，连续任务感知token化与MoT双通路设计合理，EditBench填补评测空白；合成与编辑指标反超商业系统，实验覆盖面广且诚实披露交互评测短板。未给出模型参数量与推理步数，复现性与横向比较略有欠缺。

## [3] Speak Early, Commit Late: An Anchor-Producer Architecture for Thinking While Speaking in a Full-Duplex Voice Model

**arXiv ID**：2612.12517 | **方向**：语音大模型

**作者**：Jie Jin, Ziyin Ma, Min Yin, Jinyu Chen, Haigang Song, Zhaoyi Zhang, Shude Yang, Yu Yao

**机构**：Adventists AI、浙江大学、弗吉尼亚大学、悉尼大学

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.12517 | **PDF**：https://arxiv.org/pdf/2612.12517.pdf | **代码**：https://github.com/adventists-ai/sophon-realtime | **Demo**：暂无

### 📌 简介
全双工语音系统存在响应速度与推理准确率的矛盾：立即作答在语音推理题上接近随机猜，先思考再开口则产生超过5秒的静默。本文借鉴新闻主播与幕后制片的分工，让单个27B模型同时承担轮次裁判、EP（私有推理器）与Anchor（播报者）三个角色，核心是承诺策略：在EP支持前禁止Anchor说出结论或数字。在Big Bench Audio上口语正确率从52.7%升至97.6%，撤回率从11.6%降至2.2%，首声延迟1.22秒，比先思考方案快约4.4秒；开源29B系统得分97.1%。

### 🔧 技术方案

**问题背景：** 用户期望约1秒内回应，推理型问题需数秒计算；直接作答仅52.7%接近瞎猜，先思考则首声推迟5.58秒。核心问题是：推理出结论前，播报者能说什么。

**模型架构：** DuplexJev-27B（基于Qwen3.8-27B，原生推理）+ 2B语音模型Sophon-TTS-Flash，共29B单张80GB GPU；冻结语音编码器经MLP连接器映射进embedding空间，输入无ASR。三角色为同权重不同prompt：轮次裁判四分类完成/仍在说/回传/迟疑，0.2–2.0s低能量点查询、阈值0.7衰减至0.15；EP静音0.2s后投机推理，预算1600 token；Anchor仅用已到达推理写下一子句，文本字符级流式送TTS，首声距轮次判定约0.1s。

**核心创新：** (1) 承诺策略：推理未完成时，含裸verdict或数字的子句不许播出；Anchor至多插入两次拖延短语，等满3s后以已有推理改写子句，把"何时开始说话"与"何时说出答案"解耦。(2) 节奏控制计入未发声文本：剩余播放低于1.2s提前量才请求下一子句，估计量取"已返回音频"与"已写文本时长"的较大者，回复中位长度34→25词、答案提前1.9s。(3) Anchor-EP协作训练：Anchor用子句级teacher rollout，按35–51 token/s的模拟推理到达速度对齐播放时钟；EP用简化group-relative步骤（每题8条trace，400 token内答对且越短奖励越高）。

**训练策略：** 阶段一仅对齐连接器（10+语言转写与语音续写）；阶段二以LoRA练听辨/轮次裁判/副语言并混replay；Anchor用GSM8K/ARC/CommonsenseQA朗读语料与录制对话训练，损失为下一子句交叉熵，checkpoint按协作总分选择。

### 📊 实验结果
**数据集**：Big Bench Audio（1000道语音推理题）、VoiceBench（BBH/MMSU/OBQA/SD-QA/IFEval）、Full-Duplex-Bench v1.0（727条）

**主要指标**：
- BBA口语正确率97.6%（直接作答52.7%，先思考98.1%但首声5.58s），本系统首声1.22s
- 承诺策略单独带来+14.5个百分点（83.1%→97.6%），撤回率11.6%→2.2%，代价仅0.34s
- BBH 68.0→88.5、MMSU 59.2→82.3；IFEval回退66.9→50.1
- 暂停期误接管3.2%（v1为35.2%），被打断停止率100%
- 开源Sophon-Realtime v2在BBA榜97.1%，超过全部OpenAI realtime模型，距榜首仅2.1分

**是否开源**：Apache-2.0开源权重（HF/ModelScope）、gateway、一键启动器与评测脚本。

### ⭐ 评分：8/10
评分理由：把"边听边想边说"归约为承诺时机这一可检验问题，单一策略即拿到44.9个百分点增益，消融带置信区间、工程教训（语音不挨饿、节奏计未发声文本）可复用性强，开源系统逼近闭品旗舰水准。不足是IFEval明显回退、难度分类器漏判28–37%导致每轮都推理、未报告学习率等关键超参。

## [4] Multimodal Keyword Spotting: The UZH-CL Submission to the MISP 2026 Challenge

**arXiv ID**：arXiv:2612.12641 | **方向**：语音大模型

**作者**：Lina Na, Aref Farhadipour, Teodora Vukovic, Srikanth Madikeri, Petr Motlicek, Volker Dellwo

**机构**：苏黎世大学计算语言学系；Idiap 研究所；布尔诺理工大学

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.12641 | **PDF**：https://arxiv.org/pdf/2612.12641.pdf | **代码**：https://github.com/NeoCitran-oss/UZH-CL-MISP-QEKS | **Demo**：暂无

### 📌 简介
本文面向MISP 2026挑战赛的开放式词表三模态（文本/音频/视觉）query-by-example关键词 spotting，解决官方基线Whisper-Tiny前端在强噪与未知关键词条件下表征能力不足的问题。系统以冻结的Qwen3-Omni-30B作为统一前端，引入门控WavLM双流融合补足时间分辨率，配合TVA匹配器与四阶段噪声课程训练。盲测集上最佳单模型inset AUC 0.8994（EER 19.49%）、outset AUC 0.9365（EER 15.10%），获官方主排名第一名。

### 🔧 技术方案

**问题背景：** 官方基线（XEQ-Matcher+Whisper-Tiny）在低信噪比与开放词表下泛化差，labeled split上unseen EER高达21.49%；核心挑战是如何在4×RTX 3090的有限算力下，把大规模多模态基础模型有效适配到唇动+音频+文本的关键词验证任务。

**模型架构：** 冻结Qwen3-Omni-30B-A3B-Instruct提供三路前端：音频编码器AuT将128维log-mel转为1280维/12.5Hz表征（≤100帧），视觉编码器把唇区帧嵌入256维（≤50帧），文本取G2P解码器逐音素状态（≤40 token）。门控融合支路引入WavLM-Large（约50Hz）：A=A_q+g⊙f(u)，f为1280→2560→1280两层MLP，g为sigmoid门，仅投影与门控可训。TVA匹配器将三模态投影到共享128维空间，VGM以唇动交叉注意力预测掩码残差去噪音频，MAM对时间对齐音/视频帧做交叉替换并以MSE拉近音素池化向量与文本音素嵌入；6个BCE评分头输出拼接为600维向量经线性分类器得匹配概率。

**核心创新：** (1)统一冻结基础模型前端替换：Qwen3-Omni高阶语义强但12.5Hz时间粒度粗，用门控WavLM残差流恢复细节，残差形式保证可安全回退到纯Qwen路径，轻量融合超越从零训练的定制架构。(2)四阶段噪声课程：SNR由{3,6,9}dB渐进扩展至含0/-5/-10dB，末阶段混入eval_unseen数据并降学习率，专攻退化条件。(3)小波提示微调WPT：每层前置10个常规+5个小波提示token，在约100万片段上以8357个关键词做ArcFace训练，得L2归一化256维嵌入替代现成特征。

**训练策略：** 总损失为ΣBCE+0.1Σ对比+0.5对齐+λ_d去噪（λ_d=0.01，Stage D升至0.03）；SGD动量0.9启用Nesterov；四阶段epoch为8/4/3/1，batch 16/16/20/20，噪声按{5,0,-5,-10}dB离线预混；检查点以1k对开发子集clean EER选择；推理仅用干净特征。

### 📊 实验结果
**数据集**：MISP-QEKS：LRS2词级片段混官方噪声语料，共193.6小时、9830关键词、61万对（约25%负例为音素易混）；训练50万对（正负1:4），labeled eval各5万对，盲测inset/outset各5万对。

**主要指标**：
- 盲测最佳Stage D：inset AUC 0.8994/EER 19.49%，outset AUC 0.9365/EER 15.10%，挑战赛第一
- labeled eval_unseen：AUC 0.9978/EER 2.22%（基线0.8544）
- 消融：WavLM融合较Stage A在盲测inset/outset约+2.3/+2.2 AUC；全噪声课程再+1.4/+1.6；Stage D较三模型融合再+4.3 outset AUC
- 基线unseen EER从21.49%降至7.12%（仅Stage B）

**是否开源**：代码已开源 @ https://github.com/NeoCitran-oss/UZH-CL-MISP-QEKS

### ⭐ 评分：8/10
评分理由：作为挑战赛系统报告工程完成度高，前端替换、门控多速率融合与噪声课程三项设计均有消融支撑且贡献清晰，盲测第一验证了有效性。不足在于缺少模型规模-性能权衡与显式局限分析，WPT支路因瓶颈丢弃帧级时序而表现欠佳，方法原创性属中等增量，但对多模态KWS落地有较强参考价值。

## [5] AmphionLive: An Open-Source Full-Duplex Voice Interaction Agent

**arXiv ID**：2612.13684 | **方向**：语音大模型

**作者**：Jiaqi Li, Yutong Bian, Yanglin Zhang, Zihao Wang, Wancheng Niu, Luoyuan Zhang, Junjie Ma, Yingda Shen, Yuxiang Wang, Zhizheng Wu

**机构**：Amphion Technology Co., Ltd.；香港中文大学（深圳）

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.13684 | **PDF**：https://arxiv.org/pdf/2612.13684.pdf | **代码**：https://github.com/AmphionTeam/AmphionLive | **Demo**：https://amphionlive.github.io

### 📌 简介
全双工语音智能体需同时处理轮流、打断、跟随语与旁侧对话，并把复杂任务异步委派给文本后端，而现有开源系统缺数据缺配方。AmphionLive 开源了 5.58 万小时多语种双通道语料 EmiliaDuplex、运行于 80ms 帧时钟的 Thinker-Talker 双工前端（1.7B/4B/9B）及可接入编码 CLI 的实时 harness。AmphionLive-9B 在 FDB v1.0 达 97.5% 及时接话率、4.2% 抢话率、1.0s 轮次延迟；语音工具调用 FDB v3 严格 Pass@1 为 52%，高于 VoiceChat-11B（35%）。

### 🔧 技术方案

**问题背景：** 级联半双工管线无法处理打断与跟随语；Moshi 等端到端模型易提前抢话（及时接话率仅 44.5%）；语音-文本混合输入与异步委派此前无公开语料与方案支撑。

**模型架构：** 系统以 80ms（12.5Hz）并行时钟运转，每帧输出听/说/调工具/让位四种决策之一。组成：冻结的 0.6B 流式 FastConformer 编码器 + 两层 MLP 投影器；Thinker 主干（9B 由 MiMo-V2.6-Distill-Qwen 初始化，其余用 Qwen3，LoRA rank 64）每帧发 PAD/文本/工具调用 token；解耦的 Dots TTS（2.2B）每两帧生成 160ms 补丁；57.8M 的 4 层因果 Transformer 让位头作用于近 37 帧声学特征与隐状态。

**核心创新：** (1) EmiliaDuplex：5.58 万小时双通道合成对话，约半数注入文本/代码，首个含异步委派标注的开源双工语料，由规则排时间线+TTS 合成流水线构建。(2) 异步委派解耦：Thinker 解码快于语速 3 倍以上，98.7% 的打断落在写完后的朗读期；复杂问题异步委派后端 LLM 并支持中途修正。(3) 专用让位头：融合声学特征与隐状态，经 dropout 与零向量训练把文本期打断检出从 2/32 升至 25/32。

**训练策略：** 多语种 ASR 上 3000 步对齐投影器；LibriTTS/MLS/FLEURS 上做 rank-64 LoRA 中英 ASR；双工 LoRA 峰值学习率 2e-5 衰减至 2e-6（16K 步）、让位头 1e-4，8×A100 全局 batch 64 会话，损失为 Thinker CE（PAD 权重 0.05）加 BCE；增广含多说话人背景（-14 至 -6dB）、FSD50K、EQ/混响/回声。

### 📊 实验结果
**数据集**：FDB v1.0/v1.5/v3、CANDOR、VoiceBench、OpenAudioBench、τ-Voice 2.0

**主要指标**：
- 轮流：及时接话率 97.5%、抢话率 4.2%、轮次延迟 1.00s（Moshi 为 44.5%/84.9%/0.44s）
- 重叠：打断响应率 88.0%（0.6B→9B 由 61% 提升）、停止延迟 0.99s、跟随语续说率 92.9% 且零误响应
- 工具调用：FDB v3 Pass@1 52%，高于 Qwen-Audio-3.1-RT Plus（49%）；τ-Voice 2.0 委派后端均分 51.6%（VoiceChat-11B 仅 15.8%）
- 知识：VoiceBench 九分片中 8 个领先或持平开源双工基线；TriviaQA 委派后 53→76
- 文本保留：IFEval 仅降 5.37 分

**是否开源**：代码、模型与 EmiliaDuplex 数据全部开源 @ https://github.com/AmphionTeam/AmphionLive

### ⭐ 评分：8/10
评分理由：首个完整开源"数据+模型+harness"的全双工语音智能体，异步委派设计切中语音接入编码代理的真实需求，0.6B-9B 规模实验与消融扎实，轮流与工具调用指标领先开源同类。短板是停止延迟（0.99s）落后 Qwen-Audio-RT（0.41s）、旁侧对话仍误响应 88%、独立长链工具能力弱于闭源实时 API，合成数据与真实停顿处理仍有差距。

## [6] ECO: Evidence-Centric Optimization for Robust Reasoning under Joint Audio-Visual Corruption

**arXiv ID**：arXiv:2612.11808 | **方向**：语音大模型

**作者**：Kyeongha Rho*, Tae Wook Haam*, Jongmin Choi, Kangwook Jang, Joon Son Chung

**机构**：KAIST（韩国科学技术院，*为共同一作）

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.11808 | **PDF**：https://arxiv.org/pdf/2612.11808.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
音视频大模型（AVLLM）在音视频联合失真下性能骤降，本文诊断出失败主因是证据提取环节被污染，而非推理逻辑本身——模型常基于错误证据"连贯地推出错误答案"。为此提出两阶段框架ECO：第一阶段用Corroborated CoT构造SFT目标，仅保留被干净输入佐证的失真输入证据；第二阶段在证据-推理边界分支采样rollout，对证据token与续写token解耦分配优势，并辅以证据增益项。基于Qwen2.5-Omni-7B，在训练失真类型与评测5类完全不相交的设置下，ECO在四个基准上取得最优失真输入准确率（AVQA 79.60%、WorldSense零样本46.45%，较GRPO分别+0.34与+2.09点），且不损失干净准确率。

### 🔧 技术方案

**问题背景：** 现有鲁棒性研究多聚焦单模态失真或感知端去噪，对音视频联合失真的推理端影响缺乏刻画；论文实验发现training-free CoT在四个基准的失真输入上反而全面降低准确率，说明朴素地"让模型先说证据再推理"会放大污染证据的伤害。

**模型架构：** 基座为Qwen2.5-Omni-7B，将输出结构化为o=(e,s)：e=(e_a,e_v)为音频/视觉证据，s=(z,ŷ)为推理链与答案，策略分解为π(e|u)·π(s|u,e)，响应用`<evidence>`、`<reasoning>`、`<ans>`标签分段，使强化学习可在证据-推理边界精确切分信用。

**核心创新：** (1) Corroborated CoT目标构造：用Qwen3-Omni-30B-A3B-Instruct对干净与失真输入并行提取证据，GPT-6 Luna仅保留失真输入中且被干净输入佐证的claim，剔除干净输入独有的信息再据此生成推理，GPT-6 Astra做一致性校验，从约2万条QA得到约10.6k条训练样本，避免模型以失真输入中不可得的幻觉证据为目标学习。(2) 分支rollout与证据-续写解耦信用分配（EAC）：每条样本采G=2个证据前缀、每前缀续写K=2条，以组内归一化方式分别计算证据优势与续写优势，区别于GRPO对整条响应共享单一优势；消融显示EAC是三项组件中增益最大的来源。(3) 辅助证据增益项：用探测模型计算证据文本对正确答案的对数概率提升b_i=max{0, p_old(y|q,E_i)−p_old(y|q,∅)}，仅对续写答对的组取正并按λ=0.05叠加到证据token优势，使非零证据信用从小部分组扩展到绝大多数组。

**训练策略：** 阶段一SFT用token级平均NLL联合监督证据、推理与答案三段；阶段二RL以π_SFT为参考策略加KL正则，RL共550次优化器更新，权重(w_e,w_s)=(1,1)。训练数据来自AVQA与Valor32k-AVQA v2.0，采用AVRobustBench的10类联合失真、5档强度。学习率、batch size与精度设置论文未给出。

### 📊 实验结果
**数据集**：AVQA（test 1000题）、Valor32k-AVQA v2.0（1000题）、WorldSense（799题，零样本）、Daily-Omni（1197题，零样本）；评测用severity 5的Gaussian/Impulse/Rain/Wind/Crowd五类失真，与训练10类不相交。

**主要指标**：
- AVQA：失真均值79.60%（baseline 77.46%、SFT+GRPO 79.26%），干净90.10%
- WorldSense零样本：失真46.45%（baseline 43.31%、GRPO 44.36%），干净50.31%
- 关键对比：四基准失真均值较最强基线SFT+GRPO提升+0.34至+2.09点，Valor32k达71.18%、Daily-Omni达59.26%；最高失真强度下GRPO跌破SFT而ECO保持优势；NLI证据支持率高于CoT与GRPO

**是否开源**：暂无（论文未提供代码与Demo链接）

### ⭐ 评分：7/10
评分理由：把联合失真失败归因于证据环节并以training-free CoT全面变差佐证，诊断新颖且有说服力；证据级解耦信用分配突破GRPO框架，消融与信用分布分析扎实，零样本迁移收益最大（WorldSense +2.09）具实用价值。不足是仅验证单一7B基座与1万级数据，关键优化超参未报告，数据管线依赖Qwen3-Omni与GPT-6系列闭源模型，可复现性受限。

## [7] Beyond Mel-Spectrograms: Continuous Codec Latents as Acoustic Targets for Alignment-Free Flow-Matching TTS

**arXiv ID**：2612.12071 | **方向**：语音大模型

**作者**：Gauri Tripathi, Akash Paswan, Adarsh Arigala, Srinivasan Umesh

**机构**：SPRING Lab, 印度理工学院马德拉斯分校（IIT Madras）

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.12071 | **PDF**：https://arxiv.org/pdf/2612.12071.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
E2、F5-TTS、A-DMA 等流匹配 TTS 几乎都以 mel 谱作为声学生成目标。本文提出用 AudioDec 编解码器量化前的连续潜变量在 A-DMA 框架内替代 mel 目标，并经冻结的 codec 解码器重建波形。在 LibriSpeech-PC test-clean 上，该方法取得 WER 1.74%、UTMOS 4.16，优于 mel 基线的 2.24% 与 4.05；23 人主观 MOS 从 3.90 升至 4.14（p=0.036），且仅需约 18 万次更新即达基线 WER 水平（mel 需 40 万次），表明连续 codec 潜变量是更易学习、更高效的生成目标。

### 🔧 技术方案

**问题背景：** 现有 alignment-free 流匹配 TTS 的生成目标集中于 mel 谱，而 mel 并非为生成建模设计，还需外接声码器，存在目标与解码器失配问题。论文探讨为波形编码而学习的连续神经 codec 表征能否直接充当流匹配空间的声学目标。

**模型架构：** 两组系统共用 DiT-Small 主干（768 维、18 层、12 头、FFN 倍率 2）与 4 个 ConvNeXt V2 文本精修块。mel 管线生成 100 维、93.75fps 目标，由 Vocos 声码器合成；AudioDec 管线旁路 RVQ，将 24kHz、步长 300 采样的编码器连续输出 x1=E(s)（64 维、80 帧/秒）直接作为目标，由冻结的 codec 解码器合成波形。编码器与解码器在 TTS 训练中全程冻结。

**核心创新：** (1) 连续 codec 潜变量作生成目标：直接取 AudioDec 量化前表征，无需额外变分训练或目标空间变换；目标维数更低、帧数少 14.7%、目标值总量少 45.4%，使速度场回归任务更易学习。(2) 零对齐训练与推理：无时长模型与音素对齐，训练用随机掩码提供参考声学条件，损失为流匹配 MSE 加 CTC 文本对齐（λ_text=0.1）与 HuBERT 1-21 层 SSL 语音对齐（λ_speech=1.0）。(3) 目标空间适配性分析：独立 HiFi-GAN 重建实验显示 EnCodec/DAC 重建最强，但直接建模 DAC 潜变量 UTMOS 仅 1.58，证明重建保真度与生成适配性是两个独立属性。

**训练策略：** LibriTTS 约 585 小时，学习率 7.5e-5，BFloat16 精度，warmup 2 万更新，动态批处理（每 GPU 不超过 3.2 万帧、64 句/批），训练至多 40 万更新；评测采用跨句参考的零样本生成协议。

### 📊 实验结果
**数据集**：LibriTTS（约 585 小时、24kHz）训练；LibriSpeech-PC test-clean 客观评测；MUSAN/WHAM!（20-0dB）与 8kHz 带宽退化用于鲁棒性分析。

**主要指标**：
- WER：1.74% vs mel 基线 2.24%；CER 0.54% vs 0.87%（Faster-Whisper large-v3）
- UTMOS：4.16 vs 4.05；MOS：4.14±0.35 vs 3.90±0.29（23 人，t(22)=2.23）
- SIM：0.564 vs 0.603，轻微回退归因于 AudioDec 自身重建相似度偏低
- 关键对比：约 18 万更新即达 mel 40 万更新的 WER 水平；8kHz 退化参考下 WER 相对优势扩大到 30.2%、UTMOS 差距增至 0.47 且 SIM 劣势消失；DAC 加 256 维瓶颈自编码器仍仅 WER 2.26%/UTMOS 3.54，不及原生 AudioDec

**是否开源**：暂无

### ⭐ 评分：7/10
评分理由：首次系统验证连续 codec 潜变量可替代 mel 作为 alignment-free 流匹配 TTS 的生成目标，切入口新颖，声码器重建、瓶颈维度、噪声与带宽鲁棒性等消融完整，客观与主观结果一致且统计显著，训练效率提升实用。不足是仅限单一 DiT-Small 骨干、单语英语与单一框架，说话人相似度无增益，泛化性有待后续验证。

## [8] Cekura Bench: Benchmarking Realtime Voice Agents Under Cue-Anchored Perturbations

**arXiv ID**：arXiv:2612.12131 | **方向**：语音大模型

**作者**：Dileep Chagam, Luis Ojeda Aguiar, Shashij Gupta

**机构**：Cekura

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.12131 | **PDF**：https://arxiv.org/pdf/2612.12131.pdf | **代码**：https://github.com/cekura-ai/cekura-bench | **Demo**：https://benchmarks.cekura.ai

### 📌 简介
针对现有语音智能体评测多为单轮理解、无法同时考察多轮实时任务完成、工具写入值正确性与扰动鲁棒性的问题，本文提出Cekura Bench：在82个场景（诊所预约59、Medicare受理23）上对12个系统发起2952次实时语音通话，将打断、静默、咳嗽等扰动锚定到对话线索，每场景重复3次要求三次全过（pass^3），并由结果judge、确定性工具检查与基础设施检查联合判定。结果显示最优端到端系统Phonic v1的pass^3为89.0%，级联参照为82.9%，无端到端配置显著超越级联；Medicare受理上86%的端到端失败通话被judge判过而被工具检查否决。

### 🔧 技术方案

**问题背景：** 现有评测（VoiceBench、SD-Eval等）多测单轮或录制输入的理解能力，任务型基准（τ-Voice、Full-Duplex-Bench、APEX-Voice）把扰动锚定到仿真时钟或整通条件，无法保证同一事件在各系统对话的相同位置出现，且依赖单一LLM judge而忽视工具写入值是否正确。

**模型架构：** 基准框架以LLM驱动模拟来电方：Gemma 4（温度0，Gemini 3 Flash兜底）按条件脚本生成台词，Deepgram Nova-3流式识别智能体语音，ElevenLabs/Cartesia做TTS，与宿主Pipecat智能体会话加入同一WebRTC房间。被测为11个端到端realtime配置与1个级联参照（Deepgram Flux + GPT-4.1 + ElevenLabs Flash v2.5）；预约场景通话中位时长98s，受理场景155s。

**核心创新：** (1) 线索锚定扰动：把打断、静默、咳嗽等事件绑定到来电方条件脚本的行上，等待智能体语音中的命名线索出现后再投递，保证同一事件在每个系统的相同对话位置触发，并对事件执行率审计（468个携带事件的通话中460个实际执行）。(2) 三重联合判定：outcome judge（DeepSeek-V4-Flash，温度0）逐条要求审查转写，确定性工具检查以归一化后字面参数匹配（5×F₁计分），基础设施检查捕捉链路故障，三项同时通过通话才记为过。(3) 可靠性度量与统计：以pass^3替代pass@k衡量稳定性，采用1万次场景bootstrap重抽、配对差比较与Holm校正给出95%置信区间。

**训练策略：** 本文为评测基准，不涉及模型训练；关键协议为每场景3次重复通话、来电方与judge温度均设为0，背景噪声与丢包按脚本嵌入但未经音频级验证。

### 📊 实验结果

**数据集**：82个英文实时语音场景（诊所预约59、Medicare受理23），12系统共2952次通话。

**主要指标**：
- Phonic v1 pass^3：89.0%，全场最高，比级联参照高6.1个百分点，但置信区间内不显著
- 级联参照pass^3：82.9%；GPT Realtime 2.1为79.3%；Gemini 3.8 Live最低41.5%
- 工作流分化：三个配置预约场景通过率80-92%，Medicare骤降至4-9%，两工作流排名相关ρ=0.37
- judge与工具分歧：Medicare上86%的端到端失败通话judge判过而工具检查否决
- 扰动敏感性：电话号码语音中出现3秒停顿导致16/36次通话向查询工具传入错误号码
- 响应延迟：最快Grok Voice Think Fast 2.0为1.62s，与pass^3相关ρ=-0.44；无端到端配置显著优于级联，7个配置在Holm校正后显著劣于级联

**是否开源**：全面开源：代码 https://github.com/cekura-ai/cekura-bench（MIT），数据集 https://huggingface.co/datasets/cekura/s2s-agent-bench（CC BY 4.0），含录音与逐通话打分矩阵的实时榜单 https://benchmarks.cekura.ai

### ⭐ 评分：7/10
评分理由：线索锚定扰动与工具值硬检查的组合是该基准最具实质性的方法论贡献，86%的judge假阳性发现对实时语音智能体评测有真实警示价值，12系统对比、bootstrap统计与完全开源使结果可复现可跟进。局限在于规模偏小（82个英文场景）、发布方自营语音智能体测试业务存在利益冲突、judge提示词不公开，且扰动仅报告共现而非因果效应。

## [9] Which Mandarin Speakers Should Validate a Dialect Detector? Estimating Local False Alarms at a Fixed Recall

**arXiv ID**：arXiv:2612.12657 | **方向**：语音大模型

**作者**：Qiyang Sun, Bang Zeng, Yupei Li, Jiabin Xue, Hao Yang, Yannan Wang, Björn W. Schuller

**机构**：Imperial College London；Tencent Ethereal Audio Lab；Technical University of Munich

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.12657 | **PDF**：https://arxiv.org/pdf/2612.12657.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
方言检索器部署前的本地误报代价无从预知：官话方言与标准普通话高度相似，跨地区普通话样本能否替代目标地区说话人做验证一直未被量化。本文在KeSpeech上提出说话人不相交、固定召回率的评测协议，用HuBERT九类检测器与Qwen3-ASR线性探针，分别以本地、跨地区、混合验证集估计误报率并与留出本地说话人的真实值对比。结果显示50%召回下八种方言的本地与跨地区误报率差距最高26.2个百分点，且差距方向随检测器翻转；每折仅15名本地说话人在91%以上试验中胜过84至109名跨地区说话人，三类低成本代理验证全部失效。

### 🔧 技术方案

**问题背景：** 通用ASR对方言音频只给粗粒度语种标签，地理元数据又常与说话人实际方言不符；研究者需用声学方言检测器从档案中检索区域语音，而部署前必须估计目标召回下的误报率，跨地区普通话验证是否能迁移到目标地区双语双方言说话人此前无人验证。

**模型架构：** 本文贡献是评测协议而非新检测器：检测器输出标量分数s(x)，在固定目标召回R*约束下锁定检索阈值t，测量候选人群上的误报率F(t)。两类检测器：中文HuBERT-Large九类微调（分数为目标方言logit减普通话logit）；Qwen3-ASR-1.7B冻结层24的1024维时序均值嵌入上、每种方言一个二分类线性探针。

**核心创新：** (1) 四步说话人不相交协议：把目标地区双语说话人与跨地区说话人分入两折，在开发折选锁阈值保证召回，用本地/混合/跨地区验证集预测误报，再对留出折的本地说话人观测真实误报，以MAE汇总预测误差，并用三方说话人轮换排除阈值选择泄漏。(2) 定义人群差距Δ=F_local−F_cross量化跨地区偏差，发现其方向是检测器特定的：冀鲁官话上HuBERT为+11.41pp、Qwen为−8.59pp，根源在两模型高分尾部（90分位）本地与跨地区分布排序相反，故不存在可跨模型迁移的偏移修正量。(3) 证明训练负样本决定偏差方向：将Qwen本地普通话负样本的一半换成跨地区说话人后，冀鲁官话差距从−8.59翻转为+7.00pp，重拟合收益仅在本地负样本占比超过约84.4%时出现。

**训练策略：** HuBERT在543,634条录音、24,945名说话人上以AdamW训练3轮，batch 32，lr 1e-5；Qwen探针用目标方言双语说话人的普通话录音作负样本，类均衡BCE损失，2000步全批Adam，lr 0.05，weight decay 1e-3。不确定性用每池每折4000次说话人级bootstrap估计95%CI，每次重采样重新选阈值以传播方差。

### 📊 实验结果

**数据集**：KeSpeech官方测试集（859名双方言说话人；江淮218人、冀鲁168人支持双检测器细分析，HuBERT覆盖八方言）；外部朗读语料MAGICDATA作代理验证。

**主要指标**：
- 50%召回下本地与跨地区误报率差距：东北+26.18pp、江淮+20.55pp、北京+13.82pp，八方言中跨地区一律低估本地误报
- 每折15名本地说话人：期望MAE为4.92至7.27pp，在91.3%至99.8%的试验中优于84至109名跨地区全量面板；K=30时降至3.97至5.89pp
- 发布决策：10%误报预算下跨地区验证在7项检查中误放行6项；用跨地区数据校准阈值使江淮留出本地误报率从5.77%膨胀到62.69%
- 低成本代理（外部朗读、同城单方言说话人、同说话人改读普通话）误报均低于1%，同样不可靠

**是否开源**：暂无

### ⭐ 评分：7/10
评分理由：直击方言检测器验证方法论中真实存在且被忽视的偏差问题，固定召回、说话人不相交、bootstrap重选阈值的协议设计严谨；差距方向随检测器翻转与负样本替换翻转实验给出了因果性证据而非单纯描述统计，15至30名本地说话人的预算建议可直接落地。局限在仅一个朗读语音语料、仅两种方言支持双检测器细分析且无开源代码，但作为评测方法贡献具有实质价值。

## [10] cbias: A Unified Toolkit for Benchmarking Contextual Biasing in ASR

**arXiv ID**：2612.12661 | **方向**：语音大模型

**作者**：Taichi Nishimura, Murugan Rajenthiran, Clarence Dsouza, Amay Trivedi, Shota Nakada, Jihun Choi

**机构**：Sony Interactive Entertainment, Sony India Software Centre

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.12661 | **PDF**：https://arxiv.org/pdf/2612.12661.pdf | **代码**：暂无（承诺 Apache-2.0） | **Demo**：暂无

### 📌 简介
现有上下文偏置（CB）研究因基座、数据、指标不一致难以公平比较。本文提出开源统一评测工具包 cbias，以统一 API 封装浅融合、深度偏置、提示、后校正四大类七种 CB 方法，在冻结的 Whisper-large-v3 与 Parakeet-CTC-0.6B 上于 LibriSpeech 与真实电话会议的 Contextual Earnings-22 上交叉基准测试。结果：LM 浅融合是唯一全设置下同步改善 WER 与 B-WER 的方法；test-clean（N=1000）上 Dynamic vocabulary 将 Whisper B-WER 8.02→3.61，但电话会议域收益缩水。

### 🔧 技术方案

**问题背景：** 各 CB 方法基座/数据/指标（keyword F-score 与 B-WER 混用）不一，限于朗读域，"最优方法"结论不可比不可复现，自发语音迁移未知。

**模型架构：** 各方法独立目录含 run.sh/train.sh，common/ 共享数据准备与评估，cbias/ 包统一 API。冻结基座为自回归 encoder-decoder 与非自回归 CTC 各一。七方法：LM shallow fusion（子词 LM 加权）、unified trie（trigram+关键词并入 Aho-Corasick 子词树）、TCPGen（前缀树+指针复制，仅 Whisper）、Dynamic vocabulary（关键词推理时加为单 token）、Rank and selection（轻量打分排序，top50 入 prompt）、SpellMapper（n-gram 召回+BERT 替换判定）、CTC-WS（上下文图 CTC 概率检测+贪心融合，仅 Parakeet）。

**核心创新：** (1) 首个统一 CB 基准：共享基座、关键词表与 WER/B-WER/U-WER 指标，方法可插拔对比。(2) 双域鲁棒性：LibriSpeech 注入 N=100–2000 稀有词干扰项，Earnings-22 用公司/人名/产品实体并设 local/global 两档。(3) 公平协议：超参只在 dev-other 上调，Earnings-22 不重训测试，揭示真实泛化差距。

**训练策略：** TCPGen、Dynamic vocabulary、Rank 打分器冻结基座在 LibriSpeech-960 训练；trie LM 用 LibriSpeech LM 语料；λ=2.0/8.0、μ=0.3/0.1（Whisper/Parakeet），Rank prompt≤223 token，CTC-WS 沿用 NeMo 默认。

### 📊 实验结果
**数据集**：LibriSpeech（test-clean/other，稀有词关键词+N 干扰项）；Contextual Earnings-22（电话会议自发语音，15 秒片段，local/global）

**主要指标**：
- LibriSpeech clean（N=1000）：Whisper B-WER 8.02→3.61（Dynamic vocabulary）/3.86（Rank）；Parakeet 8.82→1.92；other 上 Rank 8.17 最优
- Earnings-22：CTC-WS 将 Parakeet B-WER 61.35→26.97（56%），SpellMapper 将 Whisper 38.41→24.93（35%），均逊于 LibriSpeech 的 78%/55%
- 干扰项 100→2000：SF、TCPGen、CTC-WS 的 B-WER 稳定，SpellMapper 随 N 恶化；unified trie 解码约 30 秒/句（A100）

**是否开源**：声明 Apache-2.0 释出代码/checkpoint/关键词表/解码结果，链接暂未发布

### ⭐ 评分：7/10
评分理由：作为首个统一 CB 评测工具包，工程与复现价值突出，实验矩阵（2 基座×7 方法×2 域×4 规模）充分，"无单一主导方法、LM 浅融合最稳"的结论对工业选型有指导意义。工具型增量工作，方法创新有限；代码实际未发布、仅覆盖英语两基座，B-WER/U-WER 权衡的量化分析较浅。

## [11] Beyond Hard Transcripts: A Continuous Interface to Pre-trained TTS for Dysarthric Speech Reconstruction

**arXiv ID**：2612.12745 | **方向**：语音大模型

**作者**：Haoshen Wang, Shuai Wang, Nizhuan Wang, Wai Ting Siok

**机构**：The Hong Kong Polytechnic University, Shenzhen SolidMind Technology Co., Ltd., 南京大学, Shenzhen Loop Area Institute

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.12745 | **PDF**：https://arxiv.org/pdf/2612.12745.pdf | **代码**：暂无 | **Demo**：https://mors20.github.io/CP-DSR/

### 📌 简介
论文针对构音障碍（dysarthric）语音重建中 ASR-TTS 级联误差传播、直接 S2S 又要同时"猜词+自然生成"的两难，提出 CP-DSR 框架。其核心是以 CTC 对齐把 SSL 编码器特征按连续非空白标签 run 池化为内容锚定的压缩向量，经 adaptor 映射成预训练 TTS 的连续软前缀，再用 ASR 引导的 GRPO 精修可懂度。在 TORGO 上最优变体达 30.43% WER，较最强基线 40.51% 相对下降 24.9%，并在 UASpeech、中文 CDSD 上跨语言验证有效。

### 🔧 技术方案

**问题背景：** 病理语音构音不精确、时长异常，硬转录文本接口会把识别错误直接灌入合成端；而端到端 S2S 需同时从受损语音恢复目标词并重建韵律，负担过重。已有方法把语言对齐与声学渲染耦合在同一离散瓶颈上，难以兼顾内容忠实与自然度。

**模型架构：** 三阶段流水线。前端为冻结友好的 SSL 编码器（英文 WavLM-large、中文 wav2vec2）加线性 CTC 头。CTC 贪心路径将帧切分为连续相同非空白 label 的 run，丢弃 blank 帧，run 内编码器特征均值池化为单向量，得到"内容锚定、连续、时长归一"的压缩序列。Speech adaptor（线性投影+小型 Transformer）把该序列映射进骨干 embedding 空间作为软前缀，接入四类预训练 TTS 骨干（CosyVoice2、Qwen3-TTS、GPT-SoVITS、VALL-E），生成侧额外挂辅助 CTC 头约束输出忠于输入内容。

**核心创新：** (1) 连续软前缀接口取代硬转录，保留目标词线索同时降低对源语音时长的敏感度，把韵律交由预训练 TTS 复现。(2) CTC run 均值池化的内容压缩机制，消融显示统一池化使 WER 从 0.3521 恶化到 0.4592，证明边界由语言对齐决定而非单纯变短。(3) 用冻结 ASR 转录匹配度作奖励的 GRPO 强化精修，对 GPT-SoVITS/VALL-E/CosyVoice2 分别带来 6.0%/19.2%/13.6% 相对 WER 下降。

**训练策略：** Stage1 用源语音与真值转录微调前端 CTC 头（英文字符级、文本型骨干音素级）。Stage2 冻结前端与波形合成，仅训练 adaptor、辅助 CTC 头及选择参数（CosyVoice2/Qwen3-TTS 用 LoRA r=2、α=8，GPT-SoVITS/VALL-E 全量微调），生成侧 CTC 权重 λ 在前 1000 步由 0 线性升至 0.3，损失含 token NLL 与辅助 CTC。Stage3 仅更新 AR 生成器，每句采 K=4 候选（temp 0.8、top-p 0.95、top-k 25），以负错误率为奖励做组内归一优势，lr 1e-6。因病理语料无清晰平行录音，用 Piper TTS 以固定参考音合成伪目标波形；中文 CDSD 用 r=8、α=16。

### 📊 实验结果

**数据集**：TORGO（约 23 小时、8 病理+7 控制说话人；文本 disjoint 与 LOSO 两种划分）、UASpeech（英文孤立词，B1/B3 训 B2 测，4 说话人）、CDSD（中文朗读，Part B 7 人，8:1:1）

**主要指标**：
- TORGO WER：CP-DSR(CosyVoice2) 30.43%（0.3043），较最强基线 Fine-tuned ASR-TTS 40.51% 绝对降 10.08、相对降 24.9%
- UASpeech WER：CP-DSR 57.38%，优于 EA-VAE 62.19%（绝对降 4.81 点）
- CDSD CER：CP-DSR 41.88%，优于 ASR-TTS 42.48%、原始语音 54.49%
- 感知指标：UTMOS 3.75、说话人相似度 SS 0.197；人听 WER 40.74%、自然度均名 2.20
- 关键消融：硬标签接口 WER 升至 0.4072、后验 0.4305，印证连续特征携带解码标签外信息

**是否开源**：论文称框架将开源并给出 Demo 页 https://mors20.github.io/CP-DSR/，代码仓库 URL 未在正文列出。

### ⭐ 评分：7/10
评分理由：以连续软前缀替代硬转录的接口设计思路清晰、动机扎实，跨四个异构骨干与英中两语的一致性提升和系统消融使结论可信，具备实际康复应用价值。不足在于仅病理小语料验证、说话人相似度偏低且不支持流式，参数规模与部分训练细节披露有限，距顶会突破性工作尚有一档差距。

## [12] Beyond Intelligibility: Minute-Long Lip-to-Speech

**arXiv ID**：arXiv:2612.12748 | **方向**：语音大模型（唇动到语音生成）

**作者**：Hayata Yuasa, Hiroki Nishizawa, Hirokatsu Kataoka, Shigeo Morishima

**机构**：早稻田大学、产业技术综合研究所（AIST）、牛津大学VGG

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.12748 | **PDF**：https://arxiv.org/pdf/2612.12748.pdf | **代码**：暂无 | **Demo**：https://yuasaiko.github.io/beyond-intelligibility/（项目页）

### 📌 简介
现有唇到语音（L2S）研究一律在短句上评估，分钟级长语音中出现的语义漂移与跨句矛盾被完全掩盖。本文构建AVOLA-360基准：360段恰好1分钟的视频，覆盖演讲、独白与对话三类场景，并定义语义保真度、语篇连贯性、语言流畅度三个内容指标；同时提出C3LS级联系统，以视觉语音识别、LLM段落级纠错、唇动/文本条件语音合成依次衔接。实验在LRS3上取得15.53%的VSR WER（仅用公开标注视频方法中的SOTA），AVOLA-360离线模式下语义丢失率5.3%，不足最强基线16.1%的三分之一，流式模式亦保持实时同步。

### 🔧 技术方案

**问题背景：** 短句WER评估系统性高估L2S真实能力：一分钟语音里模型可保持单词可懂却丢失论点、前后矛盾；现有基准与指标均无法刻画这种内容级退化，端到端模型也缺乏段落级语言上下文来纠正视觉识别错误。

**模型架构：** C3LS是以文本为接口的三级级联。第一级用USR2.0做视觉语音识别，对唇部区域滑窗解码（离线16秒窗、2秒步进，每段约被读8次）；唇运动m取自Sapiens2蒸馏的逐帧嘴部关键点提取器。第二级由LLM（GPT-6.1-sol，低推理档）以各窗口解码为证据整体纠错，流式时仅凭前10秒已识别文本。第三级LTTS为F5-TTS初始化的flow-matching合成模型，条件为纠正文本、唇运动与参考音色，Vocos转波形，4步蒸馏采样。流式采用6-2-1窗口（6秒过去/2秒当前/1秒前瞻），已提交的文本与音频不再修订。

**核心创新：** (1) AVOLA-360基准：360个60秒片段、360位不同说话人，源自HDTF、CMU-MOSEI、Seamless Interaction等，经语言/说话人/身份/画质自动门控与人工复核，并确认未出现在主流VSR/L2S训练语料中。(2) 内容三元指标：Fi统计信息丢失与添加、C统计令听者"跟不上思路"的错误、Fl统计仍可理解但不自然的错误，由LLM裁判（Qwen3.6-35B-A3B）结合Parakeet-TDT转写与DeBERTa NLI判定，并用混合编辑测试验证判别力。(3) 段落级纠错的机理发现：LLM新增正确词中77%本已出现在五个候选解码内，即增益源于对多窗口候选的选择而非生成。

**训练策略：** 系统不引入新的大规模训练，各模块复用公开标注视频与已有checkpoint；LTTS以唇-文本-语音三元组条件化微调F5-TTS，实验用另一说话人音色作参考；评测判分用FP8 vLLM、温度0、引导式JSON输出。

### 📊 实验结果
**数据集**：AVOLA-360（360段×60秒共6小时，演讲/独白/对话各120段，全英文朗读）；LRS3测试集（1321条短句）

**主要指标**：
- LRS3 VSR WER：15.53%，为仅用公开标注视频方法中最优（USR2.0为17.6%，DLLM-VSR为19.4%）
- AVOLA-360离线：WER 13.44%（最优基线DiVISe 22.99%），Fi-loss 5.3 vs 16.1，C 0.97 vs 3.35
- 流式6-2-1：WER 17.80%，RTF 0.564，99.87%的2秒窗口按时解码完毕，347/360段全程跟上视频
- 用户主观评测：长视频上三个基线自然度较原始音频显著下降（−0.46～−0.56分，p≤.018），对话场景C3LS领先各基线0.52～1.95分；内容指标解释11.6%自然度方差，为WER（7.1%）的1.6倍

**是否开源**：代码未发布，项目页提供demo

### ⭐ 评分：7/10
评分理由：首个分钟级L2S基准与内容评测框架，切中短句评估的盲区，混合编辑验证、用户研究、长度效应与LLM输入消融构成完整证据链。方法本身偏级联工程、原创性有限，指标依赖LLM裁判存在跨模型稳定性风险，且仅覆盖英文；其最大价值在于推动L2S评测范式从可懂度转向听者实际理解的内容质量。

## [13] Not All Audio Counts: Diagnosing and Mitigating the Speech–Nonspeech Gap in Large Audio-Language Models

**arXiv ID**：2612.13543 | **方向**：语音大模型

**作者**：Ziqi Wang, Boyan Han, Yiwei Wang, Junsong Yuan, Yujun Cai

**机构**：Rutgers University, Southeast University, University at Buffalo (SUNY)

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.13543 | **PDF**：https://arxiv.org/pdf/2612.13543.pdf | **代码**：https://github.com/ziqiwang0908/Not-All-Audio-Counts | **Demo**：暂无

### 📌 简介
大型音频语言模型在非语音音频（声音、音乐）上表现明显落后于语音，且高分可能只是文本先验的产物。本文用因果干预把差距定位到语言模型处理阶段：音频信息在编码器/适配器后已线性可解（声音探针准确率85%），但音乐卡在上层音频-文本整合、声音卡在末端答案读出。据此提出瓶颈定向适配BTA：仅在LM早期层与晚期层挂LoRA并配整合/读出定向损失。在MMAU-Pro与MMAR上非语音准确率与音频贡献平均提升7.0和3.9个百分点，AIR-Bench分布外同步获益，仅需常规LoRA 43–55%的可训练参数。

### 🔧 技术方案

**问题背景：** 既有研究只度量模型整体对文本先验的依赖，未区分音频类型；模型声音/音乐准确率不低，但去掉音频后仍能答题，说明真实音频利用存在类型特异性缺口，成因不明。

**模型架构：** 分析对象为编码器E→模态适配器P→语言模型三段式LALM，将处理流程拆为音频编码、音频-文本整合、文本-答案传播、答案读出四阶段。诊断工具包括冻结模型上的线性探针、答案位置对音频token的注意力屏蔽（audio knockout）、逐层激活替换的恢复率r_ℓ=(m_patch−m_knockout)/(m_full−m_knockout)与答案位置读出探针。

**核心创新：** (1) 机制级归因：语音的准确率降幅与音频贡献分别比非语音高92%与123%；编码器与适配器探针差距≤1.3pp排除编码瓶颈，直接通路logit-margin差≤0.02排除直连通路；发现音乐为整合瓶颈（恢复弱且延迟）、声音为读出瓶颈（整合与传播接近语音但knockout下答案位置探针几乎不变），并用早期层注意力增强使音乐ACG升1.9–2.4pp、答案位干预使声音ACG升2.5–2.8pp反向验证。 (2) 瓶颈定向的参数适配：仅对前四分之一层Wq/Wk（促整合）与后三分之一层Wo/Wdown（促读出）施加LoRA，编码器、适配器与预训练权重全冻结，参数量2.56M–3.32M。 (3) 诊断引导的训练目标：L_int以语音中位恢复曲线为参照惩罚早期层恢复不足；L_read用冻结基座放大全量与knockout logits构造目标分布p̃=softmax(z_full+β(z_full−z_ko))做条件蒸馏，仅当提高正确概率时生效；另加softplus接地损失与先验/语音保持KL项，防止以文本捷径换准确率。

**训练策略：** MMAR与MMAU-Pro按音频类型分层60%/20%/20%切分；非语音目标为CE+λ_int·L_int+λ_read·L_read+λ_ground·L_ground+λ_prior·L_prior，语音分支为α·CE+λ_pres·L_pres。机制分析每类型取前40个合格样本、上限2500词元、以m_full−m_knockout≥0.5筛样；干预位置与λ组合按验证集ACG选定。论文正文未列学习率与轮数，超参随代码仓库提供。

### 📊 实验结果
**数据集**：MMAU-Pro、MMAR（多选QA，三类音频分层切分）；外部泛化用AIR-Bench（语音/声音/音乐各500题）。模型：MOSS-Audio-4B/8B-Instruct、Audio Flamingo 3。

**主要指标**：
- MMAU-Pro声音准确率：MOSS-4B 50.5→65.0、MOSS-8B 46.6→68.0、AF3 53.9→70.4，分别+14.5/+21.4/+16.5pp
- 声音ΔACG在9/9设置全部为正且优于LoRA与MSG，如AF3在MMAU-Pro +7.9pp（p<0.001）；屏蔽音频后BTA增益大幅缩水（如MOSS-8B +21.4→+9.7），证明靠真实音频而非文本捷径
- AIR-Bench分布外：MOSS-8B声音+4.2、音乐+4.5（p=0.01）；非语音准确率与ACG平均各升7.0/3.9pp
- 参数效率：BTA仅2.56M–3.32M可训练参数，为同配置LoRA的43–55%
- 消融：去L_int后音乐ACG由18.3→13.9（MMAR由4.8→−0.3），去L_read后声音ACG由19.6→10.5

**是否开源**：代码已开源 @ https://github.com/ziqiwang0908/Not-All-Audio-Counts

### ⭐ 评分：7/10
评分理由：首次把"音频利用不足"沿编码-整合-传播-读出逐阶段归因到音频类型，诊断有激活替换与反向干预闭环支撑，方法以不到一半参数显著提升音频贡献，且诚实报告BTA总准确率未必优于LoRA/MSG、部分增益不显著。不足在于OOD收益有限、依赖先验诊断流程、仅覆盖三个模型的选择题设定，实用性打折但分析价值突出。

---

## 语音前端

## [14] Conversation FM: Tuning into Any Conversation in Acoustic Spaces

**arXiv ID**：arXiv:2612.12241 | **方向**：语音前端

**作者**：Liu Yang, Jinzhu Chen, Kamran Ali, Fan Bai, Shyamnath Gollakota

**机构**：University of Washington、Zhejiang University、General Motors

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.12241 | **PDF**：https://arxiv.org/pdf/2612.12241.pdf | **代码**：暂无 | **Demo**：https://youtu.be/2xAdnHCugEQ

### 📌 简介
针对单一车内声学空间中多路并发对话"想听哪段听哪段"的难题，本文提出仅靠一个四麦克风阵列即可把任意对话分离成独立流的系统。前端用座位置条件联合分离网络将音频拆为5个座位流加1个残差流，后端由微调的Qwen3-0.6B对交错时间戳转录做对话级分组，无需锚定说话人即可处理变长群体、电话与对话切换。约2.5小时真实车内对话上，2-4人同时说话的WER从超90%降至7.8-16.1%，分组正确率达85.4%（车顶）/82.5%（仪表台），0.6B模型全面超越552B大模型。

### 🔧 技术方案

**问题背景：** 传统分离/聚类话者日志需预知说话人数或锚定目标人，难以应对并发对话、中途加入退出与电话等动态场景；仅依赖发言时序先验的方法在串扰泄漏与ASR错误下性能大幅退化。

**模型架构：** 分离端采用ReSpeaker XVF3800四通道阵列（6.6cm正方形、16kHz），骨干为6-block因果TF-GridNet（32维嵌入、64单元LSTM、0.72M参数）：对查询座位按方位角做分数延迟steering对齐，FiLM按前/后排条件化，跨座位注意力联合分离5座并解码1个rest流，softmax混合一致性约束保证输出之和等于参考混合，另配因果GRU活跃座位检测头（+0.045M）。分组端由Qwen3-ASR-1.7B与ForcedAligner-0.6B生成词级时间戳交错转录（150秒上下文），Qwen3-0.6B全参微调输出每流的对话标签，每10秒重新分组。

**核心创新：** (1)座位置条件联合分离：steering对齐+FiLM行区分+座位注意力，使仪表台上方位角仅差约12°的驾驶座与后排乘客可分，rest流与一致性约束吸收噪声和残余串扰。(2)LLM隐式对话分组：不显式估计对话数、不锚定说话人，以"时间戳文本+逐流标签"生成范式统一支持任意对话数、单人电话与switch/merge/split，区别于传统聚类式diarization。(3)动态事件合成数据：将AMI/CANDOR/Seamless/SpokenWOZ语料组合为并发对话，用重排真实语音构造加入/离开/电话/切换等事件，并注入泄漏与ASR错误提升鲁棒性。

**训练策略：** 分离数据为6小时头枕音箱播放LibriTTS+0.4小时真人微调，在线混合、叠加0-20dB车内噪声、方位角±5°/±10°扰动；损失为活跃座位负SNR（驾驶座权重2）+静默座位L1惩罚（ν=100）+rest项（α=0.5）+检测BCE。分组模型AdamW（β2=0.95）、峰值LR 2e-5余弦衰减、每步约16k tokens、bf16混合精度，训练2 epoch共20606步，仅在答案token上计NLL。

### 📊 实验结果
**数据集**：雪佛兰Equinox EV内约2.5小时自然多人对话（9人、2-5同时说话、含电话与合并/拆分事件）；分组训练91,041个合成样本。

**主要指标**：
- 分离WER（2-4人）：7.8-16.1%（混合信号基线>90%）
- 活跃座位exact-match：96.3%（仪表台）/99.0%（车顶），SI-SDRi 14.3/18.5 dB
- 分组全对话正确率：82.5%/85.4%，对话数准确率90.4%/90.0%
- 关键对比：分离优于DSENet（89.7%）与SpatialNet（54.2%）；串扰下分组87.6%对552B DeepSeek-V4.1-Flash的75.0%；消融显示仅时序基线60.3%降至对比完整模型82.2%

**是否开源**：代码暂无，提供视频Demo。

### ⭐ 评分：8/10
评分理由：以"对话级听觉"重新定义目标说话人提取，时序+内容联合分组与0.6B胜552B的结果有实质贡献；真实车内评测、消融与手机端实时性分析（分离RTF 0.61）充分。不足在于仅覆盖五座轿车场景、分组决策延迟约8.6秒难以用于助听设备，且未开源代码。

## [15] SWORD: Word-Level Fusion of Enhancement Variants for Noise-Robust Semantic Speech Transmission

**arXiv ID**：arXiv:2612.11801 | **方向**：语音前端

**作者**：Omer Guz, Sharon Gannot, Michael Fire

**机构**：本-古里安内盖夫大学计算机与信息科学学院；巴伊兰大学工程学院

**发布日期**：2026-12-09 | **论文**：https://arxiv.org/abs/2612.11801 | **PDF**：https://arxiv.org/pdf/2612.11801.pdf | **代码**：暂无（论文承诺录用后开源） | **Demo**：暂无

### 📌 简介
语义传输只发转录文本与说话人嵌入以省带宽，但麦克风噪声会让识别器听错，接收端TTS把错词流畅复述且无从察觉。本文提出SWORD：发送端对同一录音生成5个增强变体（原始、MTL-Mimic、TF-GridNet三种观察相加混合），同一Whisper逐一解码后对齐成混淆网络，LambdaMART词级选择器依投票份额、整句置信度、强制对齐声学分等32维特征在分歧槽位选词。在LibriSpeech 10929条录音、9种噪声上，Whisper-base下WER较beam search低1.8–4.0个百分点，恶劣噪声下低3.2–12.0，每条仅传约370字节，比音频编解码器少4–33倍。

### 🔧 技术方案

**问题背景：** 语义发送端以转录为唯一载荷，识别器噪声下听错即是成品错误；在识别器前级联增强器常因处理伪影反使WER升高；现有方法要么每条录音只选一路信号（Conf-OA），要么对5份转录多数投票（ROVER），无法利用"某词只被少数变体说对"的词级互补性。

**模型架构：** 四段流水线：(1)变体生成，K=5：原始录音、MTL-Mimic增强输出、TF-GridNet按权重0.25/0.5/0.75的观察相加混合；(2)解码，同一Whisper（主实验base，另测tiny/small/large-v3-turbo，39M–809M）对每变体beam search（宽度5），计整句置信度ck（token对数概率均值）；(3)ROVER式对齐构建混淆网络，投票权重exp(ck)；(4)词级选择器：LightGBM实现的LambdaMART排序器，在争议槽位从候选词中打分选词，特征含投票、变体身份、置信与转录间距离、强制对齐声学分、槽位位置。接收端TTS可任意替换。

**核心创新：** (1)将iROVER的学习式判决升级为词级决策用于单识别器+多增强变体场景：排序器可凭声学证据推翻多数票，而Conf-OA、N-best重排每条只交出一份完整转录。(2)强制对齐声学支持特征：对每个候选词在各变体音频上teacher forcing重新打分，使选择依据声学支撑而非仅文本一致性，这是与ROVER投票的本质区别。(3)全组件可插拔且免重训识别器，给出首个在受控声学SNR梯度下评测、带配对bootstrap显著性检验的语义传输基准。

**训练策略：** 选择器在7800条拟合录音（600句×13条件、40说话人）上监督拟合：参考转录对齐槽位打0/1标签；LambdaMART取300棵树、至多8叶、学习率0.05，预设后不再调参；噪声为白噪声与MUSAN竞争说话人共6档SNR（0–30dB），转录经Whisper英文规范化。

### 📊 实验结果
**数据集**：LibriSpeech test-clean/test-other约22.5小时16kHz英文朗读语音共10929条录音，四个测试集：域内A/B、说话人无关、外部7类真实噪声

**主要指标**：
- 全条件WER（Whisper-base）：SWORD 12.41%/12.79%/23.73%（域内A/B、说话人无关），较beam search低1.8–4.0点，较Conf-OA低2.9–6.2点
- 恶劣噪声（0–5dB）：较beam search低3.2–12.0点，较Conf-OA低4.8–16.1点；域内A Severe带可用率超52%，beam search不足50%
- 载荷与代价：约370字节/条，比Opus/EnCodec少4–33倍，Severe带比Opus 12kbps低20.2–29.8点；单GPU 1.44秒/条（beam search 0.15秒）
- 消融：ROVER投票已较beam search低1.5–4.1点，学习选择器再降0.3–0.9点；增益随识别器增大缩减至0.2–0.7点

**是否开源**：暂无，承诺录用后开源系统与可复现清单

### ⭐ 评分：7/10
评分理由：将经典混淆网络与learning-to-rank干净地迁移到语义通信发送端，直击"增强反噬识别"痛点；显著性检验、说话人无关确认集与逐带消融使结论可信。不足在于创新偏组合式，仅评英文朗读语音与Whisper单一家族、无听感实验，选择器需7800条标注数据，且延迟换精度的定位较窄。属实验扎实的优质增量工作。

---

## 其余论文（快速浏览，未附全文精读）

- **Hiding a Voice From Speaker Encoders: Adversarial Protection Trained Over Measured Room Channels Evaluated Through Channel Models, Human Listeners and a Real Air Gap**（arXiv:2612.11755，评分 6/10）：https://arxiv.org/abs/2612.11755
- **Active Speaker Detection in Crowded Collaborative Classroom Environments**（arXiv:2612.11818，评分 6/10）：https://arxiv.org/abs/2612.11818

---

*Generated on 2026-12-09*
