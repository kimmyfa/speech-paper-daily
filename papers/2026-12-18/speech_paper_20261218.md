# 2026-12-18 语音论文速递

**共收录**: 13 篇 | **语音大模型**: 9 篇 | **语音前端**: 4 篇

> 目标日期 2026-12-18（北京时间）arXiv 语音相关论文共命中 13 篇。
> 以下是按评分排序的结果。

---

## 语音大模型

## [1] Project Alicization Technical Report: Building ALICE, a Modular Full-Duplex AI Companion with Long-Term Memory and Expressive Speech

**arXiv ID**：arXiv:2612.28911 | **方向**：语音大模型

**作者**：Project Alicization Team（Xiangxiang Ji, Chang Zeng, Xuan Shi, Junqing Ma, Chuanbo Hua, Xuehao Yang, Jun Liu, Xiaolong Lin）

**机构**：Project Alicization 独立团队（kkcc-1，论文未列正式机构归属）

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.28911 | **PDF**：https://arxiv.org/pdf/2612.28911.pdf | **代码**：https://github.com/kkcc-1/Alicization | **Demo**：暂无（模型权重见 https://huggingface.co/kkcc-x/Alice-Live ）

### 📌 简介
ALICE针对全双工语音代理既要亚秒级打断响应、又要秒级推理与工具调用的核心矛盾，提出一个模块化级联语音运行时：用单一epoch索引控制器把"投机起草"与"承诺提交"解耦，并行协调全双工语音核心、语音代理、长期记忆与表现力TTS四大模块。结果显示：FDB v1.5打断响应90.5%、FDB v3不流利工具pass@1达72.0%、FDB v2对话均分4.212/5，应答轮首音频p50仅0.589s；思考模式BBA 96.4%，纯CPU记忆检索26.5ms下LoCoMo10达77.08%，TTS将三语情感可控准确率提升至68.1–82.1%。

### 🔧 技术方案

**问题背景：** 端到端紧凑模型（Moshi、PersonaPlex）能以0.17–0.27s开口起话，但推理与工具能力弱（BBA仅4.4–19.1%）；朴素级联保留语言智能，却因阻塞式工具调用卡死播放、固定静音计时器误切犹豫、背景人声触发虚假轮次。句中修正、附和语与非指向性语音要求更细粒度的轮流控制，长期陪伴还需按人格隔离的记忆与稳定可控的声音。

**模型架构：** ALICE-Live由Qwen3-ASR-1.7B流式识别 + 本地BF16 Qwen3.8-27B对话主干（vLLM，可热插DeepSeek API）+ ALICE TTS（Fish Audio S2-Pro基座，每语约336MB可切换LoRA适配器）组成，轮次检测用VoxTurn、回退Pipecat Smart Turn。客户端以80ms包流送16kHz音频，VAD、轮次检测与流式ASR并行读取，经暂停策略、工具门控、Sentence切句、Language guard、Style Tagger进入合成，客户端以44.1kHz HRTF空间音频渲染；epoch安全轮流控制器分别追踪已生成文本、已渲染子句与已执行调用，epoch变更即刻在客户端与服务端作废旧音频与未提交写入。离线分支ALICE-Omni并挂Qwen3-Omni-30B-A3B-Instruct声学感知通道。

**核心创新：** (1) epoch化"早说话、晚承诺"：首次停顿即启动投机起草与流式TTS，但冻结首帧与外部写入直到轮次确认；用户中途修正（"改成七点"）静默丢弃旧稿，barge-in/backchannel/旁语/犹豫四类事件分别驱动打断、续播与守floor策略；工具按pure、eager、read_only、write四级门控，写入仅在确认静默结束后派发。(2) 在线零LLM的大五long-term memory：Fast层纯CPU、五通道（词法、多语E5、时序、音素、实体图）倒数排名融合，append-only SQLite账本 + Persona Role Vaults + Forget Tombstones + Priority Pinning，Offline Dreaming每日≤4次LLM离线固化，检索预算<50ms。(3) 情感可控三语TTS：两阶段训练（255MB监督LoRA + 81MB仅slow-transformer的GRPO适配，6项语音奖励含EmoRuler、BEATs、Qwen3-ASR、WavLM、UTMOS），4类情感标签句内切换、0.1MB连续强度权重与人声事件，Style Tagger逐子句预测且不污染对话历史，未加标签克隆不受损。

**训练策略：** 各模块独立训练与部署预算：TTS Stage1用约100小时日语与35–40小时中英混合数据（同说话人、标签中性句、情绪过渡、人声事件、耳语、无标签样本），Stage2冻结其余权重仅训81MB GRPO适配器；FDB v2客户端预缓冲400ms、待定写入最长等待4.0s、think求解器≤8步并最多持有开场子句250ms、ACP背景委派（Claude Code/Codex）建立约3.4s；FP8全栈稳态58.2GiB，NVFP4 27B降至26.8GiB且150.6 tokens/s（较BF16 +59.5%）。

### 📊 实验结果
**数据集**：Full-Duplex-Bench v1/v1.5/v2/v3、JA-119日语全双工套件、Big-Bench Audio(1k)、AudioMC(452)、MMAU/MMAR/MMSU/MMAU-Pro、τ-Voice v1(278任务)、LoCoMo10(1540项)、ProactiveBench/ENPMR-Bench/CharacterEval/ESC-Eval ZH/CPsyCounE、DEMAND/ESC-50混合噪声、Seed-TTS-Eval/CV3-Eval

**主要指标**：
- FDB v1.5打断响应90.5%、附和续播98.0%，应答轮首音频0.589s p50/0.595s p90
- FDB v3工具pass@1 72.0%、Tool F1 94.1%；FDB v2对话均分4.212/5（官方Gemini-2.5-Flash评审）
- 关键对比：pass@1超TML-Interaction-Small（68.0%，100任务中4个）、打断响应超GPT-Live-1（89.0%，200片段中3个）、对话分超GPT-Realtime（4.082，+0.13）；思考模式BBA 96.4%，DeepSeek主干τ-Voice单轮三域宏平均83.4%，ALICE-Omni听觉三集均分74.3%（比Live高8.8pp）、AudioMC 52.2%；LoCoMo10 Fast 77.08%居开源零LLM系统之首；TTS emotion2vec+准确率由5.0–17.9%升至68.1–82.1%

**是否开源**：Apache-2.0核心运行时已开源（GitHub），TTS三语适配器与Style Tagger权重以非商用许可发布于Hugging Face，VoxTurn/Kujira为非商用可替换组件；评测用官方脚本并提交部分成绩至榜单审核。

### ⭐ 评分：8/10
评分理由：论文在全双工语音代理的工程化上贡献扎实，epoch承诺解耦与turn-gated工具语义是该领域缺失的具体设计，评测横跨十余基准并含受控同机对比、匹配消融与McNemar显著性检验，开源完整度高。不足在于核心贡献偏既有模块的系统级整合而非新模型架构，部分领先幅度极小（90.5%对89.0%仅差3个样本）、τ-Voice为单轮试验，且主榜成绩是在关闭记忆/think/ACP的简化配置下取得，消费级GPU容量靠B300外推，实际落地验证略逊于报告的宏大覆盖面。

---

## [2] DuplexKV: Understanding and Learning KV Cache Eviction in Full-Duplex Speech Models

**arXiv ID**：arXiv:2612.29415 | **方向**：语音大模型

**作者**：Jungwon Choi, Saehoon Kim, Byungseok Roh, Juho Lee

**机构**：KAIST AI、Kakao

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.29415 | **PDF**：https://arxiv.org/pdf/2612.29415.pdf | **代码**：https://github.com/jungwon-choi/DuplexKV | **Demo**：暂无

### 📌 简介
全双工模型每帧都为双方音频写KV缓存，显存随时长线性增长，而既有驱逐只看新近度与注意力，忽视内容与声道。本文在两个主干MiniCPM-o 4.5与Raon-SpeechChat上分析，发现轮控token丢失代价最高、next-token损失对回复劣化失明；提出轻量L0-Gate（8193参数）在预算下与主干联合训练，推理融合gate、注意力与新近度，并以裁判判决微调（JET）。DuplexKV+JET在FDB v1.0用户打断上两主干均居基线之首（M=32 judge 4.46/TOR=1.00，超Full KV 4.03），长会话优势扩大。

### 🔧 技术方案

**问题背景：** 商用服务只能靠滑窗或截旧限定缓存，而全双工缓存每帧含静默都追加KV，长会话需有界。现有判据源自文本LLM，刻画不了双声道交错缓存中内容与声道的代价差异；训练损失也对"仍抢轮但回复丢内容"不敏感。

**模型架构：** 架于两个开源主干：MiniCPM-o 4.5（Whisper编码器50帧/秒MLP压缩5倍，每秒写10用户音频+2标记+1轮控token，语音在缓存外解码）；Raon-SpeechChat（Mimi codec 12.5Hz，每80ms帧写用户/智能体音频各1token，16码本嵌入求和入缓存）。DuplexKV增设共享L0-Gate头（RMSNorm+线性层，hidden 4096，8193参数），由末层表征输出保留logit；token分5类（用户/智能体音频、智能体文本、轮控、豁免预算前缀），推理时每KV头按三通道百分位名加权和取Top-M驱逐。

**核心创新：** (1) 预算掩码两遍训练：Full KV前向停梯度供表征，损失在gate硬Top-M掩码下取得，直通估计器回传驱逐代价，区别于拟合Full KV输出/注意力目标的DMS/TrimKV。(2) L0正则：按Hard Concrete期望开闸比例加λ·L0拉开top-M之外token的分数；训练掩码仅由gate决定，使gate学排序而非纠正统计偏差。(3) JET：各头保留不一致（0<保留比例<1）的词级token交Qwen3.8-27B二值判定，冻结主干用类平衡CE微调gate，监督对准生成回复。

**训练策略：** Behavior-SD训练集105,178条双通道对话（验证932），窗口60s、每设备每步1窗口。gate与主干LM联合训练，编码器/解码器冻结；300步、训练预算M=64；AdamW（wd 0.01）、cosine+5% warmup、主干lr退火至0.1×峰值；MiniCPM：gate 3e-4/主干1e-5、λ=0.05、推理权重0.2:1:1、8×A100-80GB；Raon：gate 1e-4/主干3e-6、λ=0.01、权重1:2:3、16×A100；bfloat16、梯度裁剪1.0、Hard Concrete β=2/3,γ=-0.1,ζ=1.1。JET每主干1000条对话M=32收集判决、主干冻结、gate lr 1e-5/3e-4、300/400步、η=1；λ与权重按验证集judge分选定。

### 📊 实验结果
**数据集**：FDB v1.0用户打断（200 episodes）、Behavior-SD验证集185个打断episode、otoSpeech长会话（58场、20小时、最长24.9分钟）；judge gpt-5.6-luna（次裁判QWK=0.885）

**主要指标**：
- FDB judge score：MiniCPM M=32时DuplexKV+JET 4.46（TOR=1.00），超最强基线AudioKV 4.28与Full KV 4.03；M=64得4.44（TrimKV 4.35）
- Raon：M=32时+JET 3.90（TOR 0.98），3.78的R-KV仅TOR 0.59；M=64得4.27（基线最高4.12）；JET使M=32由3.53提至3.90
- 长会话M=64：DuplexKV稳定3.79–3.89，最高基线1–24分钟由3.78跌至3.00、差距0.01扩至0.85；JET 4.19–4.48超Full KV
- 关键对比：开销上Full KV下Raon自第10分钟延迟超80ms帧预算、20分钟VRAM+10.3GB；DuplexKV M=64仅+0.042GB，单卡4并发p95实时率0.61；消融去gate通道8组合全降分（Raon M=32降0.94）、仅新近度通道低2.13分

**是否开源**：代码开源（https://github.com/jungwon-choi/DuplexKV ），Demo暂无

### ⭐ 评分：8/10
评分理由：首次系统测量全双工缓存构成与逐类token丢失代价，发现轮控token最贵、next-token损失对回复劣化失明，并据此设计可学习的驱逐策略；预算掩码两遍训练与JET把监督对准生成回复而非语言建模，方法动机清晰。实验横跨两个主干、十余基线、三档预算与20小时长会话，配对bootstrap与双裁判校验使结论可信，显存与延迟实测补足了部署视角。不足在于评测集中于打断任务、依赖LLM裁判打分、仅覆盖英文与两个主干，跨范式泛化证据有限。属实验充分、可直接落地的实质性贡献。

---

## [3] Gemjev-EG2: Extensible Single-Pass Audio Decisions with Typed Decision Tokens on EmbeddingGemma 2

**arXiv ID**：arXiv:2612.27526 | **方向**：语音大模型

**作者**：Chandan K A Reddy, Artem Dementyev, Bala Manikya Prasad Puram

**机构**：Google LLC

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.27526 | **PDF**：https://arxiv.org/pdf/2612.27526.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
手机端常需对同一段音频同时输出质量评分、说话人验证、噪声类型与SNR等多种决策，传统方案要么每个任务一个专家模型，要么用自回归音频大模型逐token解码，成本高且新增任务会扰动已有输出。本文提出Gemjev-EG2：在开放端侧多模态嵌入模型EmbeddingGemma 2（EG2）上，以冻结的Gemma 4 E2B Conformer为音频编码器、EG2文本主干为双向决策trunk，为每个决策附加一个学习型决策token并用"Jev mask"限制其只能读取共享音频上下文与自身，配合score/noul/choice三类typed readout，单次非自回归前向即输出17项决策。作者证明该mask带来严格的可扩展性：在完整EG2权重上追加第18个决策仅使已有输出变动≤1.3e-12，而token互看设计变动达38%。模型在说话人/来源不相交划分上取得空间质量PCC 0.770、单声道质量0.864、VoxCeleb1-O EER 1.85%、噪声类型准确率87.5%、SNR误差1.14dB；训练后追加的欺骗检测达13.9% EER且所有既有输出逐位不变。

### 🔧 技术方案

**问题背景：** 共享编码器+独立head的方案每个head只能看到池化统计量，无法定位时间上的证据（如词间噪声、间歇卡车声）；音频LLM以文本作答需多步串行解码、MOS/SNR等连续目标须离散化，且微调新任务会改变所有已有答案。DETR/Q-Former式学习型query因互相注意而不满足"加任务不动旧输出"。

**模型架构：** 输入10s/16kHz音频（立体声取mid通道+8个双耳线索，可选≤6s注册语音）。编码器为冻结的12层Gemma 4 E2B Conformer（宽1024、303.3M参数，128带log-mel、4×下采样至25Hz），作者验证其与EG2音频塔271/271个非纯量张量逐位一致；暴露13层中间表示，用可学softmax层混合（质量/说话人各一组）组合。token序列为BOS、STEREO、SEP、8个ENR、SEP、250个AUD、17个DEC，宽512共279 token，喂入EG2文本主干（24层双向、宽512、FFN 2048、GQA 4Q/2KV、5:1滑窗+全局、RoPE、PLE，136,391,704参数严格加载）作决策trunk。所有DEC共享同一RoPE位置；Jev mask中被禁logit置-2.4e38使注意力权重恰为0。读出分三类：score头对序数锚点（MOS 9锚点、SNR 21锚点）取softmax期望，noul头输出二值margin，choice头输出类分布；旁路speaker分支（TDNN+ASP，3.2M，256维L2嵌入）与VoiceAuth token融合为α·cos+β+γ·margin。三条bypass highway（池化质量特征、40维声学描述子、双耳线索）直接馈入head。总参数约452M，单10s片段约234 GFLOP。

**核心创新：** (1) Jev决策mask与可证明的非干扰性：上下文永不读决策token、每个决策只见上下文与自身、注册信息仅验证决策可见，作者给出5条命题证明，并在公开EG2权重float64全尺寸验证——追加决策对17个输出的扰动≤1.3e-12（对照query互看方案达38%相对变化、全双向达76%），换注册语音或去注册时其余16个输出逐位不变。(2) 共享决策位置+padding不变性：所有DEC置于同一位置，输出与批内padding和slot顺序无关，而按槽位排布会使扰动达1.14；上下文KV可缓存（约12.9MB/10s clip），后加决策仅多1个token，计算成本约0.13%。(3) 零回归任务添加协议（P1冻结基座/P2私有容量/P3联合微调）：在训练好的模型上以761,103参数、4k步追加欺骗检测，既有指标全部不变且新任务13.9% EER优于联合训练的16.6%。另发现EG2原生音频接口（仅取末层投影）丢失低层声学线索，学习多层接口在空间质量上高0.04 PCC。

**训练策略：** 数据含Spatial-MOS 10,432条立体声（10次评分活动）、Mono-MOS 11个来源池（训练21,722）+外部集、VoxCeleb2 5,994说话人约109万条（20%说话人整体留出）、6类真实噪声与12k条朗读语音在线混合（SNR均匀[-5,30]dB、20%纯净）、ASVspoof 5 track 1共182,357条。损失为掩码均值加权和：HL-Gauss直方图交叉熵+Huber（MOS：σ=0.4、λ=0.5、δ=0.5；SNR：σ=2dB、λ=0.05、δ=3dB）权重1，VoiceAuth BCE、AAM（s=30、margin线性预热至0.2/2k步、5,994类心）权重1，噪声检测/类型/SNR各0.5（类型用0.05标签平滑）。AdamW β=(0.9,0.98)、核权重衰减0.01、逐组全局范数裁剪1.0、预热+余弦衰减至峰值5%；lr分组：trunk 5e-5、speaker分支1e-3（joint阶段1e-4）、其余（含决策token）5e-4；batch 64（每任务族16条+2个3s辅助crop）。课程式：pre 10k步→speaker 20k步→joint 6k步（单阶段对照6k步）；head dropout 0.1、立体声左右交换、0.5概率空间窗口增强；每run单张TPU v5e、JAX/Flax、约1.3-2步/秒。

### 📊 实验结果
**数据集**：Spatial-MOS（10,432条10s立体声，9维MOS）、Mono-MOS（11源池化+351条外部测试）、VoxCeleb2/VoxCeleb1-O（37,611 trials）、合成噪声混合集（6类真实噪声、3,072测试）、ASVspoof 5 track 1（评测含未见攻击A17-A32与74.5%编解码器）

**主要指标**：
- 空间质量：平均PCC 0.770；单声道质量：0.864（外部集0.738）
- 说话人验证：VoxCeleb1-O EER 1.85%（AS-Norm后1.74%），495人全对评估TPR@FAR=1e-4为70.6%
- 噪声：检测准确率99.28%、6类类型准确率87.5%、盲SNR MAE 1.14dB
- 关键对比：追加欺骗检测EER 13.9%（AUC 0.931），优于联合训练16.6%与RawNet2/AASIST基线>29%；对比ECAPA-TDNN EER 0.87-1.01%约为其1.7-2倍但零回归；消融：去trunk使SNR误差+0.31dB、噪声类型-4.5pt；冻结trunk保持质量与验证性能

**是否开源**：论文未提供本工作的代码、模型或Demo链接（正文提及"released inference tool"但无URL），暂无；其依托的EG2与Gemma 4为Apache 2.0开放权重，ASVspoof 5数据为ODC-By 1.0。

### ⭐ 评分：7/10
评分理由：将"决策token+mask"从工程技巧提升为带形式化证明与全尺寸数值验证的零回归可扩展接口，是本文最扎实的贡献，对端侧多任务音频系统的发布流程有实际价值。实验覆盖六大任务族17项决策、双音频接口、双训练配方及pretrain/random/frozen/no-trunk完整对照，且诚实修正了前版Mono-MOS测试集泄漏，严谨性高于同类。不足在于：头条模型为单次运行、噪声测试集为合成、验证性能落后ECAPA-TDNN约2倍、追加欺骗检测离SOTA尚远，且未给出代码链接削弱可复现性；trunk对质量任务增益有限也说明架构收益偏窄。总体属实质贡献充分、实验较扎实的系统型工作。

---

## [4] Audio-NSP: Data-Centric Semi-Autoregressive Generation for Large Audio-Language Models

**arXiv ID**：arXiv:2612.28142 | **方向**：语音大模型

**作者**：Liang Cao, Xize Cheng, Dongjie Fu, Weihao Wu, Fuming You, Zhiyong Wu, Haifeng Hu

**机构**：清华大学深圳国际研究生院、浙江大学、腾讯

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.28142 | **PDF**：https://arxiv.org/pdf/2612.28142.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
大型语音-语言模型（LALM）因音频序列极长、逐token自回归解码而推理延迟高。本文提出Audio-NSP（Next Sequence Prediction），仅通过数据中心化的监督微调（SFT）——重排训练序列、追加锚点-掩码块并定制分块注意力掩码——在零参数、零结构改动下激活预训练LALM的半自回归并行生成。针对文本低熵与音频高熵造成的"解码困境"，提出模态感知动态截断：文本用严格阈值τ=0.8、音频用宽松阈值τ=0.2自适应决定每步接受长度。在VITA-Audio骨干上，ASR平均加速3.11倍（最高3.42倍）、TTS约1.93倍，质量退化显著小于MTP基线（如AIShell WER仅+0.35%对MTP的+2.78%）。

### 🔧 技术方案

**问题背景：** LALM部署受限于音频token序列比文本长数个量级导致的解码延迟。现有方案中，原生NAR架构需从头预训练、破坏基座跨模态推理能力；MTP与投机解码虽保留骨干，但引入额外草稿头/模型带来显存开销，且轻量头难以建模连续声学映射，在音频任务上造成严重质量退化。

**模型架构：** 以VITA-Audio-Plus-Vanilla为骨干，文本与离散音频token共享自回归解码器。训练时将原始交错序列X与K个"锚点-掩码块"拼接：每块由起始锚点token加W−1个可学习掩码token组成（W=4），掩码位置嵌入显式赋回原序列逻辑位置。定制注意力掩码使原序列保持因果注意、各块可见其历史前缀且块内双向可见、块间互相隔离。推理采用"预测-验证-接受"循环：每步并行预测一个块，按模态感知Top-1置信度阈值决定接受长度L∈[1,W]，丢弃未接受部分直至EOS。

**核心创新：** (1) 数据中心化半自回归SFT：借鉴SDLM，将下一token预测扩展为动态长度块预测，通过追加块构造（而非就地掩码）把任意数量预测块打包进单条序列，一次前向计算所有块的并行CE损失，无需任何架构改动或额外参数即可激活并行解码。(2) 模态熵差异分析与模态感知动态截断：论文通过CDF统计揭示语音一对多映射使音频token分布平坦（Top-1仅0.4已属高置信），统一文本阈值会使音频退化为单步自回归、固定步长则破坏保真度；按token模态切换τ_text=0.8/τ_audio=0.2，在高置信区加速、高熵边界回退细粒度步长。(3) 验证指标鲁棒性：对Top-1置信度、Top-10概率和、熵三种截断指标消融，三者经适当阈值调参均可达相近Pareto前沿，Top-1因零开销成为部署默认。

**训练策略：** 骨干为VITA-Audio-Plus-Vanilla，在其开源训练语料子集上SFT；块长W=4，采用动态打包策略（序列不超最大上下文窗L_max则为全部有效位置追加块，超限则均匀采样K个起点）。损失仅在掩码token上计算标准交叉熵（式3按K·W归一化）。学习率5e-6，batch size 256，训练140k步。论文未报告优化器与混合精度细节。中文ASR转写用Paraformer、英文用Whisper-large-v3。

### 📊 实验结果
**数据集**：ASR：WenetSpeech-meeting/net、AIShell-test、LibriSpeech-clean/other；SQA：LlamaQuestion、TriviaQA、WebQuestion（含S→T与S→S两种口径）；TTS：Seed-test-zh/en/hard、LibriTTS-clean。加速以TPS（每前向步生成token数，硬件无关理论加速比）衡量。

**主要指标**：
- ASR平均WER：Audio-NSP 5.71%（基线4.51%，退化+1.20），MTP退化+2.14；平均加速3.11×，最高LibriSpeech-clean 3.42×
- AIShell-test：WER 2.29%（+0.35）对MTP 4.72%（+2.78），加速3.17×
- SQA平均ACC：51.51（−1.64）对MTP −1.78，平均加速2.40×
- TTS平均WER/CER：4.06%（+0.29）对MTP +0.68，加速1.93×；Seed-test-hard仅+0.66对MTP +1.84
- 关键对比：同等加速下质量退化约为MTP的一半（ASR +1.20 vs +2.14），TTS全基准WER/CER严格优于MTP；截断指标消融：Top-1>0.20达2.13×/WER 2.64%，熵<4.50达3.23×/3.39%

**是否开源**：暂无（论文未提供代码或Demo链接；骨干VITA-Audio与训练语料为开源）

### ⭐ 评分：7/10
评分理由：首次将SDLM式数据中心半自回归范式引入LALM，零参数开销即获1.9–3.4倍理论加速，且对文本/音频熵差的实证分析与模态感知截断设计针对性强、动机扎实，消融覆盖阈值扫描与多种验证指标，实验跨ASR/SQA/TTS较充分。局限在于TPS为硬件无关的理论加速比，未报告墙钟延迟与实测吞吐；仅在VITA-Audio单一骨干、W=4单一块长上验证，SQA的S→T口径略逊于MTP；未开源代码影响可复现性。整体属实质性的工程-方法结合贡献，接近但未达突破性水准。

---

## [5] MMAX-ja: A Japanese Audio Benchmark that Localizes, Extends, and Audits Its Source Benchmarks

**arXiv ID**：arXiv:2612.28201 | **方向**：语音大模型

**作者**：Daisuke Niizumi, Yukiya Hono, Haesung Jeon, Ryo Sato, Hayato Futami, Quentin Jodelet, Yu Nakagome, Yuki Ito, Yusuke Fujita, Yui Sudo

**机构**：Noetra Corp.（东京，日本；属日本经产省 METI 与 NEDO 主导的 FRONTia 国家项目）

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.28201 | **PDF**：https://arxiv.org/pdf/2612.28201.pdf | **代码**：https://huggingface.co/datasets/noetra/MMAX-ja | **Demo**：暂无

### 📌 简介
现有音频大模型（LALM）评测基准（MMAU、MMAU-Pro、MMAR）均为英文，无法评估区域语音理解，且直接翻译会退化为考本地常识而非真实听力。本文提出 MMAX-ja：含 8080 题的日语音频理解基准套件，将三大基准翻译本地化（7305 题）并以日本本土音频扩展 775 题，采用 LLM-人类双重质量门的人机协同管线构建。评测五个 LALM 表明翻译前后得分高度一致（|Δ|≤0.057），同时审计出上游基准 394 道问题题与 231 道本地知识题，揭示其可翻转子类别排名，并暴露所有模型在细粒度歌声属性感知上的共同短板。

### 🔧 技术方案

**问题背景：** LALM 评测依赖英文全局基准，区域音频理解不在其覆盖范围；文本基准的机器翻译已被证明会引入噪声损害效度，而朴素的区域化改编可能只考"教条式本地常识"而非听觉感知。既有音频区域基准（韩、波斯语等）均非三大标准基准的忠实对应物，人工审计工作 ORCA 仅覆盖小部分且未检查选项。

**模型架构：** MMAX-ja 是基准套件而非模型，由 MMAU-ja、MMAR-ja、MMAU-Pro-ja 三个子基准组成，共 8080 题、7980 个独立音频。两条构建轨道：Translation 轨道逐题英译日（保留原始音频与缺陷以忠实原意图，MMAU 采用公开 test-mini 子集）；Extension 轨道基于日本声景库 INCE-J（环境音，600 题）、JVS-MuSiC（27 歌手）与 PJS（66 片段）合成歌声题（175 题，含 25 道多音频对比）。语音类题目保留英文音频；MMAU-Pro 指令遵循题以日语指令、英文作答沿用原指标。

**核心创新：** (1) 跨语言验证即基准审计：翻译质量检查与上游缺陷检测合二为一，Verify 块按语义对齐、日语质量、原题缺陷、本地知识四标准逐题标记，按 MMLU-Redux 范式分类，全量审计 7305 题，规模约为 ORCA 的三倍且首次覆盖选项本身。(2) 带音频/去音频双跑的 Benchmark 质量门：扩展题收敛后让 LALM 在有/无音频下作答，有音频正确率衡量难度、无音频掉分衡量音频贡献度，自动剔除可凭文本先验作答、选项泄漏或不需听音的伪听力题。(3) 首个音频域本地知识干扰的定量证据：区分"普适听觉能力向区域声音的迁移"与"本地常识记忆"，以对照实验证明后者会污染评测，指导区域基准设计原则。

**训练策略：** 构建流程为 LLM 起草→12 名人工评审→Gemma 4-31B-it 验证→人工裁定/修正→LLM 重生成，迭代至无未决标记；一名裁判投入超 80 小时；使用人工维护的双语术语表保证跨题领域术语一致。审计结果：7305 道平行题中 394 题可疑（5.4%，主要为非音频依赖与缺正确答案，集中于 MMAU-Pro 的 Acoustic Trend Estimation 与 Temporal Reasoning），338 题（85.8%）未被 ORCA 覆盖；231 题涉及本地知识（3.2%），其中 83.5% 绑定印度/中国文化。

### 📊 实验结果
**数据集**：MMAX-ja，8080 题（MMAU-ja 1250、MMAR-ja 1250、MMAU-Pro-ja 4868 MCQ+87 IF+625 Open），扩展音频 1.5 小时；评测对象为 Qwen2.5-Omni-7B、Qwen3-Omni-30B-A3B、Nemotron-3-Nano-Omni-30B、Gemini 3.6 Flash、Gemini 3.1 Pro。

**主要指标**：
- 翻译一致性：日语与英语配对得分差 |Δ|≤0.057（除 Qwen2.5 外 ≤0.033）；Qwen3 单语言才答对的题目仅 13.6%，接近选项重排的 11.8%
- 最佳模型（Gemini 3.1 Pro）：MMAR-ja 0.846、MMAU-ja 0.818（人类英文基线 0.822）、Pro MCQ 0.728、IF 0.989、Open 2.662
- 声景扩展题：五个模型平均高于翻译题 0.12–0.15；歌声扩展题：低 0.07–0.27，调性/速度/音色组无模型超过 0.51，歌词理解组全部答对
- 关键对比：去音频后扩展题准确率降 0.34、翻译题降 0.23；Temporal Reasoning 子集上 Qwen2.5 从 0.678 跌至 0.250（排名由第 1 变最末）；剔除 394 题总分最多变动 2.0 分；本地知识音乐题平均降 0.08（p=0.005）

**是否开源**：基准与问题题清单已在 HuggingFace 发布（https://huggingface.co/datasets/noetra/MMAX-ja ），协议 CC BY-NC-SA 4.0；构建配方语言无关。

### ⭐ 评分：7/10
评分理由：作为基准论文工程扎实，人机协同管线与"跨语言验证即审计"的设计将翻译副产品转化为上游基准缺陷的系统性证据，394 道未见于 ORCA 的问题题与本地知识干扰的定量结论对社区有直接实用价值。实验充分：双语配对、题目级一致性、去音频消融与置换检验均到位。局限在于无新模型或方法贡献，翻译轨道依赖商业 LALM 判分且语音类题目未真正本地化音频，日语扩展规模较小（775 题）。整体属实质贡献且可复用的区域评测基础设施工作。

---

## [6] Are the Judges Really Listening? Causal Acoustic Grounding for Reliable Long-Audio Evaluation

**arXiv ID**：arXiv:2612.28509 | **方向**：语音大模型

**作者**：Zekai Sun, Huanjie Wang, Yuhua Wen, Keqi Chen, Huijun Lian, Yingming Gao, Ya Li

**机构**：北京邮电大学（BUPT）

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.28509 | **PDF**：https://arxiv.org/pdf/2612.28509.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
本文揭示长音频评测链路的隐蔽失效：随着生成长度增加，生成器与LLM评审都逐渐脱离声学证据、依赖语言先验，导致榜单奖励"只会流畅写作却没在听"的系统。作者将该现象形式化为文本先验主导（TPD），提出因果声学锚定（CAG）闭环框架：生成端用文本先验抑制解码（TPSD）在声学区分度衰减时自适应压制无音频影子路径；评审端用反事实因果扰动置信度（CCPC）以分段掩蔽与20dB噪声扰动的差分响应审计评审，并据此对排行榜加权重排。实验中TPSD使声学反事实差距ACG从0.716升至0.786，CCPC冻结权重在污染压力下Kendall τ保持0.927，而Access规则落后达0.117。

### 🔧 技术方案

**问题背景：** 现有"生成器—评审—排行榜"范式假定模型忠实利用录音、评审能感知音频，但此前工作只优化单点组件而从未检验两者耦合：生成器与评审可共享同一文本先验捷径，产生流畅却无音频依据的答案并获得稳定高分；当所有评审犯同样错误时，一致性与置信度指标也无法纠错，榜单表面稳定实则排序失真。

**模型架构：** CAG为免训练的推理期闭环，含三级组件。诊断层TPD：固定文本前缀，计算全音频分布p_F与音频消融分布p_T的JS散度D_t追踪声学区分度衰减。生成干预层TPSD：双流解码，主路径保留全音频logits z_F，影子路径以∅音频得z_T，以sigmoid门g_t=σ(a(τ_D−D_t)+b(τ_R−R_t))联动4-gram重复风险R_t，仅在区分度崩塌前介入，输出修正logits z̃_t=z_F−λ_max·g_t(m⊙z_T)，m屏蔽特殊token，影子每步刷新（k=1）。评审审计层CCPC：对每个评审j计算分段掩蔽方差与γ倍噪声扰动方差之差，辅以带符号效应Δ_j↓验证方向；聚合层将q_j=[CCPC]₊·1[LCB95(Δ_j↓)>0]归一化为冻结权重w_j重加权各系统得分并argsort出榜。

**核心创新：** (1) 首次把生成器与评审的共同脱离形式化为管线级失效TPD，用同一前缀下双分布JS散度随生成位置的衰减量化之，区别于既有只处理幻觉或只分析评审偏差的单点工作。(2) TPSD区别于Contrastive Decoding/DoLa/CAD的固定对比：以"声学区分度+重复风险"双信号构成预备式门控，仅在检测到接管时条件性压制影子路径，规则是"语义变化时决策应变、语义保持时应稳定"，避免误伤正常解码。(3) CCPC以"掩蔽敏感−噪声稳定+方向校验"三重条件审计评审，掩蔽应降分、20dB噪声应无响应，能区分音频不敏感、干扰过反应与方向错误三类伪可靠评审，且权重仅在审计集估计后冻结，杜绝测试集泄漏。

**训练策略：** 本文无模型训练，属推理期干预与审计聚合。主生成器Qwen2.5-Omni-7B，迁移验证用Qwen3-Omni-30B-A3B及Whisper-tiny–Qwen3-1.7B级联；本地解码fp16、4张NVIDIA H20，远程生成与评审temperature 0。TPSD超参（τ_D、τ_R、a、b、λ_max）在50条pilot集上固定，64条留出集不再调参。诊断轨迹：16条AudioMC（512 token上限）+6条AISHELL-4（256上限）共17组保留设置；TPSD主测64条留出项、192 token上限；审计80条按seed 2026分30审计/50评测；噪声为零均值高斯、SNR 20dB、编码前叠加16kHz波形；置信区间用2000次配对item bootstrap（seed 2026）。

### 📊 实验结果
**数据集**：Audio MultiChallenge（英文长音频对话，16kHz单声道）、AISHELL-4（中文会议，16kHz）；榜单实验20系统×10评审×50留出项，后验扩至41系统、13-17评审压力面板。

**主要指标**：
- TPD诊断：17组设置D_t随生成位置相关性全为负，均值ρ=−0.908，首末bin平均降幅92%
- TPSD vs Vanilla：LRR 0.016→0.008，ACG 0.716→0.786（+0.070，95%CI[0.033,0.111]）；vs DoLa LRR −0.042[−0.080,−0.011]；强制长度控制下LRR降0.045[0.011,0.080]
- CCPC审计：10评审中仅Gemini-3.1-Pro（CCPC=2.340，w=0.755）与ASR+GPT-4.1（0.758，w=0.245）获正权重，4个纯文本评审权重全为0；14名人类标注者评分的排序被CCPC复现（标注者间Spearman=0.821）
- 关键对比：榜单排序干净20系统面板CCPC Kendall τ=0.926（Equal为0.884）；注入反锚定评审的剂量4污染下，CCPC比Equal/Access/Confidence分别高Δτ=0.163/0.117/0.139（均p<0.001）

**是否开源**：论文未提供代码、数据或演示链接，暂无开源信息。

### ⭐ 评分：7/10
评分理由：论文最大贡献是把"评审是否在听音频"从直觉变成可操作的反事实审计量，并首次以闭环贯通生成、评审、聚合三环节，问题定义与CCPC设计具有真实原创性，对长音频榜单方法论有直接价值。实验链条完整：机制诊断、干预消融、评审审计、端到端重排序逐级验证，统计口径严谨（配对bootstrap、预注册判据、不填补缺失）。但局限也明显：TPSD对Vanilla的LRR改善置信区间含零、优势主要在与DoLa的对比中确立；41系统扩展与污染实验均为post-hoc构造，排序参照依赖模型共识而非充分人类金标准；且全文无任何训练组件，方法本质是推理期技巧与审计协议，泛化到新任务范式待验证。属实质贡献、实验较充分的系统性工作。

---

## [7] Duplex-Qwen3-4B: A Full-Duplex Language Model That Listens While It Speaks

**arXiv ID**：arXiv:2612.28729 | **方向**：语音大模型

**作者**：Aradhye Agarwal

**机构**：arXiv未提供

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.28729 | **PDF**：https://arxiv.org/pdf/2612.28729.pdf | **代码**：https://huggingface.co/aradhye/duplex-qwen3-4b（含inference.py） | **Demo**：暂无

### 📌 简介
本文提出基于Qwen3-4B-Instruct-2507的全双工语言模型Duplex-Qwen3-4B，解决轮次式语音助手无法边听边说（抢话、让话、附和、耐等）的问题。模型跑在80ms帧时钟上，双token通道，分解式输出头解耦"何时说"与"说什么"；用397个话轮案例注册表合成4,237段对话（65.8h）加1,000段合成碰撞，单一权重可扮演双方并自对弈。结果：受"先说"指令时1s内开口率99–100%，"等待"时0%；自对弈14次同时开口12次化解；验证集content ppl从33.0降至4.30。

### 🔧 技术方案

**问题背景：** 现有全双工系统（dGSLM、Moshi、LSLM等）直接建模音频，把"何时说"与"怎么说"耦合，难以归因与训练；真实双声道语料稀缺、无指令跟随、不体现时序决策动机。本文将时序剥离到token层，用文本作语音的最窄接口。

**模型架构：** 对话切成80ms帧，每帧读对侧token、写自身token。输入为双通道嵌入求和：e_t=U[x_t]+A[y_{t-1}]，E为冻结的Qwen3嵌入表（151,936×2560），U是可训练副本以区分"你说"与"我说"，另加PAD/EPAD/START/user-pad四个新向量。输出分解为两叉：3类type head（W·h_t+b）判帧类型，词分布由冻结绑定头softmax(E·h_t)给出，即P(word)=π_WORD·P_LLM(w)；EPAD在词前一帧预告起点，推理以文法约束强制。训练参数521M（LoRA 132.1M+U表389M+新向量），基座4B冻结；一份checkpoint双向扮演双方。

**核心创新：** (1) 分解式输出头：将帧类型决策（86%帧为静音）与词内容分离，冻结词表头只在词帧计算，避免静音主导的softmax干扰基座分布，且type温度可独立控制时序果断性而不改内容。(2) 因果严格的话轮数据管线：397案例×25族注册表，写手LLM只写延迟区间由代码抽签定时，时序分布实测自Switchboard-1（gap中位130ms、34%重叠起步、附和3.9次/分、230wpm）；"助手不得预知未来"规则与逐帧修复保证动作只依赖已听到的词；Qwen3-TTS-12Hz-1.7B配音、Qwen3-ASR-1.7B校验、Qwen3-ForcedAligner-0.6B对齐后即删音频。(3) 角色对称+自对弈评测：对话双向导出，两份checkpoint以160ms延迟互喂token闭环运行，把时序错误以行为方式显式暴露。

**训练策略：** 损失为逐帧平均NLL：type头CE+词帧上词片CE。10,456条帧记录（train/val=10,247/209，脚本哈希分集），单序列≤3,000帧。批2×13累积=26段对话，2轮共790步，1×H200约48分钟；lr分组：LoRA 1e-4、新向量/type头3e-4、U表2e-5，warmup 30步，梯度裁剪1.0，weight decay 0；基座bfloat16、可训练参数float32。推理每帧一次前向带KV cache，type温度1采样、词贪心。

### 📊 实验结果
**数据集**：自建合成集4,237段对话（65.8h，51,640事件）+1,000段合成碰撞，双向导出10,456条帧记录；时序统计实测自Switchboard-1；评测用留出开场prompt（助手88/用户87）与80段留出对话自对弈。

**主要指标**：
- 开场可控性：speak-first下1s内开口100%（助手）/98.9%（用户），中位首词0.24s；wait下0%；无行消融仅27.3%/66.7%
- 自对弈碰撞：14次同时开口12次归一、9次口头条让，中位重叠0.48s（训练碰撞0.56s）；约70分钟自对弈60次让话（36次紧跟3s内重叠）；无碰撞消融10分钟0让话
- 验证指标：loss 0.384，content ppl 4.30（基座33.0），词片acc 62.8%，PAD acc 97.4%，词帧recall 94.9%，EPAD recall 43.8%
- 关键对比：opener跟随率100% vs 消融49/80，证明可控性来自数据开场行而非基座读prompt

**是否开源**：完全开源：模型与推理脚本Apache-2.0（https://huggingface.co/aradhye/duplex-qwen3-4b ），对话时间线与帧数据集CC BY-4.0（aradhye/duplex-conversations、aradhye/duplex-frames）。

### ⭐ 评分：7/10
评分理由：把全双工时序决策干净分解为文本层问题，分解头+EPAD文法+因果数据管线设计严谨，521M参数、单卡48分钟可训练。opener控制与自对弈碰撞化解证据充分，但评测全靠留出prompt与合成用户，无人评、无真实语音基准，知识保持未测，不结束、礼貌循环等失败模式未解决。作为全双工S2S骨干是扎实贡献，单作者、单运行、仅英文限制结论强度。

---

## [8] Improving Model Expressivity and Speaker Matching in Low-Latency Voice Conversion

**arXiv ID**：arXiv:2612.28111 | **方向**：语音大模型

**作者**：Anders R. Bargum, Simon Lajboschitz, Stefania Serafin, Cumhur Erkut

**机构**：奥尔堡大学（哥本哈根，丹麦）；Khora & Heka VR（哥本哈根，丹麦）；丹麦技术大学（巴勒鲁普，丹麦）

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.28111 | **PDF**：https://arxiv.org/pdf/2612.28111.pdf | **代码**：https://github.com/abargum/improving-vc | **Demo**：https://improving-vc.github.io/

### 📌 简介
针对实时语音转换（VC）在零样本场景下因轻量架构与离散内容表示丢失韵律而导致的说话人相似度不足问题，本文提出一个严格因果、低延迟的并行编码器-解码器框架：通过基于F0/周期性/浊音/响度的正弦加噪声激励信号显式补回韵律，并引入互补说话人编码器以因果MHA将时变说话人token与全局说话人嵌入融合，同时采用编码器专属的信息扰动促进特征解耦。在LibriTTS/VCTK零样本评测中，SECS达80.83%（较StreamVC提升3.02pp、较RT-VC提升4.18pp），F0 PCC 0.885、S-MOS 3.25均为最优，CPU端到端延迟仅64.9ms。

### 🔧 技术方案

**问题背景：** StreamVC（因果编码器蒸馏HuBERT单元）与RT-VC（DDSP发音合成+冻结WavLM特征）虽实现实时VC，但说话人相似度明显低于离线方法。根源有二：轻量架构容量不足以把完整说话人特性编码进单一静态全局嵌入；离散单元或发音式内容表示丢弃了韵律信息，形成时变说话人特征无处承载的表征缺口。

**模型架构：** 四条并行的编码器-解码器流，全部由膨胀残差1D卷积块（神经音频编解码器风格）构成。内容编码器C_Enc为4层下采样块，隐维[512,256,128,64]、下采样率[8,4,4,2]，经知识蒸馏预测100个HuBERT软离散单元；解码器为镜像结构并插入Snake激活，以内容嵌入Z拼接S_Emb为输入，各卷积块间注入下采样激励信号。韵律编码器P_Enc维度[128,64,32,16]，估计F0/周期性/浊音/响度并按式(1)(2)合成正弦加噪声激励。说话人编码器S_Enc在VoxCeleb上预训练，3层因果卷积[128,256,256]、下采样[4,4,2]，经MFA聚合与ASP池化输出256维全局嵌入S_Global。互补说话人编码器S2_Enc用MHA将输出token化为S_Token，再经因果交叉注意力融合（Q=[Z;F0;Ap;L]，V=S_Token，K=50个可学习潜向量）得到任务特定嵌入S_Emb，仅用2个MHA块（8头、隐维128），额外参数约1.7M。

**核心创新：** (1) 激励信号注入：将F0、周期性、浊音标志与响度合成正弦加噪声激励（清音段为L·η噪声，浊音段为相位积分正弦L·Uv(sin φ)）逐块注入解码器，推理时按目标/源说话人均音比缩放F0迁移到目标音域，以近零架构开销恢复内容嵌入丢失的韵律。(2) 互补说话人编码器：借鉴NANSY++等将说话人身份建模为内容、韵律的条件量，用50个可学习latent做cross-attention查询键融合时变token与全局嵌入；区别于既往非因果或高延迟方案，仅2个因果掩码MHA块即捕获静态嵌入之外的身份线索，严格满足流式约束。(3) 编码器专属信息扰动：内容编码器输入做音色扰动（移调、加性噪声、参数均衡）以剥离残留说话人线索；两个说话人编码器输入做基于离散单元类的25%时间掩码防止音素泄漏，直接操纵输入而非仅靠瓶颈或蒸馏实现解耦。

**训练策略：** 在LibriTTS全部train子集（555小时、2311名说话人）上以16kHz训练800k步，batch size 32，AdamW优化器，模型与判别器学习率均为2e-4。总损失L=12·L_mel（多分辨率mel谱损失）+L_adv（GAN对抗损失）+2·L_feat（特征损失）+L_C（交叉熵内容蒸馏损失）。扰动参数：移调±6半音/句、加性彩色噪声SNR 10-25dB、3段参数EQ中心100Hz-3kHz增益±15dB、单元时间掩码25%。未提及混合精度。

### 📊 实验结果
**数据集**：训练为LibriTTS train全量（555h，2311人，16kHz）；零样本评测用LibriTTS test-clean的377条未见源语句，目标为VCTK中6位未见说话人（3男3女）。

**主要指标**：
- SECS（Resemblyzer余弦相似度）：80.83%，较StreamVC的77.81%提升3.02pp、较RT-VC的76.65%提升4.18pp（目标说话人上限88.30%）
- 可懂度：WER 6.54%（StreamVC最优6.22%），CER 2.03%为全场最优
- F0韵律一致性PCC：0.885（RT-VC 0.865、StreamVC 0.842）
- 主观MOS：S-MOS 3.25最高（StreamVC 3.16、RT-VC 2.96，但差异未达统计显著）；Q-MOS 3.60略低于StreamVC 3.66
- 推理延迟：CPU总延迟64.9ms（256样本帧=16ms，每chunk 48.9ms），1/RTF为CPU 2.7、TITAN X GPU 11.05
- 关键对比：消融去扰动SECS降至77.61%（-3.22pp）；仅S_Global时SECS 75.36%，证明互补编码器与扰动各自独立有效

**是否开源**：代码已开源 @ https://github.com/abargum/improving-vc ，Demo页 @ https://improving-vc.github.io/ ；作者声明将发布复现代码、固定目标说话人的TorchScript导出与demo以防范滥用。

### ⭐ 评分：6/10
评分理由：论文切中实时VC"低容量+离散内容导致说话人相似度塌陷"的真实痛点，激励信号、互补编码器与输入扰动三项设计动机清晰、消融完整且增量参数仅约1.7M，工程实用性强。但客观指标提升显著而主观S-MOS差异未达统计显著，听测仅基于6条共享样本与40名被试，目标说话人仅6位，评测规模明显受限；N-MOS与Q-MOS均不敌StreamVC，且作者自认未能证明捕获了"动态音色"，创新更偏增量式组合而非方法突破。总体属扎实的增量工作，适合流式变声/实时通信落地参考。

---

## [9] Muguet: Precise Audio Editing - Change What You Want, Preserve the Rest

**arXiv ID**：arXiv:2612.29252 | **方向**：语音大模型

**作者**：Hao Liang, Shangyue Jia, Xu Shen, Shiyu Lou, Siyu Chen, Jingru Ma, Enze Zhao, Wenhao Li, Lijian Yang, Yike Zhu, Jingbin Hu, Huakang Chen, Xupeng Liu, Yunxiang Chen, Houdun Liu, Su Feng, Lei Xie, Liumeng Xue

**机构**：南京大学、吉林大学、早稻田大学、清华大学、西北工业大学、中南大学、深圳琵美科技

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.29252 | **PDF**：https://arxiv.org/pdf/2612.29252.pdf | **代码**：暂无 | **Demo**：https://muguet-audio.github.io/

### 📌 简介
针对指令式音频编辑中"改得准"与"留得住"难以兼顾的问题，本文提出Muguet系统：以AuK为骨干（Qwen2.5-Omni-3B编码音频与指令+音频VAE+混合rectified-flow Transformer），先在约130万条三模态（语音/声音/音乐）编辑三元组上做LoRA监督微调，再用DiffusionART以细粒度rubric奖励做强化学习。在MMAE开发集上EMR从基线7.58%提升至15.02%；在ICASSP 2027音频编辑挑战赛单模型赛道以21.13%精确匹配率获第二名，较官方基线提升14.13个百分点。

### 🔧 技术方案

**问题背景：** 指令式音频编辑要求按自然语言指令修改目标内容或声学属性，同时保留非目标音频的内容与声学一致性；现有生成式编辑模型难以同时满足二者。且同一指令常存在多个合法输出，基于单一参考的评测不充分，MMAE基准虽提供细粒度rubric评测协议，但缺乏利用该协议进行训练优化的系统方案。

**模型架构：** 骨干为AuK：Qwen2.5-Omni-3B联合编码源音频与编辑指令，音频VAE提取声学特征，混合rectified-flow Transformer融合两路表征生成编辑后潜变量再经VAE解码。训练遵循VoxCanvas-Edit范式：冻结AuK预训练参数，仅更新Transformer中的LoRA适配器（rank 16、α=32）。RL阶段以Qwen3-Omni-30B-A3B-Instruct作为rubric评审模型生成奖励信号。

**核心创新：** (1) 大规模多模态配对数据构造流水线：按MMAE任务分类覆盖语音/声音/音乐三模态，加删替换、去混响、音量等DSP类任务用数字信号处理合成，语音内容删改、音乐风格迁移、情感转换等用教师模型（Qwen3-TTS、dots.tts.edit、YuE2）生成，随机分配stem起始时间与相对电平渲染输入/目标对，再用Qwen3.5-27B从元数据生成自然语言指令，共得约130万SFT三元组。(2) 将DiffusionART引入音频编辑的RL后训练：每个输入采样K=8个候选编辑，评审模型按rubric打分，奖励为r=0.55·指令遵循通过率+0.25·一致性通过率+0.20·全对指示项；对潜变量与奖励的协方差做RMS归一化得到共享更新方向加到缓存状态的目标速度上，无需逐样本反向传播，高效稳定。(3) 评测驱动的rubric奖励设计：把基准的细粒度rubric直接转为可微向策略的奖励函数，实现"评测协议即训练信号"，联合优化指令遵循与一致性保留。

**训练策略：** SFT保留条件flow-matching损失（线性插值潜变量预测速度、掩码剔除padding位），3个epoch，16张NVIDIA RTX PRO 5000，AdamW，按音频时长动态批处理、全局累计64个micro-batch更新一次，学习率500步线性升温至5e-4后线性衰减，随机drop条件支持CFG。ART从SFT权重EMA初始化，每rollout批32个输入×8候选、32步Euler求解器，候选分两组各做一次优化，共800步更新，峰值学习率1e-5余弦衰减。推理：32步Euler、sway系数-1、CFG scale 2，关闭Prompt Enhancer，并用公开MMAE样本预筛随机种子。

### 📊 实验结果
**数据集**：MMAE Single开发集（1003样本）+ ICASSP 2027音频编辑挑战赛测试集；训练数据约1.3M SFT三元组、12.8k rubric格式ART三元组

**主要指标**：
- EMR（开发集）：AuK基线7.58% → SFT 11.63% → ART 15.02%
- IFR/CR（开发集ART）：51.98% / 86.51%（SFT阶段CR达91.88%，ART后回落，存在遵循-保留权衡）
- 挑战赛测试集：EMR 21.13%、IFR 63.15%、CR 86.48%
- 关键对比：较官方基线EMR 7.00%提升14.13个百分点，IFR高23.08个百分点，单模型赛道第二名

**是否开源**：提供Demo页面（https://muguet-audio.github.io/ ），未发布代码与模型权重；骨干AuK、基准MMAE为公开工作

### ⭐ 评分：6/10
评分理由：工程整合型工作，将已有的AuK、LoRA-SFT与DiffusionART串成两阶段流水线，方法本身原创性有限，最大亮点是把MMAE细粒度rubric直接转化为RL奖励并验证其有效性。实验在公开基准与正式比赛中给出完整消融（基线/SFT/ART三段），数据构造规模（1.3M三元组）扎实可信；但缺少与其他编辑系统的横向对比、ART阶段CR下降的权衡未深入分析，且含种子预筛等比赛导向技巧，可复现性打折（未开源代码）。作为挑战赛技术报告完成度高、实用价值明确，距顶会水准的系统性贡献尚有差距。

---

## 语音前端

## [10] Streaming Contextual Biasing for On-Device Speech LLMs

**arXiv ID**：arXiv:2612.27663 | **方向**：语音前端

**作者**：Mohammad Sadegh Rasooli, Chao-Wei Huang, Suwon Shon

**机构**：Meta Reality Labs

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.27663 | **PDF**：https://arxiv.org/pdf/2612.27663.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
本文解决基于提示的上下文偏置依赖长实体列表时模型太大、解码太慢，无法部署到可穿戴设备的问题。作者在一个417M参数的流式语音LLM上并行推进精度与效率：精度侧先用"真实体+大量干扰项"混合列表做偏置SFT，再用偏置感知RL奖励写对列表项、惩罚错误插入；效率侧用批次共享列表、掩码列表注意力（列表仅对14层中的4层可见）与免训练逐步top-k检索。1000条列表下六个公开测试集WER相对降低10%、实体词错误减少69%，非公开联系人名集平均WERR达46%；端侧4bit权重下top-32比读全列表每步快1.9倍，且无列表时性能仅差0.2个WER点。

### 🔧 技术方案

**问题背景：** 传统偏置方法（WFST浅融合、神经列表编码器、二次rescoring）围绕转写文本设计，无法适配直接从音频做工具调用与NLU的端到端语音LLM；现有prompt偏置语音LLM又大又离线。列表即使缓存KV，流式解码器每步仍需attend全部列表token：在先前一个每层全局注意力的端侧模型上，1000名列表使每步解码慢10倍，长列表因此完全不可用。

**模型架构：** 流式编码器+decoder-only Transformer。编码器为20层因果Emformer式结构（含Conformer卷积模块，100.7M，作为RNN-T编码器在私有数据上预训练），16kHz音频每80ms输出1个嵌入；解码器14层、宽度1280，10个局部层（滑窗2048）与4个全局层（第1/5/9/13层）交错，20个query头/4个KV头，RoPE、QK-norm。沿用Speech ReaLLM式交错流：音频嵌入与文本token交替、⟨next⟩推进读取、⟨eos⟩兼作端点检测，固定commit delay 500ms；偏置列表以"指令||b1,…,bN||后缀"写入系统提示。ASR总计417.3M参数，16K词表（词表权重经低秩化仅17M）。

**核心创新：** (1) 偏置感知RL：GRPO式REINFORCE，无value model、无ratio clip与冻结参考KL；奖励为1−0.5·min(WER,2)+βc·正确选取率−βw·错误插入指示（βc=0.3、βw=0.2），显式惩罚"幻觉写出用户未说的列表项"，与RLBR共享奖励思想但首次落到小型流式模型。(2) 掩码列表注意力：训练与推理中把系统提示从全部10个局部层屏蔽，仅4个全局层读列表，每步列表注意力与列表KV缓存直接降71%（3.5倍），并避免列表挤占局部层容量，使同一权重在有无列表时皆稳健。(3) 免训练逐步top-k检索：推理时复用全局层中一个注意力头当检索器（在小选择集上按"上一步query的top-k真实体命中率"挑选，L13H5命中率0.970），每步仅把k=32个最佳条目及分隔符拷入紧凑槽，列表键从约4640降到约1100。

**训练策略：** 公开配置用LibriSpeech 960h、TED-LIUM 3、VoxPopuli、CommonVoice 15、FLEURS、MLS约50k小时（按规模平方根混合）。SFT：batch 192序列×16k token、lr 1e-4余弦衰减、20k步、dropout 0.1、SpecAugment（频掩≤27、时掩≤100、p=0.2）、16×H100；列表为真实体（各以0.2概率丢弃）+100–1600干扰项（2.46M池），每条打包序列4句共享一列以省3.3×token。RL：K=16采样/prompt、P=64 prompt/步、lr 1e-6、λ=0.01、off-policy滞后≤4步、按prompt级奖励std>1e-3过滤，训至522步取第400步；实体由Qwen3-1.7B标注、Kaldi强制对齐生成交错目标；非公开配置5k步/batch 384。

### 📊 实验结果
**数据集**：六个公开英文实体测试集（IS21 5559句等，共约15.9k句，1000条列表）；四个非公开语音助手集（呼叫5.4k、短信5.1k、听写4.6k、纯姓名2.2k，用用户本人通讯录，中位1603名）

**主要指标**：
- 六集均值（带1000列表）：WER 8.26% vs 无偏置RL基线9.22%（相对降10.4%），B-WER 5.45% vs 17.83%（相对降69%），实体召回94.1%
- top-32检索：WER 8.39%、B-WER 6.83%，仅损1.4个B-WER点；无列表时WER 9.42%，距基线仅0.2点
- IS21：test-clean/test-other B-WER 1.91/4.82，为全部流式及LibriSpeech-only系统最低，仅次于离线5.6B RLBR（1.36/4.04）
- 非公开集：平均WERR 46.0%，姓名召回从43–61%升至85–93%；听写集因列表多为干扰项WER反升2.8%
- 关键对比：端侧代价（4bit、单CPU线程）每步中位28.3ms（全列表）降至14.9ms（top-32，1.9×加速），无列表仅10.0ms；误报每100句0.8–6.5个错误列表项，无列表时≤0.16

**是否开源**：暂无（论文未提供代码或Demo链接，仅提及评测列表将随论文释出）

### ⭐ 评分：8/10
评分理由：论文直击"长实体列表无法上端侧"的真实工业痛点，掩码列表注意力与免训练检索头的组合是优雅且可复用的系统级设计，偏置感知RL的奖励塑形针对性强。实验充分：公开+非共10个测试集、与10余个已发表系统对比、SFT/RL/top-k完整消融，并给出4bit端侧实测延迟，证据链闭合。不足在于初始化依赖私有数据难以复现、单次训练无方差报告、误写他人姓名的false-alarm风险仍存（听写场景WER为负），且仅验证英文、未开源。综合属实质贡献明确、工程价值高的优秀工业论文。

---

## [11] Ungrounded Spans and Unverified Claims: Auditing and Aligning Explain-then-Decide Models for Partial Audio Deepfake Detection

**arXiv ID**：arXiv:2612.28147 | **方向**：语音前端

**作者**：Yunlong Wang, Zengqiang Shang, Li Wang, Pengyuan Zhang

**机构**：中国科学院声学研究所（北京）

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.28147 | **PDF**：https://arxiv.org/pdf/2612.28147.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对局部音频深度伪造检测中"先解释后判决"（E2D）音频大模型的虚假定位与未验证判决问题，本文对 VeriSpoof（2.85B）与 ThinkOmni（7B）开展因果审计，发现表征-报告解离（隐状态线性可读出伪造帧 AUROC 达 0.930，但时间戳 94.5% 坍缩至 0 秒）与"声明存在性"判决捷径（488/488 移位虚假声明被接受）。进而提出 PVF* 三向忠实度指标与冻结编码器两阶段 LoRA 对齐（Loc-GRPO→反事实 BCE），使 VeriSpoof IoU 从 0.177 升至 0.438、配对排序胜率升至 98%，并零样本泛化至中文 ADD 2023。

### 🔧 技术方案

**问题背景：** 司法级局部伪造检测要求判决被所引用的时间区段声学支持，但现有 E2D 模型的标准监督使"非空定位声明"与"伪造"标签完全共线，判决只检查是否写出时间戳而从不核对波形。传统音频擦除审计在多段拼接语料上被残留伪造段混淆（删除被引区段后仍有 35%–62% 文件判伪造），无法度量真实的跨度验证能力。

**模型架构：** 审计对象 VeriSpoof-Base（Qwen3-ASR 编码器，160ms 步长、52 个帧 token + MiniCPM5-2B，输出 OBSERVATIONS→LOCALIZATION→DECISION 结构域）与 ThinkOmni-stage2（Qwen2.5-Omni-7B + XLS-R 交叉注意力支路，40ms 步长，自由 推理后输出定位行）。白盒对照 AASIST-E2D：SincConv+残差块+两层时序图注意力骨干输出 T=250×128 帧嵌入，线性声明头配 dte/claim-only/joint 三种判决接口。对齐阶段冻结全部声学与视觉模块，仅向 LLM 自注意力 q/k/v/o_proj 注入 rank-16 LoRA（α=32，dropout 0.05），可训练参数占总量 0.34%（VeriSpoof）/0.11%（ThinkOmni，10.1M/9.2B）。

**核心创新：** (1) 双轨机制审计：末层音频 token 线性探针证明真值位置与自述声明沿近正交方向编码（cos=0.014/0.000），强制前缀干预证明判决对声明位移的敏感度（中位 0.57 log-odds）远低于声明存在性（+43.5），把瓶颈定位到自回归解码而非声学感知。(2) 冲突可控因果评测：PVF* 将判决对数几率漂移分解为位置验证、盲从声明、未声明声学旁路三项并与 IoU 调和为 ERS*；配套 0.60s↔2.00s 双向配对换位反事实（Win_pair/Pass_0/PVF*_pair）使任何音频盲时间戳偏好恒得 0 分，消除时间戳数字顺序偏置（预训练 ThinkOmni 曾现 0.986/0.201 的方向反转）。(3) 解耦两阶段对齐：Stage A 用在线 Loc-GRPO（复合奖励 = union IoU + 0.3·覆盖率 − 0.2·条件性 0 秒幻觉惩罚）以序列级重叠奖励克服暴露偏差与 0 秒坍缩；Stage B 从 Stage A 检查点出发，用 1:1 正负平衡 CF-BCE（目标声明权重 0.50、移位与伪声明各 0.25，空声明留作旁路哨兵）打破声明-标签共线，w_anchor=0.25 保持定位。白盒实验先行证明 CF-BCE 优于 softplus 边际排序，且 h.detach() 阻断反事实梯度进入编码器即可保留几乎全部验证增益。

**训练策略：** Phase I：PartialSpoof 8000 条平衡句按说话人 70/10/20 切分，4.0s@16kHz 窗口，3 seeds，10 epochs，AdamW（lr 3e-4、wd 1e-4、batch 16）。Phase II：67 说话人分 45 训练/6 验证/16 未见测试，训练池 4000 条原始 + 4000 条位置平衡拼接样本（0.35–0.85s 供体、10ms 线性淡变）。VeriSpoof：SFT 1200 步（lr 2e-5）、Stage A 800 步（lr 2e-5）、Stage B 1000 步（lr 3e-5，主配置 λ=0.2）；ThinkOmni：Stage A 320 步（lr 2e-5）、Stage B 800 步（lr 3e-5，λ=0.5）。GRPO 采样 4 rollouts、温度 0.8、top-p 0.95、KL 系数 β=0.04；AdamW wd 0.01、梯度裁剪 1.0、4 步梯度累积，单卡 A40 训练。

### 📊 实验结果
**数据集**：PartialSpoof v1.2 eval（71237 句@16kHz、10ms 官方标注，主协议取 41296 条有声局部伪造；测试集 PS-Paired-2000/PS-Swap-200）；零样本跨语言 ADD 2023 Track 2 中文（ADD-Paired-568/ADD-Swap-100）；跨分区官方 A01–A06 训练→A07–A19 评测。

**主要指标**：
- VeriSpoof 域内：IoU_nat 0.1768（Base）→0.4377（Stage A）→0.4119（2-Stage），近零起始率 94.5%→1.0%，native PVF* 1.07%→25.24%、swap ERS* 2.94%→35.44%，较最强单阶段 SFT+CF（IoU 0.3085、PVF* 10.24%）大幅领先，EER_det 3.05%
- ThinkOmni 域内 2-Stage：EER_nat 4.70%→2.15%（Δ−2.55pp），IoU 较同权重单阶段 +0.0295，swap Win_pair 12.5%→84.5%
- 零样本 ADD 2023：VeriSpoof EER_det 32.57%→22.54%（较 SFT −6.86pp）、IoU 0.0010→0.1876；ThinkOmni 双向排序 AUROC 由 0.986/0.201 修复为 0.967/0.907，swap ERS* 8.48%→37.46%
- 关键对比：白盒 AASIST-E2D 中 CF-BCE（λ=0.2）将 PVF* 由 10.48% 提至 81.08% 且 EER 仅 9.47%；margin-ranking 虽 PVF* 达 86.08% 但 EER 恶化至 15.23%

**是否开源**：论文全文未提供代码或 Demo 链接，暂无开源。

### ⭐ 评分：8/10
评分理由：审计发现证据链完整，线性探针、强制前缀与白盒对照相互印证，把"编码器已感知、解码器不读出"的机制讲透；PVF* 与双向换位配对协议填补了 E2D 跨度验证评测的方法学空白，反作弊不变量设计严谨。对齐仅需 0.1%–0.3% 参数、合并后零推理开销，跨说话人、跨算法池、跨语言三层泛化及 8 项细粒度诊断充分。不足在于 ThinkOmni 的 0 秒起始偏置与早期插入零阈值校准仍残留，union 奖励导致 VeriSpoof 多段合并，且方法组件（GRPO、LoRA、反事实 BCE）本身均为已有技术，属诊断驱动的高完成度增量整合而非范式突破。

---

## [12] DECIDE Benchmark: Decision Evaluation in Calls

**arXiv ID**：arXiv:2612.28106 | **方向**：语音前端

**作者**：Harsh Pare, Naman Jain, Jayakrishna Sahit Patnala, Sachin Kumar Singh, Siddharth Batra

**机构**：Tazo Labs、Bolna

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.28106 | **PDF**：https://arxiv.org/pdf/2612.28106.pdf | **代码**：https://github.com/tazolabs/DECIDE | **Demo**：https://benchmark.tazolabs.com/leaderboard

### 📌 简介
本文提出 DECIDE，首个基于真实生产环境 AI 语音外呼通话构建的"音频决策"基准，用于评测语音智能体在通话中直接依据声学信号做出决策的能力。基准由 570 通生产通话构成 1081 个 3–25 秒音频片段、4867 道题目，覆盖业务意图、图路由、工具选择、轮换发言、语音属性等 6 大家族 32 项任务，并要求模型对给定选项输出概率。作者评测了 25 个模型（19 个直接输入音频、6 个 STT+文本），并提出融合准确率、延迟与成本的 DECIDE Balance Score（DBS）。Tazo Large 以 DBS 71.70 居首（准确率 74.34%、延迟 474ms、全量运行成本 $3.12）；Gemini 2.5 Flash 准确率最高（77.83%）但 DBS 仅 39.34。文本管线在语音属性任务上平均仅 2.1%，远低于音频模型的 69.8%。

### 🔧 技术方案

**问题背景：** 主流语音 AI 采用级联架构，ASR 转写后由文本模型决策，Prosody、重叠语音、语调情绪等声学线索在转写中丢失；而全双工 LALM 成本与延迟过高难以生产部署。现有语音基准（SUPERB、MMSU、VoiceBench 等）侧重理解与问答，未针对"通话中某时刻智能体必须做出的有限选项决策"这一评测需求。

**模型架构：** 本文是基准论文，不提出新模型，而是定义两条评测管线：direct-audio（输入音频片段+问题+选项+上下文）与 STT+text（先用 SOTA ASR 转写再输入文本决策模型）。每个评测实例包含音频片段、允许的历史对话、任务状态（如会话图当前节点）、问题与选项词表；决策截止点为片段结束，模型不可见未来音频。32 项任务归为六族：业务与会话、图路由、外部工具、turn taking、语音属性、语言切换，每题要求输出选项概率分布并选最大者。

**核心创新：** (1) 首个源自真实生产通话的音频决策基准：多语言（英语约 80%、印地语约 20%）、34 个不同 agent 的会话图与工具集被还原为评测上下文，题目锚定真实决策点且依赖历史与图状态，区别于 EARS-bench 等合成或通用理解基准。(2) 提出 DBS 综合指标：DBS=100×A^0.40×[L_ref/(L_ref+L)]^0.40×[C_ref/(C_ref+C)]^0.20，其中 L_ref=1.755 秒、C_ref=$3.8628，将延迟提到与准确率同权、成本次之，反映语音智能体"必须在通话结束前决策"的实际约束。(3) 严格的证据时间边界与人工标注协议：决策截止点隔离历史/当前/未来，含"证据不足"类不确定选项；4 名英印双语标注员独立标注，4 人中任意 3 人一致即采纳，平票由讨论裁定，约 70 道歧义题与 120 个低质量片段被剔除，且答案标签完全由人工给出（不用 LLM 打标）。

**训练策略：** 论文不训练新模型，核心"构造流程"为：采集近 12 个月 570 通生产通话，SOTA ASR 生成带时间戳转写，用 GPT-4.1 依据各 agent 的业务字段、意图与会话图预设场景提议 3–25 秒片段边界（分桶：3–5s/114 段/552 题、5–10s/278 段/1487 题、10–15s/272 段/1269 题、15–20s/323 段/1465 题、20–25s/94 段/94 题），审查员分别裁定片段保留与题目收录。评分口径：无效或未作答计错；延迟为每题平均预测时间；成本为跑完 4867 题的全量美元开销。

### 📊 实验结果
**数据集**：DECIDE v1.0——570 通生产通话、34 个 agent、1081 个片段（3–25 秒）、4867 题、32 任务；英语约 80%、印地语约 20%；25 个被评测模型（19 direct audio、6 STT+text）。

**主要指标**：
- DBS 榜首 Tazo Large：71.70（准确率 74.34%、平均延迟 474ms、全量成本 $3.12）；第二 Gemini Decision 1：DBS 70.27（71.56%、892ms、$1.21）
- 最高准确率 Gemini 2.5 Flash：77.83%，但延迟 5352ms、成本 $11.28，DBS 仅 39.34（比 Tazo Large 低 32.36 分）
- 平均分模态：direct audio 64.4% vs STT+text 37.8%；最佳文本管线 STT+Jev 46.35%（DBS 59.96）
- 关键对比：语音属性（1886 题）音频 69.8% vs 文本 2.1%，6 个文本模型中 5 个得 0%，差距 67.7 个百分点，证明转写丢失声学证据；语义任务基本持平：业务与会话 63.5% vs 63.2%、图路由 57.5% vs 58.0%；工具决策 45.4% vs 41.4%；turn taking 58.3% vs 53.4%（最高 Qwen3.8 Omni Flash 82.7%）

**是否开源**：完整数据集因商业合同与隐私保持私有；评测代码开源 @ https://github.com/tazolabs/DECIDE ，脱敏样本发布 @ https://huggingface.co/datasets/tazolabs/DECIDE-samples ，并提供托管评测服务与公开排行榜（https://benchmark.tazolabs.com ）。

### ⭐ 评分：7/10
评分理由：该论文填补了"生产级语音智能体音频决策评测"的空白，任务设计贴近真实通话状态机与工具调用，人工标注协议严谨（3/4 一致、拒绝 LLM 打标），DBS 把延迟与成本纳入评分符合产业需求，是扎实的实质性贡献。实验覆盖 25 个模型并给出分族对比，结论清晰：语音属性决策必须依赖音频，而语义决策级联即可胜任。局限在于数据与评测不完全可复现（私有数据集、快照式排行榜）、作者机构 Tazo Labs 自家模型居榜首存在利益相关嫌疑、且 DBS 参考常数的选取缺乏敏感性分析；作为基准类工作创新度中等但实用价值高。

---

## [13] Chao Phraya ASR: Open Thai and Isan Speech Recognition from Public Data

**arXiv ID**：arXiv:2612.28904 | **方向**：语音前端

**作者**：Phurinat Polasa, Thanapon Thanadunpremdet, Pattarapol Vanitchayakitpaiboon, Phatthanasak Kraiduang, Kritpawit Soongswang, Narabodee Rodjananant, Saksorn Ruangtanusak

**机构**：Mahasamut Lab（泰国）、SCB DataX（泰国）

**发布日期**：2026-12-18 | **论文**：https://arxiv.org/abs/2612.28904 | **PDF**：https://arxiv.org/pdf/2612.28904.pdf | **代码**：https://huggingface.co/Mahasamut-Lab/chaophraya-asr-th-large 与 https://huggingface.co/Mahasamut-Lab/chaophraya-asr-th-edge（权重发布，无独立代码库） | **Demo**：暂无

### 📌 简介
针对泰语及Isan方言识别中公开语音大多缺人工转写、训练配方不透明的问题，本文提出Chao Phraya ASR（618M参数）：在15,074小时公开语音上微调开放泰语Transducer模型Pathumma ASR RNNT 0.6B，机器标签经双教师一致性过滤并统一口语拼写，微调权重再与初始权重插值得到发布模型。贪婪解码下六个公开泰语测试集加权CER达12.80%，优于起点模型14.55%与beam search的VISAI OpenSpeech 13.47%，Isan方言CER从7.44%降至4.83%；全部微调仅耗16 GPU小时，在Thai ASR Leaderboard开源系统中排名第三，另发布110M CPU版（CER 14.77%）。

### 🔧 技术方案

**问题背景：** 现有强泰语系统部分使用私有数据训练，单项训练决策的贡献很少被量化，难以复现归因。泰语无词间空格、大量同音的标准与口语拼写并存、句中混用英文，CER评分易受拼写变体惩罚；且可下载的泰语语音几乎没有人工转写，大规模训练集必须依赖质量参差的机器标签。

**模型架构：** 完全沿用Pathumma ASR RNNT 0.6B（源自NVIDIA Parakeet RNNT 0.6B）的结构与分词器：RNN-Transducer，编码器为24层FastConformer（模型维度1024、8头注意力、卷积核9），输入80维log-mel特征（10ms帧移），8倍卷积下采样后每80ms一帧；预测网络为2层宽度640的循环层，联合网络宽度640；输出2048个SentencePiece子词加blank，总参数618M（编码器占608M）。贪婪解码（每帧最多10符号），超过28s的录音在12–28s内最安静处切段独立解码，输出无标点。

**核心创新：** (1) 双教师一致性标签过滤：用Pathumma ASR RNNT 0.6B（T1）与Pathumma FastConformer Large（T2）重转写全部弱标注语料，按来源设定分层规则：有可用原始标签者优先保留原标签、教师高一致时回退教师转写，无标签源纯靠教师一致；CER比较时剔除空格与拉丁字符以避免英文音写变体误杀，另过滤每秒少于2或多于30字符的片段，最终95%的GigaSpeech 2、40%的YODAS3时长存活。(2) WiSE-FT式权重插值：θα=αθft+(1-α)θstart，α∈{0,0.25,0.5,0.75,1}，在训练前预先固定选择规则（讲座代理CER劣化不超0.5分的候选中取五个开发集加权CER最低者），选中α=0.75，以低成本缓解微调对分布外音频的遗忘。(3) 公开的弱监督数据工程与泄漏审计：各源固定采样权重（Isan由0.2%升至9.2%）、统一三对高频口语拼写（如มั้ย→ไหม，仅改动1.7%片段）、对1250万条训练片段做文本+录音ID+landmark音频指纹三重测试重叠检查，并完整披露开发期间已见的测试分数。

**训练策略：** 全参数transducer loss微调19,199步，每步约2,700s音频、共见约14,200小时。AdamW（β1=0.9、β2=0.98、weight decay 1e-3），lr经1,000步warmup至1e-4后余弦降至1e-6，梯度裁剪1.0，bfloat16混合精度。增强：速度扰动、SpecAugment、30%片段加房间脉冲响应、25%加5–30dB噪声、5%加Opus压缩。权重EMA衰减0.9995，每1,000步验证，取第19,000步检查点。微调共16 GPU小时（3张H200上5.2小时），教师转写另耗19 GPU小时；复跑一次完整配方得12.82%。

### 📊 实验结果
**数据集**：训练15,074h公开语音（泰语13,606h、英语1,469h），人工标签2,354h（泰语885h，含Porjai、LOTUSDIS、Isan、FLEURS等），机器标签12,720h（GigaSpeech 2、YODAS2/3、WorldSpeech、THAI-SER等）；评测为Thai ASR Leaderboard六个公开测试集共38,494条（FLEURS、Isan、TVSpeech、GigaSpeech 2、近场/远场会议）。

**主要指标**：
- 加权CER（六集、贪婪解码）：12.80%，较起点Pathumma 14.55%降低1.76点（95% CI 1.59–1.93）
- 对比VISAI OpenSpeech（beam search）13.47%：优0.67点，且本模型不用语言模型
- Isan方言CER：7.44%→4.83%（若按标准泰语拼写评分仅2.33%）；近场会议18.76%→15.45%，远场会议48.13%→44.11%
- 消融：仅用人工标签数据即达13.03%；插值再贡献约0.1点；拼写统一对加权CER无可测影响
- 关键对比：Leaderboard七组指数15.28%，62系统中列第11、32个开源系统中第3；110M edge版CER 14.77%；英语七集平均WER 10.93%（Pathumma为13.04%）

**是否开源**：618M与110M权重发布于Hugging Face，许可CC BY-NC-SA 4.0（禁商用）；数据清单、过滤规则、采样权重与泄漏审计全部公开。

### ⭐ 评分：7/10
评分理由：论文无架构创新，全部增益来自扎实的数据工程与仅16 GPU小时的低代价微调，但配方透明度、测试重叠审计与开发期测试分数披露在同类技术报告中堪称范本。实验严谨：成对bootstrap置信区间、完整配方复跑量化训练方差、逐决策消融并坦承负结果（拼写统一无效、远场仍44.11%且7%输出为空）。不足在于加权CER仍落后OpenThai2.1 Offline（11.41%）与Pruksa v3.0（12.10%），Isan测试说话人出现在训练split中且起点模型可能见过测试数据，部分结论单次复跑难以分辨。对泰语社区与公开弱标注ASR实践有直接可用价值，属实验充分的实质性贡献。

---

*Generated on 2026-12-18*
