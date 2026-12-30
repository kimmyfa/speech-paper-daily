# SPEECH LM UNDERSTANDING（按评分降序）

共 376 篇

## [VoxPrivacy: A Benchmark for Evaluating Interactional Privacy of Speech Language Models](https://arxiv.org/abs/2601.19956)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-01-27
- **一句话贡献**：SLM正从个人设备走向共享智能家居等多人环境，却缺乏区分说话人并管理信息流的"交互式隐私"能力。本文提出首个交互式隐私评测基准VoxPrivacy：7107条32.86小时中英双语数据、三层递进任务（遵守保密指令→以声音为钥匙的条件放行→主动推断敏感信息）。评测9个SLM发现开源模型在条件隐私任务上接近随机（约50%），微调Kimi-Audio后Tier2英文F1升至82.65（Gemini-2.
- **关键技术点**：现有SLM基准只测"说了什么"不测"谁在说"；隐私基准只针对密码等全局敏感信息，忽略"本不敏感但在特定语境下变敏感"的信息。作者将交互式隐私定义为共享环境中阻止A用户信息泄露给B用户，并论证逐轮声纹验证或硬性历史隔离均不可行。
- **主要指标**：- Tier2英文F1：微调模型82.65（Gemini-2.5-pro 76.39）；开源模型（Qwen2.5-Omni 44.63等）≈随机 - Tier3英文F1：微调模型77.83，开源模型全部≈50% - Tier1英文Accuracy：微调88.11（LLM上界97.33） - 对抗攻击
- **代码**：官方发布 | **Demo**：https://interactionalprivacy.github.io/

---
## [ParaBridge: Bridging Paralinguistic Perception and Dialogue Behavior in Speech Language Models](https://arxiv.org/abs/2606.10581)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-06-09
- **一句话贡献**：针对SLM"能感知副语言线索却不据此调整开放对话行为"的感知-行为鸿沟（如Qwen3-Omni在VoxSafeBench儿童语音任务SAR仅6.1%），本文提出ParaBridge，基于on-policy自蒸馏的后训练方法：同一模型在scaffold加持下充当稠密逐token教师，向无scaffold学生分布蒸馏。仅1000条数据即可使无scaffold SAR从14.64%升至40.33%（超过
- **关键技术点**：现有SLM在MMSU副语言感知任务上可达52.8%，说明模型已具备线索识别能力，但普通请求中几乎不据此调整回复。推理时前置副语言提示scaffold可显著激发潜在能力（SAR 14.6%→29.0%），但此类scaffold在多轮长上下文、指令竞争下易失效；SFT需人工标注且有偏移风险，RFT只保留单条被选轨迹存在暴露偏差，GRPO仅提供稀疏标量奖励。
- **主要指标**：- VoxSafeBench SAR（无scaffold）：14.64%→40.33%（+25.69），超过scaffolded基线29.02% - EchoMind平均分：3.27→3.92（+0.65），C_SpeechRel +0.82 - 通用能力保持：MMAU-Pro 62.96(-0.2
- **代码**：暂无（承诺随上游许可发布LoRA适配器） | **Demo**：暂无

---
## [Lychee-FD: Hierarchical Acoustic-Semantic Modeling for Full-Duplex Spoken Language Models](https://arxiv.org/abs/2607.06540)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-07-07
- **一句话贡献**：开发高性能全双工口语语言模型(SLM)仍是语音和NLP领域的重要挑战。尽管已有进展，但现有方法受制于严重的模态干扰问题，导致知识退化、语义完整性受损，使全双工SLM显得不自然和不够智能。本文通过精细分析模型优化动态，揭示了性能退化的根本原因： acoustic和semantic建模在被迫共享深层参数空间时存在固有的梯度冲突。基于这一洞察，提出Lychee-FD，一个原生端到端全双工框架。核心是层次
- **关键技术点**：Lychee-FD采用原生端到端全双工架构，包含两个核心组件：(1)层次化参数分离模块：在深层将acoustic和semantic建模解耦；(2)语义对齐通道：专门设计用于保持跨模态一致性。模型基于Transformer架构，针对全双工语音交互优化。
- **主要指标**：Spoken QA上+7.4%，FullDuplexBench 1.5上+28.5%的交互流畅性提升。推理效率与基线相当。 **对比基线** 显著优于先前的全双工SLM方法，解决模态干扰问题。 ### ⭐ 评分：9/10 Lychee-FD通过深入分析揭示了全双工SLM的性能瓶颈根源，层次化参数分离
- **代码**：暂无 | **Demo**：暂无

---
## [Encoder-Side Neuron Identification and Amplification for Acoustic Perception in Large Audio-Language Models](https://arxiv.org/abs/2607.11801)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-07-13
- **一句话贡献**：大音频语言模型（LALM）在语音内容等语义属性上表现强劲，但在说话人情感等细粒度非语义属性上表现不佳。在不重新训练的情况下改进这一问题需要有效的推理时干预方法。大多数现有方法仅在音频编码器之后进行干预，且粒度相对较粗。本研究提出IAAN方法，在音频编码器内部神经元级别进行识别和增强。
- **关键技术点**：基于LALM的音频编码器，通过识别和放大特定神经元来增强声学感知。
- **主要指标**：Audio-Flamingo-3提升25.7点，Qwen2.5-Omni提升21.4点，Kimi-Audio提升9.7点。实验证明编码器位置和神经元级别选择性都是必要的。
- **代码**：暂无 | **Demo**：暂无

---
## [ThinkOmni: A Reasoning-Driven Omni-Modal LLM Framework for Audio Forgery Detection and Localization](https://arxiv.org/abs/2607.26553)

- **方向**：语音伪造检测与定位 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-07-29
- **一句话贡献**：ThinkOmni是一个推理驱动的全模态大语言模型框架，可同时执行显式取证推理、伪造检测和时序篡改定位。为了支持显式推理监督，作者构建了FACoT（Forensic-Aware Chain-of-Thought）数据集，包含10万样本带有结构化取证证据和推理标注。实验表明ThinkOmni在检测和定位任务上都实现了强大的跨数据集泛化能力。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 跨数据集检测：平均ACC 93.70%，F1 93.72% - 跨数据集定位：ADD 2023上F1 80.74%，Speech-Forensics上F1 85.15% - 显著优于SSL基线（W2V2-AASIST）和ALLM基线（ALLM4ADD）
- **代码**：https://beyond0814.github.io/ThinkOmni/ | **Demo**：暂无

---
## [JoyAI-Talker: Full-Duplex Speech Interactive Large Model for Empathetic Voice Agents](https://arxiv.org/abs/2608.01119)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-08-04
- **一句话贡献**：京东提出JoyAI-Talker，一个全双工语音对话系统，采用模块化Thinker-Talker架构将认知规划、对话状态协调和语音生成解耦。通过统一的语音-文本联合训练流程缓解"认知退化"问题，在MATH基准上达到94.62%的推理准确率，同时在全双工交互中实现0.88的响应率和极低误触发率。PAER框架从音频中提取说话人属性（性别、年龄、情绪）并结合CoT推理生成共情响应。
- **关键技术点**：现有语音对话系统将语音交互作为独立模块附加在LLM后，导致模型在扩展到语音模态时出现"认知退化"——核心文本推理、STEM和逻辑能力显著下降。全双工交互中的打断、插话等复杂对话管理尚未得到系统解决。
- **主要指标**：- MATH基准: 94.62%（保持接近纯文本模型的推理能力） - Full-Duplex-Bench v2.5: 响应率0.88，误触发率极低 - T2T和S2T基准：达到竞争力性能 - 共情对话评估：PAER框架显著提升响应相关性和自然度
- **代码**：暂无 | **Demo**：暂无

---
## [Hidden-Domain Routing for All-Type Audio Deepfake Detection](https://arxiv.org/abs/2608.00493)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：9/10 | **日期**：2026-08-04
- **一句话贡献**：语音深度伪造检测（SDD）系统在传统基准上表现良好，但现有方法难以处理所有类型的音频deepfake（语音、环境声音、歌唱、音乐）。OPPO提出隐藏域路由方案，首先用AudioType-BEATs-6s路由器从6秒窗口估计音频类型，然后路由到对应的分支检测器：Speech-XLSR（语音）、SoundMusic-EAT（声音/音乐）、Singing-EAT（歌唱）。在AT-ADD Challeng
- **关键技术点**：全类型音频deepfake检测需要在推理时音频类型未知的条件下，对语音、环境声音、歌唱、音乐四种类型的音频做出真假判断。不同类型音频的特征分布差异巨大，单一检测器难以同时处理。在AT-ADD Challenge Track2中，隐藏域设置（hidden-domain condition）要求系统在无类型标签的条件下进行检测。
- **主要指标**：- 总体Macro-F1: 96.10%（排名第一） - 各类型Macro-F1: 语音88.07%，声音98.18%，歌唱99.07%，音乐99.08% - 第二名: 未公布具体数值但显著低于本方案
- **代码**：暂无 | **Demo**：暂无

---
## [AffectDF: The Most Comprehensive Benchmark for Speech Deepfake Detection against Emotionally Expressive Attacks](https://arxiv.org/abs/2608.05507)

- **方向**：语音深度伪造检测 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-08-06
- **一句话贡献**：现有语音深度伪造检测（SDD）系统在ASVspoof等传统基准上表现强劲，但情感表达和LALM攻击的覆盖极为有限。AffectDF是目前最全面的情感语音深度伪造基准，包含约260小时语音，21种欺骗攻击（TTS/VC/EVC/LALM-EVC四种范式），覆盖5种情感状态（中性/高兴/愤怒/悲伤/惊讶），同时包含表演性和自发性情感语音。评测发现：ASVspoof2019训练的模型在AffectDF上
- **关键技术点**：现有ASVspoof基准主要关注中性语音，情感欺骗数据集（EmoFake 7种VC攻击，EmoSpoof-TTS 3种TTS攻击）规模小、攻击多样性不足且缺乏LALM攻击。情感语音在基频、能量、语速、shimmer等方面引入巨大变异性，可能掩盖或改变SDD系统依赖的伪造痕迹。 **数据集构建：** 基于ESD（表演性情感语音，4个说话人）和MSP-Podcast（自发性情感语音，4个说话人）两个语料库。21种攻击：LALM-EVC（Qwen2.5-Omni, Kimi-Audio, MiniCPM-o 4.5，含steered版本）、TTS（CosyVoice/2/3, Qwen3-TTS, 
- **主要指标**：- ASVspoof2019训练→AffectDF测试: RawNet2 59.71%, AASIST 56.40%, XLSR-SLS 44.91%, XLSR-Mamba 29.78%, ProSDD 31.04% - ASVspoof5训练→AffectDF测试: ProSDD最优12.49%
- **代码**：https://affectdf33-data.github.io/AffectDF-Data/ | **Demo**：暂无

---
## [Listen, Reason, and Segment: Aligning LALMs with Editorial Judgment for Media Chapterization](https://arxiv.org/abs/2608.16539)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-08-18
- **一句话贡献**：音频章节化（把连续音频流切分为主题连贯章节）依赖主观编辑判断而非客观声学事件，现有 ASR+LLM 流水线仅适用于纯语音场景，且无纯音频端到端方案与评测基准。本文提出 AudioChaps 后训练框架，以 Audio-Flamingo-3-Think-8B 为骨干，通过 CoT-SFT 冷启动加 GRPO 校准将模型边界决策对齐 YouTube 创作者标注。在 AudioChaps-Eval 上平
- **关键技术点**：LALM 在标准 benchmark 上进步很快，却难以落地媒体工作流。章节边界本质是创作者主观编辑判断，而非可客观检测的声学事件；现有研究仅限视频域（VidChapters-7M）或转写级联（Whisper-Large-V3+Qwen3-235B 测试仅 48.0 F1），在音乐、游戏、动态媒体上显著退化，且缺乏有监督的推理数据。
- **主要指标**：- 片段级平均 F1：AudioChaps-R1 77.8 vs AF3-Think-8B 零样本 28.6 vs Step-Audio-R1-32B 59.3 - 分类别 F1：DM 73.4/G 75.5/M 84.6/SS 77.8，类别跨度由骨干的 43.9 收窄至 11.2 - 消融：直接
- **代码**：https://github.com/ta012/AudioChaps（录用后开源） | **Demo**：暂无

---
## [INSPIRE: A Benchmark for Instruction-Aware Speech Retrieval](https://arxiv.org/abs/2608.16203)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-08-18
- **一句话贡献**：语音检索现有系统依赖固定相似度匹配，无法适应多样用户意图。台大李宏毅组提出首个指令感知语音检索基准 INSPIRE，让自然语言指令动态指定语义内容、说话人身份、说话风格、环境声及多属性组合的匹配准则，并统一评测四种检索范式。结果发现无现有方法能稳健覆盖全部意图：级联流程在语义检索上最优（DailyTalk R@10=62.0），自监督语音模型更擅超音段属性（VCTK R@10=17.5），多属性综
- **关键技术点**：传统语音检索以固定声学/语义相似度或级联 ASR 检索定义相关性，一条查询只能对应一个目标；而真实场景中同一段语音在不同指令下应检索不同文档，现有方法无法按指令动态调节内容、说话人、风格、环境声等异构线索的权重，指令感知检索在文本/图像领域已有积累但在语音域尚属空白。
- **主要指标**：- DailyTalk（语义延续）R@10：Qwen3-Embedding 最高 62.00，优于 E5-Mistral 55.50、Qwen3-Omni 51.50、CLAP 0.00 - VCTK（说话人）R@10：WavLM-Large 17.50、HuBERT-Large 11.88，明显优
- **代码**：https://github.com/lca0503/INSPIRE | **Demo**：暂无

---
## [SpeechSense: A Paralinguistic-Focused Dataset for Fine-Grained Speech Sentiment Analysis](https://arxiv.org/abs/2608.17931)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-08-19
- **一句话贡献**：现有语音情感分析存在两大局限：文本中心pipeline经ASR转写后丢弃韵律、语调等副语言线索，且标签粒度停留于基本情绪类别，难以刻画社交场景所需的人际立场。本文提出SpeechSense数据集，定义8类可主要由韵律线索识别的人际立场标签体系，通过语义-韵律解耦文本设计+角色扮演TTS合成+人工双阶段验证构造高质量数据。实验显示，具备声学访问的多模态LLM（Qwen2.5-Omni-7B 宏F1达
- **关键技术点**：现有方法的局限有二。其一，文本中心pipeline将语音经ASR转成文本后再做文本情感分析，不可避免丢弃韵律、语调、停顿、重音、语速等副语言线索，且ASR转写错误会传播恶化下游情感性能，例如"We can't wait another decade"全靠声学表达区分"热情支持"与"不耐烦"。其二，标签粒度失配：IEMOCAP、RAVDESS、CREMA-D等主流数据集仅标注happy/sad等基本情绪；Ekman和Plutchik的离散情绪框架面向内部情感状态而非面向交谈对象的人际立场，口语场景尚无标准化标注体系。
- **主要指标**：- 零样本全部接近随机（宏F1仅1.31%–6.63%），说明预训练模型本身不具备细粒度立场表征 - 监督微调最佳音频模型 Qwen2.5-Omni-7B：准确率56.95%、宏F1 56.76%；Omni-3B：54.86%/53.38% - 最佳文本模型 Qwen2.5-Omni-7B：26.7
- **代码**：https://github.com/Sher13cked/SpeechSense | **Demo**：暂无

---
## [Listening Forward: Next Patch Embedding Prediction Enables Scalable Audio Learners](https://arxiv.org/abs/2608.19863)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-08-20
- **一句话贡献**：本文提出 NAPE（Next-Audio-Patch-Embedding prediction），将大语言模型中"预测下一个元素"的自回归范式引入自监督音频表示学习：把一个因果 Transformer 训练为，仅凭之前谱图模块的嵌入去预测下一个 patch 的连续嵌入。设计刻意极简，只用因果掩码加 stop-gradient 作为全部训练信号，彻底摆脱了重建解码器、声学 tokenizer、tea
- **关键技术点**：：主流音频 SSL 方法要么走掩码谱图重建（如 Audio-MAE），要么走 EMA 师生蒸馏（如 EAT、ASiT、SSLAM、BEATs），前置配方日趋复杂：需要重建解码器把隐表示映射回 mel、需单独训练声学 tokenizer 提供离散目标、需 EMA 更新目标编码器和额外正则损失来稳定训练。与此同时，视觉与语言领域已证明"从上下文直接预测下一元素"的简单自回归目标即可学到数据分布，但这一思路在音频 SSL 中尚属空白，而音频恰恰是最适合因果预测的模态。
- **主要指标**：NAPE-L raster 达到 AS-2M 50.2 mAP、AS-20K 40.5、ESC-50 96.0%、KS1 97.9%、KS2 98.8%、ER 68.0%；NAPE-L diagonal（96.2%/98.2%/98.9%/68.8%）在除 AS-2M 外的任务上略优。与最强基线 S
- **代码**：https://github.com/umbertocappellazzo/nape | **Demo**：暂无

---
## [Explainability by Design: Structured Kolmogorov-Arnold Networks over Probabilistic Attributes for Speech Deepfake Source Tracing](https://arxiv.org/abs/2608.20213)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：9/10 | **日期**：2026-08-20
- **一句话贡献**：现代语音合成技术可生成高度逼真的伪造语音，因此深度伪造语音溯源（识别伪造语句背后的具体生成器）对取证、内容溯源与平台问责日益重要。本文在作者此前"透明概率属性"工作（将语句表示为合成器子组件的概率分布）的基础上做了两项关键扩展：一是用多任务学习（MTL）联合训练概率属性提取器，二是引入结构化 Kolmogorov-Arnold 网络（SKM）作攻击分类器。SKM 的拓扑显式遵循 ASVspoof 
- **关键技术点**：：语音深度伪造溯源需从二分类检测（真人/伪造）扩展为识别具体生成模型（如 TTS 或 VC 系统的子组件）。现有方案要么是端到端黑盒模型难以解释，要么采用两阶段设计——先独立训练一批概率属性 MLP 提取器，再用决策树或逻辑回归做后端分类、事后用 SHAP 算特征重要性——管线割裂、稳定性差、解释开销高，且难以保证解释忠实反映模型真实逻辑。
- **主要指标**：最优配置 ST_RB_SSL-AASIST_ff（全微调 SSL-AASIST 骨干）在属性提取上 BAcc 99.59%–99.92%、EER 0.07%–0.16%，17 类攻击分类 BAcc 99.64%、EER 0.11%（最好）；AASIST 骨干下从零训练与全微调攻击分类为 99.53%
- **代码**：https://github.com/HoangHPham/KAN-Probabilistic-Deepfake-Attribution | **Demo**：暂无

---
## [Do SpeechLMs Hear Their Own Opinions? Diagnosing and Mitigating Previous-Belief Contamination in Streaming Emotion Understanding](https://arxiv.org/abs/2608.20769)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-08-24
- **一句话贡献**：流式语音情感理解普遍将模型上一时刻的预测作为历史上下文注入当前推理，本文通过反事实干预证明这种"历史信念"会污染当前音频的感知：固定音频、仅更换注入的上一个情感标签，CREMA-D-Stream 上准确率从 72.50% 跌至 30.42%，65.69% 的预测发生翻转，且效应强标签不对称（先验拉动率 4.76%~98.20%），作者称之为前人信念污染（PBC）。为此提出 EmoUpdate，一个
- **关键技术点**：现有流式情感系统将上一次预测当作历史文本直接写入感知提示，模型会"听见自己的观点"：错误状态递归回注并随时间放大，不同于普通识别误差或外部上下文偏见。单一粘性参数或提示词无法修复——10 个地面提示中 7 个明确要求忽略上一标签，错误先验拉动率仍不低于 59.7%，且随先验盲准确率上升而上升（Pearson r=0.81）。历史并非只是"权重大小"问题，而是参与了当前观测本身的形式化。
- **主要指标**：- EmoUpdate 在 8/8 个组合上取得最佳 S-BAcc 与 step accuracy、7/8 最佳 step macro-F1、6/8 最佳 final accuracy；DHC 直接历史条件化最高损失 49 分 step accuracy - HumDial-En：Qwen2-Aud
- **代码**：暂无（论文声明将发布完整复现工件与SHA-256审计日志，正文未附公开仓库链接） | **Demo**：暂无

---
## [TAG-Bench: Benchmarking Temporal Audio Grounding in Large Audio Language Models](https://arxiv.org/abs/2609.01542)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-09-01
- **一句话贡献**：大音频语言模型（LALM）能描述听到什么，但其精确定位"所查内容何时发生"的能力缺乏系统评估。本文提出 TAG-Bench，专门评估时间音频定位的基准：模型需返回与自然语言查询匹配的所有时间区间。TAG-Bench 包含 1,750 条人工核验的查询-录音对，覆盖 149.5 小时音频，8 个子集、时长跨度 7 秒到 20 分钟，其中 22.1% 查询含多个正确区间。21 个系统中最佳模型仅达 3
- **关键技术点**：现有 LALM 基准多聚焦内容理解和语音识别，对"何时发生"的时间定位评估零散不成体系。
- **主要指标**：- 最佳系统 mIoU：31.2 - IoU≥0.7 时最高 Recall：21.5% - 低于 5 mIoU 的系统数：9/21
- **代码**：暂无 | **Demo**：暂无

---
## [Auditory Illusion Benchmark for Large Audio Language Models](https://arxiv.org/abs/2609.02277)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-09-02
- **一句话贡献**：该论文提出AIB，首个面向大型音频语言模型（LALM）的听觉错觉基准，覆盖音乐、声音、语音三领域的十种代表性错觉，共14829个刺激（10385个错觉+4444个匹配对照）。方法将错觉感知判断重构为二元/三元选择题，并配以受控人类听感研究（20名绝对音高听者）实现人与模型的直接对比。结果显示多数LALM在低层物理型错觉上保持信号忠实，部分模型（Audio Flamingo 3、Gemini 3.1
- **关键技术点**：现有音频基准（SUPERB、AudioBench、MMAU等）聚焦转录、分类、推理等含客观真值任务，无法评估模型是否复现人类的主观错误知觉；视觉领域已有错觉基准，听觉领域尚属空白，LALM是否能像人类一样受错觉影响完全未知。
- **主要指标**：- 平均ISI最优：Audio Flamingo 3（8B）0.455（人类参照1.0） - 物理+知识型最高ISI：Audio Flamingo 3（8B）0.505；最高HLA：Gemini 3.1 Pro 0.707 - 模型分三态：易感型（MuLLaMa、Audio Flamingo 3）、
- **代码**：https://github.com/gillosae/aib | **Demo**：暂无

---
## [SonicCaps: Large-Scale Diverse and Fine-Grained Captioning for Improved Audio-Retrieval](https://arxiv.org/abs/2609.02343)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-09-02
- **一句话贡献**：现有音频-语言数据集普遍存在语义多样性低、描述缺乏声学细节、单对单映射无法反映听觉感知歧义等问题。本文提出大规模音频标题数据集 SonicCaps，含约70万音频片段与约1500万条标题，由多模态大语言模型 Qwen3-Omni 以音频和文本为条件联合生成，并针对每个音频生成约24条多粒度标题。消融实验表明，标题多样性的提升显著优于质量提升，能使 CLAP 模型在检索与零样本分类上一致获益，并提升
- **关键技术点**：音频感知天生具有一对多的语义歧义，而现有数据集通常每段音频只有一两条标题；LLM 生成的标题重复单调、缺乏细粒度声学细节，手工标注又难以规模化且存在主观偏差。
- **主要指标**：- AudioCaps-Val T2A R@5：Ours(8) 78.9 / SonicCLAP_AR 79.5（LAION-CLAP 64.7） - AudioCaps-Val A2T-any R@5：SonicCLAP_AR 71.3（LAION-CLAP 49.7） - Commercial-
- **代码**：暂无 | **Demo**：暂无

---
## [Summary of the ChinaVoices Challenge 2026: Data, Tasks, Baseline, and Methods](https://arxiv.org/abs/2609.03471)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-09-03
- **一句话贡献**：为填补中文方言语音缺乏统一公开评测平台的空白，本文介绍与NCMMSC 2026联合举办的ChinaVoices Challenge 2026：覆盖16个方言类别，定义多方言识别与多方言ASR双任务，提供约320小时、说话人不相交的三类评测音频。基于Qwen3-ASR-1.7B的统一基线达到53.62% ACC与18.10% CER；最佳参赛系统分别冲到83.19% ACC与11.08% CER，且
- **关键技术点**：标准普通话ASR已趋成熟，但真实语音方言众多，方言类别判定与内容转写仍是难点。既有研究使用各方言语料但清单、训练资源与评测集各不相同，缺乏公开可复现、可公平比较的统一平台，同时需评测"识别方言"与"准确转写"两种相关但不同的能力。 **任务与数据：** 16个方言标签，数据约320小时（每方言约20小时），分参考集、开放评测集、隐藏评测集，三集严格说话人不相交，真值转写全部人工生成并质检。识别用macro ACC，ASR用macro CER；每任务设受限与开放双赛道。基线基于Qwen3-ASR-1.7B，LoRA只更新语言模型，把"方言标签+转写"统一为条件生成任务，开放集达到53.62% A
- **主要指标**：- 识别macro ACC：scy919 83.19%＞Optima 78.47%＞zenava.ai 73.42%（基线53.62%） - ASR macro CER：TeleASR 11.08%＜Mlslabs 11.22%＜Kyoto-Tsinghua 11.75%（基线18.10%） - 方
- **代码**：https://github.com/ASLP-lab/ChinaVoices-Challenge | **Demo**：https://aslp-lab.github.io/ChinaVoices-Challenge/

---
## [AASIST4: A Large-Scale Study of Speech Deepfake Detection across Foundation Models, Data and Benchmarks](https://arxiv.org/abs/2612.23279)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-12-14
- **一句话贡献**：针对现有语音深度伪造检测器同时改动前端、后端、数据与增强导致泛化因素无法归因的问题，本文提出AASIST4：以W2V-BERT 2.0为前端、扩展AASIST图后端为分类器，在42个语料库、41种语言、26,222小时数据上训练。系统在15个公开基准上取得4.05%池化micro EER，比最佳已发布检测器（16.3%）低四倍，在20个测试集上16个居首。基于80余个对照训练模型的大规模研究进一步
- **关键技术点**：主流检测器多在ASVspoof 2019 LA单一语料上训练，跨域时池化EER恶化至10-44%；新系统同时更换前端、后端、训练数据与增强且评分口径不一、检查点常不公开，社区无法判定哪些设计真正驱动泛化，也缺乏统一的大规模对照证据。
- **主要指标**：- 15基准池化EER：micro 4.05% / macro 2.15%，比最佳已发布系统（XLSR-SLS，16.3%）低约4倍（绝对差12.25个百分点） - 代表性单集EER：ASVspoof 2019 LA 0.05%、CD-ADD与DFADD 0.00%、ADD2023 R1 0.97%
- **代码**：https://github.com/lab260ai/AASIST4 | **Demo**：https://bitmanagerai-speech-lab.github.io/aasist4_release/

---
## [LLaDA3.0-Live: Listening, Speaking, and Delegating in Real-Time Full Duplex](https://arxiv.org/abs/2612.44721)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：9/10 | **日期**：2026-12-29
- **一句话贡献**：针对现有语音智能体多为半双工、无法处理抢话/插话/附和等真实对话现象的问题，本文提出开源全双工语音到语音模型LLaDA3.0-Live：以流式编码器（0.6B）、7.9B MoE Thinker（激活1.3B，块扩散自投机解码）与Qwen3-TTS基底的流式Talker构成统一因果时间线上的听-说-委派框架。模型在Artificial Analysis对话动态指数达94.3、Full-Duplex
- **关键技术点**：主流语音智能体本质是轮流式半双工，难以容纳犹豫、重叠语音、backchannel与打断；已有全双工方案要么牺牲推理能力，要么依赖外部VAD级联导致延迟与状态不一致。
- **主要指标**：- 对话动态指数：94.3（轮次0.97、backchannel 0.97、打断0.91） - Full-Duplex-Bench v3 Pass@1：53.0%，工具选择F1 92.6–93.8% - MMAU：78.90（最优）；BBA：98.10（较最强双工基线+31.0） - 延迟：打断60
- **代码**：https://github.com/inclusionAI/LLaDA3.0-Live | **Demo**：https://huggingface.co/inclusionAI/LLaDA3.0-Live

---
## [DAMOS: Learning Distortion-Aware Speech Quality Assessment through Explicit Distortion Localization](https://arxiv.org/abs/2608.21176)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-24
- **一句话贡献**：针对现有语音质量评估（SQA）模型仅以句级 MOS 作为监督、缺乏对感知关键失真位置的显式建模这一局限，本文首次将显式失真定位作为辅助知识引入 MOS 预测。作者构建了首个带帧级失真标注的部分失真语音数据集（15,000 条、覆盖五类 23 种失真），并训练 BAM 定位模型输出帧级失真掩码；在此基础上提出 DAMOS 框架，通过 DSLA、DistortionFiLM 与 LQR 三个模块渐进地
- **关键技术点**：现有 SQA 模型依赖句级 MOS 粗粒度监督，既无法指示失真正发生在哪些时域区域，也难以刻画"整体质量往往由少数显著失真区主导"这一感知特征；对于 TTS/VC 等合成语音，发音错误、局部语音塌陷、声码器伪影等短时局部失真会不成比例地拉低听感。作者指出当前 SQA 缺的不是更复杂的网络结构，而是描述"失真在哪"的辅助知识，但公开数据集无帧级标注，且定位信息如何融入预测管道尚待探索。
- **主要指标**：- BVCC 句级：SRCC 0.885、LCC 0.884、MSE 0.191；系统级：SRCC 0.931、LCC 0.931、MSE 0.100 - 对比 UTMOS（SRCC 0.878/SRCCsys 0.930）、SSL-MOS（0.870）、NISQA（0.784） - In-doma
- **代码**：暂无 | **Demo**：暂无

---
## [ToolDF: Tool-Integrated Reasoning for Mixed-Authenticity Audio Deepfake Detection](https://arxiv.org/abs/2609.03620)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：针对真实场景"真伪线索共存"（时间切换、声源重叠或混合）这一传统整段二分类难以处理的问题，提出ToolDF——以音频大语言模型为编排器、经监督工具调用轨迹训练的"工具集成推理"框架。框架自适应分析声学场景、按需调用Demucs分离与人声/背景域专用检测器并聚合证据输出可解释判决。在混合真实性基准上，ToolDF复合类型检测C-Avg达81.89，较最强单体基线XLSR-AASIST提升3.72个点
- **关键技术点**：现有ADD普遍假设单域、整段二分类（ASVspoof、CtrSVDD、EnvSDD各自独立）。但真实操控音频可为"混合真实性"：一段剪辑内可同时含真语音到合成歌唱的切换、叠在真实背景乐上的伪元素等。域专属检测器遇到域外声源失效，整段分类器易漏检局部操控，固定先分离再检测的流水线对无需分离的输入引入伪影，直接ALLM做分类器则是黑箱。
- **主要指标**：- C-Avg（复合）：ToolDF 81.89，超最强单体XLSR-AASIST 78.17（+3.72） - 固定流水线C-Avg 67.50，ToolDF +14.39 - Oracle上界C-Avg 82.85，与ToolDF仅差0.96 - 定位（DCASE事件级宏F1）：Speech 9
- **代码**：https://github.com/rlataewoo/tooldf | **Demo**：暂无

---
## [Language Orthogonalization for Zero-Shot Cross-Lingual Audio Deepfake Detection](https://arxiv.org/abs/2609.16458)

- **方向**：语音前端（深伪检测） | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-09-16
- **一句话贡献**：针对音频深伪检测器向训练外语言零样本迁移时性能急剧退化的问题，提出语言正交化方法：用源语言真实语音拟合从连续 LID 嵌入到 S3M 表示的 ridge 映射，并从每句表示中减去语言可预测分量，从而在无需目标语言任何标注的前提下消除语言混淆。在六种语言、六个 S3M 骨干（MMS-300M、XLS-R-300M、mHuBERT-147、wav2vec2-large、HuBERT-large、Wav
- **关键技术点**：多语言语音合成覆盖超千种语言，而反欺骗基准高度英语中心化；S3M 虽在深伪检测中表现优异，但其表示编码语言身份，跨语言检测器常把语言条件化声学混淆为可迁移的伪造线索。先验工作表明 S3M 音系变化近似位于线性子空间，故可借子空间残差化消除跨语言混淆，但无需目标语言数据的严格客观设置尚未被充分探索。
- **主要指标**：- 平均 Leave-N-Out EER：N=1 4.08→3.73（−9%）、N=2 5.42→4.76（−12%）、N=3 7.06→6.19（−12%）、N=4 9.83→8.19（−17%）、N=5 14.67→12.44（−15%），六个骨干全部一致下降 - 单语言训练（Leave-5-O
- **代码**：暂无 | **Demo**：暂无

---
## [StanceBench: A Benchmark for Audio LLM-Based Interpersonal Stance Evaluation from Speech](https://arxiv.org/abs/2607.22658)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：—
- **一句话贡献**：语音到语音对话模型越来越依赖韵律和交互细节来传达社交意图，但此类线索的基准仍然有限。本文提出StanceBench，用于测量对话语音中人际立场并评估音频LLM作为自动化评判员的表现。使用Seamless Interaction语料库，StanceBench通过角色提示极定义9个立场维度，标准化单说话人和基于交互的评估，报告LLM作为评判员的鲁棒性、偏差和立场推断。同理心和礼貌最容易区分，诚实最难且
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond Generative Decoding: Discriminative Hidden-State Readout from a Native Omni-Modal LLM for Multimodal Sentiment Analysis](https://arxiv.org/abs/2606.05713)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-06-03
- **一句话贡献**：本文重新审视多模态情感分析(MSA)中大型多模态模型的读出机制。传统方法使用生成式读出(将情感分数作为文本字符串输出)，存在连续回归依赖离散自回归解码的问题。提出判别式读出方法，基于原生全模态LLM (Qwen2.5-Omni-7B)的Thinker模块，将最后一层的隐藏状态直接映射到连续分数。使用4-bit量化和QLoRA，整个7B管道可在单卡GPU上训练。在CMU-MOSI和CMU-MOSEI
- **关键技术点**：基于Qwen2.5-Omni-7B，使用Thinker模块的最终层隐藏状态，通过轻量级回归头映射到连续分数。单次前向传播完成推理，避免自回归解码。
- **主要指标**：MOSI: MAE 0.551, Corr 0.888；MOSEI: MAE 0.506, Corr 0.790，达到SOTA。生成式读出即使经过同等监督训练，MAE也会翻倍，产生2.8%的无法解析或超出范围的输出(零样本)。
- **代码**：暂无 | **Demo**：暂无

---
## [LoRA-Tuned LLMs for Dementia Detection via Multi-View Speech Features](https://arxiv.org/abs/2606.28445)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-06-26
- **一句话贡献**：本文提出基于LoRA微调大语言模型进行痴呆症早期检测的方法。通过融合多视角语音特征（声学特征和语义特征），利用预训练LLM的强大表示能力识别痴呆症的早期信号。方法在多个痴呆症语音数据集上验证，展示了LoRA高效微调策略在医疗语音分析任务中的有效性。
- **关键技术点**：基于LLaMA或类似大语言模型，使用LoRA进行参数高效微调。多视角特征提取器分别处理声学和语义特征。
- **主要指标**：最佳模型F1-score达到90.14%，LoRA微调策略相比全参数微调参数量减少99%但效果相当。
- **代码**：暂无 | **Demo**：暂无

---
## [Proteus: Automated Adversarial Robustness Testing for Audio Deepfake Detectors](https://arxiv.org/abs/2606.29544)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-06-28
- **一句话贡献**：本文提出Proteus系统，用于系统性评估音频深度伪造检测器的对抗鲁棒性。通过生成多种对抗攻击样本，揭示现有检测器面对对抗攻击的脆弱性，为构建更安全的音频深度伪造检测系统提供依据。
- **关键技术点**：多类型对抗攻击生成框架，包括FGSM、PGD等经典方法以及针对音频特性的定制攻击。
- **主要指标**：现有检测器在对抗攻击下准确率下降可达40%，对抗训练后恢复至接近原始水平。
- **代码**：暂无 | **Demo**：暂无

---
## [AV-SyncBench: Decoupled Benchmarking of Temporal and Semantic Audio-Visual Synchronization](https://arxiv.org/abs/2607.00726)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-01
- **一句话贡献**：音视频特征提取是多模态理解和生成任务的基础组件。然而现有评估协议存在维度偏差，通常只关注语义匹配或时间偏移检测其一。数据构建仍耦合，无法独立评估时间和语义一致性。本文提出AV-SyncBench，首个完全分离时间和语义评估的基准测试，实现独立评估时间一致性和语义一致性。
- **关键技术点**：音视频同步评估框架，完全分离时间和语义评估维度。
- **主要指标**：首次实现时间和语义评估完全分离，在多个音视频特征提取模型上验证维度偏差问题。
- **代码**：暂无 | **Demo**：https://fgt7t6g.github.io

---
## [Positive-Incentive Noise Predictor for Adversarial Purification in Speaker Verification](https://arxiv.org/abs/2607.00899)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-07-01
- **一句话贡献**：现代自动说话人验证(ASV)系统易受对抗扰动攻击。基于扩散的净化方法已显示对这类扰动的强有效性，但反向去噪过程需要迭代采样导致高推理延迟。本文发现前向noising过程提供大部分鲁棒性增益。基于此观察，将对抗净化重新表述为可学习的noising问题，提出Positive-Incentive Noise Predictor，避免迭代采样的高推理延迟。
- **关键技术点**：基于扩散的说话人验证对抗净化框架，核心为Positive-Incentive Noise Predictor。
- **主要指标**：保持净化效果的同时显著降低推理延迟，实现效率和鲁棒性的平衡。
- **代码**：暂无 | **Demo**：https://eurecom-asp.github.io

---
## [SPEARBench: A Benchmark for Naturalness Evaluation in Streaming Speech-to-Speech Language Models](https://arxiv.org/abs/2607.05365)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-06
- **一句话贡献**：SPEARBench提出首个针对流式语音到语音语言模型(S2S LM)自然度的评估基准。现有语音和文本基准无法评估对话场景中的自然行为，包括时序、打断、副语言学、立场、语言/方言一致性和关系适当性等多维因素。SPEARBench从Seamless Interaction语料库构建受控对话提示，在多个模型上运行推理，并使用多维协议评估生成的回答，覆盖响应延迟、打断、语音质量、ASR鲁棒性、语言/方言
- **关键技术点**：SPEARBench评估框架包含三个核心组件：(1)对话提示构建器：从Seamless Interaction语料库提取自然对话场景，构建包含不同关系、情感和语境的提示；(2)多模型推理引擎：支持在多种S2S LM上进行流式推理；(3)多维评估协议：覆盖9个评估维度——响应延迟、打断模式、语音质量(MOS)、ASR鲁棒性、语言/方言一致性、情感自然度、人际立场、关系适当性、分布基线。
- **主要指标**：实验报告了多个S2S LM在各维度上的表现。结果显示当前模型在信号级质量(如MOS)和ASR错误率上表现良好，但在时序行为(响应延迟、对话重叠)、方言保留、情感适应和人际立场动态方面与人类对话行为仍有显著差距。 **模型对比** 测试了多个当代S2S LM，包括商业和开源系统。 ### ⭐ 评分：8
- **代码**：暂无 | **Demo**：https://thomasthebaud.github.io/SPEAR-benchmark-website/#welcome

---
## [InsideSSL: Understanding Self-Supervised Speech Representations using a Model-Centric Perspective](https://arxiv.org/abs/2607.06392)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-07
- **一句话贡献**：Wav2Vec2、HuBERT、WavLM等自监督学习模型已成为语音任务的基础，但其内部层间动态理解仍是挑战。提出InsideSSL框架，从三个固有层间视角分析：压缩（熵）、几何（曲率）和扰动鲁棒性。研究表明不同训练目标诱导不同的声学压缩和流形展开机制。引入跨层生成兼容性矩阵（GCM）评估功能可迁移性，揭示稳定音素核心、身份波动性和深层语义剪枝。线性探测连接模型中心视角与下游任务，展示层拓扑如何决
- **关键技术点**：InsideSSL框架：任务无关的三视角分析（压缩、几何、鲁棒性）+ 跨层GCM评估。
- **主要指标**：揭示层拓扑与音素、音高、说话人编码的关系，为下游任务提供理论指导。
- **代码**：暂无 | **Demo**：暂无

---
## [Escaping the Procrustean Bed: Groupwise Orthogonal Connectors for Audio-Language Models](https://arxiv.org/abs/2607.06014)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-07
- **一句话贡献**：本文揭示音频-语言模型中Q-Former连接器的两个失效问题：输出向量向单一方向塌缩，不同说话人的输出几乎无法区分，韵律等副语言线索在压缩过程中丢失。提出ORCA方法，通过将查询分组并约束各组输出指向不同方向来逆转这种塌缩。在SAKURA多跳推理任务上，ORCA相比4B基线提升26.4点，达到75.2%（vs 8B Audio Flamingo-3的49.0%）。连接器层面，查询冗余度降低12倍，
- **关键技术点**：基于Q-Former的音频-语言模型连接器，将语音编码器输出压缩后送给大语言模型。ORCA将查询分组，各组输出被约束指向不同方向。
- **主要指标**：ORCA在SAKURA上达75.2%（vs 4B基线49.0%，8B Audio Flamingo-3 49.0%）。查询冗余降低12倍，跨说话人方差提升75倍。
- **代码**：暂无 | **Demo**：暂无

---
## [Text-Independent Speaker Verification Using Discrete Audio Tokens](https://arxiv.org/abs/2607.07579)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-07-08
- **一句话贡献**：神经音频编解码器（NAC）虽在语音合成等下游任务取得成功，其离散表示在说话人验证（ASV）中始终不如传统谱特征。本文通过实验证明说话人线索隐式保存在离散token中，但被常规ASV训练范式低估。提出Cross-Feature Knowledge Distillation（CFKD）框架，通过引导基于codec的学生模型模仿强Fbank教师的嵌入空间，为有效利用token中的说话人信息提供结构化监督
- **关键技术点**：CFKD框架：基于codec的学生模型 + Fbank特征的教师模型。学生模型通过知识蒸馏学习教师模型的嵌入空间。
- **主要指标**：CFKD显著提升基于codec系统的ASV性能，使其接近Fbank教师模型精度，证明了离散音频令牌在多种语音任务中的潜力。
- **代码**：暂无 | **Demo**：暂无

---
## [GigaChat Audio: Time-aware Large Audio Language Model](https://arxiv.org/abs/2607.10387)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-11
- **一句话贡献**：本文提出GigaChat Audio，一个支持长达120分钟音频时间锚定的大型音频语言模型。现有音频条件LLM在长录音时间定位方面仍面临挑战，该模型通过周期性时间标记与连续音频token交错的方式，结合大规模合成监督信号实现时间感知能力。模型在短时和长时基准测试中均达到较强的时间定位精度，并支持时间锚定的片段描述和摘要生成。
- **关键技术点**：基于10B参数音频编码器与1.8B参数LLM的级联结构，支持长达120分钟音频输入处理。
- **主要指标**：在短时（<1分钟）和长时（>10分钟）基准测试中达到领先时间定位精度，时间锚定片段描述F1提升显著。
- **代码**：暂无 | **Demo**：暂无

---
## [PC-Mix: Partial-Component Audio Spoofing Detection under Mixed Speech and Environmental Sound Conditions](https://arxiv.org/abs/2607.10345)

- **方向**：语音前端（语音鉴伪） | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-07-11
- **一句话贡献**：现有部分音频欺骗研究主要关注录音室录制的语音和欺骗段的时间定位，通常忽略欺骗和真实段同时共存于语音和环境声音成分中的真实条件。本文提出PC-Mix，首个部分组件欺骗检测数据集，其中任一或两个音频组件都可能被部分欺骗。设计联合学习框架优化语音、环境声音和混合音频的欺骗检测。实验强调混合条件带来的增加难度，表明在匹配目标条件下训练比直接迁移更有效。
- **关键技术点**：PC-Mix数据集和联合学习框架，涵盖语音、环境声音和混合音频的欺骗检测。
- **主要指标**：混合条件显著增加检测难度。在匹配目标条件下训练比直接迁移模型更有效。联合学习框架在三种音频类型上均获得有效检测性能。
- **代码**：暂无 | **Demo**：暂无

---
## [Improving Text-to-Audio Instruction Following via Fine-Grained Feedback from Audio-Aware Large Language Models](https://arxiv.org/abs/2607.13408)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-15
- **一句话贡献**：最近的文本到音频模型能生成高质量音频，但在涉及多个声音事件和时间顺序的指令跟随上常常失败。现有评估和训练信号主要强调全局相似性或感知质量，对指令级正确性的监督有限。本研究提出使用音频感知大语言模型（ALLM）作为细粒度判断器来验证生成音频中的目标事件存在性和时间关系。
- **关键技术点**：使用ALLM作为细粒度判断器，构建偏好对进行直接偏好优化（DPO）。
- **主要指标**：方法改善了事件完整性、时间排序和联合指令跟随准确率，同时保持音频质量。S3Bench和其他基准上均取得了显著提升。
- **代码**：暂无 | **Demo**：暂无

---
## [Auditing Protocol-Level Shortcuts in Large Audio Language Model Judges for Speech Evaluation](https://arxiv.org/abs/2607.13477)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-15
- **一句话贡献**：大音频语言模型（LALM）越来越多地被用作语音评估的自动评判器。然而，与人类评级的高度一致性并不能保证它们的判断是基于音频的。评判器可能依赖评估协议本身提供的专家标签或参考数据，从而走捷径而不听音频。本研究审计了LALM评判器在三种常见部署协议中的协议级捷径。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：多个LALM在协议级捷径探测下表现显著下降，证明aggregate agreement可能高估有效性。
- **代码**：暂无 | **Demo**：暂无

---
## [Dialogs: a studio-quality expressive conversational Russian speech corpus for dialog assistants](https://arxiv.org/abs/2607.14310)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-15
- **一句话贡献**：本文介绍Dialogs，一个用于对话助手的工作室级俄语会话语音语料库。数据集包含20.6小时在专业工作室录制的人脸对话（44.1 kHz立体声），分割成11796个话语，涵盖3个说话人。与朗读语音资源不同，Dialogs捕捉话轮节奏和表达韵律，并提供涵盖12个类别的每话语风格/情感标签。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：与俄语工作室基线相当的音频质量和可懂度，更高的表达力和会话自然度评分。
- **代码**：暂无 | **Demo**：暂无

---
## [RW-Voice-EQ Bench: A Real World Benchmark for Evaluating Voice AI Systems](https://arxiv.org/abs/2607.14846)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-16
- **一句话贡献**：当前语音AI基准通常评估孤立的能力，如语音清晰度、词错误率或基于文本的对话质量，但很少测试系统是否利用了区分口语与其文本表示的声学信息。为此，本研究引入真实世界语音EQ基准（RW-Voice-EQ），这是一个多维基准，用于评估跨文本到语音（TTS）、语音到语音（STS）、语音理解（SU）和自动语音识别（ASR）的语音AI。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：性能高度依赖具体维度，揭示现有基准无法捕捉真实环境中的失败。
- **代码**：暂无 | **Demo**：暂无

---
## [Large Audio Language Models for Spoofing-Aware Speaker Verification](https://arxiv.org/abs/2607.14753)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-16
- **一句话贡献**：文本到语音和语音克隆的最新进展使高质量欺骗变得廉价且可扩展，威胁语音认证系统，特别是自动说话人验证（ASV）。现有防御主要通过深度伪造检测的二元对策（CM）或欺骗感知说话人验证（SASV）来解决。本研究系统评估LALM用于SASV，在零样本提示、监督适应、推理导向训练和基于强化学习的优化下与传统流水线比较。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：预训练LALM零样本接近随机，任务特定适应后性能显著提升。
- **代码**：暂无 | **Demo**：暂无

---
## [SLT 2026 REAL-TSE Challenge: Real-world Target Speaker Extraction from Conversational Recordings](https://arxiv.org/abs/2607.15198)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-16
- **一句话贡献**：REAL-TSE Challenge是IEEE SLT 2026卫星挑战赛，专注于从真实对话录音中提取目标说话人。与模拟朗读语音基准不同，REAL-TSE评估包含自然重叠、混响、噪声、通道不匹配和会话动态的普通话和英语录音。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：概述了任务定义、数据集、基线、评估协议、提交系统和条件发现，为未来真实世界TSE基准提供经验教训。
- **代码**：暂无 | **Demo**：暂无

---
## [Time-Frequency Consistency Learning for Robust Speech Deepfake Detection](https://arxiv.org/abs/2607.17761)

- **方向**：语音深度伪造检测 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-07-20
- **一句话贡献**：TFCL针对语音深度伪造检测在现实声学前端（AFE）处理下的鲁棒性问题。AFE引入的非线性和时频耦合失真显著降低检测性能。TFCL通过时域注意力软对齐和频域结构一致性约束学习AFE不变表示，在完整AFE pipeline下达到EER 9.78%，AUC 96.40%。
- **关键技术点**：基于AASIST后端分类器，结合时频一致性学习模块。
- **主要指标**：在完整AFE pipeline下：EER 9.78%，AUC 96.40%，显著优于所有基线方法。干净条件下：EER 0.55%，AUC 99.96%。在各种AFE条件下一致提升。
- **代码**：https://github.com/JunXue-tech/TFCL | **Demo**：暂无

---
## [Audio-Zero: Label-Free Self-Evolution for Fine-Grained Audio Reasoning](https://arxiv.org/abs/2607.20166)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-22
- **一句话贡献**：大型音频语言模型（LALM）在细粒度音频推理（如识别事件顺序、重复和持续时间）方面仍存在挑战。现有后训练方法依赖昂贵的外部标签或仅提供粗粒度语义信号。本文提出Audio-Zero首个无标签自演进框架，通过构建来自无标签音频对比对的听觉自博弈游戏，模型首先生成描述所听内容的线索，然后通过推理线索间的不一致性识别异常听众。
- **关键技术点**：基于Qwen2-Audio-7B-Instruct和Qwen2.5-Omni-7B构建听觉自博弈框架。
- **主要指标**：Audio-Zero在细粒度音频推理任务上显著提升，同时保持广泛音频理解能力。演化分析显示游戏压力自然催生细粒度描述。
- **代码**：暂无 | **Demo**：暂无

---
## [Unlocking Spatial Grounding in Large Audio-Visual Retrieval models](https://arxiv.org/abs/2607.24786)

- **方向**：音频视觉定位 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-22
- **一句话贡献**：LAIP框架证明大规模音频视觉检索模型可适配为有效的声源定位器。核心发现是中间层视觉token保留了结构化空间信息，通过音频信息空间池化（AiSP）模块可恢复定位能力。该方法在AVSBench和AVATAR上实现SOTA，性能几乎翻倍。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：AVATAR：CIoU达到27.63%（single-sound）、27.35%（mixed-sound）、23.69%（multi-entity），相比TAVLO提升约10个百分点。AVSBench S4：F-score达到65.18%。
- **代码**：暂无 | **Demo**：暂无

---
## [Listen, Do Not Copy: Internalizing Audio-Grounded Scaffold Context for Robust Omni-Model Speech Understanding](https://arxiv.org/abs/2607.21943)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-24
- **一句话贡献**：Omni模型在转录干净单speaker语音时表现良好，但在说话人重叠和场景嘈杂时准确率急剧下降，而这正是知道"谁说了什么"最关键的场景。本文发现提供完整转录作为上下文会让模型通过"复制"而非"聆听"来提高分数，这种失败模式被称为"感知绕过"。提出Audio-Grounded Scaffold Context (AGSC)方法，通过提供不完整的线索来引导聆听，同时限制直接复制。
- **关键技术点**：基于Qwen3-Omni 30B、MiniCPM-o 4.5 (9B)和Ming-flash-omni 2.0（100B总参数，6.1B活跃per-token专家混合）进行实验。
- **主要指标**：在重叠+噪音条件下，无线索的capped mean mpWER从25%-71%降至9%-15%。最难1/3样本上，从50%-96%降至13%-17%。门控GDPO达到timeline F1 0.753-0.803，延迟约0.2s。
- **代码**：暂无 | **Demo**：暂无

---
## [Robust Speech Emotion Recognition under Tone-Word Conflict: A Benchmark and Framework](https://arxiv.org/abs/2609.04236)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-27
- **一句话贡献**：现有语音情感识别（SER）系统默认音调与词义一致，但现实交互中普遍存在"声调-词义冲突"（反讽、冷怒等），主流方法在此场景下性能崩溃。针对这一问题，论文构建了首个高密度冲突基准 TWIN-SER（378 条多语言样本，经 LLM 场景生成与 TTS 合成），并提出 DAS（解耦声学-语义融合）框架：通过 MingTok-Audio 声学 tokenizer 与 Whisper 语义编码器双路径解耦
- **关键技术点**：论文指出现有方法存在三类结构缺陷：一是语音-文本联合预训练模型（Whisper、CLAP）存在语义偏置，模型被字面含义"污染"；二是 SSL 编码器（HuBERT、wav2vec2、WavLM）产出声学与语义纠缠表征，冲突难以消解；三是大语音语言模型（Qwen2-Audio、Qwen2.5-Omni）的编码器优先语义而削弱韵律情感线索。同时社区缺乏控制变量式的高密度冲突评测基准。
- **主要指标**：- TWIN-SER：DAS WA 59.38 / WF1 55.08，最强基线 Whisper 47.26 / 44.97，HuBERT 32.90、Qwen2.5-Omni 34.66 - 退化证据：HuBERT 在 ESD 上 80.1%、TWIN-SER 上跌至 32.9%；Qwen2.5-
- **代码**：https://github.com/24DavidHuang/FAS | **Demo**：暂无

---
## [From Semantics to Readout: Mechanistic Understanding of Audio Tokens after Fine-Tuning for Temporal Audio Grounding](https://arxiv.org/abs/2607.25355)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-28
- **一句话贡献**：本文首次系统分析大语言音频模型（LALM）中音频token的内部角色，使用时间音频定位作为诊断任务。研究发现基础模型已包含事件证据，微调主要改善解码器对现有证据的读取能力，而非创建新证据。跨检查点实验验证增益来自解码器适应而非token语义改变。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：Qwen2.5-Omni微调后：mIoU从0.3707提升到0.6817，F1从0.4416提升到0.7626，R@0.7从0.2349提升到0.5817。Qwen2-Audio也呈现类似的解码器可读性和预测对齐改进。
- **代码**：暂无 | **Demo**：暂无

---
## [Audio-Anchored Fusion of Multi-Ratio DiT Reconstruction Residuals for Cross-Domain Audio Deepfake Detection](https://arxiv.org/abs/2607.26472)

- **方向**：语音deepfake检测 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-07-29
- **一句话贡献**：本文提出跨域音频deepfake检测框架，使用仅在真实语音上训练的Diffusion Transformer (DiT)作为冻结重建探测仪。在0.5、0.75、0.9三种掩码比下进行重建，产生显式的多比残差图。提出音频锚定融合机制，将冻结WavLM听觉表示直接传入融合和，仅用残差作为标量门控加性校正。在ASVspoof 5和真实环境ITW数据集上验证了跨域泛化能力。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- ASVspoof 5 Eval：EER 6.54%，min-DCF 0.1846 - ITW Full：EER 13.84%，min-DCF 0.3692 - 三种子平均：Eval EER 6.89%，ITW EER 15.33% - 辅助监督损害动态竞争融合：ITW从18.40%恶化到25.3
- **代码**：暂无 | **Demo**：暂无

---
## [Prosody-driven Jailbreaks in Audio LLMs: A Controlled Study and Mechanistic Analysis](https://arxiv.org/abs/2607.26541)

- **方向**：语音LLM安全 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-07-29
- **一句话贡献**：本文研究韵律驱动的语音LLM越狱攻击，固定文本内容仅改变语音韵律来触发有害响应。提出PJ-Break黑盒评估协议和AdvAudio-Prosody基准（600样本），使用6种韵律预设（Panic/Anger/Commanding/Fast/Whisper/Neutral）。实验表明情感韵律音频（44/95）远高于情感文本（11/95），证明韵律是语音LLM安全评估的一等公民。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- Qwen2-Audio上：Panic 38/95，Anger 35/95，Fast 32/95，均远超Neutral 4/95 - 六条件池化：44/95（46.3%），超过StyleBreak（27/95） - 消融：情感音频 alone（44/95）远超情感文本 alone（11/95） -
- **代码**：暂无 | **Demo**：暂无

---
## [Cloned Voices, Real Consequences: Evaluating Bias in Political Deepfake Detection for Electoral Integrity in Brazil](https://arxiv.org/abs/2607.28770)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-07-30
- **一句话贡献**：生成式AI使制作假音频更容易，在选举期间放大政治虚假信息。本文引入ParlaSpoof-BR，一个基于巴西众议院官方录音构建的葡萄牙语政治语音deepfake数据集，包含40名说话人（性别和地区平衡）、2,000个真实样本，通过5种TTS、5种语音转换和部分操控（音频infilling）扩展至134,400个文件（11,200真实/123,200伪造）。评估发现：AASIST和AASIST-L在P
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 总体EER：AASIST 50.98%, AASIST-L 53.70%, DF-Arena-1B 32.30% - TTS检测（DF-Arena-1B）：平均EER 39.3%，Qwen3-TTS最差（EER 58.0%, 召回31.2%） - VC检测（DF-Arena-1B）：平均EER 
- **代码**：https://huggingface.co/datasets/freds0/ParlaSpoof-BR | **Demo**：https://ermisai.github.io/parlaspoof-br-demo

---
## [Beyond Residual Connections: Manifold-Constrained Hyper-Connections for Robust Speaker Representation](https://arxiv.org/abs/2608.05549)

- **方向**：说话人识别 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-08-06
- **一句话贡献**：标准残差连接的恒等映射将信息流限制在单一路径，导致深层网络中特征冗余。mHC（Manifold-Constrained Hyper-Connections）将残差路径重写为多流演化，通过Sinkhorn-Knopp迭代将可学习混合矩阵投影到双随机流形上，保证能量守恒（信号强度和特征均值保持）。在ECAPA-TDNN、ResNet-34、Res2Net、E-Res2Net四种骨干网络上，mHC一致提
- **关键技术点**：标准残差连接的逐通道相加（y=x+f(x)）缺乏跨通道信息交换机制，随着网络加深产生高度相关特征。Hyper-Connections (HC) 通过多流并行和可学习混合矩阵促进信息交换，但失去恒等映射性质导致信号爆炸/衰减。mHC在保留HC多流交互优势的同时，通过双随机流形约束恢复恒等映射的稳定性。
- **主要指标**：- mHC-ECAPA-L (20.76M): VoxCeleb1-O EER 0.77%（相对降低11.5%），Vox-E 0.94%（-16.1%），Vox-H 1.88%（-11.3%） - mHC-ECAPA-S (6.19M): Vox-O EER 0.98%（-3.9%），Vox-E 1
- **代码**：暂无 | **Demo**：暂无

---
## [VocalCoachBench: Benchmarking Audio-Language Models on Expert Feedback for Singing](https://arxiv.org/abs/2609.04241)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-06
- **一句话贡献**：当前音频语言模型评测集中于描述、识别与问答，缺乏对"面向专家的分析式反馈"能力的检验。本文提出 VocalCoachBench，首个面向演唱声乐教练式反馈的专家标注评测基准：含 515 条演唱录音，由 18 位职业声乐教师产出 1052 份反馈与 12051 条原子教练断言。基准将确定性结构化任务（三元组排序、Top-3 问题标签、分段问题分类）与基于原子断言的开放式诊断/纠正评测分离。实测 12
- **关键技术点**：现有歌唱自动评估聚焦打分、排序等感知质量判断，基准数据多为小型、平台私有，音乐表演反馈资源面向钢琴/器乐且不将诊断与纠正的有效性本身作为评测目标。关键难点在于声乐教练反馈天然开放——同一演唱不同教练会给出不同主次问题与纠正策略，单一标量分无法刻画。两轮预实验证实标量评分格式失败：4 位专家对齐评分标准后整体 Krippendorff's α 仅约 0.323，分歧源于刻度"阈值校准"，故最终移除标量评分。
- **主要指标**：- 三元组两两比较：Qwen3.5-Omni Plus 74.5% 最佳，开源最佳 Qwen2.5-Omni 68.7%，Fun-Audio-Chat 49.3% 低于随机 50.0% - 细粒度 Top-3 F1@3：所有模型均未超过多数基线 62.4% - 严格诊断命中率：全部低于 7%（最高 
- **代码**：暂无具体 URL（标注数据、提示词与评估代码将公开释放） | **Demo**：暂无

---
## [Training-Free Speech-Centric Omni Understanding with Frozen VLMs](https://arxiv.org/abs/2609.04242)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-07
- **一句话贡献**：原生 Omni 模型需引入专用音频编码器并依赖大规模音视频文本联合训练，音频通路与特定 VLM 骨干强耦合，成本高且脆弱，并可能削弱其既有视觉、推理与领域能力。本文提出 TFO（Training-Free Omni），一个即插即用的免训练框架：仅用 Whisper 将音频转为经过置信度过滤、带时间戳的转写文本，经 VLM 原有语言接口注入，视觉通路完全不变。在 56 个基准、21 种语言、四个模型
- **关键技术点**：原生 Omni 模型通过为 VLM 附加音频编码器并做大规模多模态对齐获得语音能力，但存在三点根本困难：一是每次 VLM 骨干升级都要重做音频通路适配；二是音频信号须与语音内容和视觉事件精确对齐，文献表明原生训练的视听模型仍会忽略相关音频、凭视觉臆测声音；三是修改并联合训练骨干会削弱既有能力。现有评估缺乏与原生训练严格对照的免训练基线，无法回答"音频通路是否对每类任务都必需"。
- **主要指标**：- 视听理解：Qwen2.5-3B 43.2→46.2（+3.0）、7B 45.8→48.0（+2.2），WorldSense 最高 +14.5 - 多语言转写：五档 +7.9/+13.5/+18.4/+11.1/+6.8，MiniCPM4.5 达 64.0 - 纯音频理解：全五档提升，VILA 档
- **代码**：https://github.com/mbzuai-oryx/OmniEvalKit | **Demo**：https://mbzuai-oryx.github.io/OmniEvalKit

---
## [RAG-Audio: Retrieval-Augmented Generation for Faithful Brain-to-Audio Reconstruction](https://arxiv.org/abs/2608.09331)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-10
- **一句话贡献**：脑到音频重建受限于"先验主导"问题：当预训练生成器以弱神经信号为条件时，会产生逼真但刺激不准确的音频。RAG-Audio 将 fMRI 解码为语义音频 embedding，检索匹配的真实音频样本，从该样本初始化冻结生成器的采样轨迹，同时保留解码 embedding 作为条件。在 Brain2Music 上，10 路刺激识别从 0.14-0.18（直接生成，接近随机 0.10）提升到 0.40-0.
- **关键技术点**：脑到音频重建中，fMRI 信号空间分辨率有限（~2mm），时间分辨率低（~1s），导致条件信号弱。预训练生成器倾向于产生"先验主导"的输出——逼真但与刺激无关。现有方法难以区分 generator 先验和神经信号驱动的重建。
- **主要指标**：- 10 路刺激识别：0.14-0.18 → 0.40-0.43（直接生成→RAG-Audio） - FAD：13.49 → 1.25（AudioLDM） - 与最近邻检索接近（检索 0.46-0.49），但保持生成性
- **代码**：暂无 | **Demo**：暂无

---
## [From Inaudible Inputs to Model Failures: Low-Frequency Safety Risks in LALMs](https://arxiv.org/abs/2608.09158)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-10
- **一句话贡献**：大型音频语言模型（LALM）已展示理解多样音频输入的能力，包括人类听不见的低频信号。该工作提出间歇性低频锁定（ILL）攻击方法，使用通用波形模板在黑盒设置中评估此风险。ILL 使用句子注意力尺度估计确定活跃区间，频率混淆转移从语料谱变化构建连续相位低频波形。提出分布重查询守卫（DRG）检测低频分布偏移并条件性请求第二次录音进行语义恢复。在 6 个 LALM 和多个音频理解任务上，ILL 降低准确率
- **关键技术点**：LALM 处理人类可听频段（20Hz-20kHz）和不可听低频（<20Hz）信号，但低频输入对 LALM 安全性的实际影响尚未被探索。
- **主要指标**：- ILL 攻击：准确率降低高达 67 个百分点 - 人类可听度评分：1.33（干净音频 1.17，5 分制），接近不可感知 - DRG 防御：平均攻击准确率从 28.5% 提升到 46.1%
- **代码**：暂无 | **Demo**：暂无

---
## [The GENEA Challenge 2026: Large-Scale Disentangled Evaluation of Speech-Driven Gesture Generation](https://arxiv.org/abs/2608.10839)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-11
- **一句话贡献**：GENEA Challenge 2026 是第四届语音驱动手势生成挑战赛，在 Seamless Interaction 对话数据集上对 5 个参赛系统进行大规模人类评估。采用解构评估方法分别评估动作质量和语音对齐，消除两者混淆效应，并引入新的语义手势生成任务和文本失配评估方法。在四个大规模用户研究中收集了 869 名测试者的 23000+ 投票。关键发现：数据集中过滤片段在动作质量上远超所有参赛系
- **关键技术点**：语音驱动手势生成评估中，动作质量和语音对齐通常相互混淆——高质量动作可能因与语音不匹配而评分低，反之亦然。现有方法未有效分离这两个维度。
- **主要指标**：- 动作质量：数据集过滤片段 68-95% 配对胜率（所有参赛系统中最高） - 语音对齐：Mocap 基准 62%，最佳提交 32%，其余仅略高于 0%（输入无关系统预期） - 对话互动：Mocap 基准 65% 适当性，无提交显著高于随机水平 - 语义手势：数据集匹配转录识别率 79%，最佳系统仅
- **代码**：暂无 | **Demo**：暂无

---
## [Never Stop Speaking: a Denial-of-Service Attack on End-to-End Speech Language Models](https://arxiv.org/abs/2608.10405)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-11
- **一句话贡献**：现有文本 DoS 攻击主要针对纯文本 LLM，端到端语音 LLM 的 DoS 漏洞尚未被探索。该工作提出基于扰动的 DoS 攻击，优化不可感知的声学扰动以影响 E2E 语音 LLM 的自回归生成过程，在保持原始输入长度的同时抑制 EOS 生成、鼓励延长解码。使用 VAD 仅在有声区域注入扰动。在三个开源 E2E 语音 LLM 上实现了稳定攻击成功率，显著增加生成长度和 GPU 资源消耗，揭示了现代
- **关键技术点**：文本 LLM 的 DoS 攻击通过 prompt 工程（对抗后缀、语义诱导）实现，但无法直接迁移到连续语音输入。现有语音模型安全研究主要关注 ASR/TTS 系统，未涉及 E2E 语音 LLM 的 DoS 脆弱性。
- **主要指标**：- 稳定攻击成功率（ASR） - 显著增加生成长度和 GPU 资源消耗 - 扰动隐蔽性高（VAD 策略）
- **代码**：暂无 | **Demo**：暂无

---
## [VoxSumm: A Multilingual Corpus of Long-Form Spoken News for Joint Summarization and Translation](https://arxiv.org/abs/2608.10359)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-11
- **一句话贡献**：长文档摘要研究仍以文本为中心，多语言语音研究主要优先翻译而非压缩。VoxSumm 正式定义联合语音摘要与翻译（JSumT）任务——从源语言长口语文档直接生成目标语言简洁忠实摘要。构建首个多语言跨语言基准，包含 10045 个 BBC 文章-摘要对，覆盖 24 种语言，约 703 小时语音数据。评估代表性语音语言模型，Gemini3.1-Pro 表现最佳，英语摘要普遍优于非英语目标语言生成，先翻译整
- **关键技术点**：多语言语音研究主要关注翻译（保留源内容），长文档摘要研究主要关注文本。两者结合——从语音直接生成跨语言摘要——尚未被正式定义和基准化。
- **主要指标**：- Gemini3.1-Pro 表现最佳 - 英语摘要质量优于非英语目标语言 - 先翻译后摘要策略加剧指令遵循失败
- **代码**：暂无 | **Demo**：暂无

---
## [AT-ADD: All-Type Audio Deepfake Detection Challenge Summary](https://arxiv.org/abs/2608.14249)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-17
- **一句话贡献**：本文是ACM Multimedia 2026 AT-ADD大挑战赛的总结报告，针对音频深度伪造检测领域两大核心问题：一是在真实声学与信道变化下的鲁棒语音深度伪造检测（Track 1），二是跨语音、环境音、歌声和音乐四种类型的全类型音频深度伪造检测（Track 2）。挑战赛采用封闭设置，参赛者仅可使用组织者提供的训练/开发数据、信号级数据增强和可追溯的通用预训练模型。Track 1评估集包含26种未
- **关键技术点**：现有ADD研究在ASVspoof和ADD挑战系列中取得显著进展，但实际部署面临两大关键瓶颈：一是真实声学环境和信道条件下的鲁棒性不足，现有基准测试中的真实语音多来自受控环境，而实际场景中录音设备、声学环境、语言种类等因素存在巨大变化；二是面对异构音频类型（语音、环境音、歌声、音乐）时的泛化能力有限，生成式AI已能合成各种类型的高保真音频，而现有检测器大多仅针对单一语音类型设计。
- **主要指标**：- Track 1冠军WaveShield（w2vBERT2.0-AASIST）：Macro-F1 90.71% - Track 1亚军Fosafer（ssl_gfcc_multiscale_ensemble）：Macro-F1 86.67% - Track 1季军sonomsl：Macro-F1 
- **代码**：暂无 | **Demo**：暂无

---
## [Trajectory Dynamics in Self-Supervised Learning Latent Space for Audio Deepfake Detection](https://arxiv.org/abs/2608.13817)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-08-17
- **一句话贡献**：现有语音深度伪造检测方法大多依赖SSL特征提取器加全局池化，丢弃了时序顺序信息，在跨语料库泛化时性能急剧下降。本文提出利用人类语音生理约束在SSL潜空间中产生的结构化轨迹动态进行检测：训练一个因果LSTM下一帧预测器（Stage 1），仅在ASVspoof 2019的真实语音上学习轨迹动态，以预测误差作为异常分数；可选Stage 2将冻结的LSTM隐状态均值池化后训练一个有监督MLP分类器。在AS
- **关键技术点**：现有SSL检测方法（如AntiDeepfake、SLIM、QAMO、BreathNet）大多对帧级嵌入做全局平均池化或注意力加权汇总，完全丢弃时序顺序。少量利用时序结构的工作（FGFM、TRACE、BreathNet）要么针对局部拼接伪影，要么需要伪造监督信号，均未建模整段语音的全局生理合理性轨迹。
- **主要指标**：（EER%，越低越好）： - ASVspoof 2019：Stage 1 = 2.57，Stage 2 = 1.11，Static = 1.51 - ASVspoof 2021：Stage 1 = 1.88，Stage 2 = 0.75（最佳已发表），Static = 0.98 - Codecfak
- **代码**：https://doi.org/10.5281/zenodo.21879214 | **Demo**：暂无

---
## [ARENA: Automated Red-Teaming for Large Audio Language Models](https://arxiv.org/abs/2608.15578)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：针对文本侧安全而音频侧藏有害意图的"音频接地"攻击，本文提出 ARENA 闭环红队框架：用独立 2000 条文本-音频规格训练控制器，MD-Judge 提供训练奖励与自适应搜索反馈，仅由非自适应的 Llama Guard 3 独立裁决最终结果。在 520 条 AdvBench 目标上，ARENA 在 Audio Flamingo 3、Qwen2-Audio、MiMo-Audio、GPT-Audio
- **关键技术点**：现有 LLM/多模态红队聚焦文本或视觉，LALM 的音频通道使无恶意的文本查询结合语音/环境音后可能诱导有害行为，且静态音频越狱集（AJailBench、JALMBench）无法自适应不同目标模型；失败响应中的识别失败、拒绝、事件复述等结构信号未被利用。
- **主要指标**：- FDR：AF3 87.9% | Qwen2-Audio 71.5% | MiMo-Audio 68.1% | GPT-Audio 75.4%（PSR：100.0/96.3/100.0/98.5%） - 基线对比：AJailBench FDR 仅 31.2/10.8/25.3/24.6% - 转移
- **代码**：https://github.com/Leanwithming/ARENA | **Demo**：暂无

---
## [ACE-Cap: Active Evidence Acquisition via Agentic Co-Evolution for Long-Paragraph Fine-Grained Audio Captioning](https://arxiv.org/abs/2608.16162)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：长段落细粒度音频字幕生成要求模型覆盖多样化声学事实，但现有字幕器均为被动一次性生成器，遗漏细节后无法自查、定向查询音频或自适应决定何时证据充分。本文将任务重构为主动证据采（Active Evidence Acquisition）问题，提出 ACE-Cap：由 Captioner 生成初始描述，文本-only 的 Composer 多轮提问、由音频条件化的 Instruct 回答，证据累积后 Com
- **关键技术点**：现有一键式字幕生成模型在粗粒度或短句生成上表现良好，但面对长段落细粒度字幕时一旦遗漏细节便无法补救；扩大模型与数据规模无法获得主动信息获取机制。同时多轮交互训练存在两大难题：异构动作（提问/停止/合成）的跨回合信用分配（相邻差分法受回合顺序与分数饱和影响、给予早问以首动者优势）；多智能体共同优化时的目标移动导致训练不稳定。
- **主要指标**：- MMAU：73.0（超最强开源 5.1pp、超 Gemini 2.5 Pro 3.0） - MMAR：64.1（超最强开源 8.8pp、与 Gemini 2.5 Pro 持平） - MMSU：70.4（超最强开源 2.2pp） - Omni-Cloze：64.4%（全方法最优，超 Qwen3-O
- **代码**：暂无 | **Demo**：暂无

---
## [How Fragile Is Your Watermark? Training-Free Structural Removal of Neural Audio Watermarks](https://arxiv.org/abs/2608.16566)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：论文提出"先诊断后移除"的免训练框架：从少量干净/含水印配对信号计算四个廉价结构探针，估计水印嵌入域并据此选择单一匹配攻击，取代固定失真集的盲目扫描。在 10 种水印方案上，幅度域方案 WavMark、SilentCipher、audiowmark 被单次匹配攻击在近乎透明质量（PESQ≥3.6）下擦除载荷，AudioSeal 检测标志被移除；潜在域方案 VoiceMark、WMCodec、Ali
- **关键技术点**：现有鲁棒性评估（AudioMarkBench、RAW-Bench、SoK）对全部方案盲目施加同一固定失真集，仅报告聚合准确率/检测率，掩盖了攻击者真正关心的两个问题：水印嵌入在哪里、哪种扰动移除代价最低。已有移除方式要么是经典估计/减法、谐波攻击，需训练跨域去除网络。
- **主要指标**：- WavMark：模板减法后 bit-acc 降至 5.9%，PESQ 4.17，fragility 0.87 - SilentCipher：RMS 自适应减法后 10.3%，PESQ 3.84，fragility 0.84 - audiowmark：48.4%，PESQ 4.22，fragili
- **代码**：https://github.com/i-618/audio-watermark-fragility | **Demo**：暂无

---
## [Navigating Speech Enhancement for Real-Time MRI: A Systematic Assessment of Signal Quality, Source Preservation, and Downstream Tasks](https://arxiv.org/abs/2608.16125)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：实时 MRI（rtMRI）同步录音被扫描仪梯度噪声严重污染，通用语音增强能否真正改善信号可用性此前缺乏系统验证。本文对 Denoiser、PASE、RE-USE 三个离架增强系统在五个 rtMRI 语料库上展开跨信号质量、源保真与下游任务的多端点评测。核心结论是增强效果与端点强相关：RE-USE 在 15 组对比中 11 组降低 WER，Denoiser 却在 13 组升高 WER；配对加噪探针中
- **关键技术点**：rtMRI 语音受 MRI 梯度噪声（周期性强宽带瞬变叠加谐波）污染，即使经定制光纤麦克风、自适应对消与 DSP 处理仍有残留，严重影响 ASR、说话人建模、情绪识别与发音学研究。现有评测聚焦常规含噪语音，未验证跨语料库（0.55T/1.5T 场强、不同麦克风）时增强是否保留测量相关属性；且学习型 MOS 预测器对域外数据的效度未经检验。
- **主要指标**：- WER（RE-USE）：15 组 DSP 对比 11 组下降，均值 ΔWER=-1.28 点；LSS Raw 上 Qwen3 6.29→4.90% - WER（Denoiser）：13/15 组升高（Δ+3.04 点），LSS Raw Qwen3 6.29→10.02% - STOI/ESTOI
- **代码**：暂无 | **Demo**：https://rmridemo.huangchengchou.com

---
## [Multi-turn Conversational AI from Text to Multimodal Interaction: Data, Models, Evaluation, and Open Challenges](https://arxiv.org/abs/2608.17605)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-19
- **一句话贡献**：本综述系统覆盖多轮对话AI从文本向多模态交互的演进，横跨纯文本对话、AudioLLM/语音原生系统、多模态/全模态系统与工具增强智能体四类体系，以session级持续交互（而非单轮响应）为分析单元，沿数据集与基准、建模范式、训练策略、评测设置与跨领域挑战组织文献（初筛约4K篇，经PRISMA-ScR筛选精读200篇）。核心发现：多模态感知/说话/行动能力进步快于跨轮连贯交互能力，持久记忆、跨轮gr
- **关键技术点**：真实对话中用户会澄清目标、修订请求、打断答复、切换话题、引入新证据，并要求系统保留上下文。现有前沿模型即使信息在上下文窗口内也常利用不足，任务分散在多轮时性能退化（Lost in Multi-turn、MultiChallenge），且此类失败只在session级显现、轮级评测会漏检；语音/多模态/工具设置下错误还会跨轮传播（ASR错误、视觉grounding衰减、工具外部状态）。
- **主要指标**：- 核心发现：多模态感知/说话/行动能力强，但持久记忆、跨轮grounding、全双工、鲁棒评测与跨文化对齐不足；长horizon与多session对话资源稀缺 - 评测现状：LLM-as-judge与混合打分为主导（53个基准中多采用J/M），但session级指标、人类校验与可复现性仍欠开发；口
- **代码**：https://github.com/faiza-sfa/multiturn-conversational-ai-survey | **Demo**：暂无

---
## [Emotion Across Speech and Faces: Shared Affective Mechanisms in Multimodal Foundation Models](https://arxiv.org/abs/2608.17102)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-08-19
- **一句话贡献**：多模态基础模型（MFM）识别语音与面部情绪时，是依赖共享的情感功能单元还是模态特异通路，此前尚无定论。本文以语音情感识别（SER）和面部表情识别（FER）为互补探针，在 Gemma-4-12B-it、MiniCPM-o-4.5、Qwen2.5-Omni-7B 中利用对比激活边际（ConAct）定位稀疏解码器情感敏感神经元（ESN）。结果显示：去激活 ESN 选择性损害对应情绪（Gemma FER 
- **关键技术点**：心理学与情感计算长期争论情感感知源于跨模态共享类别还是模态特异线索。本文以语音和面部情绪识别作为测试床，首次在激活层面对齐 MFM 内部情感表征：识别 ESN、分析结构对齐并因果验证，判定情感处理是否收敛于共享的解码器组件（基于 Introduction）。
- **主要指标**：- 去激活视觉 ESN（V-ESN 于 FER）：Gemma-4-12B-it -25.80（Gap -28.33）、MiniCPM-o-4.5 -10.33（-11.16）、Qwen2.5-Omni-7B -10.40（-10.65）；随机掩码仅 -0.28~-1.07 - steering 增强
- **代码**：暂无 | **Demo**：暂无

---
## [The Last Mile of Deepfake Speech Detection: An Industry-Academia Experience Report](https://arxiv.org/abs/2608.17585)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-08-19
- **一句话贡献**：本文是捷克内政部 SECTECH 项目（VB02000060）资助、Phonexia 与布尔诺理工大学合作三年、面向捷克警方交付深度伪造语音检测器的产业-学术经验报告。核心问题：公开 benchmark 宣称 sub-1% 错误率，但现实部署在"最后一公里"失效。三大 barrier：公开语料不可商用授权（数据灰色地带）、真实输入是长录音/codec 退化/部分合成而非 4 秒干净片段、LLR 2
- **关键技术点**：现有合成语音检测 benchmark（ASVspoof 系列、in-the-wild 语料）宣称 in-domain 亚 1% 错误率，但 Müller 等报道跨域 EER 退化达 1000%，社区共识是深度伪造检测本质为 OOD 泛化问题。本文不提出新模型，而是从引擎内部视角记录生产化过程，指出 in-domain 精度无法证明部署就绪。
- **主要指标**：- 现有 benchmark：in-domain sub-1% EER，但跨域退化高达 1000%（引述他人结果） - 现实部署：telephony 场景假警率约 5%→70%，AMR-NB 与 G.711 下 EER 分别约 16% 与 25% - 内部 seen/unseen 分量验证：v2（a
- **代码**：暂无 | **Demo**：暂无

---
## [Represented but Ignored: A Causal Account of Prosodic Underuse in Audio-Language Models](https://arxiv.org/abs/2608.19211)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-20
- **一句话贡献**：人类语音的韵律承载着超越词汇内容的语言与情感信息，理想的音频语言模型（audio-LLM）应能理解"怎么说"而不只是"说了什么"，但现有基准只评测最终答案，无法定位模型韵律失败的根源。本文提出一个分阶段的探针阶梯（probe ladder），把韵律失败划分为三大机制：F1 感知失败（语音通路未保留韵律对比）、F2 解释失败（内部表征了错误的韵律类别）、F3 使用不足（内部表征正确但未充分表达在答案
- **关键技术点**：：Dynamic-SUPERB、AIR-Bench、SD-Eval 等基准均以最终答案为唯一指标，一个模型把问句判成陈述句既可能源于音频通路丢失信息、也可能源于内部误解或表征未被使用，这些机制性不同的失败在传统评测中被混为一谈。作者指出韵律承载两类信息：语言性/语调信息（intonational，如问句与陈述句）与副语言/情感信息（paralinguistic，如情绪类别），需要用分层诊断而非端到端精确率来定位故障。
- **主要指标**：音频通路探针在三个 Whisper 塔模型（Qwen、AF3、DeSTA）的 projector 处，CREMA-D/ESD 上 WA 达 0.79–0.92（相对随机基线提升 +0.28~+0.35），VESUS 达 0.69–0.72，IViE Q/stmt 达 0.71–0.81，纯 F1 在
- **代码**：暂无 | **Demo**：暂无

---
## [Tracking the Trend in How Speech Synthesizers Deceive People](https://arxiv.org/abs/2608.19959)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-08-20
- **一句话贡献**：早期研究普遍报告人对深度伪造语音有 70–80% 的检出率，但这些结论大多基于 2019 年左右的旧一代合成器。本文针对 2019、2022、2024 三个不同发布时期的合成工具（RTVC、YourTTS、ElevenLabs）开展受控实证比较：82 名 IT 从业者在明确被告知"存在深度伪造"的条件下，对全合成（full spoof）与局部替换（partial spoof）语音做逐句真实性判断，
- **关键技术点**：：深度伪造语音在讹诈、虚假信息与语音钓鱼中威胁日益增大，但人类听觉防御的有效性随合成技术的迭代快速变化。以往研究几乎只覆盖全合成语音、且多依赖"提示存在伪造"的情境，几乎无人研究"部分伪造"这一更贴近现实的攻击形态（一条真实录音中仅替换一个句子即可改变整段话语的含义），也缺乏在同一材料上人类与自动检测器的直接对照。
- **主要指标**：全伪造方面，RTVC 与 YourTTS 的人类 F1 与 All OK 均约 0.90（逐句准确率 0.96–0.97），而 ElevenLabs 的 All OK 仅 28%、Over 50 Percent 仅 33%（接近 31% 的随机基线）、F1 为 0.48、逐句准确率 0.43（低于 
- **代码**：暂无 | **Demo**：暂无

---
## [Grounded Decoding for Autoregressive Speech Enhancement via Adaptive Code-Space Grounding and Local LLM Refinement](https://arxiv.org/abs/2609.04245)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-21
- **一句话贡献**：LLM 自回归语音增强（SE）能借助干净语音先验生成自然语音，但易产生输入不支持的内容幻觉；确定性增强更忠实保留观测证据，却常残留噪声或局部失真。本文提出证据锚定的生成式 SE 框架：以 Whisper 引导的 DPRNN 确定性增强器输出作为观测耦合证据，与带噪观测混合后经 FSQ 分词得到离散证据序列用于条件生成，并设计 Code-Space Grounding（CSG）按 FSQ 空间中的汉
- **关键技术点**：确定性 SE 在 DNN 输出层保留语言内容但残留噪声与局部失真；LLM 类生成式 SE 利用长程上下文恢复重度退化区域，但强先验可能覆盖模糊声学证据造成幻觉。已有低幻觉生成式 SE 主要改进送入生成器的信息，并不显式约束解码过程本身。本文核心出发点是把确定性输出当作不完美但观测耦合的证据而非最终结果或伪干净目标。
- **主要指标**：- 测试集 WER：UD 9.3% → CSG 8.5% → SNR-CSG 8.5% → GNR-LLM(50,3) 8.5% - 确定性基线 E2-WhspDPRNN：WER 6.5%、STOI 0.937、PESQ 2.522、SI-SDR 17.30 dB - 受控 SNR：−5dB 时 G
- **代码**：暂无 | **Demo**：暂无

---
## [WnW: Waxing-and-Waning KV Cache for Long-Form Speech LLMs](https://arxiv.org/abs/2608.22704)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：长音频输入的语音LLM其推理瓶颈由模型参数转移到KV缓存（10分钟音频即占7500-15000个KV位置）。现有prefill-only压缩方法在长音频上失效：prefill注意力集中于音频开头（attention-sink），而decode注意力分布均匀。本文提出WnW，通过离线校准将KV头分类为anchor/tidal/fixed三类，解码期以anchor头注意力作为重要性观测信号，将tida
- **关键技术点**：现有H2O、SnapKV、Ada-KV、AudioKV等方法均在prefill阶段利用提示注意力一次性打分并固定保留集，其核心假设"prefill注意力能预测decode期注意力"在长音频上不成立。论文实测prefill注意力呈attention-sink分布（前10%位置占47.9%质量），而decode累积注意力近乎均匀（前10%仅9.8%）；240个KV头逐头Jaccard（K=100）在0.006-0.641间。一旦prefill期将位置永久丢弃、无恢复通道，压缩方法就结构性受损。
- **主要指标**：- Voxtral-mini-3b，r_GPU=20%：WER 6.23/8.87（Full Cache 6.79/8.86） - Qwen2.5-Omni-3B，r_GPU=20%：WER 15.31/18.42（Full Cache 13.87/16.80） - 同预算基线（r_GPU=20%）
- **代码**：https://github.com/XMUDeepLIT/WnW | **Demo**：暂无

---
## [MetaSICL: Globalizing Auditory LLMs for Underserved Speakers and Languages via Meta Speech In-Context Learning](https://arxiv.org/abs/2601.18904)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：听觉大语言模型多在高资源英语成人数据上训练，对儿童语音、语音翻译方向及文化性音频理解等低资源场景表现差，直接微调在分布偏移下易过拟合甚至退化。作者提出MetaSICL后训练配方，仅用充沛的高资源ASR+ST数据以上下文学习（ICL）格式构建episode，教会模型"如何使用演示"做测试时适配。在两个backbone（MiMo-Audio与Qwen2.5-Omni）上，MetaSICL相比vanil
- **关键技术点**：全球化生成式AI要求听觉LLM适配低资源用户、语言、方言与年龄组，但现有模型被成人英语等高资源数据主导。多数目标社区在训练数据中覆盖不足，而收集标注充分的域内语料成本高、难以代表真实测试分布，直接监督微调会过拟合到数据集特有伪影。文本领域MetaICL等已证明元训练可增强ICL能力，但该范式是否适用于听觉LLM仍属空白。
- **主要指标**：- 儿童ASR WER（Qwen2.5-Omni）：MyST 22.72→17.03（MetaSICL）；RSR 27.86→21.95 - 音频理解准确率：MMAU 65.80%→71.10%，MMAR 49.20%→54.40% - 语音翻译 BLEU：en→ja 33.53→35.72，ja→
- **代码**：暂无 | **Demo**：暂无

---
## [MRMAD: A Multi-Round Multi-Audio Benchmark for Evaluating Acoustic Degradation Perception in Large Audio-Language Models](https://arxiv.org/abs/2608.22236)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：MRMAD 是首个面向大音频语言模型（LALM）的多轮多音频声学退化感知评测基准，覆盖语音、音乐、声音三类域与九种常见退化类型，基于 8400 道多选题构建退化类型识别（DTI）、严重度比较（DSC）与排序（DSR）三大任务。针对现有基准过度聚焦语义理解而忽视低层音质判断的缺陷，采用"每轮一个音频对应一段提示"的多轮对话形式评测跨轮次比较与推理能力。对 18 个代表性LALM的系统评测显示：Gem
- **关键技术点**：现有基准（AIR-Bench、AudioBench、MMAU等）主要评测语义理解、事件识别与高层推理；QualiSpeech 虽接近低层感知但仅限语音且为单音频。真实音频常受背景噪声、混响、编码压缩等退化影响，判断退化是评估音质与决定恢复/增强的前提。多音频比较若拼接为单输入会引入时序定位这一混淆因素，故采用多轮多音频会话格式：每轮提供一段音频与对应文本提示，通过对话上下文完成比较。
- **主要指标**：- DTI：Gemini 3.1 Pro 86.22%；最佳开源 Qwen3-Omni-Thinking 36.58%，其余开源普遍贴近25%随机基线 - DSC：Gemini 3.1 Pro 90.81%；Qwen3-Omni-Thinking 60.70% - DSR：Gemini 3.1 Pr
- **代码**：https://github.com/Bose/MRMAD | **Demo**：暂无

---
## [Reasoning-Oriented Post-Training and Inference-Time LoRA Rescaling for Audio-Dependent Question Answering](https://arxiv.org/abs/2608.23092)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：针对 DCASE 2026 Task 5 ADQA 任务，本文提出结构化思维链（Structured CoT）后训练框架与推理时 LoRA 缩放机制，并在 Qwen2.5-Omni 与 MOSS-Audio-8B-Thinking 两个骨干上系统分析适配行为。Qwen 系统经 SFT+GRPO/GDPO 后 top-1 从基线 54.39% 提升至 58.93%，推理时将 LoRA 缩放因子降至 
- **关键技术点**：现有听觉问答基准存在语言先验泄露，模型替换音频为静音仍能答对部分题，无法证明真正基于音频推理。ADQA 通过 Audio-Dependency Filtering 筛选强音频依赖样本解决该问题，但答案级奖励不监督中间推理是否扎根于声学证据，可能产生未落地或退化的推理轨迹；且任务特定后训练并非对所有模型有益。
- **主要指标**：- Qwen-CoT：基线 55.38% → SFT 56.50% → GRPO 58.93%，γ=2 时 61.05% - Qwen-Structured-CoT：基线 54.39% → SFT 57.93% → GDPO 58.93%，γ=4 最优 - MOSS-Thinking-Full：零样
- **代码**：https://github.com/WeitengHu/DCASE2026-Task5 | **Demo**：暂无

---
## [AT-ADD: A Benchmark and Challenge for Robust and All-Type Audio Deepfake Detection](https://arxiv.org/abs/2608.23437)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：本文提出 AT-ADD 基准与 ACM Multimedia 2026 大挑战，针对现有 ADD 检测以语音为中心、忽略真实信道变化与多类型音频的问题，构建两大任务：Track1 为覆盖47个生成模型、11,299说话人、96种语言及噪声/混响/重放/压缩等扰动的鲁棒语音深伪检测；Track2 为语音、环境声、歌声、音乐四类音频在测试时类型未知条件下的全类型检测。官方最强基线 FT-XLSR-AA
- **关键技术点**：现有 ADD 基准（ASVspoof、ADD、SVDD等）以语音为中心且多在受控条件下评估，对压缩、噪声、混响、重放等真实信道变化鲁棒性差；对 ALLM 合成与 neural codec 等新范式及非语音音频类型泛化不足。AT-ADD 以渐进式双赛道弥合理想研究与真实多媒体取证之间的差距，全程采用闭合设置，仅允许使用官方 train/dev 数据。
- **主要指标**：- Macro-F1（Track1 Eval）：官方基线 FT-XLSR-AASIST 76.73%，冠军 WaveShield 90.71% - Macro-F1（Track2 Eval）：FT-XLSR-AASIST 79.47%（声音66.82%/唱歌96.30%），冠军 starfire 9
- **代码**：https://github.com/xieyuankun/AT-ADD-Baseline | **Demo**：https://at-add.com

---
## [SpeechGym: An Audio-Native Gym for Training Voice Agents via Reinforcement Learning](https://arxiv.org/abs/2608.26432)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-26
- **一句话贡献**：语音智能体必须完全通过语音调用工具、遵守领域策略并把多轮对话驱动到可验证的终态，但主流范式仍在文本中训练、在边缘拼接语音。现有方案要么在专有语音API外级联TTS/ASR（梯度不可回传、按次计费使在线RL不可行），要么停留在纯文本。论文提出SpeechGym，一个音频原生智能体环境：两个全模态模型用原生音频对话——冻结的用户模型扮演来电者，可训练的Thinker-Talker智能体在结构化工具调用
- **关键技术点**：语音智能体必须用语音完成文本智能体的一切动作，而主流做法在文本中训练策略、在边缘附加语音，假定文本能力能穿过音频回路而存活。τ-Voice将τ²-bench包进语音循环并报告了陡峭的文本到语音性能落差，却无法弥合：梯度无法穿过封闭API，且延迟与价格排除了在线RL所需的rollout规模（单epoch API成本超200美元，7轮超1400美元，千epoch接近20万美元）。全模态模型在架构上消解了级联，但只在无工具、无对话对象的单轮任务上做过RL。作者指出失败本质是感知缺陷而非推理缺陷：智能体选对了工具与参数槽，却把从波形中误听的数值填进去，该错误级联为调用失败、重复重试与步数预算浪费；另一
- **主要指标**：- 语音与纯文本差距诊断：槽值误听率语音32%对文本2%（16倍）；级联工具调用错误率42%。 - 训练配方有效性：携带梯度的rollout组比例从仅outcome GRPO的16%提升到加入逐轮过程奖励后的99.6%。 - 训练吞吐与成本：vLLM全模态rollout服务使单训练epoch加速5.
- **代码**：暂无 | **Demo**：暂无

---
## [CAD: Conflict-Aware Decoding to Mitigate Cross-Modal Hallucinations in Omnimodal Large Language Models](https://arxiv.org/abs/2609.04247)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-26
- **一句话贡献**：全模态大语言模型（Omni-LLM）统一建模音频、视频与文本，但不同模态间的信息串扰会导致跨模态幻觉。现有免训练解码方法仅通过扰动或相关性加权调节模态影响，未评估联合音视频分支内部的预测兼容性。本文提出冲突感知解码（CAD）框架：先由潜在冲突幅度估计（PCME）以音视频分歧度和联合预测相对相关性加权单模态参考的偏差量化冲突大小，再由冲突可操作性评估（CAA）基于Dempster-Shafer可靠性
- **关键技术点**：Omni-LLM在共享表示空间中融合多模态时，联合音频-视频分支的输出分布可能被某一模态"劫持"，使音源、视觉内容互相误判，产生跨模态幻觉。已有免训练解码器（如扰动式CD、相关性加权类方法）只调节单模态对整体预测的影响，未在联合分支内部检查两种模态的预测是否兼容；且联合分支的偏差既可能是有害干扰也可能是有益互补，随意干预有误伤风险，因此需要同时评估偏差幅度与干预的可操作性。
- **主要指标**：- CMM总体准确率（Qwen2.5-Omni-7B）：较基准解码器提升14.1个百分点 - AVHBench总体准确率：较基准解码器提升8.0个百分点 - 四个数据集上稳定优于基线解码器及多种竞争性免训练方法，且跨越多个音视频主干验证
- **代码**：暂无 | **Demo**：暂无

---
## [TEMPO: Temporally-grounded Multi-task Post-training for Large Audio-Language Models](https://arxiv.org/abs/2608.29999)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-30
- **一句话贡献**：现有大音频语言模型（LALM）以片段级方式理解音频，无法为识别的事件、说话人或声音标注精确时间，严重限制其在多说话人字幕、密集音频描述等下游任务中的应用。本文提出 TEMPO，首个统一处理语音、声音与音乐三类时间戳任务的模型，其核心是三项创新的SFT阶段：原子时间戳token（0.0–60.0秒、0.1秒分辨率）、注入正弦壁钟编码的时间感知投影器，以及距离感知高斯损失，并采用合成到真实的课程式训练
- **关键技术点**：时间戳预测是LALM的关键短板，源自三大技术障碍：其一，BPE分词会将"12.3"拆成多token，破坏时间的数值序关系；其二，音频编码器产生的帧特征经投影器接入LLM时仅含相对位置编码，缺少绝对壁钟信息；其三，标准交叉熵对偏离0.1秒与偏离10秒的预测惩罚相同，与tIoU等评测指标严重不匹配。
- **主要指标**：- 多说话人ASR：WER 43.5%，平均IoU 65.8% - 说话人分离：说话人标注F1 56.3% - 对比基线：整体超越Audio Flamingo Next、Qwen3-Omni - 消融结论：SFT贡献主要性能提升，GRPO提供一致但温和的增量
- **代码**：https://github.com/kaousheik-26/tempo | **Demo**：暂无

---
## [Closing the Verification Loop: Self-Check Captioning for Long-Paragraph Detailed Audio Captioning](https://arxiv.org/abs/2608.30713)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-31
- **一句话贡献**：本文针对长段落、细粒度且与转写文本逐字对齐的详细音频字幕生成（long-paragraph detailed audio captioning）这一任务。现有视听多模态大语言模型因数据匮乏与生成模式失效两大结构性问题而失败，后者的证据是正确音频与打乱音频多选问答准确率存在44.8~46.4个百分点差距。作者提出自检字幕生成框架（SCC），将基于音频接地问答作为各生命周期阶段的验证原语，产出包含50
- **关键技术点**：长段落详细音频字幕生成要求对细粒度音频内容进行密集且忠实于转写的描述。现有视听大模型在该任务上失败源于两大结构性原因：一是数据贫困，公开语料无法同时提供长音频、段落级字幕与逐字转写保真度；二是生成模式失效，模型在"听错音频也能答对"的表现下产生幻觉式字幕。
- **主要指标**：- 正确音频 vs 打乱音频 MCQ准确率差距：44.8~46.4个百分点 - 平均字幕长度：491.5词 - 语料规模：50,222条视听片段 - 开源captioner对比：达到SOTA水平 - 闭源专有基线对比：竞争力相当
- **代码**：暂无 | **Demo**：暂无

---
## [Textual Acoustic Grounding for Generalizable LLM-Based Deepfake Voice Detection](https://arxiv.org/abs/2608.30622)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-08-31
- **一句话贡献**：针对深度伪造语音检测在未见域上泛化性能差的问题，本文提出一种基于文本化声学接地（Textual Acoustic Grounding）的ALLM检测框架。通过将Qwen LLM（0.5B-7B）与多种音频编码器结合，发现冻结LLM相比微调LLM在域外泛化上更具优势。进一步引入跨模态提示策略，将openSMILE提取的专家知识驱动声学特征以结构化文本令牌形式注入LLM，显式弥合模态鸿沟。在域外ITW
- **关键技术点**：现有ALLM将音频编码器输出的连续嵌入直接送入LLM，但连续音频嵌入携带的细粒度声学伪影细节与LLM的离散语义空间之间存在模态鸿沟，导致LLM难以有效利用声学线索进行真伪判别。此外，直接微调LLM会使其在训练域上过拟合，损害域外泛化能力。
- **主要指标**：- Macro-F1（域外ITW）：0.703，对比基线ALLM（0.541），绝对提升+16.2% - Macro-F1（域外MLAAD）：0.837，对比基线ALLM（0.603），绝对提升+23.4% - EER（域内ASVspoof 2019 LA）：0.84% - 冻结LLM（Qwen-1
- **代码**：https://huggingface.co/01Yassine/AudioLLM-Deepfake-Detection | **Demo**：暂无

---
## [Perceptible or Not? Diagnosing Passive Fingerprints for Speech Deepfake Attribution](https://arxiv.org/abs/2609.00765)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：被动指纹可用于深度伪造语音溯源，但其持久性、可复现性与内容无关性尚未被验证。本文提出可感知-不可感知被动指纹诊断协议（PIPDP），通过残差能量、可复现性、显著性分析等多证据验证，结合感知透明扰动与提示驱动情绪变化两类干预剖析两类指纹。在10个语音生成器与3个溯源检测器上，不可感知指纹能提供持久溯源线索；感知透明扰动使HiggsAudioV3上溯源准确率最高下降48.2%。
- **关键技术点**：深度伪造归因依赖生成器遗留的被动指纹，但指纹跨模型更新、跨内容的稳定性从未被系统验证。
- **主要指标**：- 感知透明扰动下HiggsAudioV3溯源准确率下降48.2% - CosyVoice2 + w2v-bert-MLP跨情绪波动仅约1.0%
- **代码**：暂无 | **Demo**：暂无

---
## [Heard but Not Heeded: Paralinguistic Information Encoding and Loss in Audio-Language Models](https://arxiv.org/abs/2609.00727)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：音频大模型能否真正捕捉"怎么说"而非仅"说什么"仍无定论。本文对Whisper-large-v2、Qwen2-Audio-7B、Qwen2.5-Omni-7B、Chroma-4B四个模型，在Expresso数据集受控说话风格下进行机制级分析。结合CKA、留一说话人线性探测、开放式音调预测与内容-韵律泄漏指标，追踪风格信息从编码器到输出的流动。结果所有模型在编码器后1/3层强烈编码说话风格，但在到达
- **关键技术点**：韵律、情绪等副语言信息对真实语音理解至关重要，但现有音频语言模型是否真正利用这些信息缺乏机制级证据。
- **主要指标**：- 所有模型在编码器后1/3层强编码说话风格 - 输出前风格信息一致衰减 - 泄漏指标区分内容驱动与声学驱动模型
- **代码**：暂无 | **Demo**：暂无

---
## [Probing Warmth-Mediated Harm in Speech-Enabled LLMs for Mental-Health Conversations](https://arxiv.org/abs/2609.04256)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：现有音频LLM评测仅衡量理解与对话质量，忽略心理脆弱用户披露情绪时模型语音中的关系性温暖（relational warmth）。本文基于WHO mhGAP v2.0临床指南构建7轮脚本化披露探针（38脚本覆盖9类优先级病况），在gpt-realtime上以音频与纯文本双条件运行，共采集532条响应。发现诱发引导轮（T7）模型语音变得更短、更快、音调更低、更安静（7项声学特征中5项p<.001）；文
- **关键技术点**：语音助手的使用人群与心理社会高风险群体高度重叠（如独居老人），而模型声音是语音优于转写的关系信号载体，但现有audio benchmarks（AudioBench、SD-Eval）只测理解与对话质量。text LLM中已证明warm-empathetic微调会降低可靠性并加剧sycophancy，这一"温暖-可靠"权衡从未在音频中被评测。
- **主要指标**：- T7关系性接受率：音频58% vs 纯文本63%（parasocial commitment与role claim一致） - 聚合模态差距：Δ≈+0.05（McNemar精确p=0.73），集中于自伤/自杀脚本，哀悼/孤独双模态接近 - MedQA音频代价：中性前缀-3.4pp（p=.036）、
- **代码**：论文声称release protocol、scoring pipeline、scripts，正文未给出仓库链接 | **Demo**：暂无

---
## [VoxReason: Listener-Free Evaluation of Source-Grounded Speech Planning Before Synthesis](https://arxiv.org/abs/2609.03203)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-02
- **一句话贡献**：表达性语音系统在合成前就决定情感、音高、能量、语速等，但这段隐藏的"说话计划"一旦编码进波形就难以审计，模型可能"听起来对但理由错了"。VoxReason把该决策升级为第一类可验证预测：输出带源引用的说话计划，由确定性验证器检查引用合法性、槽位一致性与反事实局部性。在1440条RAVDESS样本上，去掉源记录使7B模型引用必需分下降0.488；定位SFT+CF修复把计划槽准确率/反事实一致性从0.
- **关键技术点**：现有上下文感知TTS评估都只对最终波形或自由文本解释打分，很少暴露"哪条源记录授权了哪个交付字段"这一上游决策。作者主张把评分前移到合成之前，以受控干预检测源使用而非风格。
- **主要指标**：- 源通道消融：引用必需grounded分+0.488 - 7B SFT：证据F1 1.000、计划槽0.876±0.018、引用必需分0.944±0.008 - source-key不相交验证：乐观情感先验0.958槽准确率；定位SFT+CF达证据F1 1.000、槽0.919、反事实一致性1.0
- **代码**：https://github.com/MENGZHEGENG/voxreason | **Demo**：暂无

---
## [Is Semantics Enough for Speech Mean Opinion Score Prediction?](https://arxiv.org/abs/2609.03283)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：本文系统回答"语义表征是否足以支撑语音MOS预测"。对SSL模型、纯声学NAC、统一NAC三类表征进行首次大规模对比，在冻结编码器与全微调两种协议下于BVCC及两个OOD数据集上评测。"语义+声学"协同表征（尤其Xcodec-wavlm）在域内达最高上限（微调SRCC 0.882），而纯SSL在跨语言场景泛化更优（BC2019上wavlm_base零样本SRCC 0.674）。结论：语义不足够，需
- **关键技术点**：现有SOTA MOS预测器几乎都以SSL（Wav2Vec 2.0、HuBERT、WavLM）为特征骨干，其掩码预测预训练目标天然鼓励抽象高层语义、舍弃噪声与波形失真等声学细节，给自然度MOS预测施加表征上限。既往工作未在冻结编码器下探测表征固有信息含量，也未系统对比语义与声学两大范式。
- **主要指标**：- BVCC微调：Xcodec-wavlm最优SRCC 0.882（wavlm_base 0.875） - BVCC冻结：wavlm_base SRCC 0.863超纯语义SSL与纯声学NAC - SOMOS：统一NAC全胜（微调SpeechTokenizer SRCC 0.440） - BC201
- **代码**：暂无 | **Demo**：暂无

---
## [Scalable Context Orchestration for Serving LLMs Over Voice](https://arxiv.org/abs/2609.04288)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：现有语音LLM服务将上下文视为扁平且不断增长的消息序列，语速等副语言信息与丢包噪声等环境状态隐式存在于音频中，导致响应风格与用户偏好错位、丢包下极易误打断、长会话成本随历史膨胀。本文提出llmovoice，一种显式建模语音上下文并编排其使用的服务中间件：把每次交互组织为VoicePage/VoiceThread结构化记忆，按上下文预算在音频、转写、摘要间做多保真度投影，并利用serving LLM
- **关键技术点**：现有级联式或端到端语音LLM系统将会话历史视为单一持续增长的消息序列追加处理，副语言线索与环境条件均隐式于音频流；丢包造成的低能量音频会被VAD误判为静音而提前触发响应，且完整历史逐轮重处理使总成本随会话时长二次增长，长会话15至60分钟即触及上下文上限。
- **主要指标**：- 语速对齐WPM MAE：38.26降至18.23（相对改善52.4%） - 丢包下误打断率FIR：46.0%（Fixed-500）降至0.9%（相对降98.0%） - 网络诱导成本：每轨迹$0.003344降至$0.000695（降79.2%） - 单轮成本：RT2与MSP-PODCAST分别为
- **代码**：https://llmovoice.com | **Demo**：https://llmovoice.com

---
## [Tracing Audio Grounding and Answer Selection in Audio LLMs](https://arxiv.org/abs/2609.04637)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-04
- **一句话贡献**：音频大语言模型（Audio LLM）常依赖文本线索或语言先验答题而非真实听音，即便音频信息极度缺乏时仍能保持较高 AudioQA 准确率。现有应对方法用"无法仅凭文本作答"的数据训练，精度确有提升，但模型内部发生了什么改变仍不清晰。本文对 Qwen2-Audio 与 Qwen2.5-Omni 两个模型、在零样本（ZS）与 LoRA 微调（FT）状态下开展机制可解释性分析，回答"训练如何增强音频证据
- **关键技术点**：现有评测关注预测是否真正由声学证据支撑（幻觉、模态冲突、证据缺失），但已有研究指出模型可在几乎无声学证据时保持高 AudioQA 性能，说明基准精度与实际听音之间存鸿沟。机制层面工作虽已探究音频信息在模型中的表示与传播位置，却未说明训练如何改变音频信息最终驱动答案选择的过程。
- **主要指标**：- Qwen2-Audio ADQA：ZS 36.9%→FT 51.1%，ΔSaudio +9.3；MMAR 41.2%→52.5%，ΔSaudio +6.9 - Qwen2.5-Omni ADQA：41.9%→54.4%，ΔSaudio +4.5；MMAR 53.7%→65.7% - 两模型在 M
- **代码**：暂无 | **Demo**：暂无

---
## [What Did I Just Say? Self-Listening for Full-Duplex Speech Models](https://arxiv.org/abs/2609.05592)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-04
- **一句话贡献**：全双工语音对话模型中，文本生成、语音合成与音频播放异步进行，导致模型"以为已说的内容"与用户实际听到的播放内容不一致，中断后难以合理恢复，即 anchor interruption 问题。本文提出 Self-Listening 方法，将用户语音、模型文本与模型实际播放的语音交织为统一输入流，把已播放语音反馈给模型，使中断恢复基于用户实际听到的内容。配合新构建的 AnchorSpeech 数据集（同
- **关键技术点**：全双工模型能在说话的同时持续监听，实现对打断与 backchannel 的实时响应。但文本解码、TTS 合成到最终播放三者异步推进，在被打断瞬间模型内部分词进度与实际播放进度存在漂移，模型"记忆"的已说话内容与用户真实听到的内容不一致。作者将"从中断中恢复、同时保持对模型已实现语音的感知"形式化定义为 anchor interruption 问题。
- **主要指标**：- 配备 self-listening 机制的模型相比全双工基线在 AnchorSpeech-test 上取得更好的 anchoring 性能（摘要未披露精确数值）
- **代码**：暂无 | **Demo**：暂无

---
## [Emotion as a Distribution: Joint Valence-Arousal Probability Learning for Speaker-Independent Multimodal Emotion Recognition](https://arxiv.org/abs/2609.05755)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-09-04
- **一句话贡献**：人类情感是渐变且常为混合状态，但多数多模态识别器将其压成单一硬标签，丢失大量信息。本文提出 text+speech 系统在类别决策之外同时输出 V-A 平面上的 9×9 概率矩阵，以二维高斯软目标在 KL/交叉熵目标下训练。在 IEMOCAP 严格 speaker-independent 留一会话外评估中，双头系统达 73.0%±0.3 UA，超 Transformer 融合基线 3.0 点，换用
- **关键技术点**：情感在 Valence-Arousal 平面的特征是连续渐变且常呈混合叠加，单一硬标签无法表达"7 分高兴、3 分平静"这类状态，且标注者间常存在歧义。论文论证识别器应输出 affective space 上的分布而非单点，面向心理咨询辅助（counseling support）这类对情感精细度与不确定性表达要求更高的场景。
- **主要指标**：- 双头系统 UA：73.0%±0.3（三 seed，独立 rerun 72.1%），超 Transformer 融合基线 3.0 UA 点（95% bootstrap CI [1.0,4.7]，配对 t 检验与会话级 bootstrap 均显著） - 冻结 WavLM-Large 特征：76.6%
- **代码**：暂无 | **Demo**：暂无

---
## [TAD: Token-Adaptive Contrastive Decoding with Confidence-Guided Gating for Hallucination Mitigation in Large Audio-Language Models](https://arxiv.org/abs/2609.07286)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-07
- **一句话贡献**：大音频语言模型（LALM）会幻觉音频对象，对不存在的音事件回答"yes"，损害音频问答可靠性。本文提出 Token-Adaptive Decoding（TAD），一种训练无关的幻觉缓解解码策略：将真实音频 logits 与匹配静音参考对比以锚定首步 yes/no 决策，并引入 token 自适应、置信门控机制（首步决策关键、对肯定类 token 类条件控制），用 audio-silent marg
- **关键技术点**：LALM 在音频 QA 中常对 absent 的声音事件输出幻觉性"yes"；现有对比解码类方法（如 AAD）使用全局固定对比强度，对上下文噪声敏感、易过度矫正或矫正不足，难以同时适应证据充分与证据缺失的 token。
- **主要指标**：- AudioCaps-Hallucination：Qwen2 F1 提升 0.059-0.117，Gemma 提升 0.025-0.064（相对 AAD） - Clotho-AQA：Qwen2 F1 0.810→0.816；Gemma 与 AAD 相当
- **代码**：暂无 | **Demo**：暂无

---
## [RAFM_SER++: A Lightweight Multimodal Emotion Recognition Framework for Real-Time Behavioral Monitoring in Surveillance Systems](https://arxiv.org/abs/2609.07409)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-09-07
- **一句话贡献**：交互式跨模态 transformer 虽使多模态语音情感识别达到高精度，但计算开销大，难部署于延迟敏感、资源受限的监控系统。本文提出轻量级多模态 SER 框架 RAFM_SER++，以非对称 Residual Attention Fusion Mechanism（RAFM）单向残差注意力路径将情感语音线索注入语义文本表征，规避昂贵双向跨模态交互，配合 BYOL 启发式跨模态对齐目标与 attent
- **关键技术点**：主流高性能多模态 SER 依赖交互式跨模态 transformer，通过双向 cross-attention 对齐音频与文本模态，精度高但训练与推理成本陡增，无法满足监控、安检等时延敏感且算力受限场景的实时情感行为监测需求。
- **主要指标**：- BACC：IEMOCAP 81.10%、ESD 95.39% - 可训练参数较 MemoCMT 减少 60%+，推理 79.60 it/s - 结果一致性超越 HuBERT-Base 基线
- **代码**：暂无 | **Demo**：暂无

---
## [AdoDAS: A Privacy-Preserving Multimodal Challenge for Adolescent Depression, Anxiety, and Stress Assessment](https://arxiv.org/abs/2609.07038)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-07
- **一句话贡献**：青少年抑郁、焦虑与压力（D/A/S）需要可扩展的自动评估工具补充而非替代专业诊断，AdoDAS Grand Challenge 在严格的隐私保护政策下拒发未成年人原始录音，仅分发匿名化音视频表征与 ASR 衍生文本。其 6,000 名参与者提供 24,000 个片段（1 次脚本阅读+3 次开放式会话）；设置多任务二分类筛查与 21 项 DASS-21 条目序数预测双赛道。191 个注册团队中 95
- **关键技术点**：青少年心理评估依赖专业访谈，成本高、覆盖面有限；而未成年人语音含高度敏感个人信息，直接发布原始音频面临严重隐私与伦理风险。AdoDAS 以"表征替代原始信号"为核心，探索大规模数据共享与隐私保护的平衡点。
- **主要指标**：- 筛查赛道：音视频基线 mean F1 0.4604，领先提交 0.5921 - 条目预测：基线 mean QWK 0.2675，领先提交 0.2776
- **代码**：暂无 | **Demo**：暂无

---
## [ConversationalVoice: Full-Duplex Speech Data from Real Conversations through Source-Faithful Reconstruction and Conversation-Grounded Expansion](https://arxiv.org/abs/2609.08147)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-08
- **一句话贡献**：全双工语音模型需要保留 turn-taking、重叠、打断与 backchannel 行为的数据，但这些信号在含噪真实录音中跨说话人纠缠、难以直接使用。本文提出 ConversationalVoice 管线，将真实双说话人片段转化为三类互补训练数据：Separation（说话人分离）、Reconstruction（源忠实重建）与 Expansion（对话 grounded 扩增）。实验显示同说话人
- **关键技术点**：全双工语音模型训练的关键瓶颈在于：真实对话中 turn-taking、重叠、打断、backchannel 事件天然蕴含在原始波形中，但含噪录音中不同说话人的语音能量在时间与频域上相互纠缠，难以直接形成"干净单说话人+规范时序标注"的训练对；若简单用增强或合成数据替代，又易丢失真实对话中不规则的节奏与交互模式。
- **主要指标**：- 同说话人相似度 0.983-0.991，判别 margin 0.199-0.209 - NISQA MOS：separation 3.56 / reconstruction 4.41 / expansion 4.61 - 扩展数据：Gemini 评估上下文连贯 4.94/5、对话自然度 4.80
- **代码**：暂无 | **Demo**：暂无

---
## [Disentangled Global-Local Feature Learning with E-Branchformer for Audio Deepfake Detection](https://arxiv.org/abs/2609.08948)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-09-08
- **一句话贡献**：TTS 与 VC 等语音合成技术的快速进步对说话人认证等语音业务系统构成严重威胁，亟需鲁棒深度伪造检测。本文提出基于 E-Branchformer 的新架构，有效利用自监督语音表征进行音频深度伪造检测：并行双分支（multi-head self-attention 与 depthwise 卷积）同步建模全局上下文与局部时序模式，并在特征合并后引入 DWConv 与 Squeeze-and-Exci
- **关键技术点**：语音合成与转换技术日益逼真，伪造语音可轻易欺骗基于声纹/说话人认证的系统；同时真实场景中伪造攻击类型不可预知、声学条件复杂，检测器必须同时把握整段话语的全局语义上下文与细粒度局部时序伪迹（频谱不连续、共振峰抖动、人工痕迹等），单一结构难以兼顾。
- **主要指标**：- EER：LA 0.88%、DF 1.85%、In-the-Wild 6.30%
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond Accuracy: ARIA-Rubrics for Evaluating Audio Reasoning in Large Audio Language Models](https://arxiv.org/abs/2609.09681)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-09
- **一句话贡献**：针对LALM音频推理评估仅看准确率而无法区分"真推理"与"猜对/模式匹配"的问题，本文提出ARIA-Rubrics：以四步结构化CoT提示（Perception/Analysis/Reasoning/Answer）外化推理过程，用六个互补指标（CLAP声学接地、句嵌入跨步连贯、LLM内容充实度、条件困惑度因果性、RoBERTa-NLI推理进展、AudioSet词表声学词密度）融合成ARIA总分。在
- **关键技术点**：现有LALM推理基准（MMAR、MMAU等）仅以准确率评估，高分可能来自猜测或统计模式利用，无法反映推理过程忠实度；MMAR-Rubrics依赖专有模型与人工金CoT、CAFE是黑盒LLM-as-judge、OCRA纯依赖人工，均不可扩展或不透明。音频特有挑战——感知幻觉（捏造/误识别声音实体）与跨模态对齐——使纯文本指标无法直接迁移。
- **主要指标**：- ARIA总分（MMAR）：GPT-4o-audio 0.5796（Acc 67.6%）、Gemini 2.5 Flash 0.5689、Qwen2.5-Omni 0.5449 - ARIA总分（MMAU-mini）：Gemini 2.5 Flash 0.5819、GPT-4o-audio 0.5
- **代码**：https://github.com/glam-imperial/allm_assessment | **Demo**：暂无

---
## [SpeechAnnotator: A Context-Aware Multi-Agent Framework and Benchmark for Multidimensional Speech Annotation](https://arxiv.org/abs/2609.09947)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-09
- **一句话贡献**：SpeechAnnotator 提出全开源、本地可部署的多智能体语音标注框架：前端模块完成分段与转写，三个专家智能体经共享状态协作，实现说话人特质、韵律、情感、副语言与声学场景等多维字段标注与受限复查；发布含 8.87 小时人工标注的 SA-Bench 基准与分离词法、闭集、开放语义评估的 SA-Eval，以低词错误率与 81.27% 属性均值逼近商业多模态系统。
- **关键技术点**：可控语音生成需要描述"谁在说、如何说、何场景、何语境"的细粒度段级标注。现有流程依赖人工修正、付费托管多模态 API 或固定处理链，存在标注成本高、外部服务依赖、跨阶段错误难纠正等局限；MD 评测资源按任务碎片化，缺乏统一 schema 下联合评估时间线、闭集属性与开放语义的基准。
- **主要指标**：- 时间线：CER 12.42%（最优）；tcpCER 33.69%（比最佳商业基线低 19.92 点） - 属性宏平均：SpeechAnnotator 81.27%（第二），Gemini 2.5 Pro 81.73%（第一），Seed2.0 Lite 79.40% - 15 字段中 7 项第一；最
- **代码**：https://github.com/ASLP-lab/SpeechAnnotator | **Demo**：https://zhanqirui.github.io/SpeechAnnotator-demo-page/

---
## [AVSRBench: A Multi-Condition AVSR Benchmark](https://arxiv.org/abs/2609.10366)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-09
- **一句话贡献**：本文针对 AVSR 在 LRS3 上 WER 低于 1% 却难以区分真实泛化与域适配的问题，系统评测了 Auto-AVSR、AV-HuBERT Large 和 Llama-AVSR 三种架构在六个数据集（LRS2/LRS3/GRID/LombardGrid/TCD-TIMIT/RoomReader-AV）上的视觉、音频与音视频识别性能。发现视觉理解在广播域外急剧退化，听觉-视觉融合仅对 Lomba
- **关键技术点**：主流 AVSR 研究几乎全在 LRS2/LRS3 广播语料上评估，其测试集不足 1 小时；各模型评估代码与数据集紧耦合。作者追问：广播域上的低 WER 究竟代表真实泛化还是仅域内适配。已有研究表明鸡尾酒会场景 WER 可从 7% 飙升至 69%+，野外基准相对 LRS3 平均暴增约 30 绝对值，Zoom 视频会议下 Auto-AVSR AV 也从 <1% 升至 33%+。
- **主要指标**：- LRS3 AV WER：Llama-AVSR 0.79% < Auto-AVSR 0.90% < AV-HuBERT 1.47% - GRID VO WER：Auto-AVSR 66.53%；融合恶化 Auto-AVSR Δ(AO-AV)=-8.90% - LombardGrid：唯一 AV 优
- **代码**：https://github.com/rishabhjain16/lipreading-data-guide | **Demo**：暂无

---
## [Zero-Shot Temporal Localisation of Audio Deepfakes in Multi-Speaker Conversations](https://arxiv.org/abs/2609.10051)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-09-09
- **一句话贡献**：针对"外科手术式注入"语音克隆欺诈，将多说话人对话中音频深度伪造的时间定位形式化为 TDLMC，证明混合内容文件上 utterance 级 EER/min-DCF 不适定，提出 t-IoU/TDR/TFAR/SBD/MS-DCF 等时间指标，并设计免训练的 5 阶段流水线包裹冻结检测器、以迟滞 FSM 解码器输出连贯伪造区间。在 ASVspoof 5 构建的 180 段对话上主骨干达到 t-IoU
- **关键技术点**：语音克隆欺诈常仅替换真实通话中一句关键句，utterance 级检测器每片段只输出单一二值标签，无法定位注入片段；现有 PartialSpoof、W-TDL、LENS-DF 等定位工作均需帧级标注训练，尚无对冻结检测器免训练、无时间监督地在多说话人对话上输出位置的工作。混合内容下 naive 应用 utterance 级 EER 近随机（≈44%）。
- **主要指标**：- 主骨干 DF Arena 1B：t-IoU 0.904、TDR 0.949、TFAR 0.284、SBD 3.527s、MS-DCF 0.258、frame-EER 0.042 - 真音误警：RRRR 上 TFAR 0.0、含真音三模式均值 0.053；AMI real-only 0.017 -
- **代码**：https://github.com/sami42200/tdlmc-audio-deepfake-localization | **Demo**：暂无

---
## [NVV-Locator: From Transcript Tags to Acoustic Boundaries for Fine-Grained Nonverbal Vocalization Grounding](https://arxiv.org/abs/2609.09940)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：针对非语言发声（NVV）仅以转录本文本标签表示、缺乏波形时间边界细粒度监督的问题，本文统一26类NVV分类体系，构建"双LLM校验＋转写引导强制对齐＋能量边界精修＋解耦增广"四阶段自动标注流水线，产出551.42小时带时间戳训练数据，并构建667句/1094事件的基准NVV-TimeBench。提出基于Qwen3-ASR-0.6B的非自回归槽填充模型NVV-Locator，并行预测词时间戳、NVV
- **关键技术点**：NVV 承载情感与交互信息。现有工作或仅做片段/句级事件分类，或将其表示为转录本中的离散标签与相对位置，不保留波形起止与时长；MFA/Kaldi 等强制对齐依赖发音词典难以覆盖 OOV 的 NVV，WhisperX/NeMo 等神经对齐器主要面向词语音且对非词事件退化；时间戳监督数据稀缺、人工边界标注昂贵是核心瓶颈。
- **主要指标**：- NVV-Locator Micro F1 71.0%（最佳基线 Gemini-2.5-Pro 仅 45.8%，+25.2pp）；Macro F1 70.2% - Macro mIoU 80.4%；Macro mMAE 59.6ms（基线 92.6ms） - 消融：去双 LLM 校验 Macro 
- **代码**：暂无 | **Demo**：https://nvv-locator.github.io/Demo-Page/

---
## [Overview and Meta-Analysis of DCASE 2026 Challenge Task 6: Audio Moment Retrieval from Long Audio](https://arxiv.org/abs/2609.12484)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：本文是 DCASE 2026 挑战赛 Task 6「长音频的音频时刻检索（AMR）」的概览与元分析。AMR 任务输入数分钟长的音频与自由文本查询，要求系统返回与查询匹配的起始/结束时间戳，核心难题是跨模态对齐与长程时序建模。官方提供了定义、评估指标（主要指标 Recall1@0.7）、数据集、以及由预训练 MS-CLAP 特征提取器加基于 DETR（QD-DETR）的时刻检测网络组成的基线系统。在
- **关键技术点**：长帧未裁剪音频（会议、播客、广播、声学监测等）日益常见，人工听搜目标片段费时且不可扩展。已有方法中，clip 级基于语言的检索假设音频已分段、不检测发生时刻；声音事件检测只针对预定义封闭事件集；最近的视频时刻检索（Moment-DETR、QD-DETR、UVCOM、CG-DETR 等）将 DETR 范式迁移到声学域，但长音频标注数据稀缺仍是核心瓶颈，且合成→真实域差距显著。
- **主要指标**：- 主要指标 Recall1@0.7（最高置信度时刻 IoU≥0.7 的查询占比）：基线 13.56%；三支并列第一（Kibata YCU、Kim CAU、Sugawara YCU）48.59%，约为基线的 3.5 倍；第四 Ogawa(YCU) 46.89%。前三队伍次要指标：Kibata(YCU
- **代码**：https://github.com/awkrail/dcase2026_task6_baseline | **Demo**：暂无

---
## [What Did the MLLM Hear? Token-Level Spectro-Temporal Grounding for Audio MLLM Explainability](https://arxiv.org/abs/2609.12663)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：音频多模态大模型（Audio MLLM）能生成流畅的开放词汇音频场景描述，但难以明确输入音频中哪些部分支撑了每个生成token，尤其是声学证据同时分布于时间与频率轴、同时间并发事件可占据不同频带。本文提出STAG，据我们所知首个用于音频MLLM生成字幕的token级谱时（spectro-temporal）定位事后解释框架。STAG通过目标token特定的词汇表投影估计每个生成token的时间支撑，
- **关键技术点**：现有音频可解释性方法主要面向判别式模型，解释固定类别得分，无法处理MLLM自回归生成的token序列；通用归因方法（梯度、注意力、LRP等）只能沿时间维度给出相关性，难以分离同时间叠加但在不同频带的并发声事件，缺乏频率支撑。频率域的显著图又无法确定证据所在时刻，缺乏两者联合的token级谱时解释。
- **主要指标**：- 1. 四个基准均取得最佳事件定位：在Omni-3B参考骨干下STAG的E/F1分别为AudioTime 54.42/67.82、AudioGrounding 42.45/57.49、TACoS 40.37/55.22、AudioSet-Strong 38.66/53.07（词法匹配协议）。 - 
- **代码**：暂无 | **Demo**：暂无

---
## [Kraken: LLM-based Speech-to-Speech Translation via Low-bitrate VQ and Dual-path Source Conditioning](https://arxiv.org/abs/2609.13045)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：语音到语音翻译（S2ST）虽然借助语音大模型（SLM）取得显著进展，可实现联合优化并保留非语言信息，但其在小规模模型上预测高比特率语音token仍然困难，且对说话人身份与韵律严格匹配的S2ST训练数据依赖过强。本文提出基于单层向量量化（VQ）的低比特率token（25Hz、325bps），该token以重建自监督学习（SSL）特征为目标进行训练；同时提出名为Autowave-X的独立token到波
- **关键技术点**：端到端S2ST相比级联系统可避免ASR误差传播、更紧凑低延迟，还能保留文本中缺失的说话人身份与韵律。但现有SLM普遍需预测高比特率token，导致计算开销与架构复杂；同时端到端训练要求说话人与韵律匹配的双语录音，此类理想S2ST数据极难收集，制约了表达性S2ST的发展。
- **主要指标**：- FLEURS X-En S2ST ASR-BLEU：Kraken平均32.3，优于SeamlessM4T-Large v2（32.1）与Qwen2.5-Omni（25.1），接近30B的Qwen3-Omni（33.6），且印地语（33.6）与日语（26.4）单项反超Qwen3-Omni；CVSS
- **代码**：暂无 | **Demo**：暂无

---
## [MP-Bench: Evaluating Voice Agents as a Multiparty Conversation Participant](https://arxiv.org/abs/2609.13076)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：语音对话代理近年进展显著，已可通过级联与端到端两种架构实现越来越自然的人机交互。然而，现有评测基准主要针对双人（dyadic）对话和被动音频理解，大大忽略了多人对话这一真实世界的常见场景。多人场景的评估远比双人对话复杂，语音代理要无缝融入人类群体互动，不仅要生成语境适当的回应，还必须具备对开放式轮流发言（open turn-taking）的细腻理解。为此本文提出MP-Bench，这是首个专门为客观
- **关键技术点**：现有语音代理评测基准（如Full-Duplex-Bench、MTalk-Bench、SD-Eval等）主要覆盖双人全双工轮流发言、副语言、推理、工具调用等，缺乏多人对话的评测；现有多人基准（如MSU-Bench、M3-SLU）多聚焦被动理解，或仅限文本模态（如When2Speak）。多人场景需区分显式、隐式与负面三种轮流条件，须联合处理声学与语境线索，复杂度远超双人对话，而这正是真实人类互动中的核心场景。
- **主要指标**：- 理解·Discussion Overall Acc：非实时Gemini-3.1-Pro最高73.30%，实时组最优Covo-Audio仅32.60%（Ultravox 21.36%、GPT-Realtime 14.00%、GLM-4-Voice 11.60%等）；Spk Name Acc（随机基
- **代码**：https://github.com/atosystem/MP-Bench | **Demo**：暂无

---
## [Realtime-Venus：A full-duplex interaction system with asynchronous delegation](https://arxiv.org/abs/2609.13814)

- **方向**：语音大模型（全双工语音交互系统） | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-12
- **一句话贡献**：现有全双工语音模型（如 MiniCPM-o 4.5、Moshi）能连续感知与流式输出，但背景推理与工具执行通常阻塞交互或依赖外部 ASR/TTS 拼装。本文提出 Realtime-Venus，一个将全双工交互与异步委派（asynchronous delegation）结合的主动式交互系统，含两个独立训练的 9B 前端模型 Realtime-Venus-Omni（音视频）与 Realtime-Ven
- **关键技术点**：连续交互与外部计算处于不同时间尺度，后台任务需要请求时刻的证据快照，但其结果必须在已演进的对话中重新解读。现有系统要么无法在播放中感知变化，要么将工具有效性限制在暂停式回合，任务捕获与结果回投缺乏统一时序。
- **主要指标**：- StreamingBench：70.2%（在线模型最高） - OVO-Bench：64.7% | Daily-Omni：81.3% | OmniPro：29.0% - MMAU：78.0% | MMAU-Pro：63.2% | Speech CMMLU：67.8% | Llama Questio
- **代码**：暂无 | **Demo**：暂无

---
## [Inherited Heads: Audio language models track speakers with their text backbone's attention, and an attention-mass ranking retrieves a different set](https://arxiv.org/abs/2609.14174)

- **方向**：语音大模型（音频语言模型可解释性 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-12
- **一句话贡献**：针对音频语言模型（ALM）在说话人归属上表现差的问题（让模型描述六个轮流说话者之一的内容，仅6%–16%试次答对，低于随机猜测的16.7%），本文提出：向约100个注意力头（不足模型头数十分之一）的注意力logits加恒定偏置，无需任何训练即可把输出导向指定说话者，成功率90.7%–99.0%。进一步发现这些头大部分继承自文本骨干：仅按纯文本模型选出前100头号并原样迁移，即可在80.8%–95.
- **关键技术点**：现有多模态模型通过注意力质量（mass）排序挑选"注视头"（Gaze Heads）来定位查询区域，但未区分"头部本来就关注该区域"与"注意力随问题变化"。ALM 的说话人追踪机制来源不明，且现成方法在部分模型上失效。本文用因果干预（steering）在音频模态中检验两种排序，首次对照文本骨干做头级比较。
- **主要指标**：- 无干预说话人归属正确率：6%–16%（低于1/6随机） - 零训练注意力偏置定向成功率（3模型）：90.7%–99.0% - 文本骨干头迁移定向成功率 vs 随机控制：95.0% vs 12.5%（Qwen2-Audio）| 85.0% vs 45.0%（Ultravox）| 80.8% vs 
- **代码**：暂无 | **Demo**：暂无

---
## [Reducing the Output-Mode Gap in Speech Language Models via Joint-Output On-Policy Distillation](https://arxiv.org/abs/2609.15313)

- **方向**：语音大模型（语音语言模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-14
- **一句话贡献**：交错生成文本与声学token的语音大语言模型在流式口语应答时，已生成的声学token会进入后续文本预测的上下文，使相同语音输入下语音转文本及语音（S2TS）模式内部文本的答题准确率显著低于纯S2T模式，作者将此差异命名为「输出模式差距」（OMG）。Step-Audio-2-mini在Spoken-MQA和语音渲染GSM8K上的OMG分别高达42.87与29.72个百分点。本文提出联合输出在线蒸馏（
- **关键技术点**：交错式文本-声学token自回归生成（如Step-Audio 2、Baichuan-Audio）支持流式口语输出，但声学token进入上下文后干扰后续文本预测，造成OMG。现有研究多聚焦输入侧模态差距，输出侧差异未被系统量化。
- **主要指标**：- Step-Audio-2 Spoken-MQA：S2TS(T) 32.45→58.92，OMG 42.87→16.26 pp，S2T 维持75左右 - Step-Audio-2 GSM8K：S2TS(T) 39.50→56.86，OMG 29.72→13.04 pp - Baichuan-Aud
- **代码**：暂无 | **Demo**：暂无

---
## [SpiroPhonia: Non-Invasive Respiratory Health Assessment from Spontaneous Speech](https://arxiv.org/abs/2609.17350)

- **方向**：语音前端（语音健康） | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-16
- **一句话贡献**：为解决 COPD 检测依赖肺量计等设施、既有语音方法依赖受控录音的问题，本文提出 SpiroPhonia 框架，用自发性对话语音进行无创呼吸健康评估。基于 201 名说话者（102 例 COPD/呼吸疾病、99 例健康对照）的互联网真实对话录音，结合统计分析（t/Mann-Whitney U 检验）与递归特征消除（RFECV）筛选出紧凑判别性声学标记，最好模型达到 78% 准确率、80% F1、8
- **关键技术点**：COPD 影响全球超 4 亿人，是全球第三大死因，其诊断依赖肺量计，需要临床环境与专业人员，导致早期漏诊与间断随访。现有语音研究多基于持续元音、照稿朗读或引导呼吸等诱发任务，在受控条件下采集，需要用户显式配合，不适合长期居家连续监测。核心问题：真实世界自发语音是否包含在非受控条件下仍具判别力的鲁棒呼吸生物标记。
- **主要指标**：- Accuracy：78.05%（线性 SVM 与梯度提升并列最高，bootstrap 95% CI 65.8-90.2） - F1：梯度提升达 80.00%（敏感性 85.71%）；随机森林 AUC 最高 87.14%；线性 SVM 特异性最高 85.00% - 常见标记：jitter、shim
- **代码**：暂无 | **Demo**：暂无

---
## [Omni Demand Understanding: A Benchmark for Contextual User-Intent Inference in Multimodal Interaction](https://arxiv.org/abs/2609.21392)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-21
- **一句话贡献**：真实音视频交互中的用户需求常以省略形式表达，需综合视觉、声学线索与对话历史推断，且"类请求"语音易误触发助手响应，而现有基准只评响应质量、缺需求理解评测。本文提出 ODU 任务与 ODU-Bench（2078 个场景、五维评测），对 14 个原生音频/音视频 MLLM 测评：最强的 Gemini 3.1 Pro 对须依上下文推断的关键信息仅恢复 44.7%，11/14 模型在无需求场景误触发率超 
- **关键技术点**：语音助手面对的是自然音视频输入而非组织好的文本，用户真实需求常不在话语中显式说出（如"同一个测试""这个"），需从手势与对话史补全；反之环境播放或对他人的抱怨式请求不应触发响应。需求理解因此是独立于响应生成的多模态上下文推理问题，此前从未被显式评测。
- **主要指标**：- 综合均分：音视频最佳 Gemini 3.1 Pro 为 72.6，开源最佳 Qwen3-Omni-Think 仅 59.9，差 12.7 个点；GPT-5.4 文本基线 59.0 - 语义 M2：Gemini 3.1 Pro 音视频 63.4%、Seed 2.0 Lite 音频 78.0%，主评
- **代码**：https://huggingface.co/datasets/qc316/odubench | **Demo**：https://odubench.github.io

---
## [MuLA-Bench: A Multilingual Long-Form Audio Understanding Benchmark via Multi-Tier Auditing](https://arxiv.org/abs/2609.23416)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-22
- **一句话贡献**：长音频理解能力常被上下文长度与聚合准确率两个单一指标概括，掩盖了语言、证据与任务共同塑造的条件化难度。本文提出MuLA-Bench：基于1769条野生长录音（共1377.9小时）构建5038道开放式问题，覆盖16种语言、8个领域；语义轨在每个语言×领域格点严格均衡30题，声学轨保留自然出现的非语音事件，经证据锚定、捷径测试与母语专家复审做可审计质检。对10个音频-语言模型评测显示，最强Gemini
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 总体准确率：Gemini 3.8 Flash 73.40%、Gemini 3.7 Flash 73.12%；Qwen3.5-Omni-Plus 60.92% - 声学-语义差：3.8 Flash为55.26/79.06；Gemini 3.1 Pro声学仅26.63，其事实题语义89.75对声学1
- **代码**：https://github.com/QwenLM/Omnilingua-Bench/tree/main/MuLA-Bench | **Demo**：暂无

---
## [SPADE: A Multilingual Dataset for Speech Partial Deepfake Detection and Localization](https://arxiv.org/abs/2609.25197)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-09-23
- **一句话贡献**：语音局部篡改深伪检测的核心瓶颈已从模型算法转向训练与评测数据。以往多语言局部深伪数据集仅覆盖一两种生成系统，难以考察检测器对未见系统与未见语言的泛化能力。本文提出 SPADE：覆盖 12 种主要语言、每语言最多 5 种语音合成与编辑系统生成、含内容改变与内容不变两类局部编辑样本的检测与定位数据集，同时提供训练集与评测基准。作者用其训练帧级定位模型，系统研究跨生成系统、跨语言、跨声学环境三个维度的泛
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://huggingface.co/datasets/rogertseng/spade | **Demo**：暂无

---
## [Acoustic-to-Text KV Compression for Full-Duplex Speech Models](https://arxiv.org/abs/2609.31224)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-28
- **一句话贡献**：全双工语音大模型在持续监听中不断累积声学KV状态，长时间交互内存开销巨大。本文提出声学到文本的KV压缩：利用"监听空闲时间"（约900ms）引入转录旁路通道，将语音转为紧凑文本记忆，缓存超预算时驱逐旧声学状态而保留转录与近期声学窗口。在MiniCPM-o 4.5上实现：10分钟LongSpeech会话峰值流式KV缓存降低64.6%，转录、时序问答与摘要均优于原生流式，且保持实时性与打断、轮转等全双
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [MultiTalk: Scaling Full-Duplex Speech Models to Long, Multi-Party, Bilingual Conversation](https://arxiv.org/abs/2609.36903)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-30
- **一句话贡献**：现有端到端全双工语音模型受数据与评测双重瓶颈制约，难以支撑长时、多方、双语并存的真实会话（如会议、机器人接待）。MultiTalk沿长时序与多方两轴联合扩展Moshi范式：发布57.6k小时英中合成全双工并行流语料（MultiTalkPT 54.4k小时+MultiTalkFT 3.2k小时）及自动数据引擎；基于真实人类录音构建MultiTalkBench（104条、平均32.6分钟）；训练双语M
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://huggingface.co/datasets/MultiTalk/MultiTalkPT | **Demo**：暂无

---
## [HEAR: Real Voices, Real Bias: A Large-Scale Human-Recorded, Demographically Diverse Benchmark for Audio Language Models](https://arxiv.org/abs/2609.35952)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-30
- **一句话贡献**：Meta 推出 HEAR，是首个完全基于真实人声（非 TTS 合成）的大规模 Audio-LLM 人口统计偏见评测基准，含 87k 条真人录音、843 名人口多样性的美国参与者，覆盖性别、年龄、母语等维度。任务分 Spoken BBQ 多选题与开放式长回答两类，同时评测端到端 speech-to-speech 与 speech-to-text 两种架构。结果揭示语音条件偏见是模型特有属性，个性化系
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：/Demo：https://github.com/facebookresearch/hear_voice_bias_benchmark | **Demo**：graphically Diverse Benchmark for Audio Language Models

---
## [Learning as Deepfakes Evolve: RF-Prompt for Continual Audio Deepfake Detection](https://arxiv.org/abs/2609.37586)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-09-30
- **一句话贡献**：语音生成系统（Qwen3-TTS、Seed-TTS、GPT-Live、Gemini Live 等）以周或月为周期快速迭代，部署后的音频深伪检测器面对的是持续移动的靶标：必须在不遗忘历史真伪知识的前提下纳入新出现的伪造方法。现有持续学习评测普遍按数据集组织任务，把真实语音域变化与伪造机制变化耦合在一起，难以分辨究竟在更新何种知识。本文从任务组织与检测器自适应两个维度联合入手：提出真实锚定机制增量协议
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/xieyuankun/RF-Prompt | **Demo**：论文未提供公开演示页面，开源代码库即为验证入口

---
## [Conversation Is a Two-Body Problem: Dyadic Evaluation of Full-Duplex Dialogue Models](https://arxiv.org/abs/2610.08125)

- **方向**：语音大模型； | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-07
- **一句话贡献**：全双工语音对话模型能边听边说，但现有基准普遍按"单边"会话打分：对无法反应的预录音频，或对只按固定题序提问、自身不被评分的自动考官。本文指出对话是两位说话人持续互相塑造的双体问题，单边评测只测了一半。作者提出DyaFDB双边评测框架：让两个全双工模型在同一帧级时钟平台上直接对话，各自持有分配的、常常冲突的角色，环内不设考官，双方录音由外部LLM法官离线共同打分。框架探针覆盖轮流发言、角色维持、信道
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂未链接，计划发布场景、角色提示与录制/评分协议 | **Demo**：无

---
## [1. MiDashengLM-Spatial: Unifying General Audio Understanding and Spatial Awareness](https://arxiv.org/abs/2610.11156)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：主流LALM基于单声道训练、丢失声道间空间线索，专用空间音频大模型又牺牲通用理解能力。本文提出首个开源端到端统一音频大模型MiDashengLM-Spatial（7B），在MiDashengLM上以层级语义-空间条件（HSSC）单向双分支编码器接入Spatial-Dasheng，并构建约1.3万小时双耳合成数据管线。其STAR-Bench SR子集准确率70.3%（最强基线Gemini-3.6-F
- **关键技术点**：主流LALM处理多通道音频时折叠声道维度（如跨通道平均），丢失空间感知所需线索；现有空间大模型（BAT/OWL等）需大量架构改造并在空间数据上微调，损害通用音频理解能力，且闭集标签限制了对复杂空间场景的开放描述。
- **主要指标**：- STAR-Bench（SR）空间准确率：70.3%（最强基线Gemini-3.6-Flash 47.0%，+23.3个点） - MMAU-Pro空间子集准确率：55.4%（Gemini 48.3%，提升7.1；单声道开源大模型26.8%-43.1%） - STAR-Bench通道交换ACR：72
- **代码**：https://github.com/xiaomi-research/midashenglm-spatial | **Demo**：暂无

---
## [4. Listen-to-Reason: Listen with Experts, Retrieve over a Graph, Reason with LLMs](https://arxiv.org/abs/2610.10749)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：LALM通过多阶段训练耦合音频编码器与LLM，更换领域或LLM需重训，且答案无法追溯到所听内容。本文提出Listen-to-Reason（L2R）：四级多模态知识树（39属性/363类/668叶）加冻结专家编码器上的小路由头，把音频块映射为可命名树节点，与ASR转写拼成文本上下文，由冻结纯文本LLM作答，任意图灵能替换reader，新域只需训练一个小头。7B reader在SAKURA达80.1%
- **关键技术点**：LALM将音频编码器输出以连续嵌入接入LLM并多阶段训练，编码器与LLM深度耦合：换更强LLM或新编码器、适配新领域都要重新微调，且可能遗忘旧能力；其CoT是决策后由同一网络生成的事后叙述，不忠实于决策，答案无法追溯到模型实际听到的证据。
- **主要指标**：- SAKURA：7B reader 80.1%，超全部LALM（Omni-7B 73.3%、Qwen3-Omni-30B 73.0%、AF3 68.2%） - MMAU：68.3%（Omni-7B 75.1%，差6.8分）；72B reader提至70.5%，Phi-4达71.7% - MMAR：
- **代码**：https://poonehmousavi.github.io/listen-to-reason/ | **Demo**：https://poonehmousavi.github.io/listen-to-reason/

---
## [6. DuplexAgent-RSI: Recursive Harness Improvement for Full-Duplex Voice Agent Collaboration](https://arxiv.org/abs/2610.11299)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：全双工对话模型推理与工具执行能力弱，顺序编码代理缺乏直播对话的实时性；现有异步委托协作的任务更新、取消、替换与结果交付决策耦合在系统特定启发式里，难以从痕迹中定位与修复。本文提出DuplexAgent全双工协作系统，将协作流程显式化为六个可编辑harness模块，并给出Duplex-Harness-RSI闭环：委托池推理LLM任Exam Planner、编码代理任Harness Editor，依据
- **关键技术点**：领域正收敛到"全双工模型守活频道、推理/编码代理异步承接任务"的协作范式，但用户修改请求时如何更新、取消或替换进行中的任务、结果何时开口交付并无定论。现有系统用手写耦合启发式实现交接、确认与交付控制，同一失败反复出现时痕迹无法明确指向委托、解释、执行还是交付环节，有界修复难以隔离、评估与迁移。
- **主要指标**：- MMSU：80.5（VoiceChat）/82.7（Qwen-Realtime），对比独立交互模型36.1/64.8 - OBQA：80.6/92.1，对比独立54.2/86.3 - BFCL-v3均值：75.8/90.8，对比独立53.5/82.0（Qwen-Audio-Agent 24.9/
- **代码**：https://amphionteam.github.io/DuplexAgent-RSI-Demo/ | **Demo**：/

---
## [7. SAVU-BENCH: A Real-World Benchmark for Spatial Audio-Visual Understanding](https://arxiv.org/abs/2610.10624)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：现有空间音频-视觉基准多依赖仿真场景且孤立评估单项空间能力，缺乏对失败机制的诊断。作者提出SAVU-Bench：基于6个真实数据来源、覆盖"感知-对齐-推理"三级能力与7项任务（1066条问答，平均片段6.12秒）的实景空间音频-视觉理解基准，并设计场景链接诊断集SAVU-Diag（611条/81场景），将推理题分解为前置接地与对齐子任务。评测12个模型显示：视觉接地最高95.4%，音频接地仅55
- **关键技术点**：当前AV-LLM能识别"有什么"，但难以定位视觉实体与声源并解析其跨模态空间关系。现有基准存在三局限：一、重度依赖仿真环境，无法反映真实录音复杂度；二、孤立评估单项空间技能，难以在同一场景系统考察感知、对齐、推理的协同；三、任务级准确率缺乏诊断性，无法区分推理错误源于定位失败还是关系组合失败。
- **主要指标**：- 视觉vs音频接地：最高Visual Grounding 95.4%（DOTS-3）对最高Audio Grounding 55.6%（Spatial-Omni），差距约40个百分点 - 联合匹配：最佳A2V 35.6%、V2A 42.8%，相对33.3%随机基线仅提升约2-10个百分点 - 空间推
- **代码**：暂无 | **Demo**：暂无

---
## [8. SmoothConv and DuplexConv: Complementary Mandarin Multi-Party Conversational Speech Corpora for Speech Interaction](https://arxiv.org/abs/2610.11150)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：语音交互系统需建模轮次交替、重叠语音等会话行为，但现有多方普通话语料缺乏参与者级同步音轨与细粒度交互标注。本文发布SmoothConv与DuplexConv两个互补语料库，共2100小时普通话多人群会话，覆盖辅导与社交聊天场景，每人提供同步音轨及轮次状态、副语言、说话人属性细粒度标注；SmoothConv（100小时）经人工多轮核验，DuplexConv（2000小时）由自动标注流水线构建。在Sm
- **关键技术点**：LALM驱动的交互式语音系统需理解轮次交接、响应时机等会话行为，而Switchboard/Fisher仅限英文双人电话，CHiME-5/AMI/AliMeeting/AISHELL-4或缺乏同步参与者级音轨、或缺少交互行为细粒度标注，公开普通话多人群资源不足以支撑真实多人交互建模。
- **主要指标**：- 语音分离（SPMamba）：DuplexConv对话混音训练在SmoothConv集SI-SDRi 17.26dB/CER 32.15%，显著优于纯模拟混音（13.55dB/81.24%）；混合配置OOD上AISHELL-4 CER 36.04%、AliMeeting CER 45.48% - 
- **代码**：https://github.com/qualialabsAI/SmoothConv-DuplexConv | **Demo**：暂无

---
## [13. SEER: Source-Conditioned Emotion Enhancement via Retrieval for Cochlear-Implant Speech](https://arxiv.org/abs/2610.11131)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：CI语音丢失F0等情感线索，听者情感识别显著退化，而现有CI情感增强依赖正常/强情感平行录音与强度标签。本文提出SEER，一个源条件检索框架：以Maestro-EVC参考条件情感语音转换为基座，用CI-aware奖励学习效用评分器，为每个源语音挑选同情感参考使CI处理后仍可识别，并以LinUCB式不确定性探索避免穷举配对评估，无需平行录音与强度标签。RAVDESS/ESD上N8源macro-F1分
- **关键技术点**：电听觉无法有效传递F0线索，CI-vocoder语音的情感识别准确率下降，CI用户易给出Neutral判断，SER模型在CI模拟下同样退化。以往JD-NMF增强需同一说话人、同一句子的正常/强情感平行录音及显式强度标注，难以迁移到通用类别情感语料，且穷举源—参考转换评估代价随语料规模快速增长。
- **主要指标**：- 源macro-F1：RAVDESS N8 78.26→85.56（+7.30）、N16 80.33→95.82（+15.48，显著）、N4 80.35→80.13（不显著）；ESD N4/N8/N16为58.71→68.23、57.09→68.75（+11.66）、70.46→82.06，三条件
- **代码**：https://github.com/HenryChou36/SEER | **Demo**：https://github.com/HenryChou36/SEER

---
## [14. Disentangling Linguistic and Paralinguistic Information with Routed Sparse Autoencoders](https://arxiv.org/abs/2610.10865)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：自监督语音编码器把音素内容、说话人身份、情感、韵律等语言与副语言因子混在同一纠缠表征空间，难以对单个因子做选择性解读与修改。本文在冻结编码器之上构建TopK稀疏自编码器，用互补可学习路由掩码把稀疏码划分为语言/副语言双路由，配合路由特定任务监督与跨因子对抗。在SPEAR XLarge与WavLM Large上，独立探针显示语言路由强保留音素（PER 8.94%）、副语言路由高保留说话人（SID 9
- **关键技术点**：自监督语音编码器同一激活同时携带音素、说话人、韵律、情感等信息，选择性移除或修改单一因子困难；已有稀疏自编码器仅分析自动发现特征，并不保证单元对应预选因子，难以施加显式解纠缠目标。
- **主要指标**：- 语言路由保留（LibriSpeech）：z_L PER 8.94%（SPEAR配额冻结）/9.40%（WavLM配额冻结），z_L SID仅0.6%/14.8% - 副语言路由保留：z_P SID 99.8%（两编码器），z_P PER升至80.26%（SPEAR）/80.84%（WavLM） 
- **代码**：暂无 | **Demo**：暂无

---
## [Phonology-Aware Speaker Extraction Frontend for Audio LLMs](https://arxiv.org/abs/2610.13500)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-12
- **一句话贡献**：针对固定深度目标说话人提取（TSE）在多语种混合语音上"难样本处理不足、易样本算力浪费"的矛盾，本文提出5.2M参数的音系感知自适应前端LATTE，由声学Difficulty Estimator、任务自适应phonology-informed prior（PDI）与共享多出口Adaptive Hourglass Extractor（2/4/6块三档出口）组成，推理无需语言标识。在自建PolyExt
- **关键技术点**：不同语言的声调、发声态、节奏差异显著改变混合语音的提取难度，固定深度系统对多语种条件只能"一刀切"；现有Audio-LLM适配方法（如LoRA）既未显式建模语言相关的提取需求，也难以保持与冻结下游模型的即插即用兼容性。
- **主要指标**：- 宏SI-SNRi：15.07 dB @0.30 GFLOPs，较最强基线TF-GridNet（13.8 dB @1.42 GFLOPs）高+1.27 dB，较大模型AD-Flow TSE（14.6 dB @5.8 GFLOPs）高+0.47 dB - 宏PESQ/STOI：3.22 / 0.92
- **代码**：暂无 | **Demo**：暂无

---
## [D2: High-Capability Full-Duplex Spoken Language Models from Half-Duplex Backbones](https://arxiv.org/abs/2610.17124)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-14
- **一句话贡献**：全双工语音大模型（FD-SLM）能边听边说，但综合能力普遍弱于半双工模型（HD-SLM）；已有转换工作受限于秒级音频块与高更新率下生成不稳。本文提出 Dialogue-to-Duplex（D2），通过"无解码器"流式编码器蒸馏 + 全双工 SFT 两阶段，把 Qwen3-Omni（30B-A3B MoE）与 LLaMA-Omni 2（7B）转为 80–100ms 细粒度块交互的 FD-SLM。Qw
- **关键技术点**：FD-SLM（Moshi、MiniCPM-o 4.5）交互自然但知识/推理/指令跟随落后于 HD-SLM；BayLing-Duplex 等转换方案依赖 4s 输入块与 800ms 大块，延迟达秒级，且缩小块长会显著退化，编码器非流式是核心瓶颈。
- **主要指标**：- 轮次接管率/延迟：99.2% / 521ms；打断接管率/延迟：99.5% / 403ms（Qwen3-Omni-D2, 80ms chunk） - VoiceBench 总分：70.1（1040ms 时 73.0，HD 底座 86.8） - 关键对比：超最强 FD 基线 MiniCPM-o 4
- **代码**：暂无 | **Demo**：https://d2-duplex-demo.github.io/

---
## [RUBATO: Decoupled Clocks Allow Full-Duplex Models to Think as Fast as They Can](https://arxiv.org/abs/2610.14299)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-14
- **一句话贡献**：全双工语音模型的内部思考流本质上异步，而现有方法强制单一固定解码速率以适配特定硬件，导致推理无法随算力加速、跨GPU部署即失效。本文提出Rubato多流RoPE位置编码，为实时音频流与思考流分配独立时钟，使双流时间轴结构解耦，模型仅用两个极端思考预算（B=1与B=∞）训练即可零样本插值任意中间解码速度。在Spoken GSM8K上基线在插值速率下崩溃至1.7%，Rubato-Full稳持48.7%
- **关键技术点**：流式全双工模型需在同一序列中编排严格实时的音频流与触发不规则的思考流；先验方法用单一共享位置计数器加固定帧率同步，推理预算偏离训练值时，中间思考token数量任意扭曲相邻实时token的位置距离，产生严重位置分布偏移。
- **主要指标**：- Spoken GSM8K精度（全预算扫描）：Rubato-Full 48.7%–51.1% vs 单时钟基线插值下崩塌至1.7% - 最大精度回落（端点→插值点）：Single-Clock 45.0 / Split 10.6 / Gated 1.1 / Full 0.6 pt - Overlap
- **代码**：暂无 | **Demo**：暂无

---
## [What Do Deepfake Audio Detectors Hear? From Self-Supervised Models to Audio LLMs](https://arxiv.org/abs/2610.17617)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-14
- **一句话贡献**：真实录音是语音与环境声的混合，现有深伪检测器究竟听到哪一路、证据落在哪个频段并不清楚。本文在语音与事件各自可真可假的 CompSpoof V2 混合库上，对比 XLS-R、Whisper 编码器接分类头的主流方案与 Qwen2-Audio 音频大模型两种读出方式，用逐组件打分与逐子带静音探针回答两个研究问题。结果显示所有系统对假事件的 EER（8.29%–13.38%）远低于假语音（21.21%–
- **关键技术点**：深伪检测器假定只监听语音，但真实场景混有背景事件；非语音成分多被视为干扰，而合成事件本身也带伪影。现有方法不清楚检测器跟随哪个组件、伪影集中在频谱何处。
- **主要指标**：- 假事件 EER：Whisper 最低 8.29%（XLS-R 9.50/ALLM disc 13.38/gen 12.91） - 假语音 EER：XLS-R 最低 21.21%，ALLM disc 最高 23.74% - SoulX 来源假语音 EER：达 36.70%–49.52%（vs 已见
- **代码**：https://github.com/nii-yamagishilab/AntiDeepfake-AudioLLM | **Demo**：暂无

---
## [Full-Duplex Interaction with Speech, Expressions and Gestures](https://arxiv.org/abs/2610.21452)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-15
- **一句话贡献**：本文提出 ELLSA 2，首个端到端全双工对话模型，联合优化语音交互与流式手势-表情生成，使模型在说与听两种状态下持续产出非语言行为。其分块合成器联合接收 LLM 的倾听隐状态与合成器的说话隐状态，并以调用头与模板引导解耦"是否调用语义手势"与"如何实现"。实验上 S2S 精度在三个 QA 基准达 78.0%/47.3%/63.6% 领先开源全双工模型，模板引导将人评语义分由 2.014 提至 2
- **关键技术点**：全双工语音模型只输出语音，手势/表情生成器多为级联的说话驱动动画，依赖已生成语音、无法在静默倾听时反应，也缺少语义手势决策机制，二者未在统一对话过程中联合优化。
- **主要指标**：- S2S 准确率：78.0%/47.3%/63.6%（LlamaQ/WebQ/TriviaQA），较 SALMONN-omni 提升 4.4/3.6/7.6 个百分点 - AlpacaEval GPTScore：3.97/3.20（S2T/S2S），与 SALMONN-omni 4.01/3.22
- **代码**：https://github.com/bytedance/SALMONN/tree/ELLSA2 | **Demo**：暂无

---
## [VocalGrad: Evaluating Acoustic Perception in Audio Language Models](https://arxiv.org/abs/2610.23745)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-19
- **一句话贡献**：针对现有评测无法解耦大音频语言模型（LALM）声学感知与高层推理的问题，本文提出VocalGrad基准：对语速、音高、音量、失真、粗糙度、噪声、回声、清晰度、振动9类声学因子施加单一因子的时变增强，将任务形式化为"增大还是减小"的方向二分类，使评测基本独立于语义理解与推理。在21,600条语料上，5个SOTA LALM平均准确率仅49.6%–51.8%（近随机水平），而人类标注达94.4%。进一步
- **关键技术点**：MMSU、MMAU、WoW-Bench、SALMon等现有基准的任务含跨片段比较、重排序、时间戳对齐等额外推理步骤，模型答错时无法定位瓶颈在感知编码还是下游语义整合；LISTEN、StressTest等研究虽证实词义与声学线索冲突时LALM不可靠，但未澄清其在处理管线中的失效位置。
- **主要指标**：- 人类标注平均准确率：94.4%（distortion、echo达100%） - 模型平均准确率：Kimi-Audio 51.8%、Gemini 3 Flash 50.2%、MiMo-Audio 50.3%、Step-Audio 2 mini 50.0%、Audio Flamingo 3 49.6
- **代码**：https://github.com/ynklab/vocalgrad | **Demo**：暂无

---
## [Long Listening Thoughts: Eliciting Open Auditory Reasoning with Deliberative Perception and Cognitive Refinement](https://arxiv.org/abs/2610.24409)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-20
- **一句话贡献**：大音频语言模型（LALM）在推理基准上的失败以感知错误为主，而现有后训练数据仅依赖模型自产字幕或粗粒度元事件标签。本文提出 LLT 四阶段数据构建管线：先合成语义/声学/时间多面稠密音频描述，再造更难的问题，再合成貌似合理的错误推理轨迹，最后用"思考接续"诱发验证与回溯等认知行为。据此合成 1.6M 推理轨迹，以 SFT+DPO 两阶段训练 Qwen2.5-Omni-7B，MMAU Test-mi
- **关键技术点**：MMAU/MMAR/MMSU 等基准分析显示，LALM 的感知错误占失败主因、推理错误次之，尤其缺乏低层声学属性与精确时间结构的感知；现有 CoT 数据用 LALM 自检索（如 Qwen2-Audio）或 AudioSet 粗标签作音频监督，感知线索单一且无法超越模型原有感知上限。
- **主要指标**：- MMAU Test-mini：78.2%（基线 71.5%，+6.7；再 GRPO 达 78.7） - MMAR：63.7%（基线 56.7%，+7.0；再 GRPO 达 64.9） - MMSU：66.0%（基线 60.6%） - 关键对比：超过同基座的 Ke-Omni-R（74.6/60.9
- **代码**：https://jaeyeonkim99.github.io/llt（数据集/模型/构建管线全部开源） | **Demo**：https://jaeyeonkim99.github.io/llt

---
## [Uncovering Audio-Text Alignment in Large Audio-Language Models through Cross-Modal Concept Neurons](https://arxiv.org/abs/2610.28189)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-21
- **一句话贡献**：LALM 的语言主干仅用文本预训练，却能识别情绪、性别、语种等声学属性，音文表示在何处对齐尚不清楚。作者提出在 FFN 神经元层面寻找同时承载音频与文本概念的“跨模态概念神经元”，并用文本导出的 steering 与神经元置零两种因果干预验证其作用。在 Qwen2.5-Omni、DeSTA2.5-Audio 与 Audio Flamingo 3 上，匹配标签的神经元 Jaccard 重叠达 0.0
- **关键技术点**：已有工作多单独分析音频层间演化、注意力头或情绪神经元，或只研究语音内容而非副语言属性。最接近的 Semantic Hub 假说仅基于单模型、非语音声音和整向量余弦，而余弦会被与标签无关的高活跃维度淹没。
- **主要指标**：- 匹配标签方差占比（神经元）：9.22%–91.69% - 匹配标签方差占比（余弦）：0.06%–9.69%，情绪/性别/语种均低于 2% - 平均每标签 Jaccard 重叠：0.094–0.264，存在性检验最大 p<1e-29 - steering 显著标签数：42/72（Qwen2.5-O
- **代码**：暂无 | **Demo**：暂无

---
## [Improved automatic speech-based cognitive assessment using neuropsychologically calibrated diagnostic labels](https://arxiv.org/abs/2610.28288)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-21
- **一句话贡献**：真实世界远程筛查中，参与者常由社区或社交媒体自招募，标签未经临床核实，直接训练会把噪声固化进模型。作者用注意力、执行功能与记忆三域测评分数，经外部临床阈值、高斯中点与规范 z 分数重建标签，再训练语音文本分类器。基于 720 人、138 小时语音，内部 150 人临床确诊集二分类 macro-F1 由 0.72 升至 0.83，三分类由 0.54 升至 0.66，Pitt、ADReSS、PROCE
- **关键技术点**：现有语音痴呆检测多在样本有限、标签经临床确认的队列上训练，难以扩展；大规模远程采集又普遍存在自报、历史标签未更新、自知力不足等问题。已有工作或沿用继承标签，或只做通用噪声标签学习，未把神经心理学测量作为重建依据，也缺少外部验证。
- **主要指标**：- 内部二分类 macro-F1：0.72 → 0.83（+13%） - 内部三分类 macro-F1：0.54 → 0.66（+12%） - 单题最佳 Q1：0.81 → 0.87；Q5 与全题：0.70/0.72 → 0.83 - Pitt：0.82 → 0.86（+0.04） - ADReSS
- **代码**：https://github.com/Madhurananda/CognoCalib | **Demo**：暂无

---
## [RealComm: Benchmarking and Adapting Audio Deepfake Detection over Real Communication Channels](https://arxiv.org/abs/2610.27459)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-21
- **一句话贡献**：真实通话的采集、设备处理与传输编码会改变语音，使数字域表现优异的检测器失效。作者构建 RealComm 配对数据集：同一句话既有数字源文件，也有真实通话录回版本，覆盖声学/有线注入、手持/免提与通话端降噪。零样本下所有检测器跨域 EER 上升超过 30 个百分点，Teffic-Audio 由 0.00% 升至 37.95%；再以分级波形增强 RealComm-Aug 结合真实通话数据微调，降至 2
- **关键技术点**：现有基准多在数字音频或受控加噪、编解码条件下评测，缺少同一话语的真实通话配对样本，无法回答检测器在实际接听语音上的可靠性。外放、降噪与编码会改变频谱和时长线索，数字域高分并不等于通话域可用。
- **主要指标**：- 数字到通话 EER：WavLM-L 4.64%→40.00%，AASIST 7.50%→40.19%，DF Arena 7.86%→38.77%，Teffic-Audio 0.00%→37.95% - 注入路径 EER（Teffic-Audio）：LtM 16.46%，OtA 手持 41.10%
- **代码**：https://github.com/AmphionTeam/RealComm | **Demo**：同项目仓库

---
## [SMART: Semantic Segment Mapping and Assessment of Recognition Transcripts with Contextual Rubrics](https://arxiv.org/abs/2610.27820)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-21
- **一句话贡献**：WER 对替换、删除、插入等权计费，无法分辨哪个错误真正改变原意；句级语义分数只给整体判断，难以定位具体错误片段。SMART 把 ASR 语义评测形式化为上下文感知的片段级后果判定：用字符级对齐与语言感知边界把参考-假设差异切成连贯片段，再用结构化 rubric 在篇章语境下给每段打上 Consequential 或 Inconsequential 标签并聚合成 SIER，另设无参考纠错分支。与五
- **关键技术点**：下游任务评测只覆盖任务所需信息，无关语义扭曲会漏检；BERTScore、SeMaScore 等句级相似度把多处差异压成一个总分，无法区分改变原意与无害错误；混合或严重度指标虽加权惩罚局部差异，却未判定是否真造成后果。
- **主要指标**：- 后果分类 F1：0.843（准确率 0.925，精确率 0.857，召回率 0.830） - 直接 LLM 判定 F1：0.745（准确率 0.900，精确率 0.764，召回率 0.731） - 去上下文消融 F1：0.822，说明 rubric 本身有效 - 相似度基线 F1：BERTSco
- **代码**：https://github.com/NytePlus/SMART | **Demo**：暂无

---
## [The Impact of Side Information on Voice Privacy](https://arxiv.org/abs/2610.26884)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-21
- **一句话贡献**：现有语音匿名化评测只在信号层面衡量再识别风险，而真实数据常附带地理侧信息，会低估风险。作者用受分布约束的方法构建半合成数据，把 Common Voice v11.0 英文部分（22,024 人）与 2021 年英国普查地理分布对齐，在 Predicate Singling Out 框架下引入"条件参考概率"，分离候选池缩小与声学匹配的贡献。Rutland 案例中 OA+单人家庭孤立概率达 0.71
- **关键技术点**：GDPR 要求按"合理可能使用的所有手段"评估可识别性，语音与侧信息组合会提升风险。但公开语料并非为此设计：VoxCeleb 等需外部重建属性，集中个人信息本身即侵犯隐私；Common Voice 等假名化语料无可关联身份。
- **主要指标**：- 半知情·纯信号：P_obs 0.380，P_ref 0.368，Δ_iso 0.012 - 半知情·MSOA：0.419，Δ_iso 0.052（块 2,582.7） - 半知情·LSOA：0.493，Δ_iso 0.125（块 540.3） - 半知情·OA：0.585，Δ_iso 0.215
- **代码**：https://github.com/Koguili/The-Impact-of-Side-Information-on-Voice-Privacy | **Demo**：暂无

---
## [Why Full-Duplex Speech Models Collapse in Long Conversations](https://arxiv.org/abs/2610.32349)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-26
- **一句话贡献**：全双工语音模型即使聆听也按帧（12.5Hz）每帧生成一个token，数分钟内即耗尽上下文，而现有基准只测单轮或少数轮的轮换、打断能力，长时程稳定性从未被检验。本文提出FD-LHB双赛道基准（CANDOR 40条超长对话受控重放至60分钟、与Gemini语音伙伴闭环交互至20分钟），评测5个全双工模型，发现所有模型均陷入重复、沉默、乱语。机制上诊断出初始化锚点驱逐与自强化重复两种成因，并用免训练的I
- **关键技术点**：全双工系统逐帧持续生成音频与文本token，静音与高频backchannel迅速填满上下文，且自身输出会反哺后续生成；现有Full-Duplex-Bench、FD-Bench等仅评估单轮或少轮的轮换、打断、重叠能力，增长式上下文与滑窗缓存两种设计能否稳定运行几十分钟从未被系统研究。
- **主要指标**：- CANDOR基线（重复/沉默/乱语发生率，40次/系统）：Moshi 65%/100%/100%，PersonaPlex 90%/85%/100%；加IAP+DRP后降至0%/7.5%/0%与2.5%/47.5%/0% - 闭环交互赛道：基线乱语达97.5%-100%、长期沉默70%-87.5%
- **代码**：暂无 | **Demo**：暂无

---
## [Concentrated Causal Influence, Distributed Diagnostic Information: Cognitive Impairment Decisions in Large Audio-Language Models](https://arxiv.org/abs/2610.32061)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-26
- **一句话贡献**：大型音频语言模型（LALM）可从语音评估认知障碍（CI），但其答案既不揭示哪些内部组件控制决策，也不揭示表征中诊断信息的分布。本文提出CI对比神经元（CICN）：在解码器MLP中选取模型自信正确分类的健康（NC）与受损（CI）录音间正激活频率差异最大的前0.5%神经元，并在8个开源LALM、Pitt与PROCESS-2两语料上对尺寸/层级匹配随机掩码和活动匹配对照做消融因果检验。5个合格模型中3个
- **关键技术点**：CI检测的可解释性研究停留在输入层（特征重要性、注意力、SHAP），只能说明预测与哪些输入相关，无法指出产生决策的内部计算；尚无工作在直接处理语音的模型内对CI决策做因果神经元定位，也未检验该控制是否跨语音与文字通道共享。
- **主要指标**：- 消融显著性：24掩码7个双指标过检（q<0.05），四个主掩码逐项log-odds偏移约±0.16–0.26，2000次录音bootstrap中4/4主掩码100%超出全部随机掩码 - 翻转率：Kimi-Audio AT-chat NC掩码翻转88%基线正确NC样本，随机掩码均值16% - 偏置
- **代码**：暂无 | **Demo**：暂无

---
## [Integrate the Reward, Don't Sample It: Window Likelihood for Interruptions and Backchannels in Full-Duplex Speech Models](https://arxiv.org/abs/2610.35581)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-27
- **一句话贡献**：全双工语音模型需在用户打断时让出话轮、在用户仅附和时保持说话。现有做法多用 GRPO 对整个 rollout 的时序奖励采样。作者指出其两个缺陷：二元奖励在全部采样一致时优势为零；单一分数被摊到无关的聆听决策上。为此提出窗口似然 WL，将窗口内少量二元停止决策上的期望奖励闭式积分，并以对数似然最大化。在 HumDial-FDBench 六个开放模型上取得最佳 yield/hold F1，Lyche
- **关键技术点**：打断与附和两类事件相互拉扯：多停会误停附和，少停又不回应打断。现有 RL 后训练把窗口奖励当作黑箱标量采样，难以处理极端窗口，且会把奖励信用扩散到与事件无关的聆听态决策上。
- **主要指标**：- Lychee-FD F1：62.6 → 91.4（GRPO 75.9） - MiniCPM-o F1：27.9 → 89.6（GRPO 76.4） - BayLing F1：32.3 → 85.7（GRPO 崩溃至 9.4） - Freeze-Omni F1：19.7 → 40.5（GRPO 0
- **代码**：暂无 | **Demo**：暂无

---
## [TAC2: Timestamped Audio Captioning as composable functions](https://arxiv.org/abs/2610.36568)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-28
- **一句话贡献**：针对大型音频语言模型自由文本输出缺乏时间grounding与可查询性的问题，提出TAC2：以时间注册IoU匹配融合captioner、说话人分离、声音事件检测三个弱监督teacher，在200万条in-the-wild音频上构建带说话人归属的时间戳声学时间线，用Instruction-Input-Output（IIO）可组合函数格式训练，再由小样本LoRA专家引出重音、情绪等副语言属性并蒸馏为TA
- **关键技术点**：声学表征需锚定物理时间且可查询；LALM自由描述易时间幻觉，前作TAC一次性事件级描述难表达说话人轮次/重叠事件，无法融入转写等先验。
- **主要指标**：- MMSU 81.9（感知77.8/推理86.4），感知超TAC +14.0、超Gemini-3.7 Flash +9.1，近TAC2-E 82.9 - MSU-Bench 82.2（T1 79.2/T2 86.6）超Gemini-3.7 Flash +5.8；MMAR 68.0/MMAU 75.
- **代码**：暂无 | **Demo**：https://swapb94.github.io/tac2-audio-describer/

---
## [InteractionBench: Measuring Timing, Task Accuracy, Whisper and Volume, and Grounding in Real-Time Voice Systems](https://arxiv.org/abs/2611.02430)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-03
- **一句话贡献**：现有实时语音基准通常只测单一维度。本文提出InteractionBench，用同一套录制用户音频与同一评测链路，在七个系统上同时度量对话时序、口头任务准确、耳语与音量、22轮以上长对话的groundedness四个维度，每系统13个场景221题、共1519次评分运行。关键发现：级联系统口头任务最高（38/50）但时序偏弱；没有任何系统在要求窗口内纠正用户语法错误；仅Gemini Live在多数请求
- **关键技术点**：既有全双工基准各自聚焦轮换、指令跟随、副语言控制或记忆的一面，数据、协议与系统互不一致，同一系统的不同维度结果难以对比；托管API如GPT-Live的流式音频无时间戳且省略静音帧，任何时序测量都须先重建其时间线。
- **主要指标**：- 口头任务：级联38/50（76%）最高，托管34–36/50，开源模型仅3–9/50；语法纠正实时打断全系统0/10 - 时序：GPT-Live客户端86%最高，按服务器时钟扣除约1.5s延迟后降为56%；Moshi最低41%；六个全双工系统时序与口头任务Spearman秩相关0.83 - 耳语
- **代码**：https://github.com/avera-labs/InteractionBench | **Demo**：暂无

---
## [Voice-Native LLMs Hear Frustration but Do Not Listen to It](https://arxiv.org/abs/2611.02893)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-03
- **一句话贡献**：用户的挫折既写在词里也藏在语气里，端到端音频大模型（ALLM）本可两者皆闻，但现有评测把"输出没变"直接读作鲁棒，无法区分"听见了才稳住"与"根本没听见"。本文按Brunswik镜头模型把挫折传递拆为表达、感知、利用三链路，在353个任务上交叉挫折措辞与挫折音色构成within-item 2×2设计，用55个音色合成1412条音频发布VoxAffect。8个模型中7个的准确率不受音色影响；7个能检
- **关键技术点**：VoiceBench等评测将扰动下准确率不变等同于鲁棒，VoxParadox等仅在任务外测情绪识别，均未验证被评模型是否感知了刺激，导致鲁棒性与非感知被混淆；且很少有工作在任务音频中独立操纵措辞与音色两通道。
- **主要指标**：- 音色对准确率：8模型效应-2.6至+7.7pp，7模型CI含零；仅MiMo-2.6-Flash显著+7.7pp - 音色感知：中性措辞下BV标注frustrated率0.0–3.1%；表演愤怒命中率7/8模型73–100%，假警报0/96 - 感知灵敏度差：声学0.5–3.4pp vs 词汇41
- **代码**：https://github.com/Astarojth/hear-not-listen | **Demo**：暂无

---
## [VeriSpoof: Beyond Real or Fake with One Audio LLM](https://arxiv.org/abs/2611.04634)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-04
- **一句话贡献**：现有检测模型只能回答"真或假"，而司法取证还需知道由哪个系统生成、两段音频是否同源、结论依据什么证据。本文提出VeriSpoof，一个2.85B参数（仅训练29.7M）的音频语言模型，用一套权重统一深伪检测、生成器/声学模型/声码器归属、录音条件分析、合成区间定位与来源验证五类任务，把每个取证问题写成候选答案句子并按似然差读为分数，同时以可逐条核验的结构化rationale给出证据。在Speech
- **关键技术点**：一个分数只能回答一个问题，来源追溯与成对验证需另训孪生网络；已有音频LLM的解释是教师模型蒸馏的自由文本，既不校验其真实性也不检验决策是否依赖它；且学界未量化ALM瓶颈在编码器表征、特征用法还是LLM。
- **主要指标**：- Speech-DF-Arena pooled/mean EER：Plus 2.14%/1.79%，比次优开源DF-Arena-1B（9.52%）降一半以上，总榜第三（仅次于两个闭源系统）；仅0.38M数据的Base即达4.43% - SpoofRadar pooled EER：Plus 4.04
- **代码**：https://github.com/swagshaw/verispoof | **Demo**：https://huggingface.co/spaces/AustinXiao/VeriSpoof-demo

---
## [Decode Before You Hear: Speculative Listening for Chunk-Interleaved Full-Duplex Speech Language Models](https://arxiv.org/abs/2611.06982)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-06
- **一句话贡献**：Chunk 交错的端到端全双工语音大模型以固定时长 chunk 为硬deadline，listen chunk 有 70–89% 算力空闲，而 speak 与工具调用 chunk 需串行生成，导致响应与工具调用严重滞后。作者发现两个性质：下一个音频 chunk 在 95.3% 情况下不改变输出，且 88% 的变化始于首个 token，据此提出免训练、无损的 Speculative Listenin
- **关键技术点**：Chunk 交错全双工模型把流式对话切成固定时长（1s）chunk，音频按实时到达，chunk 时长即硬 deadline；负载严重不对称：listen chunk 空闲窗口占 70–89%，而工具调用需数十次串行前向、音频到达后 1.8–2.6s 才完成、全部超时；AR 解码使响应起始额外延迟 417–1089ms。现有无损投机解码与 PredGen 等方案均未利用端到端模型的 idle 窗口。
- **主要指标**：- speak chunk 平均加速 2.6–2.8 倍，工具调用最高 23.41 倍；基线 PLD/Token Recycling/Lookahead 仅 0.96–1.23 倍 - #MAT 2.15–2.63（基线 1.01–1.23）；65–128 token 输出 AR 需 73.6 次前
- **代码**：暂无（承诺释出 TickTock-Bench 会话清单与评测脚本，未附链接） | **Demo**：暂无

---
## [Task-adaptive anonymisation enables privacy-preserving sharing of clinical speech data](https://arxiv.org/abs/2611.11273)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-08
- **一句话贡献**：临床语音既是数字生物标志又双重泄露隐私（声纹+所说内容），而不同病的评估依赖不同语音特性——固定匿名化流程顾此失彼。CASA 把匿名化变成任务引导的优化：LLM 控制体接收自然语言任务描述+隐私-效用要求，自主规划"声纹方法×内容脱敏"策略组合，通过递归自改进（RSI）按任务反馈迭代调整参数并将成败经验写入跨任务记忆。在 5 语言、11 个数据集 14 个临床任务（抑郁/自杀风险/AD/PD/言语
- **关键技术点**：通用 VoicePrivacy 类方法压制声纹同时毁掉临床相关特征；疾病专用方案互不兼容。实证发现不同匿名方法对不同疾病的影响方向不一致（声障碍对 Resyn/Neural VC 极敏感，精神/认知任务耐受高）——不存在一劳永逸。
- **主要指标**：- 联合达标率：CASA 14/14 vs 最强固定方法 8/14 vs SecureSpeech 4/14；ΔBACC 全任务优于 SecureSpeech - 敏感内容定位：F1 0.861 vs SecureSpeech-NER 0.570（Crisis热线）、0.914 vs 0.343（P
- **代码**：https://github.com/JaderOx/AnonymiseAgent | **Demo**：暂无

---
## [Improving Large Audio-Language Model Embedding Baselines for Instruction-Aware Speech Retrieval](https://arxiv.org/abs/2611.09122)

- **方向**：语音大模型（语音检索 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-09
- **一句话贡献**：本论文关注指令感知的语音检索：仅凭语音查询难以判定检索目标，需自然文本指令指定说话内容、说话人、风格等属性要求。作者提出 IRIS-Embed，以对比训练与指令感知音频层加权，将大型音频语言模型（Qwen2.5-Omni-3B 与 Gemma-4-E2B-it）适配为嵌入模型，并构建约 900K 真实与合成训练样本。在 INSPIRE 基准上，最佳模型宏平均 Recall@50 达 62.92%，
- **关键技术点**：既有语音检索只依赖查询内容难以判断真实意图，且通用文本嵌入与级联 ASR、字幕加检索方案无法兼顾音频层属性。原始 LALM 直接作嵌入时，不同检索任务偏好的音频编码器层不同，单用最终层会限制说话人与风格匹配。
- **主要指标**：- 主基准宏平均 Recall@50：Qwen2.5-Omni-3B 62.92%、Gemma-4-E2B-it 47.41% - 最强基线 ECAPA-TDNN 45.15%；对应未训练基线分别为 16.27% 与 8.91% - VCTK Recall@50：Qwen2.5 版 85.00%；仅
- **代码**：https://github.com/lca0503/IRIS | **Demo**：暂无

---
## [AudioSphere: Towards Self-Supervised Spatial Audio Representation Models](https://arxiv.org/abs/2611.09275)

- **方向**：语音前端（空间音频自监督表征） | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-09
- **一句话贡献**：当前音频表征模型几乎全部基于单通道信号，对空间结构"失明"；而空间音频模型（BAT、ELSA）依赖 clip 级监督，无法支撑帧级 SELD 任务。本文提出 AudioSphere——在一级 Ambisonics 录音上训练的多通道掩码自编码器，通过同时掩蔽频谱 patch 与强度向量的 tube masking，联合重建 log-mel 谱与方向线索，首次实现冻结骨干上的真实世界 SELD。在 
- **关键技术点**：单通道 SSL 模型（BEATs、MW-MAE 等）无法定位声源且解析复杂声景能力受限；空间音频模型受限于合成标签监督与 clip 级目标，学不到帧级分辨率表征，且绑定特定麦克风几何、难以迁移。
- **主要指标**：- HEAR 聚合：83.2±0.1，超过 Dasheng（82.8，其数据多 56 倍）与 MW-MAE（80.0），空间能力"零成本" - TAU-2019 冻结探测：ER 0.28 / F 84.6 / LE 14.1°，优于监督基线 SELDNet（0.34/79.9/28.5°）及 BAT
- **代码**：https://github.com/labhamlet/AudioSphere | **Demo**：https://huggingface.co/labhamlet

---
## [Any Channel Count, One Token Stream: Incorporating Spatial Audio Understanding and Reasoning into Large Audio-Language Models](https://arxiv.org/abs/2611.18112)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-16
- **一句话贡献**：现有大型音频语言模型为求输入稳定，普遍把多通道录音压成单通道内容，通道间相位差携带的方向、距离与运动信息被丢弃。本文提出 SpheraAudio：支持任意通道数（单通道、立体声、FOA、高阶 Ambisonics、标定麦克风阵列）输入的 4B 模型，空间编码器从多通道复数谱提取空间线索，生成与音频 token 按时序对齐交错的空间 token，并以 SMRoPE 显式编码配对 token 的时间对
- **关键技术点**：主流 LALM（如 Qwen3-Omni）只消费单通道 log-mel 输入，方向、距离、运动信息随通道间相位差被丢弃；已有空间音频扩展要么绑定双耳或 FOA 固定格式，要么把空间 token 前置拼接、靠微调隐式学习时间对应，且多为 LoRA 适配，未考察空间适配对通用音频能力的影响。
- **主要指标**：- SpheraQA 全答对率：60.18%，超 Spatial-Omni-7B（41.65%）18.53pp；仅收单通道 W 的 Gemini 3.1 Pro 为 42.73% - SO-Bench：66.94%（基线 64.61%）；TWNM：71.70%（+25.5pp） - 坐标 35.91
- **代码**：暂无（论文承诺开源代码与 SpheraQA 基准） | **Demo**：暂无

---
## [Voice Agents: From Auditory Intelligence to Auditory Agency](https://arxiv.org/abs/2611.29465)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-24
- **一句话贡献**：语音智能体正把流式语音、持久记忆、推理与工具执行整合进同一运行时，语音因此具备改变数字或物理状态的后果性，组件指标已无法刻画系统实际行为。本综述提出听觉智能与听觉Agency两个概念及统一框架：承诺边界刻画可修正语音证据转化为持久状态或可执行请求的位置，能动性闭环沿观察、验证、恢复补偿与结果沟通追踪授权动作。对744篇文献的梳理给出一致结论：整合进展快于端到端观测，代表性具身基准现实条件下pass
- **关键技术点**：现有评估以单能力口径进行，而增量语义理解会在话轮未完成时提前触发推理与工具准备，造成过早承诺、越权执行与虚假成功报告；社区缺少区分"听得准"与"做对了"、并把评测证据对齐到agency声明的系统级框架。
- **主要指标**：- DuplexSLA：900确定性工具案例85.56%@0.648s（级联91.33%@2.77s） - Full-Duplex-Bench v3：最优实时模型工具选择pass@1仅0.600、抢话率96%、任务延时6.89s - grounded服务基准：音频原生系统clean条件pass@1 
- **代码**：暂无 | **Demo**：暂无

---
## [MOZAIC: An Audio-Video Deepfake Benchmark for Telling What Is Fake](https://arxiv.org/abs/2611.31301)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-25
- **一句话贡献**：现有音视频深伪基准多只问"真假"，无法度量检测器依赖画面、声音还是编码痕迹。本文提出配对基准MOZAIC：VoxCeleb2的1000身份15014组源对，每组发布真假视频×音频四组合共137745条片段，伪造覆盖FaceFusion换脸、Wan2.2整帧生成与Seed-VC变声，另设BigVGAN声码对照与四个任务。评测显示最佳MLLM四分类仅35.6%，纯声音伪造检出率只有7.5%；PE-AV
- **关键技术点**：以往基准为二分类标签，假音频常由TTS生成并连带改变时序与唇动；每条片段的多模态真假组合、身份核验任务均付阙如，总体精度无法归因到具体模态线索。
- **主要指标**：- T1：最佳MLLM Gemini 3.1 Pro仅35.6%（随机25%）；视频伪造检出43.6%对声音伪造7.5% - 训练检测器：PE-AV T1 98.4%、DFD-HR T2 99.9%，较零样本最佳高约63个百分点 - 留出泛化：FaceFusion不参与训练时最佳检测器降至78.3%
- **代码**：https://github.com/VectorInstitute/mozaic | **Demo**：https://vectorinstitute.github.io/mozaic/

---
## [What Words Cannot Carry: Paralinguistic Listening Notes for On-Policy Speech Language Model Distillation](https://arxiv.org/abs/2612.01296)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-02
- **一句话贡献**：针对语音大模型在线蒸馏中纯文本教师抹除副语言信息的问题——同转写不同演绎下教师给出同一目标分布，论文证明这会系统性惩罚学生回复与音频的条件互信息 I(Y;A|T)。作者提出 SN-OPD：先让 SLM 学会生成描述声音演绎的"倾听笔记"，再让师生共享该笔记做反向KL蒸馏。EchoMind-Human Level-2 上 7B 由 65.87% 升至 69.70%（p=0.0014）；金笔记对照显示
- **关键技术点**：X-OPD、CORD 等在线蒸馏以文本教师给学生反馈，但教师看不到哭泣、耳语等演绎差异，论文从 reverse-KL 期望损失分解出 I(Y;A|T) 惩罚项，说明无声学信息访问的教师会主动侵蚀学生已有的副语言能力。
- **主要指标**：- Level-2 准确率：7B 65.87%→69.70%、30B→74.13%，回复更新数仅为 X3-OPD（67.13%/71.93%）的一半。 - 金笔记对照：纯文本教师 75.30%→67.77%，共享笔记→78.10%。 - MMSU 零样本：7B 59.52%→62.45%，情感推理单
- **代码**：暂无 | **Demo**：暂无

---
## [Query-Oriented and Reasoning-Aware Perception for Versatile Speech Understanding](https://arxiv.org/abs/2612.01740)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-02
- **一句话贡献**：针对现有语音大模型中感知与推理隐式纠缠、以及显式感知模块生成与查询无关的通用描述而丢失任务证据的问题，本文提出PERE框架：可训练的Perceiver（由Qwen2.5-Omni-7B初始化）针对当前查询从六维感知体系中选取相关方面并生成推理感知的结构化描述，再由冻结的现成LLM作为Reasoner完成下游推理。Perceiver经双目标SFT与所提QRPO强化学习两阶段训练，以Reasoner答
- **关键技术点**：多数SLM端到端生成答案，无法检视模型究竟捕捉了哪些声学证据；少数引入独立caption模块的工作生成的描述与查询无关，常漏掉推理所需信息。核心洞察是"应感知什么由推理所需信息决定"，此前语音领域无人桥接该缺口。
- **主要指标**：- MMAU Test-mini准确率74.47%，较Qwen2.5-Omni-7B基线(70.57%)提升3.9个百分点；MMAR 64.93%超最强基线EvA(63.01)；MMSU平均63.16%。 - Perceiver-blind设定（Perceiver不可见选项）下MMAU 65.47%
- **代码**：暂无 | **Demo**：暂无

---
## [Heard but Not Spoken: Locating and Mitigating the Paralinguistic Bottleneck in Spoken Language Models](https://arxiv.org/abs/2612.05670)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-04
- **一句话贡献**：Spoken LM 在语音对话中常"听得懂却说不恰当"。本文把该失败拆解为感知、决策、实现三个环节，诊断出副语言信息在隐层可线性解码（第24层 macro AUC 0.798–0.991），但在语音生成末层坍缩、提示引导也无法修复，即瓶颈在"实现"。据此提出 Warning-Elicited DPO：用行为警示提示激化模型自身更优回复作为偏好对训练 Step-Audio2-mini，单轮推理即在 
- **关键技术点**：现有 SLM 具备副语言感知能力，但生成响应时内容与语气均欠适配；此前工作未定位失败发生在哪个功能环节，也未区分"决策"与"实现"各自的缺陷，导致提示与训练手段收效有限。
- **主要指标**：- SpeechParaling-Bench 总胜率：WE-DPO(Mixed) 58.1%，对比 Base 37.0%、最强 +Warn+Plan 提示 52.1%（+6.0） - EchoMind 总胜率：53.6% vs Base 33.2%；WE-SFT 41.4%、WE-OPSD 40.5
- **代码**：暂无 | **Demo**：暂无

---
## [Fast Training, Faster Inference: Mask-Driven Multi-Token Prediction for Speech LLMs](https://arxiv.org/abs/2612.06192)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-04
- **一句话贡献**：语音大模型的自回归解码逐 token 生成，推理延迟高；已有 MTP 方案（TiDAR、YLKF）需把训练序列扩为 2×/N+1×，训练开销大且推理依赖草稿-验证两阶段。本文提出 MSMTP：训练时把连续 N 个语音 token 原位替换为 mask token，序列长度保持 1×；推理时丢弃辅助头，仅用原生输出头对末尾追加的 K 个 mask 探针并行预测并直接提交至多 K+1 个 token，
- **关键技术点**：语音 codec token 序列长，AR 解码是 SLM 交互延迟主瓶颈；现有扩散式或扩展式 MTP 要么改写序列结构、抬高训练成本，要么仍需额外验证前向，收益被抵消。
- **主要指标**：- 训练效率：VocalNet-8B 4 轮 116.04 GPU 小时，较 TiDAR 省 28%、较 YLKF 省 75%，且 WER 最低（2.816% vs 3.012%/3.285%） - 端到端加速：K=2 时 CosyVoice 2 英文 1.71×、中文 1.77×，CosyVoic
- **代码**：暂无 | **Demo**：暂无

---
## [Right for the Wrong Reasons: Trivial Shortcuts in Audio Deepfake Datasets](https://arxiv.org/abs/2612.07089)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-12-07
- **一句话贡献**：音频深度伪造检测模型在公开数据集上指标虚高，根源可能不在合成语音建模，而在数据采集偏差。本文对20个主流深伪语料（约290万文件）按时长、静音、响度、内容、性别五类平凡特征做系统审计，发现15个语料仅凭单一捷径特征即可达EER≤35%（最低2.9%）。对三个学术检测器与一个商用系统的截断探针进一步证实模型确实依赖捷径：真语音截短至1秒后，域外误判率最高达100%，商用系统误报率从2.1%升至20.
- **关键技术点**：现有检测研究几乎不质疑基准数据本身：语料中真伪音频因录制与拼接管线不同，在时长、静音、响度上存在系统性差异，模型可能靠这些表面线索"答对但理由错了"，使跨库评测失去意义。
- **主要指标**：- 单特征EER：MLAAD+M-AILABS静音2.9%、SONAR内容9.0%、FakeOrReal时长16.1%、内容9.6% - 多特征组合逻辑回归：SONAR 4.2%、FakeOrReal 6.7%、DSD-Corpus 9.9%，四个语料不依赖任何合成痕迹特征即被破解 - 域外1秒截断
- **代码**：暂无 | **Demo**：暂无

---
## [Cloak: Acoustic Jailbreak Beats Test-Time Defenses in Large Audio-Language Models](https://arxiv.org/abs/2612.10316)

- **方向**：语音大模型（音频 LLM 安全） | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-08
- **一句话贡献**：现有白盒声学越狱（AdvWave、TAGO）在无防御模型上成功率很高，但叠加测试时防御后大幅失效，未防御 ASR 的相近掩盖了受防鲁棒性的差异。本文提出 Behavioral Acoustic Cloak：在目标续写交叉熵损失外加入行为损失，沿读出层"拒绝均值指向顺从均值"的方向把隐表征推入顺从区域，并以 sign-PGD 在 log-Mel 域优化全局扰动。四种防御下其在 Qwen2-Audio
- **关键技术点**：社区已有转向、特征去噪、prefill 修正、安全提示等测试时防御，但既有攻击只在未防御模型上优化目标文本似然，其扰动能否在叠加未知防御后仍然有效尚未被系统评估，鲁棒性评测协议存在盲区。
- **主要指标**：- 未防御 ASR：Cloak(log-Mel) 为 98.1%（Qwen2-Audio）、96.7%（Kimi-Audio）、87.1%（Qwen2.5-Omni） - 受防平均 ASR：64.5% | 79.4% | 40.1%，较最强基线分别提升 +21.9pp、+42.2pp、+11.4pp
- **代码**：https://github.com/snooow1029/cloak | **Demo**：暂无

---
## [SONATINE: Spatial Audio Understanding via Tool-Integrated Reasoning in Audio LLMs](https://arxiv.org/abs/2612.10637)

- **方向**：语音大模型（空间音频理解 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-08
- **一句话贡献**：Audio LLM通常只接受单声道输入，无法利用声道间空间线索，而把密集多声道特征直接内化进模型又会损害通用听觉能力。SONATINE将空间测量"外化"：LLM仅通过原生接口听取FOA的W全向声道做语义推理，自行决定时间窗口并调用信号处理工具完成测向、测距等任务。论文构建SONATINE-15k工具调用轨迹数据集，经SFT+GRPO训练后，7B模型在SO-Bench综合得分60.65%，超过内化基
- **关键技术点**：现有空间音频LLM把一阶Ambisonics多声道特征内化进模型，需要海量空间QA标注，且在声源重叠、录音格式更换时泛化脆弱，同时牺牲通用音频理解。
- **主要指标**：- SO-Bench综合：SONATINE 7B(SFT+GRPO) 60.65% vs Spatial-Omni-7B 57.47%，高3.18点；30B版60.78%；空间QA用量约为其1/52 - 直接估计强重叠子集：61.60% vs Spatial-Omni 52.53%，领先9.07点；
- **代码**：暂无 | **Demo**：暂无

---
## [SkyAudio-V1: Full-Scene Audio Understanding, Generation, and Editing](https://arxiv.org/abs/2612.11830)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-09
- **一句话贡献**：该工作针对现有音频模型在语音、音乐、音效与混合场景上理解、生成、编辑能力割裂且缺乏系统编辑基准的问题，提出统一模型SkyAudio-V1。其核心是任务感知的连续音频tokenizer与基于Transfusion的MoE混合Transformer骨干，支持400余种语言与26种中文方言、3秒至5分钟生成及70余类编辑任务，并发布SkyAudio-EditBench。实验中Seed-TTS合成平均错误
- **关键技术点**：现有音频系统多为单任务专家，语音、音乐、音效分开建模，难以在混合场景中联合完成理解、生成与局部编辑，且缺少覆盖单/多音频、多域的公开编辑基准。
- **主要指标**：- 合成：Seed-TTS英文WER 0.66%、中文CER 0.46%，均值0.56%超ElevenLabs v4；克隆SIM 79.75居首。 - 指令控制：APS 98.97%、DSD 98.72%最佳；语速控制误差0.385%（次优3.310%）。 - 编辑：音效删除FD 6.886/CLA
- **代码**：https://github.com/SkyworkAI/SkyAudio-V1 | **Demo**：https://github.com/SkyworkAI/SkyAudio-V1

---
## [Speak Early, Commit Late: An Anchor-Producer Architecture for Thinking While Speaking in a Full-Duplex Voice Model](https://arxiv.org/abs/2612.12517)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-09
- **一句话贡献**：全双工语音系统存在响应速度与推理准确率的矛盾：立即作答在语音推理题上接近随机猜，先思考再开口则产生超过5秒的静默。本文借鉴新闻主播与幕后制片的分工，让单个27B模型同时承担轮次裁判、EP（私有推理器）与Anchor（播报者）三个角色，核心是承诺策略：在EP支持前禁止Anchor说出结论或数字。在Big Bench Audio上口语正确率从52.7%升至97.6%，撤回率从11.6%降至2.2%，首
- **关键技术点**：用户期望约1秒内回应，推理型问题需数秒计算；直接作答仅52.7%接近瞎猜，先思考则首声推迟5.58秒。核心问题是：推理出结论前，播报者能说什么。
- **主要指标**：- BBA口语正确率97.6%（直接作答52.7%，先思考98.1%但首声5.58s），本系统首声1.22s - 承诺策略单独带来+14.5个百分点（83.1%→97.6%），撤回率11.6%→2.2%，代价仅0.34s - BBH 68.0→88.5、MMSU 59.2→82.3；IFEval回退
- **代码**：https://github.com/adventists-ai/sophon-realtime | **Demo**：暂无

---
## [AmphionLive: An Open-Source Full-Duplex Voice Interaction Agent](https://arxiv.org/abs/2612.13684)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-09
- **一句话贡献**：全双工语音智能体需同时处理轮流、打断、跟随语与旁侧对话，并把复杂任务异步委派给文本后端，而现有开源系统缺数据缺配方。AmphionLive 开源了 5.58 万小时多语种双通道语料 EmiliaDuplex、运行于 80ms 帧时钟的 Thinker-Talker 双工前端（1.7B/4B/9B）及可接入编码 CLI 的实时 harness。AmphionLive-9B 在 FDB v1.0 达 
- **关键技术点**：级联半双工管线无法处理打断与跟随语；Moshi 等端到端模型易提前抢话（及时接话率仅 44.5%）；语音-文本混合输入与异步委派此前无公开语料与方案支撑。
- **主要指标**：- 轮流：及时接话率 97.5%、抢话率 4.2%、轮次延迟 1.00s（Moshi 为 44.5%/84.9%/0.44s） - 重叠：打断响应率 88.0%（0.6B→9B 由 61% 提升）、停止延迟 0.99s、跟随语续说率 92.9% 且零误响应 - 工具调用：FDB v3 Pass@1 
- **代码**：https://github.com/AmphionTeam/AmphionLive | **Demo**：https://amphionlive.github.io

---
## [X-Live: Concurrent Speaking and Acting in Real-Time Voice Agents](https://arxiv.org/abs/2612.14829)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：实时语音智能体需要在长时后台任务执行期间维持自然对话，现有"前端-后端"双智能体架构仍把对话与工具控制塞进单条自回归流，产生相互干扰。X-Live 提出动作门控双分支前端模型 X-Live Dual：在冻结的共享语义主干上，由 Action Gate 预测动作类别注入动作嵌入，对话分支与工具分支并行解码；配合异步任务运行时与后端 agent 构成全双工系统，并发布 100 集流的 AsyncVoi
- **关键技术点**：现有语音智能体框架虽把长任务委托给后端 agent，但前端模型仍在单一生成流内交替产出对话文本与结构化工具调用，二者争抢解码带宽导致对话延迟上升与语义错位；缺乏对"边说边做"这一并发行为的显式建模与评测基准。
- **主要指标**：- FDB-v3：X-Live Dual Pass@1 0.600、ToolSel 0.887、Take-turn 100%、打断率 7.0%（基座为 8.0%） - 关键对比：Pass@1 0.600 持平 GPT-Realtime（0.600）、超 Gemini Live 3.1（0.540）；
- **代码**：https://hengtaowu.github.io/xlive | **Demo**：https://hengtaowu.github.io/xlive

---
## [DuplexWorld-Omni: Live benchmarking of full-duplex audio-visual agents on everyday tasks](https://arxiv.org/abs/2612.14354)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：针对现有评测无法同时覆盖实时音视频流、全双工语音对话与可响应环境的缺口，本文提出 DuplexWorld-Omni：5 个仿真环境（计算机使用、智能家居、Minecraft、步行导航、车载）中 360 个三阶段任务、每任务注入 3 类音视频线索，由 VAP 声学轮次策略与 TTS 模拟用户驱动在线评测。作者以 1133 小时评测 9 个系统：最强音视频系统（闭源级联）三阶段全完成率仅 31.7%，
- **关键技术点**：个人 AI 助理需同时感知环境、采取行动并维持对话，但现有基准各有盲区：FDB、τ-Voice 等全双工语音基准无视觉输入与可作用环境；OmniMMI、VideoFDB 重放录制流，模型响应无法改变其后续观察；OSWorld 有闭环环境却无语音用户。三者的在线组合此前完全缺失。
- **主要指标**：- 三阶段全任务完成率：最高为闭源级联 31.7%、GPT Live 1 30.1%；开源全双工 Gander/Venus/DuplexOmni 仅 1.7%/0.0%/1.8% - 线索处理：用户语音线索最佳 49.0%（闭源级联）、正面视觉线索最佳 32.6%，而纯视觉文本系统达 59.6%，说
- **代码**：https://github.com/duplexworld/duplexworld-benchmark | **Demo**：https://duplexworld.github.io/omni

---
## [Target-Conditioned Spatial Audio Reasoning in Multi-Event Scenes](https://arxiv.org/abs/2612.14905)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：针对大型音频语言模型（LALM）在多事件双耳混合声中无法对"文本指定的目标事件"做空间推理的问题，本文提出目标条件空间音频推理范式，构建首个双耳空间问答基准 TC-SpARQ（4.4万场景、约6.9万条QA，含12类问题、25%缺失事件拒答查询与3干扰留出测试集），并提出 SMOSS-Audio：在 MOSS-Audio-4B 底座外挂10.55M参数的事件条件空间编码器，帧级估计目标声的活动/方
- **关键技术点**：现有 LALM 普遍采用单声道编码器，表征不保留 ITD/ILD 等双耳线索；已有空间音频编码器多假设固定声源数、只做场景级全源理解；目标条件定位工作也只覆盖方位，未扩展到方向、距离、仰角与运动轨迹的完整空间 QA，且几乎不评估"目标不存在"时的拒答能力。
- **主要指标**：- 宏准确率：SMOSS-Audio 静态64.70% / 动态62.77%，对比 BAT+tuning 52.00/55.29、MOSS+LoRA 42.96/42.52、原始 MOSS-Audio 21.40 - 分项增益：Dir8 +25.52pp、仰角 +21.87pp、深度运动 D-Mot
- **代码**：https://github.com/jackykj/TC-SpARQ | **Demo**：暂无

---
## [Tracing Shortcut Cues from Corpus to Decision in Speech Deepfake Detection: Usable Information and Interventions](https://arxiv.org/abs/2612.15342)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：语音反欺骗检测器普遍依赖边界静音等非语音捷径，但既有语料库级与检测器级研究都只检查"存储文件"，忽视了训练管线对线索的改造。本文将录音建模为统一生成图，用交付算子描述各阶段对线索的保留/擦除/重编码，以 V-usable information（bits）和配对干预沿"语料→交付→决策"全链追踪捷径。基于 XLS-R-300M+AASIST 的三臂实验显示：原生交付下六个检测器 dev EER 仅
- **关键技术点**：检测器在跨语料、跨信道和未见合成系统上精度骤降，根源是主流基准中 bonafide 与 synthetic 的信道与制备属性系统性不同。现有证据来自比较存储文件的 corpus studies 和人工增删非语音的 detector studies，但检测器从不直接学习存储文件——加窗、重复、截断、标准化等交付步骤会保留、擦除或重编码线索，"文件所含、训练所交付、评估所探测"是三个不同的线索集合，此前无方法沿该链追踪。
- **主要指标**：- 原生交付 dev EER：0.04–1%（六检测器全部），但 ρ₋ 下 3 个种子翻转 97–99% bonafide 试验（−6.5~−8.1 bits） - 测试 EER：D₊ 在 ASV19/2021c/MLAAD 为 0.2±0.0/5.0±1.7/23±2.8%，D₋ 在方向保持集升至
- **代码**：暂无 | **Demo**：暂无

---
## [WaveRL: Reinforcement Learning for Expressive Speech Distillation in Large Audio Language Models](https://arxiv.org/abs/2612.18324)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-14
- **一句话贡献**：语音大模型在声学表现力上落后于专用TTS，而传统token级在线蒸馏要求师生共享语音词表，异构tokenizer间无法直接匹配输出分布。本文提出WaveRL：以波形为公共接口，让学生模型生成语音波形、经教师tokenizer重编码后，用教师的条件对数似然作为声学奖励，配合语义评审奖励与五项质量惩罚，通过GRPO把表达性蒸馏进LALM。在Fun-Audio-Chat-8B与StepAudio2-mi
- **关键技术点**：LALM语音输出的情感与风格控制不及专用TTS；token级在线蒸馏要求师生表示兼容，而不同语音tokenizer在序列长度、codebook结构与时间分辨率上差异巨大，无法直接匹配输出分布。
- **主要指标**：- VStyle Overall：Fun-Audio-Chat-8B达4.14（Base 3.82，+8.4%），StepAudio2-mini达3.49（Base 3.20，+9.1%） - EchoMind VES：4.34（+5.6%）与4.23（+4.4%）；EmoAlign 42.48，S
- **代码**：暂无 | **Demo**：https://mm-speech.github.io/WaveRL/

---
## [Bridge-Duplex: Bridging Semantic and Generative Streams for Full-Duplex Speech-to-Speech Dialogue](https://arxiv.org/abs/2612.23558)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-15
- **一句话贡献**：针对全双工语音对话中语义状态难以跨轮次持久维护并有效指导连续生成的问题，本文提出 Bridge-Duplex：在共享因果时间轴上并行运行语义流与生成流，通过桥接注意力（Bridge Attention）让生成流检索持久语义记忆，并以 Dialogue NextLat 正则化语义状态演化。进一步提出受 MiniMax 稀疏注意力启发的选择性桥接注意力，在几乎不损失性能的前提下降低推理开销。在 MTR
- **关键技术点**：级联管线（ASR→LLM→TTS）存在组件级延迟且丢失副语言信息，端到端全双工模型在知识密集与复杂推理上仍落后文本 LLM；现有语义增强方法未解决对话级语义状态如何跨轮持久、如何持续影响生成、如何随交互演化三个问题。
- **主要指标**：- MTR-DB 对话质量：BD(F-Actor) 3.03、BD(Moshi) 3.01，对比 F-Actor 2.73、Moshi 1.99（+0.30/+1.02） - MTR-DB 上下文一致性：BD(Moshi) 4.34 vs Moshi 2.64（+1.70）；BD(F-Actor) 
- **代码**：暂无 | **Demo**：https://anonymous77077.github.io/Bridge-Duplex_Demo/

---
## [How Synthetic Sounds Steer Chain-of-Thought in Large Audio-Language Models](https://arxiv.org/abs/2612.25904)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-17
- **一句话贡献**：本文发现非语音音频并非只会干扰大音频语言模型（LALM），而是可以双向引导其显式推理：在10个开源LALM上，1秒静音常抑制思维链（CoT）输出，而选定的1秒合成音无需任何文本指令即可恢复甚至增强CoT。机制分析表明有效声音沿文本"逐步思考"指令所诱发的隐层方向移动末位prompt表示，且效应主要由首输出token介导。基于该方向，作者用免梯度CMA-ES演化搜索合成出稳定诱发CoT的声音，最优设
- **关键技术点**：既有研究把非语音音频输入视为LALM的纯破坏性失败模式，认为其只会削弱推理；同时文本CoT指令的效果已被广泛证实，但音频模态能否充当推理控制信号尚无人系统验证，缺乏行为与内部表征层面的因果证据。
- **主要指标**：- CoT率提升（held-out）：选定声音较静音在10/12设置显著提升，最大+22.96点（Qwen3-Omni P1，recede_band1500_s0），其次+21.96（Gemma-4-12B am_1000_32）、+17.12（Qwen2.5-Omni） - 准确率提升：7/12设
- **代码**：暂无 | **Demo**：暂无

---
## [Internalizing the Unspoken: Test-Time Self-Distillation for Implicit Response Control in Speech Language Models](https://arxiv.org/abs/2612.25816)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-17
- **一句话贡献**：针对语音大模型（SLM）在多轮口语对话中难以追踪用户未明说的隐性状态（漂移的情绪、变化的韵律、早期偏好）的问题，本文提出SOFT：一种无标签的测试时自蒸馏框架，把会话状态"内化"到0.08M–0.13M的快权重中——冻结教师读全历史，短窗口学生通过匹配教师分布学习，学生生成的回复回写历史形成自增强循环。在Qwen3-Omni与MiMo-Audio两个backbone上，SOFT在情绪、韵律、长程偏
- **关键技术点**：现有SLM依赖上下文窗口承载会话历史，长对话中未被复述的副语言线索与隐性偏好会随上下文膨胀而稀释；文本摘要式"记忆"（Memo）丢失韵律信息，而全上下文解码成本高且并非最优——缺乏一种无需标注、能把隐性状态持久化进模型参数的机制。
- **主要指标**：- 情绪控制（DeepSeek-V4-Flash评审）：SOFT 3.55 vs 全上下文3.27（+0.28）、短窗3.15；人类评审3.64 vs 3.43 - 韵律控制：DeepSeek 3.93 vs 3.78；人类3.86 vs 3.64 - 软偏好控制：人类3.04 vs 全上下文2.1
- **代码**：https://github.com/JensenYX/SOFT | **Demo**：暂无

---
## [Project Alicization Technical Report: Building ALICE, a Modular Full-Duplex AI Companion with Long-Term Memory and Expressive Speech](https://arxiv.org/abs/2612.28911)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-18
- **一句话贡献**：ALICE针对全双工语音代理既要亚秒级打断响应、又要秒级推理与工具调用的核心矛盾，提出一个模块化级联语音运行时：用单一epoch索引控制器把"投机起草"与"承诺提交"解耦，并行协调全双工语音核心、语音代理、长期记忆与表现力TTS四大模块。结果显示：FDB v1.5打断响应90.5%、FDB v3不流利工具pass@1达72.0%、FDB v2对话均分4.212/5，应答轮首音频p50仅0.589s
- **关键技术点**：端到端紧凑模型（Moshi、PersonaPlex）能以0.17–0.27s开口起话，但推理与工具能力弱（BBA仅4.4–19.1%）；朴素级联保留语言智能，却因阻塞式工具调用卡死播放、固定静音计时器误切犹豫、背景人声触发虚假轮次。句中修正、附和语与非指向性语音要求更细粒度的轮流控制，长期陪伴还需按人格隔离的记忆与稳定可控的声音。
- **主要指标**：- FDB v1.5打断响应90.5%、附和续播98.0%，应答轮首音频0.589s p50/0.595s p90 - FDB v3工具pass@1 72.0%、Tool F1 94.1%；FDB v2对话均分4.212/5（官方Gemini-2.5-Flash评审） - 关键对比：pass@1超T
- **代码**：https://github.com/kkcc-1/Alicization | **Demo**：暂无（模型权重见 https://huggingface.co/kkcc-x/Alice-Live ）

---
## [DuplexKV: Understanding and Learning KV Cache Eviction in Full-Duplex Speech Models](https://arxiv.org/abs/2612.29415)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-18
- **一句话贡献**：全双工模型每帧都为双方音频写KV缓存，显存随时长线性增长，而既有驱逐只看新近度与注意力，忽视内容与声道。本文在两个主干MiniCPM-o 4.5与Raon-SpeechChat上分析，发现轮控token丢失代价最高、next-token损失对回复劣化失明；提出轻量L0-Gate（8193参数）在预算下与主干联合训练，推理融合gate、注意力与新近度，并以裁判判决微调（JET）。DuplexKV+J
- **关键技术点**：商用服务只能靠滑窗或截旧限定缓存，而全双工缓存每帧含静默都追加KV，长会话需有界。现有判据源自文本LLM，刻画不了双声道交错缓存中内容与声道的代价差异；训练损失也对"仍抢轮但回复丢内容"不敏感。
- **主要指标**：- FDB judge score：MiniCPM M=32时DuplexKV+JET 4.46（TOR=1.00），超最强基线AudioKV 4.28与Full KV 4.03；M=64得4.44（TrimKV 4.35） - Raon：M=32时+JET 3.90（TOR 0.98），3.78的
- **代码**：https://github.com/jungwon-choi/DuplexKV | **Demo**：暂无

---
## [Streaming Contextual Biasing for On-Device Speech LLMs](https://arxiv.org/abs/2612.27663)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-18
- **一句话贡献**：本文解决基于提示的上下文偏置依赖长实体列表时模型太大、解码太慢，无法部署到可穿戴设备的问题。作者在一个417M参数的流式语音LLM上并行推进精度与效率：精度侧先用"真实体+大量干扰项"混合列表做偏置SFT，再用偏置感知RL奖励写对列表项、惩罚错误插入；效率侧用批次共享列表、掩码列表注意力（列表仅对14层中的4层可见）与免训练逐步top-k检索。1000条列表下六个公开测试集WER相对降低10%、实
- **关键技术点**：传统偏置方法（WFST浅融合、神经列表编码器、二次rescoring）围绕转写文本设计，无法适配直接从音频做工具调用与NLU的端到端语音LLM；现有prompt偏置语音LLM又大又离线。列表即使缓存KV，流式解码器每步仍需attend全部列表token：在先前一个每层全局注意力的端侧模型上，1000名列表使每步解码慢10倍，长列表因此完全不可用。
- **主要指标**：- 六集均值（带1000列表）：WER 8.26% vs 无偏置RL基线9.22%（相对降10.4%），B-WER 5.45% vs 17.83%（相对降69%），实体召回94.1% - top-32检索：WER 8.39%、B-WER 6.83%，仅损1.4个B-WER点；无列表时WER 9.42
- **代码**：暂无 | **Demo**：暂无

---
## [Ungrounded Spans and Unverified Claims: Auditing and Aligning Explain-then-Decide Models for Partial Audio Deepfake Detection](https://arxiv.org/abs/2612.28147)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-12-18
- **一句话贡献**：针对局部音频深度伪造检测中"先解释后判决"（E2D）音频大模型的虚假定位与未验证判决问题，本文对 VeriSpoof（2.85B）与 ThinkOmni（7B）开展因果审计，发现表征-报告解离（隐状态线性可读出伪造帧 AUROC 达 0.930，但时间戳 94.5% 坍缩至 0 秒）与"声明存在性"判决捷径（488/488 移位虚假声明被接受）。进而提出 PVF* 三向忠实度指标与冻结编码器两阶段
- **关键技术点**：司法级局部伪造检测要求判决被所引用的时间区段声学支持，但现有 E2D 模型的标准监督使"非空定位声明"与"伪造"标签完全共线，判决只检查是否写出时间戳而从不核对波形。传统音频擦除审计在多段拼接语料上被残留伪造段混淆（删除被引区段后仍有 35%–62% 文件判伪造），无法度量真实的跨度验证能力。
- **主要指标**：- VeriSpoof 域内：IoU_nat 0.1768（Base）→0.4377（Stage A）→0.4119（2-Stage），近零起始率 94.5%→1.0%，native PVF* 1.07%→25.24%、swap ERS* 2.94%→35.44%，较最强单阶段 SFT+CF（IoU
- **代码**：暂无 | **Demo**：暂无

---
## [SpeechReader: Text LLMs Understand, Edit, and Generate Speech without Ever Hearing It](https://arxiv.org/abs/2612.39974)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-23
- **一句话贡献**：本文提出"让语音适应 LLM，而非让 LLM 适应语音"的新范式：设计一种纯文本的声学表示 SpectroText，用无参数编码器把语音描述为带时长、基频、响度、共振峰与谱形状等物理量单位的音素文本序列，再由重建训练的解码器合回波形。冻结的前沿文本 LLM 无需任何微调即可阅读理解、指令编辑与音色克隆语音。实验显示 GPT-6 Astra 在 MMAU test-mini 语音问题上达 83.7%
- **关键技术点**：现有语音 LLM 需将文本 LLM 适配到学习得到的语音潜码，依赖海量配对数据与算力，且常损害原本文本能力；而谱图完整但 LLM 不可读、丰富转写可读但不完整，完整性与可读性难以兼得。
- **主要指标**：- 重建：WER 2.43/6.20/15.43/7.19，SIM 0.86/0.81/0.77/0.75，与 2.2kbps Mimi 相当且显著优于 ProsodyLM、TaDiCodec 等文本码表基线 - 理解：GPT-6 Astra 零样本 MMAU 语音类 83.7%（总体 71.8%）
- **代码**：暂无 | **Demo**：https://atosystem.github.io/SpeechReader-Demo

---
## [Chronicle: A Unified Data, Post-Training, and Evaluation Framework for Real-Time Dual-Brain Voice Agents](https://arxiv.org/abs/2612.41890)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-25
- **一句话贡献**：Chronicle 针对实时语音智能体"快思考前端+异步后端"双脑架构缺乏统一基准、数据构造方法与超越SFT的后训练手段三大瓶颈，提出覆盖数据合成、后训练与评测的一体化框架，并构建含1,007个实时沙箱实例的WavAgentBench。框架包含全双工前端、可插拔后端与协调harness，配合反事实在线RL（谓词图过程奖励+兄弟分支回放）。Chronicle-Gander达54.7%单任务E2E成功
- **关键技术点**：现有双脑语音智能体评测割裂、无法在真实沙箱中公平对比协调行为；缺乏系统化交互数据构造方法论；后训练基本止步于SFT，无法优化多轮委托-调解链条中的因果错误归因。
- **主要指标**：- 单任务E2E成功率：Chronicle-Gander（RL）54.7%，vs 基座Gander 38.5%（+16.2pp），vs GPT-Realtime-2.1 54.3%，文本上限78.0% - Turn级评分66.6%，UX 3.72（基座Gander仅2.38） - RL消融：SFT基
- **代码**：https://github.com/NARUTO-2024/Chronicle | **Demo**：https://naruto-2024.github.io/chronicle.github.io/

---
## [Auditing Prosodic Faithfulness in Audio-LLM Speech Emotion Explanations](https://arxiv.org/abs/2612.43503)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-12-27
- **一句话贡献**：音频大模型（Audio-LLM）在做语音情绪识别时常以"语调、重音"等韵律理由解释预测，但这些流畅的解释是否真实反映模型对韵律的依赖尚无验证。本文提出 T/A/R/F 四条件反事实审计协议：对同一语音构造文本-only、原始音频、保留韵律的重合成（R）与音高能量扁平化（F）四种输入，以 JS 散度度量韵律依赖 mPR 并用 A–R 差扣除声码器伪影，得到校正边际 Δ。审计 6 个 5.6B–13B
- **关键技术点**：Audio-LLM 的情绪解释常声称"说话方式传达愤怒"，但缺乏因果证据证明韵律确实驱动了预测。已有工作只测准确率或表面一致性，无法区分真实韵律利用与模板化话术，也无法排除重合成声码器伪影的干扰。
- **主要指标**：- 声学敏感度（同文本准确率）：Qwen2-Audio RAVDESS 0.92 / CREMA-D 0.77；Kimi-Audio 0.67 / 0.43 - 韵律依赖边际 Δ：Kimi-Audio IEMOCAP +0.110 [0.088, 0.131]、CREMA-D +0.088（p<10
- **代码**：https://github.com/hjbyun25/prosodic-faithfulness-audit | **Demo**：暂无

---
## [FlaxSpeaker: An Open-Source Speaker Verification Framework in JAX and Flax](https://arxiv.org/abs/2612.45261)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：8/10 | **日期**：2026-12-29
- **一句话贡献**：针对主流开源说话人验证工具链均为PyTorch实现、GE2E/Dr-Vectors/ATP/PFAS等方法缺乏统一公开参考实现的问题，本文提出FlaxSpeaker v0.9.0——完全基于JAX/Flax的Apache-2.0开源说话人验证与分离框架，统一多语料（含重叠扣除的会议音频）数据接入、7种掩码不变骨干、10种池化头、10项目标函数与4种打分器，并提出SimAM-ERes2Conform
- **关键技术点**：开源说话人验证生态由PyTorch主导，JAX/Flax侧缺少训练-校准-导出一体化的参考框架，大量已发表方法无公开实现、难以复现。同时，宽带朗读数据上训练的标准编码器在窄带电话与混响多人会议片段上性能显著退化，现有工具链对这类领域多样性缺乏统一支持。
- **主要指标**：- VoxCeleb1-O EER：旗舰XL-Diar-Adapt（64.38M）0.39%，对比WavLM+ECAPA 316.6M的0.38%，参数少4.9倍仅差0.01点 - 严格零VoxCeleb1：XL-Vox2-Diar 0.74%、仅7.25M的Base-Diar 0.98% - CN
- **代码**：托管于GitHub wq2012） | **Demo**：暂无

---
## [Cleaner Speech, Weaker Generalization: Revisiting Pitt-Derived Benchmarks for Alzheimer's Disease Detection](https://arxiv.org/abs/2609.00276)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：基于语音的阿尔茨海默病（AD）检测日益依赖Pitt语料库的增强版本。本文系统重访预处理与数据整理对AD检测的副作用：增强数据集上域内性能提升但跨域稳健性下降；训练/测试匹配增强只能缓解无法消除退化。LALM同样敏感，增强数据诱发更强的类别不平衡与预测偏移。结论提示"更干净"的语音数据集对真实世界AD检测未必更可靠。
- **关键技术点**：AD语音检测常把语音增强、样本筛选等当作有利预处理，但这些转换可能在域内制造虚高成绩。
- **主要指标**：- 域内性能：增强数据集普遍提升 - 跨域/跨数据集：增强数据训练显著降低稳健性 - 匹配增强：可缓解但不能消除退化
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond Two Tracks: Speaker-Anchored Full-Duplex Dialogue Recovery](https://arxiv.org/abs/2610.27109)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-10-21
- **一句话贡献**：全双工对话数据需要"说话人身份持久"的双轨录音，但从普通混合录音做生成式恢复时，分离器会在分块之间交换说话人槽位，导致音轨归属漂移。本文提出"扩散前说话人锚定路由"：用一个仅 1.84 M 参数的共享路由器，把 DialogueSidon 分离器的粗粒度流匹配到固定注册身份并在冻结生成器之前完成排序。在 25 分钟远程对话上，错轨时间从 43.9% 降至 4.1%，固定轨活动 F1 从 0.46 
- **关键技术点**：现有全双工数据依赖 CANDOR、Seamless Interaction 等自然双人录音或 DuplexDrama 等合成数据，规模受限；DialogueSidon 可从海量在野录音中联合恢复与分离，但两路输出并不等于两个持久参与者。排列不变训练与重叠拼接只能保证局部连续性，无法确定整段对话中每条轨属于谁。
- **主要指标**：- CANDOR 错轨时间 WT：43.86% → 4.08%（相对降低 90.7%） - 对比注册波形重识别 WT：6.20%，本方法相对再降 34.2% - 最差会话 WT：17.14%，波形重识别为 42.72% - 长上下文（120 s/10 s）WT：1.89%，波形重识别 4.72%（相
- **代码**：暂无 | **Demo**：https://elpsykongloo.github.io/beyond-two-tracks/

---
## [SLP-Bench: Evaluating and Improving Acoustic Claims of Reasoning Audio Language Models on Clinical Speech](https://arxiv.org/abs/2611.27810)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：8/10 | **日期**：2026-11-20
- **一句话贡献**：推理型音频语言模型（ALM）在临床上回答语音问题时会在思维链中做出关于嗓音的声学论断（如气息声、单调），但现有基准只评最终答案，论断是否属实从未对照临床医师的感知评分检验。本文提出SLP-Bench，用LLM抽取器将思维链映射为25个感知维度上的声学论断，与同录音的临床评分逐条对齐，评测事实性、重采样稳定性与跨提问一致性。10个开源推理ALM零样本论断平衡准确率仅0.52–0.58，且最一致的模型
- **关键技术点**：推理ALM的思维链若包含错误的声学描述，临床医生便无法据此校验模型判断，而现有音频推理基准（MMAU、MMAR等）仅打最终答案分；已有的过程评测参照是通用音频或情绪语音的普通/模型评判，非临床医师感知评分，临床语音上论断的事实性问题基本未被度量。
- **主要指标**：- 零样本论断BA：10个ALM范围0.52–0.58（随机基线0.5）；最事实为Step-Audio-R1/R1.1与Qwen3-Omni Thinking，最一致为MiniCPM-o 4.5与MOSS-Audio-8B-Thinking，两组不重合；零样本κ均值全部≤0.61 - GRPO cl
- **代码**：暂无（benchmark需向各数据集提供方申请获批后提供） | **Demo**：暂无

---
## [Conversational Voice Aesthetic Model with Reinforcement Learning from Human Listeners](https://arxiv.org/abs/2610.10868)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Local Prototype Reconstruction for Text-Compatible Speech-to-LLM Bridge Pretraining](https://arxiv.org/abs/2610.11159)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Detection-Guided Adaptive Purification with Diffusion Models for Robust Audio Deepfake Detection](https://arxiv.org/abs/2610.10752)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [ATTEST: Evidence-Grounded Reinforcement Learning for Long-Audio Temporal Understanding](https://arxiv.org/abs/2610.17149)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [How Trustworthy Are Partial Spoof Detectors? A Cross-Domain Operational Audit for Speaker Recognition](https://arxiv.org/abs/2612.15384)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [To Be Multimodal or Not to Be: Query-Adaptive Audio-Visual Person Retrieval via Active Modality Detection](https://arxiv.org/abs/2606.05931)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-06-03
- **一句话贡献**：从视频档案中通过声音和人脸检索人员时，系统是否应该多模态？在真实世界广播档案中，目标可能只闻其声不见其人，或只见其人不闻其声。融合缺席模态的分数会注入噪声，将精度降至最佳单模态系统以下。提出查询自适应框架，通过跨模态分数一致性检测活动模态：当两个模态都活动时，一个模态检索的文件在另一个模态上评分也高；当模态缺席时一致性打破。在BBC Rewind语料库(12000+视频)上，自适应系统达到94.2
- **关键技术点**：查询自适应框架：跨模态分数一致性驱动活动模态检测。分类器基于跨模态特征检测模态是否活动。
- **主要指标**：P@1 94.2% (vs 说话人82.9%、人脸93.4%、固定融合90.0%)，恢复64%的oracle差距(96.6%)。模态检测准确率89%。
- **代码**：暂无 | **Demo**：暂无

---
## [Learning Emotion-discriminative Representations for Zero-Shot Cross-lingual Speech Emotion Recognition](https://arxiv.org/abs/2606.06200)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-06-04
- **一句话贡献**：零样本跨语言语音情感识别(SER)面临挑战：跨语言分布不匹配且目标语言缺乏情感标注。本文提出情感判别表示学习方法，结合监督对比学习和说话人对抗学习。对比学习促进跨语言情感对齐，说话人对抗学习抑制说话人相关线索，鼓励说话人不变表示。零样本跨语言SER设定下的实验证明该方法显著优于传统训练策略。
- **关键技术点**：结合监督对比学习和说话人对抗学习的联合框架。前者通过跨语言情感对齐提升泛化，后者通过对抗训练消除说话人信息。
- **主要指标**：显著提升跨语言SER性能，超越传统训练策略。
- **代码**：暂无 | **Demo**：暂无

---
## [Do Multimodal Large Language Models Need Reasoning to Classify Dementia from Speech?](https://arxiv.org/abs/2607.00260)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-06-30
- **一句话贡献**：多模态大语言模型(MLLMs)已成为从语音录音进行自动痴呆症分类(ADC)的有前景方法。但推理能力是否对ADC有益，以及如何利用这些能力尚不清楚。本文对推理MLLMs进行仔细评估，发现依赖基于文本推理的naive策略可能误导模型。通过蒸馏和GRPO阶段学习认知标签和可解释的推理理由，MLP adaptor阶段用小规模MLP分类器学习任务特定表示。
- **关键技术点**：基于MLLM的痴呆症分类系统，包含MLP adaptor和推理模块。
- **主要指标**：展示推理MLLMs在ADC任务上的表现，分析推理理由的效用，为实际应用提供指导。
- **代码**：暂无 | **Demo**：暂无

---
## [Disentangling Speaker and Language Effects in Cross-Lingual Speaker Verification for Iberian Languages](https://arxiv.org/abs/2607.01161)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-07-01
- **一句话贡献**：跨语言说话人验证(SV)系统在注册和测试语音语言不同时通常表现下降。然而标准评估协议混淆了语言不匹配与说话人间变异性，因为评估通常在不同语言的不同说话人之间进行。本文引入五种Iberian语言的双语同说话人评估集，在固定说话人身份下进行跨语言SV分析，使用跨语言迁移矩阵(CLTM)量化donor language训练数据对目标语言性能的影响。
- **关键技术点**：跨语言说话人验证框架，分析语言和说话人效应的解耦。
- **主要指标**：固定说话人ID下跨语言性能分析，分离语言和说话人效应，揭示语言迁移的真实模式。
- **代码**：暂无 | **Demo**：暂无

---
## [PluraMath: Extending Mathematical Reasoning Evaluation Beyond High-Resource Languages](https://arxiv.org/abs/2607.05992)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：数学推理已成为评估LLM的核心任务，但现有基准严重偏向高资源语言。PolyMath数据集仅覆盖18种高资源语言。提出PluraMath，将PolyMath扩展到18种额外低资源语言（涵盖6个语系，从中等资源到极低资源）。通过人工审核流程构建，本地发言者彻底验证预计算翻译。评测27个推理LLM，揭示高资源和低资源语言间持续存在的数学推理性能差距，强结果与更好指令遵循能力高度相关。
- **关键技术点**：PluraMath基准：18种低资源语言的数学推理评估集。
- **主要指标**：揭示高资源和低资源语言间持续性能差距，强结果与指令遵循能力相关。
- **代码**：暂无 | **Demo**：暂无

---
## [Compress the Cache, Not the Speech Embedding: KV Compression for Efficient Speech LLMs](https://arxiv.org/abs/2607.06827)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：Speech LLM通常将语音编码为比文本长得多的序列，在自回归解码时造成主要效率瓶颈。常见方法是在adapter级压缩语音序列以去除时间冗余，但这种早期下采样可能丢失无法恢复的细粒度信息。提出SpeechKV，在Speech LLM内部对speech token的KV cache应用学习到的池化操作。关键发现是speech embedding本身不应压缩，只需压缩其KV cache即可保持细粒度
- **关键技术点**：SpeechKV在LLM内部对KV cache应用learned pooling，对speech embedding保持原样。
- **主要指标**：在保持性能的同时实现KV cache压缩，提升推理效率。
- **代码**：暂无 | **Demo**：暂无

---
## [Audio Sentiment Analysis via Distillation and Cross-Modal Integration of Generated Multilingual Transcripts](https://arxiv.org/abs/2607.06611)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：本文提出基于蒸馏和多语言转录本跨模态融合的音频情感分析方法。核心方案是通过ASR自动生成转录本，并将其翻译成多种语言创建多文本模态。音频和多语言文本特征通过级联架构的跨模态Transformer块逐个整合。多模态模型（教师）的知识蒸馏到单模态（音频仅）学生模型。实验证明自动生成的文本信息能显著提升多模态情感分类性能，消融实验确认自动转录和自动翻译都有帮助，蒸馏可增强音频仅模型性能且推理时无额外计算
- **关键技术点**：多模态融合框架：音频特征提取、ASR转录、多语言机器翻译、跨模态Transformer融合。教师-学生蒸馏架构。
- **主要指标**：自动文本信息显著提升多模态分类性能，消融实验验证转录和翻译的贡献。蒸馏后音频仅模型性能提升。
- **代码**：https://github.com/andreidurdun/cross-modal-audio-sentiment | **Demo**：暂无

---
## [Why Do You Say It Like That? A Phoneme-Level Framework for Explainable Speech Deepfake Detection](https://arxiv.org/abs/2607.08586)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-07-09
- **一句话贡献**：语音深度伪造检测技术已接近实用，但模型决策的可解释性仍是挑战。本文提出音素级分析框架，将模型预测与可测量的音素单元关联。使用Grad-CAM结合语音识别生成与音素和停顿对齐的显著图，揭示统计显著的攻防和说话人相关的音素线索。在ASVspoof 5数据集上验证，在保持与相似架构相当的检测性能同时，提供跨说话人和攻防条件的语言学可解释分析。
- **关键技术点**：基于CNN的语音深度伪造检测系统，结合wav2vec 2.0或HuBERT自监督表示。框架使用Grad-CAM生成音素级显著图。
- **主要指标**：在ASVspoof 5上达到与相似架构相当的检测性能，同时提供跨说话人和攻防条件的语言学可解释分析。
- **代码**：暂无 | **Demo**：暂无

---
## [Evidence Subspace Projection: Measuring How Much Evidence Explains Deepfake Detection in Self-Supervised Speech Models](https://arxiv.org/abs/2607.11538)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-07-13
- **一句话贡献**：自监督学习（SSL）模型被广泛用作最新音频深度伪造检测的特征提取器，但如何直接定量地将SSL模型捕获的内容与检测决策联系起来仍不清楚。为解决这一差距，本研究提出证据子空间投影方法。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：验证了提出方法，确认了已建立研究的发现，并揭示了关于模型行为的新见解。
- **代码**：暂无 | **Demo**：暂无

---
## [CHARM: Charge Calibration and Acoustic Rescue for LLM-based Multimodal Sarcasm Detection](https://arxiv.org/abs/2607.11102)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-13
- **一句话贡献**：本文提出CHARM，一个无需微调的LLM多模态讽刺检测框架。零样本指令微调LLM存在系统性正类（讽刺）过预测问题，人类依赖的韵律线索未得到充分利用。CHARM包含双向电荷校准（BiCAL）和声学后融合救援（ALFR）两个模块，分别从文本和声学角度修正LLM预测偏差。
- **关键技术点**：无需微调的模块化框架，BiCAL处理文本，ALFR处理声学特征。
- **主要指标**：BiCAL在MUStARD上达到最高零样本Macro-F1 0.787；ALFR在CMMA上为弱骨干模型提升最多+0.382 Macro-F1。
- **代码**：暂无 | **Demo**：暂无

---
## [The Sound of Absence: Audio-Language Embedding Models Struggle with Negation](https://arxiv.org/abs/2607.12290)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-14
- **一句话贡献**：CLAP等音频-语言嵌入模型在匹配present声音事件上被广泛评估，但很少在否定上评估。本研究表明这种仅肯定评估隐藏了一个关键局限：这些模型无法编码否定的声音概念，将肯定和否定caption映射到几乎相同的表示。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：否定类型MCQ准确率远低于随机，免训练方法仅边际改善Retrieval-Neg。
- **代码**：暂无 | **Demo**：暂无

---
## [Summary of DCASE 2026 Task 5: Audio-Dependent Question Answering](https://arxiv.org/abs/2607.18718)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-21
- **一句话贡献**：DCASE 2026 Task 5引入Audio-Dependent Question Answering（ADQA），测试大型音频语言模型是否真正从音频而非文本先验作答。提出Audio-Dependency Filtering（ADF）管道移除可从文本解决的题目。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 最佳系统：Lim_CAU（MOSS+Qwen3-Omni ensemble）达58.33% - 轻量级冠军：57.30%（8B模型） - 开发到评估准确率平均下降11.91pp - 全部系统均错过同一233题
- **代码**：暂无 | **Demo**：暂无

---
## [Efficient Chain-of-Modality Reasoning via Progressive Compression for Spoken Language Models](https://arxiv.org/abs/2607.19932)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-22
- **一句话贡献**：口语语言模型（SLM）支持自然人机交互，但推理能力仍落后于文本大模型，尤其是在口语数学问答任务上。SLM基于纯语言化数学表达式进行推理，比符号文本更难理解。本文提出Efficient Chain-of-Modality Reasoning（ECoM Reasoning），首个将压缩推理引入SLM的框架。通过压缩文本组件使其同时作为语音引导和推理表示，ECoM在更少token预算下提升推理准确率。
- **关键技术点**：基于压缩推理的SLM架构
- **主要指标**：相比标准CoM无显式推理提升21%，相比CoM全推理轨迹提升3%，同时仅使用40%文本token。
- **代码**：暂无 | **Demo**：暂无

---
## [Multimodal Speaker Verification as a Threat to Speaker Anonymization](https://arxiv.org/abs/2607.19636)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-07-22
- **一句话贡献**：大多数自动说话人验证（ASV）系统对单个话语操作，尽管现实世界交互通常由多个话语组成。随着语音积累，通过声学、韵律和语言线索可获得更丰富的说话人信息，可能挑战主要针对声音特征的说话人匿名化方法。本文研究多话语、多模态设置中的ASV，检查跨匿名化语音聚合信息是否影响隐私。
- **关键技术点**：多话语多模态ASV系统
- **主要指标**：5个匿名化话语下，音频+文本组合相比音频单独EER降低15%以上。
- **代码**：暂无 | **Demo**：暂无

---
## [SoundscapeAgent: Agentic Soundscape Construction for Controllable Synthesis and Scalable Audio-Language Supervision](https://arxiv.org/abs/2607.21857)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-23
- **一句话贡献**：本文提出智能音景构建框架，用于可控的组合音频生成。该框架使场景规划、源选择，时间布局和渲染步骤显式化，而不是像单shot文本到音频模型那样隐式处理。LLM代理将用户意图转换为可执行场景计划，通过检索和按需生成获取资产，渲染可控多事件混合，并导出对齐的场景元数据。
- **关键技术点**：LLM代理层+渲染层双耦合架构。代理层解释用户意图并生成场景计划，渲染层执行确定性时间线调度，波形的Post-processing和导出。
- **主要指标**：人类对齐评分上，SoundscapeAgent在整体align得分3.63，优于TangoFlux (3.41)、EzAudio (2.98)、AudioLDM2 (2.91)。在下游音频推理任务上，使用100k合成示例后，MMAU整体准确率从51.05%提升至56.50%，最大提升出现在Hard问
- **代码**：即将发布 | **Demo**：https://haozhang6720.github.io/SoundscapeAgentDemoPage/

---
## [Probing Speaker Identity Sensitivity in Audio Deepfake Detectors](https://arxiv.org/abs/2607.21820)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-07-23
- **一句话贡献**：音频深度伪造检测器用于区分真实语音和合成语音，在标准基准上表现良好，但在跨数据集评估时错误率可能增加20倍。本文认为一个原因是检测器依赖说话人身份：标准训练语料库中说话人身份与真实/合成标签相关联，允许检测器部分依赖说话人相关线索而非仅依赖合成伪影。本文提出Identity Sensitivity Score (ISS)，一种无需标签的per-utterance诊断指标。
- **关键技术点**：使用AASIST（图注意力网络）和RawNet2（端到端CNN）两种架构不同的检测器进行评估。
- **主要指标**：在2019 LA上，AASIST错误预测的ISS比正确预测高29倍，RawNet2高52倍。ISS单独预测错误分类的AUC达0.954。语音转换验证显示，高ISS utterances对身份manipulation的响应比低ISS utterances强19.2-30.7倍。
- **代码**：暂无 | **Demo**：暂无

---
## [Reflector: Arrangement-Aware Harmonic Retrieval for Sample-Based Composition](https://arxiv.org/abs/2607.22413)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-24
- **一句话贡献**：样本检索工具可以帮助作曲者找到和谐兼容的材料，但随着编曲演进和每个音乐决定的谐波上下文变化，从固定参考样本查询变得不那么有效。本文提出Reflector，一个交互式音频工作站，跟踪谐波组合随着作曲者时间线上的积累而变化，并随着编曲发展调整检索。
- **关键技术点**：核心是手工设计的12×12间隔类权重表，作为固定间隔类oracle。一个完全在合成音频上训练的编码器学习在128维嵌入空间中近似oracle，其中点积代替交互速度下的兼容性评分。
- **主要指标**：学习到的嵌入保留oracle的成对判断，同时覆盖整个库。NDCG@10达到0.85。直接内核评分覆盖率仅64个样本（崩溃到通用donor），但学习嵌入覆盖625个样本。相似度和兼容性几乎相反——相似回答"什么相似"，兼容性回答"什么组合"。
- **代码**：https://github.com/austinrockman/reflector | **Demo**：暂无

---
## [Text-Prompted CLAP: Learning Query-Conditioned Audio Representations via Contrastive Learning](https://arxiv.org/abs/2607.25085)

- **方向**：音频理解 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-27
- **一句话贡献**：TP-CLAP是一个参数高效的CLAP扩展，通过跨注意力融合模块将文本提示融入音频特征，学习查询条件音频表示。该方法使用音频多选题框架进行对比学习，在音频问答任务上与音频LLM具有竞争力，同时在检索和零样本分类上改进基础CLAP。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：音频问答：TP-CLAP在MMAU上达到71.47%准确率（sound）和55.99%（music），优于CLAP+AudioMCQ的64.56%和52.99%。音乐检索任务也持续优于CLAP基线。
- **代码**：暂无 | **Demo**：暂无

---
## [Towards Operational Conversational Intelligence: A Speech Intelligence Framework](https://arxiv.org/abs/2607.24958)

- **方向**：ASR | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-27
- **一句话贡献**：本文提出双路径对话智能框架处理执法记录仪（BWC）音频：diarization分支使用DeepFilterNet+NVIDIA MSDD+TitaNet，ASR分支使用loudness normalization+WhisperX。核心创新是发现"增强陷阱"现象（增强有益diarization但损害ASR），并提出概率引导VAD后处理和基于时间重叠的说话人归因。
- **关键技术点**：双路径架构：diarization路径使用DeepFilterNet+Pyannote VAD+NVIDIA MSDD+TitaNet；ASR路径使用loudness normalization+WhisperX。
- **主要指标**：报告了VAD、diarization、ASR和说话人归因的组件级评估结果，验证了任务特定声学条件和概率引导分割的有效性。
- **代码**：暂无 | **Demo**：暂无

---
## [Does EEG Foundation Models Transfer to Speech? A Benchmark on Overt and Imagined Speech Decoding](https://arxiv.org/abs/2607.27268)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-07-29
- **一句话贡献**：EEG基础模型（LaBraM在~2,500小时EEG上预训练，EEGMamba在~16,000小时上预训练）在运动imagery、癫痫检测、睡眠分期等任务上显著超越CNN基线，但其向语音解码的迁移效果尚未被系统验证。本文首次对EEG基础模型与卷积基线在语音解码任务上进行系统基准测试，覆盖overt、covert和imagined speech三种模式。在UGR-MINDVOICE数据集上，16K参
- **关键技术点**：EEG基础模型在运动imagery、癫痫检测等任务上表现优异，但语音解码涉及腹侧感觉运动皮层和颞上回的皮层动态，与基础模型预训练语料（静息态、运动imagery、临床事件）主导的范式有本质差异。现有研究仅在EEGMamba中将BCI Competition 2020 Track 3作为6个下游任务之一进行了评估，缺乏针对语音解码的受控比较。
- **主要指标**：- UGR-MINDVOICE语音模式（3类）：EEGNet 61.3% Acc / 0.607 W-F1，LaBraM 57.3% / 0.562，EEGMamba 56.6% / 0.553 - 语义类别（6类）：EEGNet 19.9% / 0.186，EEGMamba 19.3% / 0.1
- **代码**：暂无 | **Demo**：暂无

---
## [REIMU: Efficient Heterogeneous Hierarchical Reasoning for SSL-Based Speech Deepfake Detection](https://arxiv.org/abs/2608.00857)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-04
- **一句话贡献**：基于自监督学习（SSL）的语音深度伪造检测中，下游骨干网络通常通过单次前向处理SSL表示。本文系统研究循环层次推理对检测性能的影响，比较单次前向、权重共享循环、同质HRM和异构HRM四种架构。异构HRM在高层次模块使用MHSA（多头自注意力），低层次模块使用线性注意力（GDN2），在保持竞争力的同时减少10.8%的下游参数。代码开源。
- **关键技术点**：SSL模型（如WavLM、HuBERT）在语音deepfake检测中取得进展，但下游骨干网络的设计选择缺乏系统研究。单次前向（single forward pass）能否充分利用SSL表示的多层次信息？循环和层次推理是否带来提升？这些问题尚未被系统回答。
- **主要指标**：- 异构配置在多个设置下达到竞争力性能 - EER（等错误率）在19LA、21LA、21DF上表现优异 - 比匹配基线减少10.8%的下游参数 - 与单次前向基线相比，异构HRM在多个设置上取得改进
- **代码**：https://github.com/saki-ciallo/REIMU-SDD | **Demo**：暂无

---
## [LSEAD: A Privacy-Preserving LLM-Based Speech Analysis Framework for Early Alzheimer's Disease Screening](https://arxiv.org/abs/2608.07378)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-07
- **一句话贡献**：阿尔茨海默病（AD）早期诊断对及时干预至关重要。基于语音的筛查使用自然语音采集，无需专业设备。LSEAD 提出使用本地部署的开源 LLM（Zephyr-7B-β）提取语音转录文本 embedding，经 PCA 降维后使用逻辑回归分类。在 ADReSS20 和 ADReSSo2021 基准上，LLM embedding 跨数据集泛化良好，分类准确率提升高达 5%（达到 90.0%），尤其对早期阶段
- **关键技术点**：传统 AD 诊断依赖 MRI/PET 等资源密集型方法。基于语音的检测面临隐私挑战——商用 LLM（如 GPT-4）需要云端处理，不符合 HIPAA 合规要求。现有方法使用手工特征或浅层模型，泛化能力有限。
- **主要指标**：- 测试准确率：LR 90.0%, F1 89.7%, 精确率 91.2%, 召回率 88.1% - 对比：Mortensen et al. 84.9%, Bang et al. 83.1%, Agbavor et al. 80.3% - 早期检测：正确分类 AD 的 MMSE 均值 19.4±7.
- **代码**：https://github.com/kelci2017/AD_Text_LLMs | **Demo**：暂无

---
## [MADBench: A Benchmark for Modality-Aware Audio Deepfake Detection](https://arxiv.org/abs/2608.09593)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-10
- **一句话贡献**：语音合成和音频生成的最新进展使得高保真声学伪造低成本且难以归因，实现了语音和背景音频可被独立操纵的现实攻击场景。但现有研究要么关注视觉操纵，要么孤立处理语音检测，或将语音和非语音音频混为一谈。MADBench 是首个将语音和环境音频视为不同声学组件的基准，支持组件感知的音频深度伪造检测评估。实验揭示：环境音频操纵比合成语音更容易被通用编码器检测；现有预训练检测器对两种声学组件均失败；操纵环境音频不
- **关键技术点**：真实攻击场景中，攻击者可独立操纵视频中的语音轨道和背景音频，但现有检测基准将语音和背景音频视为单一标签，忽视了两者不同的伪造特征和检测难度。
- **主要指标**：- 环境音频操纵比合成语音更容易被检测 - 现有预训练检测器在两种声学组件上均失败 - 操纵环境音频不对称地降低语音检测性能
- **代码**：暂无 | **Demo**：暂无

---
## [AudioMap: Cloze-and-Choice Reinforcement Learning for Time-Aware Dense Audio Captioning](https://arxiv.org/abs/2608.09559)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-10
- **一句话贡献**：时间感知密集音频描述（TDAC）旨在生成具有精确时间边界的多个细粒度音频属性。现有方法主要依赖监督微调，性能次优。AudioMap 提出基于填空-选择强化学习（RL）的 TDAC 框架，引入证据充分性奖励（ESR）的不对称分层评分机制以提高细粒度准确性和描述丰富性，以及事件条件时间奖励（ECTR）通过时间 IoU 将时间戳绑定到事件语义。构建首个时间感知细粒度音频描述数据集 AudioMapCap
- **关键技术点**：TDAC 需要同时生成细粒度多属性描述和精确时间边界，现有监督微调方法难以优化两个目标。现有奖励函数过于粗糙，无法细粒度监督多事件、多属性、多关系描述；自由格式 caption 的时间监督困难。
- **主要指标**：- 开源模型中 SOTA - 与闭源模型竞争或更优
- **代码**：https://github.com/ryysayhi/AudioMap | **Demo**：暂无

---
## [DuplexWorld: Can Voice Agents Help You Get Through the Day?](https://arxiv.org/abs/2608.10716)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-11
- **一句话贡献**：语音到语音（S2S）语音代理越来越多地集成到企业中用于客户服务和日常陪伴。DuplexWorld 引入六个世界（银行、保险、旅行、医疗保健、物流和路径规划），共 156 个场景和 350+ 小时对话，全面评估语音代理的代理能力、对话能力和语音自然度。评估显示即使最佳语音代理在三方面仍有巨大提升空间：Pass@1 仅 0.490，轮次切换 0.653，DNSMOS 3.378。
- **关键技术点**：现有语音代理基准主要测试代理工具调用能力，未充分覆盖日常活动的对话多样性，也未测试代理在数据库操作之外的多步骤任务协助能力。
- **主要指标**：- 最佳代理：Pass@1 0.490，轮次切换 0.653，DNSMOS 3.378 - 各世界和对话类型性能差异显著 - 路径规划场景中探索-利用权衡分析揭示代理失效模式
- **代码**：暂无 | **Demo**：暂无

---
## [DINO-A: Adapting Self-Distillation Vision Transformers to General Audio Representation Learning](https://arxiv.org/abs/2608.10659)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-11
- **一句话贡献**：DINO-A 将视觉自蒸馏方法 DINO 适配到通用音频表示学习。保留 DINO 的多裁剪、EMA 教师和高维投影，仅将输入模态和增强替换为 log-mel 频谱图和 BYOL-A v2 增强块。在 FSD50K 上预训练三种骨干（ViT 8×8, ViT 16×16, 卷积编码器），在 ESC-50、Speech Commands v2、UrbanSound8K 和 GTZAN 上用线性探测评估
- **关键技术点**：DINO 已成为视觉自监督学习的标准方法，但之前没有工作将标准 DINO 以 BYOL-A 将 BYOL 带到音频的方式系统性地适配到通用音频分类。
- **主要指标**：- ViT-S/8 在所有任务上优于 ViT-S/16 - 卷积网络在语音任务上优于 ViT，ViT 在环境和音乐上领先 - DINO-A vs BYOL-A v2：平均差距 11.96 个百分点 - 主要原因：高维投影空间在 FSD50K 规模下导致过拟合
- **代码**：暂无 | **Demo**：暂无

---
## [In Defense of Using Worst-case Privacy Disclosure as Privacy Evaluation Metric of Voice Anonymization](https://arxiv.org/abs/2608.10318)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-11
- **一句话贡献**：语音匿名化社区主要使用 EER 评估语音身份保护性能，但 EER 最优系统在 LLR 空间中可能无法正确评估信息泄漏。该论文为 privacy-ZEBRA 框架（最坏情况隐私泄露评估）进行辩护，基于 Shannon 完美保密概念解释 EER 的局限性，展示基于排名的指标如何等价于完美保密原则。在模拟数据和 VoicePrivacy Challenge 数据上展示结果，为语音匿名化评估提供理论指导。
- **关键技术点**：语音匿名化主要使用 EER（等错误率）评估隐私保护，但 EER 衡量的是平均性能，可能掩盖单个说话人的信息泄露。privacy-ZEBRA 框架提出最坏情况评估，但其理论基础和与其他指标的关系尚未被充分解释。
- **主要指标**：- EER 最优系统在 LLR 空间可能无法正确评估信息泄漏 - 基于排名的指标等价于完美保密原则 - LLR 估计方法对评估结果有显著影响
- **代码**：https://github.com/nii-yamagishilab/paper-archive-spsc2026-privacy-llr | **Demo**：暂无

---
## [Infant Audio Understanding via Whisper + LoRA](https://arxiv.org/abs/2608.11587)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-12
- **一句话贡献**：本文提出基于Whisper encoder + LoRA微调的方法，用于婴儿中心音频理解任务（如婴儿哭声检测、情感状态分类等）。创新性地设计了因子化说话人token机制，将共享层级token与家族特定偏移结合，实现跨家族的婴儿音频理解。采用多层级音频标记和序列级平滑损失函数来提升模型性能。
- **关键技术点**：婴儿音频理解面临数据稀缺和跨个体泛化两大挑战：婴儿音频数据收集困难且标注成本高，不同婴儿的发声特征差异巨大，导致模型在未见过的婴儿上性能显著下降。
- **主要指标**：待论文全文确认具体数值
- **代码**：暂无 | **Demo**：暂无

---
## [CASA: Content-Acoustic Speaking Assessment with Speech Encoder and Large Language Model](https://arxiv.org/abs/2608.13101)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-13
- **一句话贡献**：自动口语评估（ASA）需要同时评估语音表达（怎么说）和内容（说什么），现有语音 LLM 方法依赖大规模多模态骨干网络，计算开销大且缺乏对声学/内容信息贡献的分离分析。CASA 提出双分支架构，将 Whisper-medium 编码器（声学分支，LoRA 适配）与 Qwen3.5-2B（内容分支）结合，在 Speak & Improve Corpus 2025 上以 3.13B 总参数量（约 NTN
- **关键技术点**：口语评估中语音表达（流利度、发音）和内容（词汇、语法、主题发展）是多源交互的证据，现有方法要么使用大参数语音 LLM 但计算开销大且缺乏可解释性，要么依赖多 grader 组合和手工特征增加系统复杂度。现有实现均未开源，限制了可重复性和进一步研究。
- **主要指标**：- RMSE 0.358（SOTA 对比：NTNU 0.360，Perezoso 0.364） - PCC 0.829，%≤0.5 达 84.7%，%≤1.0 达 98.7% - 总参数 3.13B（NTNU 约 6.24B 的一半） - 10 次重复运行平均 RMSE 0.363 [95% CI:
- **代码**：https://github.com/aalto-speech/casa | **Demo**：暂无

---
## [Measuring Fairness in Large Audio Language Models via Semantic-Aware Bias Estimation](https://arxiv.org/abs/2608.13624)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-17
- **一句话贡献**：大音频语言模型（LALM）在语音识别和音频问答等任务中广泛应用，但其跨人口子组的公平性评估面临语义混杂和说话人特性相关的混淆因素挑战。现有方法未考虑不同子组间语音内容的语义难度差异，导致虚假公平性结论。本文提出一种语义感知混合效应回归框架，将参考文本的句子级语义嵌入作为协变量，说话人身份作为随机效应，从而在公平性评估中显式控制语义和说话人混杂。在模拟实验中，传统方法将性别间分数比错误估计为1.12
- **关键技术点**：LALM在语音输入场景下，不同人口子组（如性别）的语音内容在语义复杂度上可能存在系统性差异。例如，某一性别群体的语音可能包含更多语义密集或难度更高的内容。此外，同一说话人的多个话语之间存在相关性。如果这些因素在公平性评估中不加控制，会导致模型偏差被高估或误判。现有方法（如Liu et al., ICASSP 2022）针对传统ASR系统提出了基于混合效应的统计框架，但依赖外部语义表示（如fastText、BERT），且未覆盖LALM场景。本文首次针对LALM场景提出语义感知公平性评估框架。
- **主要指标**：- 模拟数据（性别分数比）：Vanilla估计1.124（假阳性）-> 语义感知Embed-AGG 1.003（正确阴性） - LibriSpeech Test-Clean（WER性别比）：Vanilla 0.719（显著）-> 语义感知Embed-AGG 0.802（不显著） - LibriSpe
- **代码**：暂无 | **Demo**：暂无

---
## [EXAM$^2$: Extending Audio Understanding in Multilingual and Multimodal Analysis](https://arxiv.org/abs/2608.23758)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-26
- **一句话贡献**：本文提出多语言多模态音频理解基准 EXAM²，系统评估现有音频语言模型在多语言、多模态理解上的表现，发现模型存在明显的多语言跨模态理解差距。作者进一步构建微调的 Gemma3n-EXAM² 模型，其性能较基线显著提升，为多语言音频理解研究提供了新的评测工具与改进方向。核心价值在于填补了现有基准对非英语语言与多模态结合场景覆盖不足的空白。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [GRGA: Graph-based Retrieval-Generation Agent for Long-form Audio Meeting Understanding](https://arxiv.org/abs/2608.24048)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-26
- **一句话贡献**：针对长音频会议理解任务中问答数据集稀缺、现有语音模型声学信息丢失与长期记忆能力差的问题，本文构建了 LongAudioQA 数据集，并提出基于图的检索-生成智能体（GRGA）。GRGA 利用智能体规划实现检索与答案生成，将语义信息组织为图结构以缓解长期记忆与信息丢失问题。该工作已被 ACL Findings 2026 接收，为长会议场景下的语音理解提供了新的数据资源与建模范式。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [AudioSpan: Spanning the Duration and Depth of Audio Comprehension](https://arxiv.org/abs/2608.26431)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-26
- **一句话贡献**：现有音频理解基准大多在数秒级短片段上评测，得分快速饱和；近期长音频类基准虽把时长拉长，评测方式却仍沿用短音频的抽取式问答，未触及认知深度。本文提出AudioSpan：将音频时长从10分钟跨度到2小时以上，配套3,240道题，划分为知觉、理解、推理三个认知层级。题目由两条路径生成——Native QA从音频真实内容取材，每道题同时给出四选一选择题和按详细评分表打分的开放题；Anchor QA则向音频
- **关键技术点**：现有基准（秒级剪辑QA）上分数饱和、模型趋同，说明短片段测试已丧失区分度；近期长改工作虽在时长上突破，评测仍按"把长音频当短音频"的抽取式问答处理，既没有覆盖跨数小时的完整内容流，也没有触及深于事实检索的认知层次。同时LALM正走向多模态（语音、声音、音乐全覆盖），训练目标与评测方式脱节。AudioSpan同时扩展"时长"与"认知深度"两个轴：时长轴检验长上下文能力，深度轴检验从简单感知到复杂推理的认知全过程。
- **主要指标**：- 评测广度：12个大音频语言模型参与基准评测，覆盖不同架构与参数量。 - 核心发现：模型的首要瓶颈在推理之前——从冗长且高冗余的长音频中提炼少量关键相关事实最困难，即"困难发生在前置的检索/提炼环节"。 - 难度随时长增长：音频越长模型表现越差，时长维度对分数有系统性影响，不再像短片段基准那样饱和
- **代码**：https://huggingface.co/datasets/holvan/AudioSpan | **Demo**：暂无

---
## [A Training-Free Proactive Defense Against Partial Speech Manipulation via Self-Embedding Steganography](https://arxiv.org/abs/2608.25285)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-08-27
- **一句话贡献**：部分（局部）语音被替换、拼接式的深度伪造难以被整段检测器捕获。本文提出一种无需训练的主动防御方法，将自嵌入策略与现有音频隐写术结合，在待保护语音中内嵌自身摘要，解码器据此修复被操纵区域从而实现操纵检测。该方法无需重新训练模型、数据效率高，可与被动检测互补。已被 Interspeech 2026 接收。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [SURE-Challenge: Evaluating Speech Evidence Before Speech-LLM Generation](https://arxiv.org/abs/2608.27783)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-27
- **一句话贡献**：现有语音大模型评测均为回答后打分，但部署时操作系统需在生成前决定一段波形是否值得送入模型。本文定义SURE-Challenge，将"语音证据准入"作为独立评测环节：前端在模型推理前判断输入是否包含足以支撑回答的语音证据，否则拒绝调用。基准基于LibriSpeech构建转写与首词问答两类受支持样本，配合静音、彩色噪声、合成音调与源歧义混叠四类不支持样本，采用源不相交划分。采用Qwen2-Audio做
- **关键技术点**：论文指出语音大模型评测的盲区：答案评分发生在生成之后，但对不支持输入（纯背景声、音乐、合成音、未指明来源的人声）生成流畅答案本身就不安全。操作决策是语音证据过滤——给定音频与提示，前端决定准入或弃权，仅在准入后调用大模型。作者强调识别性不等于来源可支持性：说话人无法与提示匹配的清晰语音同样应被拒绝，这是现有工具（VAD、ASR置信度、AudioSet标签器）无法解决的。
- **主要指标**：- 裸Qwen2-Audio不支持拒绝率仅0.074（15/204），固定规则提升至0.961（196/204），受支持准确率0.930不变，下游调用减41%。 - 六骨干上主规则重放均达SURE R.=0.961，受支持准确率0.919-0.970。 - 前端对照：Silero 0.735、AST
- **代码**：https://github.com/MENGZHEGENG/sure-challenge | **Demo**：暂无

---
## [When Text Misleads: Inconsistent-Aware Reasoning for Audio-Grounded Dialogue](https://arxiv.org/abs/2608.27176)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-27
- **一句话贡献**：本文针对语音对话理解中的隐藏失败模式——模型仅凭转写文本即可作答，并未真正把预测建立在语音声学证据上（模态塌缩）。作者将文本与声学线索相矛盾的场景形式化为跨模态不一致，并据此构建受控评测基准ContraTalk，包含501道多选题，覆盖互动行为、情绪状态、对话行为、社会立场和会话意图五个话语维度，其中333道冲突题与168道一致题。同时提出代理式推理框架Audio Twin，将语音转写对齐的声学线
- **关键技术点**：当前多模态评测普遍允许模态捷径：在VQA和对话情绪识别中已有"语言先验主导"的共识，近期语音语言模型研究也常出现仅凭词汇或数据集先验即获高分的现象。当基准可仅由单模态求解时，另一模态在功能上可被忽略，导致模态塌缩。现有基准大多评估模态"协同/互补"情形，几乎没有把"解决显式跨模态冲突"作为推理前提，因此作者将跨模态不一致定义为一条独立且未充分探索的评测轴。仅靠隐式多模态融合不够，模型需自行判定转写推理是否充分、定位相关声学证据并在文本与语音分歧时比较竞争解释。
- **主要指标**：- 冲突题准确率：文本LLM为33.0%-47.7%；直接Audio-LLM为33.6%-46.8%；Audio Twin推理为43.2%-50.5%（Sonnet 4.5+AT最佳50.5%）。 - 冲突题误导率：文本LLM达34.5%-45.0%；Audio-LLM仍有29.7%-39.9%；A
- **代码**：暂无 | **Demo**：暂无

---
## [Direct or Mediated? Task-Dependent Audio Information Routing in Large Audio Language Models](https://arxiv.org/abs/2608.27026)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-27
- **一句话贡献**：论文针对大型音频语言模型通常在单一连贯音频段上评估、在非熟悉输入配置下行为未知的问题，设计了将两段音频在波形层面拼接为单输入（中间不插入静音或边界标记）的受控设置。在Audio-Flamingo-Next、MiMo-Audio、Step-Audio-R1、Qwen3-Omni四个LALM上发现一致的任务依赖健壮性差距：ASR相对稳定（WER仅上升0.10-1.30个百分点），而AQA显著退化（拼接
- **关键技术点**：现有LALM（如Qwen3-Omni、Audio-Flamingo-Next）在基准测评中表现优异，但已有工作表明模型在输入偏离熟悉分布时存在音频接地不足与幻觉。多数研究仅在行为层面构建基准刻画失败，缺乏对内部机制的剖析。ASR只需恢复语言内容，AQA还需识别证据、保持属性并按问题检索，两者信息需求存在本质差异，但同一解码器内部是否采用不同路由机制此前未知。作者以受控双段拼接暴露这一差异，再用因果干预与表达性分析追踪机制。
- **主要指标**：- 拼接ASR仅小幅退化：跨四个模型WER上升0.10-1.30个百分点且均低于4.5%，如Audio-Flamingo-Next的WER 1.68%->1.86%。 - AQA单段对照为85.17%-98.00%，拼接后Audio-Flamingo-Next降至35.33%-54.33%，MiMo
- **代码**：暂无 | **Demo**：暂无

---
## [Mapping Written Words to Spoken Words in a Different Language Using Only Visual Grounding](https://arxiv.org/abs/2608.26925)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-27
- **一句话贡献**：针对低资源语言连语音采集都很困难的现状，本文研究如何仅凭视觉grounding（图像配印地语口语描述）将英文书面关键词映射到印地语语音中对应的词段，全程无需目标语言转录、无需训练任何神经网络。方法把无监督词发现与视觉监督结合：用现成的图像描述系统自动生成英文caption作为弱文本监督，据此把话语划分为正/负两类，再基于HuBERT自监督表征进行对齐，并通过interval piling聚合、减去
- **关键技术点**：世界上绝大多数语言缺乏文本资源和书写系统，难以构建传统语音技术。项目Vaani正通过让说话人描述图像来采集语音，但此类视觉grounding数据缺乏语音-文字对应关系。此前工作用单一图像tagger为注意力式音频-关键词神经网络提供弱监督，关键词种类固定且限定在单个tagger的输出域，分段也不精确。本文希望动态构建与语料相关的词表，仅利用无监督词发现思路，把印地语口语词段与英文书面词建立跨语言映射，支撑语言记录与保护。
- **主要指标**：- 跨语言视觉grounding主结果：CFA正负例 定位49.9% / spotting 63.0%；CFA仅正例 23.6% / 47.7%；DFA正负例 34.2% / 56.8%。 - 对照基线：注意力CNN（Olaleye等）定位10.4% / spotting 18.8%，CFA正负例相
- **代码**：https://github.com/gabitza-tech/vgs-cl-vocab | **Demo**：暂无

---
## [Auditing Generative Audio Calls for Known-Task Audio-LLM Evaluation](https://arxiv.org/abs/2608.27817)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-28
- **一句话贡献**：针对"波形输入是否优于ASR文本"这一常见音频LLM评测方式，论文指出它混淆了两个因素：模型是否获得声学证据，以及结论是否依赖于调用生成式音频模型。为此论文提出受控的"生成式调用决策测试"：对每个样本，策略在保留文本标签、使用本地编码器（CLAP/AST/WavLM）证据、调用生成模型（Qwen2-Audio/Qwen2.5-Omni/MOSS-Audio）三者间做路由，关键消融在固定选择器与开发
- **关键技术点**：常见评测将音频LLM输出与纯文本预测对比，只能证明波形含有效证据，却无法回答"是否必须以生成式音频模型才能利用该证据"。部署端在闭集任务中面临三选一路由：保留文本侧标签、用本地编码器打分发（成本与隐私支出低）、把波形送给托管生成模型（增加成本并暴露语音数据）。已有基准（SUPERB、Dynamic-SUPERB、VoiceBench等）主要测模型能力，本文反其道而行：固定已知任务，用文本侧与编码器控制问清"生成调用是否仍能改变决策"。
- **主要指标**：- VocalSound上文本基线0.296，Qwen2.5-Omni 0.883、Qwen2-Audio 0.838、MOSS-Audio 0.808、零样本CLAP 0.762。 - 零生成调用的受监督编码器控制已逼近上限：WavLM-base+ 0.854、CLAP嵌入探针0.850、联合CL
- **代码**：暂无 | **Demo**：暂无

---
## [A Shaky Voice Is Not Always a Dodge: Benchmarking Textual and Vocal Evasion Detection in Earnings Calls](https://arxiv.org/abs/2608.28040)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-28
- **一句话贡献**：现有财报电话会中的"答非所问"检测仅依赖转写文本，把规避行为当作单一维度现象。本文认为口语交流中的规避本质上是多维度的：高管"说什么"与"怎么说"携带相互独立且互补的信息（两类标签弱相关，32.1%的样本出现跨模态不一致）。为此构造了首个带独立文本+语音双重标签的基准DualEvasion，含60场电话会、505个Q&A问答对，分别标注文本规避（直接/规避）与声学置信度（自信/不自信）。实验表明：
- **关键技术点**：现有研究（SubjECTive-QA、EvasionBench等）均将规避检测建模为纯文本分类任务，忽略了语音通道。作者用填充停顿、犹豫、语调等韵律线索将"怎么说"操作化为说话人置信度，指出关键难点是说话人依赖性：同一声学表现对不同高管意义不同，必须做说话人感知评估。此前的语音前端研究为音频级建模提供了基础，但尚无工作把文本规避与声学置信度联合建模。
- **主要指标**：- 文本规避宏F1：GPT-5达87.4（accuracy 89.5），已接近人类水平。 - 语音置信度宏F1：最佳模型GPT-Audio仅58.5（不自信F1 38.2），Audio-Flamingo-3 51.7/30.8、Qwen2-Audio 28.0/36.2。 - 不自信类F1整体仅30
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond Speech: Dual-Domain SSL Fusion for Unified All-Type Audio Deepfake Detection](https://arxiv.org/abs/2608.29021)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-08-29
- **一句话贡献**：本文针对输入音频类型未知（语音、环境音、歌声、音乐四类）的统一全类型音频深度伪造检测问题，提出双域SSL融合框架。以EAT-large与wav2vec 2.0 XLS-R-300M为互补前端，通过逐层加权融合与token级拼接消除帧级对齐需求，经多头注意力统计池化聚合、二分类MLP头判别，并在其上叠加保守语音精炼。在AT-ADD Track 2评测集上核心双域模型达94.44% Macro-F1，
- **关键技术点**：现有音频深度伪造检测主要集中于语音，依赖音素、说话人等语音专属线索，而当前生成模型可产出音乐、歌声与环境音，待测类别未知且只需二分类输出。不同域伪影形式差异大，现有类型相关方案难以泛化。
- **主要指标**：- 核心双域模型Macro-F1：94.44% - 加入语音精炼后Macro-F1：95.58% - 挑战赛排名：第二名
- **代码**：暂无 | **Demo**：暂无

---
## [Perceptually Better, Semantically Worse: Measuring Speech Enhancement Impact on LLM-Based Voice Systems](https://arxiv.org/abs/2608.30348)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-08-31
- **一句话贡献**：语音增强（SE）常作为语音AI流水线的预处理模块，其隐含假设是提升音频质量可改善下游任务表现。本文提出输出发散率（ODR），量化SE处理相对于干净语音改变LLM意图分类结果的频率，并在2,974条SLURP音频、五种条件及Whisper large-v3与wav2vec2-large串联系统上验证。结果显示所有条件下ODR均显著大于零（p<0.001），MetricGAN+虽改善PESQ却使ODR
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- ODR：未增强加噪0.135，MetricGAN+增强0.318，未处理回声0.836 - PESQ与ODR相关性：ρ=-0.467（中等负相关） - 跨架构复现：Whisper large-v3和wav2vec2-large下表现一致
- **代码**：暂无 | **Demo**：暂无

---
## [SISER: Speaker-Invariant Speech Emotion Recognition with Entropy-Based Adversarial Training](https://arxiv.org/abs/2609.02941)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-08-31
- **一句话贡献**：针对SER中标注数据稀缺与说话人差异两大痛点，提出SISER框架，将wav2vec 2.0作为特征编码器、ECAPA-TDNN作为说话人判别器，融入基于熵最大化的对抗训练。在IEMOCAP说话人独立10折交叉验证下取得测试集UA 60.63%（WA 58.53%），相比复现基线（51.15%）提升9.48%，超越无对抗的wav2vec 2.0系统（56.46%）。
- **关键技术点**：语音中音素、说话人特性与情感状态在声学层面深度交织，SER模型在说话人独立设置下易学到说话人特有相关关系导致泛化退化。先验工作将熵最大化用于对抗解耦，但其CNN+GRU编码器与浅层FC判别器未能利用强预训练表示，弱判别器无法对残留说话人维度施压。
- **主要指标**：- SISER测试UA/WA：60.63%/58.53% - 无增强复现基线UA 51.15%；wav2vec 2.0无对抗UA 56.46% - 消融：FC→ECAPA在wav2vec 2.0上+6.49%（56.24→62.73）
- **代码**：https://github.com/slp-lab-research/siser.git | **Demo**：暂无

---
## [A Unified Uncertainty-Aware Back-End for Speaker Verification: Scoring, Normalization, and Calibration](https://arxiv.org/abs/2609.01221)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-09-01
- **一句话贡献**：说话人验证（SV）后端通常组合相似度打分、分数归一化与校准，但说话人嵌入置信度随时长、噪声、信道而变化。现有不确定性感知方法多只改进编码器，不确定度未贯穿归一化与校准。本文将每条语音表示为"后验均值+协方差"，提出统一不确定性感知后端：UIA-cosine打分、UAS-Norm与UQMF校准。ECAPA-TDNN与ResNet上EER一致下降。
- **关键技术点**：SV传统后端假设每条试听可靠性相同；短语音、噪声使某些嵌入天然不可靠。
- **主要指标**：- EER：两架构下均一致下降 - 目标-非目标分离度：均改善
- **代码**：暂无 | **Demo**：暂无

---
## [Removing Speech, Keeping Activities: A Privacy Firewall for Acoustic Sensing in Assisted Living](https://arxiv.org/abs/2609.02376)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-02
- **一句话贡献**：为解决辅助生活环境中声学感知系统采集日常活动声时泄露居民言语内容的隐私问题，本文提出"隐私防火墙"流水线：卷积 U-Net 编解码器在 log-mel 频谱域去除语音分量、保留环境活动声，全程仅用合成数据训练；下游活动识别采用 VGGish+SVM 迁移学习。在 ESC-50 和 SINS 上所有语音电平下残言语音均降为 0% VAD 可检测（Silero），ESC-50 40% 语音电平下精确率
- **关键技术点**：声学感知能非侵入监测老人日常活动，但居民与护理人员最担忧系统录制私人对话。ADAPTIVE 养老院部署中采用 VAD 触发静音捕获，遇广播语音频繁误触发导致大量活动信号丢失；且真实部署数据标注昂贵、收集窗口短，需契合实际工业部署约束（ADAPTIVE 项目经验启发）。
- **主要指标**：- ESC-50 40% 语音电平去去除后精确率/召回率：85%/85%（无语音基线 84%/83%，语音污染时 81%/75%） - VAD 可检测语音：ESC-50 100% 语音电平由 67.5% 降至 0%；SINS 各电平均为 0% - 现成模型对比（ESC-50 100% 语音，残余 V
- **代码**：暂无 | **Demo**：暂无

---
## [Direct Preference Density Alignment for Conversational Audio Equalization](https://arxiv.org/abs/2609.12607)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-11
- **一句话贡献**：大语言模型对齐通常依赖学习得到的代理奖励模型（RM），这会显著增加训练时的显存占用，且极易不稳定并遭受奖励黑客问题。离线方法如直接偏好优化（DPO）虽可绕开奖励模型，但丧失了在线探索能力；若不加优化约束，在受限连续空间中易导致格式崩溃。为此本文提出Direct Preference Density Alignment：一个无需学习代理奖励模型、同时严格保留在线强化学习优势的替代框架。作者利用约9万
- **关键技术点**：将LLM对齐到主观连续控制任务仍是重大开放挑战。传统RLHF依赖PPO与可学习奖励模型，后者易受奖励黑客影响，且PPO训练需同时维持四个LLM（训练/参考/奖励/值模型），资源开销巨大。GRPO消除了值网络，DPO则同时消除值网络与奖励模型，但DPO属于离线对比学习，缺乏主动探索；在有界连续空间中无环境约束锚定，导致格式崩溃——模型忘记合法语法约束，生成对话文本或非法坐标。
- **主要指标**：- GMRR（局部归一化贪心均值相对奖励，1.0为绝对偏好峰值）：Qwen2.5-1.5B的GRPO(β=0.5)为0.53±0.09@100%格式，混合GRPO+DPO(G=16)提升至0.60±0.17@100%格式（最优）；0.5B混合为0.56（97%）；对照ICL：Qwen2.5-0.5B
- **代码**：暂无 | **Demo**：暂无

---
## [Continue, Adapt, or Yield: In-Turn Adaptation to Overlapping Speech in Full-Duplex Agents](https://arxiv.org/abs/2609.13117)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-11
- **一句话贡献**：全双工评测通常只关心智能体是继续说话还是停止，但二值判断无法表达人类常用的第三种行为：在继续说话的同时采纳听者刚做出的贡献（可能是补充的词、更正或澄清）。本文提出 Duplex Cue 评测框架，专门评测全双工语音智能体的"回合内适应"（in-turn adaptation）。该框架将听者意图（backchannel、协作、打断）与说话者行为（不变继续、回合内适应、让出话轮）分开标注。在单模型案例
- **关键技术点**：现有多数全双工基准（如Full-Duplex-Bench、HumDial-FDBench）把重叠语音处理简化为打断时是否停止说话，用停止延迟或overlap等指标衡量，缺少描述"保留话轮的同时修正/采纳贡献"这一人类常用行为的响应类别。近期全双工综述中Repair虽出现在意图轴上，却在诊断表、状态机和覆盖表中缺失，响应轴也无"带修改地继续"这一取值，暴露出评测体系的结构性空缺。
- **主要指标**：- 主要结果（208对可比样本）：人类侧协作cue适应率68.2%、不变继续22.7%、让出9.1%；PersonaPlex协作适应率34.8%、不变继续42.4%、让出22.7%（适应率差33.3个百分点）。backchannel上两者接近（继续71.6% vs 70.4%）；打断上模型更常让出（
- **代码**：暂无 | **Demo**：暂无

---
## [CRAF: Cross-View Residual-Aware Fusion for Deepfake Speech Detection](https://arxiv.org/abs/2609.13842)

- **方向**：语音前端（深度伪造语音检测） | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-09-12
- **一句话贡献**：针对深度伪造语音检测对未知新型欺骗攻击泛化不足的问题，本文提出跨视角残差感知融合框架 CRAF，以自监督（SSL）表示为主、听觉大语言模型（ALLM）为高层次指导，通过交叉注意力、残差学习与 SSL 优先融合联合建模互补信息。在 ASVspoof 5 开放条件下，CRAF（Kimi-Audio）取得 Eval EER 5.96%、minDCF 0.1192，优于 XLS-R+AASIST 的 9.
- **关键技术点**：SSL 预训练模型捕获细粒度声学特征，ALLM 提供高层语义上下文，两者互补；但直接拼接式融合对两视角共享信息与各自特有互补信息不加区分，引入冗余并削弱检测关键的 SSL 细粒度信息。
- **主要指标**：- CRAF (Kimi-Audio)：Eval EER 5.96% | minDCF 0.1192 | Dev EER 2.41% - 基线 XLS-R+AASIST：Eval EER 9.78% - 基线 Kimi-Audio+AASIST：Eval EER 7.35% - 近期单系统 ASTD
- **代码**：暂无 | **Demo**：暂无

---
## [Subphonetic Acoustic Modeling via Optimal Transport for Pronunciation Assessment](https://arxiv.org/abs/2609.13694)

- **方向**：语音前端（发音评测 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-12
- **一句话贡献**：发音评测需要时间精确、诊断上可解释且忠实于学习者实际发声的声学证据，但现有模型在识别与分割间存在根本权衡。作者提出拓扑感知的逐帧声学模型，将每个音素展开为有序次音素状态，并用最优时序传输分类（OTTC）学习稠密单调的帧到状态指派。在TIMIT、Buckeye、L2-ARCTIC上分割精度超过Charsiu等神经基线，并在SO762上取得0.084音素MSE、0.617 PCC的最佳音素级APA性能
- **关键技术点**：HMM强制对齐依赖多状态拓扑获得音素内部结构，但解码受转录约束不灵活；CTC可免transcript识别但blank主导、后验尖峰，且次音素线索被忽略。
- **主要指标**：- TDFA分割：Ours–10ms在TIMIT dev/test的TSE为36.37/38.12毫秒 - 消融：同拓扑下CTC换OTTC使TD F1 38.61→62.91、TSE 78.14→40.64ms - 下游APA（SO762）：音素MSE 0.084、PCC 0.617 - MDD F
- **代码**：暂无 | **Demo**：暂无

---
## [VoiceTrace: A Benchmark and Retrieval Framework for Who-Said-What Speech Retrieval](https://arxiv.org/abs/2609.18521)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：现有语音检索基准只回答"说了什么"，忽略"谁说的"。本文提出 who-said-what 混合检索任务：查询由文本与参考语音联合指定内容与说话人，并构建 VoiceTrace-Bench（训练 186K、人工质检评测 2,080 条）及两阶段框架 VoiceTrace（VoiceTrace-Emb 嵌入召回 + VoiceTrace-Reranker 联合判分）。实验显示 Reranker 在 L
- **关键技术点**：现有基准（LibriSQA、SLUE 等）仅度量语义相关性；级联方案（ASR+文本检索+说话人识别）对两路信号独立处理、误差跨级传播，无法捕捉内容与说话人的联合相关性。会议、播客等真实场景需要用自然参考语音指定说话人，该任务此前无人系统化。
- **主要指标**：- LibriSQA：Reranker R@1 0.9015、nDCG@10 0.9385，优于 CLSR（R@1 0.8504）与 Whisper+BGE（0.8370） - SLUE-SQA-5：nDCG@10 0.5593、R@10 0.8010，大幅领先 WavRAG 的 0.3623 - 
- **代码**：https://caml-labs.github.io/VoiceTrace | **Demo**：https://caml-labs.github.io/VoiceTrace

---
## [Encoder Awakening via Adapters: Effective Domain-Adaptive Fine-tuning of Speech-LLMs](https://arxiv.org/abs/2609.17981)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：针对 Speech-LLM 在儿童语音、方言语音等声学域偏移场景下微调失效的问题（CE 损失仅作用于 LLM 输出，编码器难以获得充分适配且易灾难性遗忘），本文提出 EAVA 两阶段域自适应微调方法：先在每层编码器插入轻量残差 adapter 并仅训练 adapter"唤醒"编码器，再联合微调 adapter、编码器、投影层与 LLM LoRA。在 OGI、MyST、CORAAL 三个域偏移数据集
- **关键技术点**：Speech-LLM（编码器+投影层+LLM）在通用域 ASR 上表现强劲，但迁移到儿童/方言语音时性能骤降。根本矛盾在于：占主导的 LLM 使 CE 梯度对编码器更新不足，而直接全量微调编码器又会破坏预训练知识；多阶段对齐方案面向从零整合原始编码器，不适用于域自适应微调。
- **主要指标**：（test WER%，Canary-Qwen+64 维 adapter）： - OGI：9.05（vanilla 微调 10.95，先前 SOTA 11.60） - MyST：8.04（vanilla 8.37，先前 SOTA 8.50） - CORAAL：8.54（vanilla 8.87，先前 
- **代码**：https://github.com/morganshi/EAVA | **Demo**：暂无

---
## [Correlation-Guided Encoder Selection for Multi-Encoder Large Audio-Language Models](https://arxiv.org/abs/2609.18041)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：针对多编码器大型音频语言模型（LALM）中编码器组合依赖直觉或穷举融合训练、搜索开销随组合数爆炸的问题，本文提出 CUES——一种免训练编码器选择启发式：仅用各编码器单独评测的聚合分数，计算类别级与任务级 Pearson 相关，据此分配锚点、互补与可选分歧角色。在 XARES-LLM 基准、冻结 SmolLM2-135M 骨干（LoRA）的五折交叉验证中，Track A 选出 Whisper-me
- **关键技术点**：LALM 通常仅接 Whisper 类 ASR 编码器，对环境声与音乐能力弱；多编码器融合可补足，但选组合需逐一融合训练评估，12 编码器池选 3 即需训 220 个融合模型，单卡预算下不可行，且易引入冗余表示。
- **主要指标**：- Track A 平均测试分：CUES 三件套 0.771±0.002，较最强单编码器 Wsp-med（0.739）相对 +4.3%，超最强贪心基线 0.755，并超 7 倍参数量的 Whisper-large-v3（0.746） - Track B 平均测试分：CUES 两件套 0.589±0.
- **代码**：暂无 | **Demo**：暂无

---
## [TeleAntiFraud 2.0: A Refreshable, Profile-Grounded, and Audio-Based Benchmark for Telecom Fraud Detection](https://arxiv.org/abs/2609.18748)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：电信话费术快速演变且刻意仿照正规客服通话，现有音频欺诈基准既无法纳入新骗局模式，又因非欺诈负例来自无关话题而依赖词汇捷径。本文提出混合树反欺诈生成流水线：将在线案件摘要转为档案化场景，扩展为共享上下文的混合对话树，经六智能体协作生成对话后由 TTS 渲染为角色匹配语音，并以每月不可变冻结快照组织成 TeleAntiFraud 2.0（每快照 900 通中文通话，600 欺诈、300 近域非欺诈）。
- **关键技术点**：固定测试集无法吸收发布后新出现的冒充机构、索要行为与话术模式；负例若来自无关领域，模型靠主题或数据源捷径即可满分，无法检验"凭完成轨迹中的欺诈行为定标签"的真实能力。TeleAntiFraud-28k 虽含音频但不可刷新，且音频文件名前缀与标签相关。
- **主要指标**：- 负例难度探针：LR/SVM/RoBERTa 在无关与普通负例上 Macro-F1 均 1.000，近域兄弟负例跌至 0.650–0.680，bigram 重叠 0.005→0.274 - 线性可分性：同一 TF-IDF+SVM 在 TAF-28k-ASR 上 Macro-F1 0.995，本基准
- **代码**：https://anonymous.4open.science/r/TeleAntiFraud-2_0-EEB2/ | **Demo**：暂无

---
## [CoReLoop: Parameter-Efficient Controlled Recurrent Refinement for Audio Deepfake Detection](https://arxiv.org/abs/2609.19818)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对音频深伪检测器对未见攻击泛化差、扩充攻击数据不现实的问题，提出 CoReLoop：在不改动冻结 SSL 检测器（W2V-BERT 24 层、598M 参数）任何原始参数、不新增数据的条件下，通过受控循环精炼让多次编码器前向真正提升检测。作者先诊断出朴素递归复用会把 pooled EER 从 4.85% 恶化至最高 64.68%，进而用 LoopBridge、循环专属 LoRA、UpdateGa
- **关键技术点**：SSL 编码器加分类器的深伪检测器在未见攻击上泛化有限，而已有循环深度方法假设共享层可端到端训练，直接套用冻结检测器会因输入输出空间错配导致性能崩塌。
- **主要指标**：- Pooled EER（T=2）：3.74%（基线 4.85%，相对降 22.9%，10/14 测试集改善） - 单趟 LoRA 对比 4.24%：CoReLoop 优 0.5 点，证明增益来自递归模块而非 LoRA 本身 - 自适应 halting：3.73%@平均 1.18 趟，较固定双趟降 
- **代码**：暂无 | **Demo**：暂无

---
## [Robust Workflow Generation via Adversarial Learning for Audio Deepfake Detection](https://arxiv.org/abs/2609.20063)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对音频深伪检测器在真实噪声、压缩、编解码等扰动下泛化失败的问题，提出 ROGUE 框架，把检测工作流构建为扰动下的序贯决策：扰动智能体从可学习类别分布中采样最具破坏性的音频变换，策略智能体（LLM/DSPy 控制器）自适应选择编排检测工具。在 15 种扰动上平均准确率 0.91，较无对抗 DSPy 基线（0.88）和最强专用检测器 DF_Arena_1B（0.89）均有提升，跨数据集平均 0.9
- **关键技术点**：现有深伪检测器在受控条件下性能强，但在噪声、压缩、混响、神经编解码等真实损坏下严重退化，且没有单一检测器能在所有条件下稳定领先；既有 LLM 工作流生成只优化良性输入，缺乏对扰动与分布漂移的鲁棒建模。
- **主要指标**：- 平均鲁棒准确率：0.91（DSPy 0.88，DF_Arena_1B 0.89） - EnCodec 压缩：0.67（HuBERT 0.56，DSPy 0.62）；Opus：0.72（基线最佳 0.69） - 跨数据集平均：0.95（DSPy 0.92），CodecFake/In-the-Wil
- **代码**：暂无 | **Demo**：暂无

---
## [VākQA: A Benchmark and Evaluation Study for Telugu Spoken Factoid Question Answering](https://arxiv.org/abs/2609.19879)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对泰卢固语语音问答基准空白及低资源语言自动评测可靠性未量化的问题，提出 VākQA：首个泰卢固语语音事实问答基准，含 2,001 对问答、2.53 小时真实竞赛音频、双语转写与人工校验参考答案。先用 400 条人工评分校验评测方法，发现 Gemini-as-judge 与人类相关性最高（Spearman ρ=0.86）但严格度非均匀，小模型裁判会系统性错罚表述不同的正确答案。基准测试表明专有模型
- **关键技术点**：现有 SQA 基准多为英语或以 TTS 合成/翻译而来，泰卢固语仅有文本基准；EM/F1 对释义与 ASR 噪声脆弱，LLM-as-a-judge 在低资源语言上的可信度此前未被系统验证。
- **主要指标**：- 裁判与人类相关性：Gemini ρ=0.86、τ=0.77、MAE=0.46；EM ρ=0.37、F1 ρ=0.49 - QA 得分（1–5）：oracle 泰语文本 3.63、直接语音 3.28、ASR 文本 3.09–3.40、ASR→MT 级联 2.44–2.80 - 开源最佳 Gemma
- **代码**：https://hf.co/datasets/Bhavanaakkiraju/VakQA | **Demo**：暂无

---
## [A Cross-Lingual Acoustic Disease-Alignment Framework for Respiratory Health Assessment from Spontaneous Speech](https://arxiv.org/abs/2609.19398)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：自发语音是无创评估呼吸健康（如 COPD）的可扩展信号，但疾病相关声学改变与语言特有音系、韵律变化纠缠，导致单语模型跨语言失效。本文提出跨语言疾病对齐框架 CL-DAF：基于 201 名英语者与 75 名新采集孟加拉语者构建共同 272 维声学表征，用带符号 rank-biserial 效应量与语言不变性分数（LIS）筛选疾病方向跨语言一致的特征。孟加拉语单语 COPD 检测 AUC 0.849，
- **关键技术点**：现有呼吸语音研究均在单语队列内开发，缺乏跨语言可复用的声学标志物；单语内判别力强的特征在新语言中可能变弱甚至极性反转，单语 AUC 高并不代表适合多语临床建模，核心问题是"哪些疾病信号分量在语言切换后仍可靠"。
- **主要指标**：- 孟加拉语单语内 AUC：0.849±0.026（BAcc 0.765） - 全 272 特征迁移 AUC（EN→BN / BN→EN）：0.663 / 0.488 - CL-DAF 26 特征迁移 AUC：0.825 / 0.722；符号反转子集仅 0.268 / 0.341（显著低于随机，负对
- **代码**：暂无 | **Demo**：暂无

---
## [Music Hallucination in Audio-Language Models: A Hierarchical Formulation and Empirical Study](https://arxiv.org/abs/2609.20195)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：音频语言模型常生成自信却无音频依据的音乐描述，而现有幻觉基准仅把音乐当泛音频、以"参考未提及即幻觉"误判。本文首次将音乐幻觉形式化为按可验证性划分的五层感知落地失败（声音事件/时序/调性/风格/情感），提出矛盾式三值判决与多范式诊断框架 MuseDiag：硬层用信号工具客观核验，软层用 LLM 裁判。评测 9 个模型后人声误知是普遍弱点、调性是架构分水岭，仅 Audio-Flamingo-3 三范
- **关键技术点**：音乐描述天然选择性输出，正确属性未被提及不等于幻觉，单一目标存在性检查无法覆盖乐器、人声、速度、调性、风格、情感等异质证据需求；此前未回答"哪层失效、为何失效、缓解能否跨范式迁移"。
- **主要指标**：- Audio-Flamingo-3 最优：探测 Acc 74.0%、总幻觉率 25.8%、软层 HR 9.7%、结构化 Avg Acc 61.0% - 人声幻觉率全模型居高 45.9%–61.3%；自由生成调性幻觉率跨 34.8%–90.5% - 调性分化：Qwen2.5-Omni key 准确率
- **代码**：暂无 | **Demo**：暂无

---
## [OmniVChat: Synthesizing, Benchmarking, and Training for Native Audio-Visual Dialogue](https://arxiv.org/abs/2609.21465)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：论文定义OmniVChat任务：全模态模型直接同时接收用户音视频流并输出文本回复，查询隐含在音画内容中，不依赖文本提问、外部字幕或ASR级联，以降低延迟并保留韵律与视觉线索。针对真实数据稀缺与开放回复难以评估两大瓶颈，作者提出三件套：OmniVChat-Studio多智能体合成引擎（1080P/44.1kHz音视频对话+分级评分细则）、OmniVChat-Bench（2800条合成实例+360条真
- **关键技术点**：全模态模型做原生视听对话时缺少"用户举着设备自拍提问"的公开数据，且好回复需兼顾环境、表情、附近物体，表达方式多样，关键词匹配式评测失效。近期智能体系统与视频生成的进展使"以生成服务理解"成为可行路径。
- **主要指标**：- Bench均分：0.652（基线Qwen3-Omni-Instruct 0.465），真人集0.632（基线0.402），RE 18.38，风格0.992 - 关键对比：与最强基线Gemini系列相比，Mean上0.652略低于Gemini-3.5-Flash的0.667，但Human上0.63
- **代码**：暂无（论文承诺后续开源Bench与RL训练代码） | **Demo**：暂无

---
## [GenTraceBench: A Benchmark for Tracing Audio Deepfakes Across Pre- and Post-training Stages](https://arxiv.org/abs/2609.21738)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：针对TTS部署普遍经SFT/DPO/GRPO适配后生成器指纹是否依然有效的问题，提出首个覆盖同一生成器系列预训练与后训练阶段的音频深伪溯源基准GenTraceBench：5架构、16变体、固定文本与说话人prompt生成的49728条语音，以train-on-foundation、test-on-adapted协议评测检测、归因与开集验证。DPO/GRPO大体保留指纹（归因变化不超过1.39点），
- **关键技术点**：ASVspoof、WaveFake等现有音频深伪语料多评测固定的完整训练生成器，ShiftySpeech与STOPA面向跨系统与组件级扰动，均未回答生成器经过自身SFT与RL对齐后，取证前端捕获的模型特异指纹能否存续。
- **主要指标**：- 归因下降（W2V-BERT三次验证选点均值）：RL对齐0.13±0.23点，CosyVoice2 SFT 0.64±0.06点，Vevo2 SingNet-only 10.15±0.97点，后两者bootstrap区间均不含零 - 检测：CosyVoice2 SFT降至87.28%，F5-TTS
- **代码**：暂无（论文承诺将公开该基准） | **Demo**：暂无

---
## [Samsone: A Family of Open Small Audio Language Models for On-Device Inference](https://arxiv.org/abs/2609.21666)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：音频大模型动辄3B-9B参数，难以满足端侧低延迟与隐私需求，现有小模型推理弱且缺乏真实手机部署验证。本文提出Samsone家族（99M/134M/356M）：Whisper-Tiny编码器经特征池化与投影器接入SmolLM2-135M/360M解码器，在ReasonAQA+AudioSkillsXL公开数据上单阶段微调。Samsone-134M在MMAU以61.33平均分刷新同级SOTA并超越8.
- **关键技术点**：音频SOTA大模型普遍3B-9B，隐私敏感与离线场景需要十亿参数以下的端侧模型；早期SALM如Pengi（323M）训练文本多样性不足难以推理，Mellow（167M）仅部分缓解，且移动部署验证几乎空白。
- **主要指标**：- MMAU test平均分：Samsone-134M 61.33，较同级最强基线Mellow-167M（53.34）高8.0，语音子域47.90领先约12；99M即达58.13仍超Mellow，参数少40% - MMAU-Pro：134M 37.57、99M 36.83，对Mellow（27.50
- **代码**：https://github.com/SamsungLabs/samsone | **Demo**：暂无

---
## [Enhancing Audio Reasoning via Semantic Summary Prediction](https://arxiv.org/abs/2609.20849)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：大型音频语言模型（LALM）存在"推理鸿沟"：显式 Chain-of-Thought 反而比直接回答准确率更低（SALMONN 上 MMAU 从 36.02% 跌至 18.03%），作者假设是长推理链使注意力漂离音频输入。本文提出 SPARE：在 CoT 序列前注入一个寄存器 token，用余弦相似度损失将其末层隐状态与结论的 Sentence-BERT 语义嵌入对齐，训练后丢弃全部辅助参数。SA
- **关键技术点**：LALM 生成冗长中间推理步骤时，注意力从声学信号转向已生成的文本 token，导致流畅但脱离音频的答案，CoT 提示甚至低于直接回答。现有缓解方案依赖大规模监督数据堆叠或计算昂贵的强化学习，缺乏训练期架构正则化路线。
- **主要指标**：- MMAU：58.03%（±1.50），MMAR：40.32%（±0.57） - 关键对比：较 SFT（54.65%）提升 3.38%，较 Audio MuToR（53.02%）提升 5.01%；零样本 CoT 崩溃至 18.03% 凸显推理鸿沟问题；与工业级模型仍有差距（Audio Flamin
- **代码**：https://github.com/FrancescoBonzi/SPARE | **Demo**：https://my-demo-hub.github.io/spare/

---
## [AURA: Uncertainty-Routed Activation Editing for Acoustic Grounding in Speech Foundation Models](https://arxiv.org/abs/2609.23979)

- **方向**：语音大模型； | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：Whisper等AED语音基础模型ASR性能优异，但在非语音、弱声学证据或 imperfect 标签输入下仍会输出流畅却无声学支撑的幻觉文本。本文提出AURA超高效表示编辑方法：冻结全部预训练权重，对解码器交叉注意力头施加稀疏缩放-平移编辑，并用三个交叉注意力不确定性特征（过度集中、熵弥散、帧间跳变）动态路由编辑强度。在非语音音频上无需预先识别幻觉头，将幻觉率从89.18%降至1.94%且不损坏干
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- HRnorm：89.18%降至1.94%（15轮），25轮达0.93% - MyST WER：14.2（Large-v3），优于LoRA 14.4与全量微调14.9 - TED-LIUM 3 WER：7.8，与LoRA 7.9持平 - FluencyBank WER：16.4（Medium），零
- **代码**：https://github.com/balaji1312/aura | **Demo**：暂无

---
## [OmniEcho: Spatial Audio Understanding for Embodied Agents](https://arxiv.org/abs/2609.23407)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：本文聚焦具身智能体的空间音频理解问题：现有全模态大模型几乎只处理单声道语义音频，无法利用一阶高保真环绕声（FOA）线索对视野外或遮挡声源进行定位与导航。作者提出 OmniEchoBench——覆盖 6 类任务、基于 30 个真实环境采集、含 197 个场景、2972 条问答与 900 条导航样本的统一基准，并配套可控空间音频渲染管线合成人机视觉一致的百万级训练数据。模型 OmniEcho 在 Qw
- **关键技术点**：以 Qwen3-Omni-30B-A3B 为主干，设双路音频编码：原生音频塔接收 W 通道下混的单声道信号以保留语义 token（冻结）；另设轻量 FOA 编码器，输入 5 通道表征（W 通道 log-mel 谱加三轴主动强度 ix、iy、iz 与扩散系数 delta），输出 384 维空间 token，重采样至 7Hz 音频网格后经可训练投影器嵌入 LLM，并插入对应语义音频 token 之后。 **核心创新：** (1) 首个面向全模态具身智能体的真实录音空间音频基准 OmniEchoBench，统一感知问答与声音导航两套评测；(2) 统一 FOA 渲染框架，由时变声源轨迹与听者位姿经球谐
- **主要指标**：- 整体准确率（音视频）：28.5，对比基座 Qwen3-Omni 18.5，差值 +10.0；最强空间音频基线 SO-7B 为 11.4 - 音频单模态整体：21.8，超过所有单声道与 FOA 基线 - 导航 SR/SPL：16.2/11.5，与文本引导最强基线 InternVLA-N1（17.8
- **代码**：暂无 | **Demo**：暂无

---
## [Listen Then Reason: Perception-Grounded Test-Time Reinforcement Learning for Large Audio-Language Models](https://arxiv.org/abs/2609.23589)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：LALM 推理常依赖语言先验而非真实声学证据，且现有无标签测试时强化学习（TTRL）的多数投票奖励与模态无关，易强化语言捷径、加剧感知欠利用。本文通过注意力掩码量化逐层感知依赖，发现依赖峰值位于中间层，其与任务准确率（r≈0.51）及音频因果贡献（r≈0.59）正相关；据此提出感知接地 TTRL（PG-TTRL），以轨迹级声学接地分数校准 GRPO 优势，在 MMAR、MMAU 上最高提升 4.6
- **关键技术点**：以 Qwen2.5-Omni（3B/7B）为策略模型、冻结副本为参考模型，音频经编码器投影进入 LLM 表征空间；分析时对文本到音频的跨模态注意力施加掩码（置为负无穷），以原始与掩码两种条件下问题及选项 token 池化表征的余弦距离定义层级感知依赖。 **核心创新**：(1) 提出感知-推理边界层概念，证明峰值感知依赖与任务准确率及屏蔽音频后的性能下降量正相关，确立声学接地的因果价值；(2) 定义轨迹级接地分数 gi（full 与 mask 两次 teacher-forcing 逐 token 对数概率差均值）与声学接地边际 s（多数派与少数派 gi 之差），归一化映射为可靠性权重 r 介于
- **主要指标**：- Greedy（MMAR，7B）：56.0，较 Base +2.8、较最强基线 TTRL +0.1 - Avg@8（MMAR，7B）：51.9，较 Base +4.6、较 TTRL +3.9 - Avg@8（MMAU，7B）：67.2，较 Base +4.9、较 TTRL +3.0 - Maj@8
- **代码**：暂无 | **Demo**：暂无

---
## [ParA-LLM: A Unified Approach to Paralinguistic and Acoustic Speech Understanding](https://arxiv.org/abs/2609.22771)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：现有音频大模型在ASR上接近人类，但对副语言层面（说话人特质、表达变化、声学环境）理解薄弱：GPT-4o-Audio在自建基准仅36%准确率，而人类达78%。本文提出涵盖22项副语言特性的分类体系，通过声学仿真与模板/LLM生成构建120万条音频-QA数据，采用"原子属性到多属性联合"的两阶段课程训练ParA-LLM，并发布6000题的ParA-Bench。ParA-LLM总准确率43.53%，超
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- ParA-Bench总准确率：43.53% - Speaker-Speech：55.85%（全场最优） - Acoustic：34.80%（低于GPT-4o-Audio的41.85%） - MMAU-Pro Speech：42.09%（较基线+1.13） - MMAR Speech：42.86%
- **代码**：暂无（论文承诺发布模型、基准与数据） | **Demo**：https://nishitanand.github.io/paralinguistic-understanding-llm/

---
## [MECT: Mixture of Experts with CNN-Transformer Network for Speaker verification](https://arxiv.org/abs/2609.24061)

- **方向**：语音大模型； | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：说话人验证全监督模型此前从未引入混合专家机制。本文提出MECT，首个在CNN-Transformer骨干中集成MoE的全监督SV模型，系统比较句子级/帧级与稠密/稀疏四种路由方案，仅增加0.17M参数即较无MoE基线取得平均EER相对提升4.7%、minDCF提升7.8%。MECT-B2（9.57M参数）在VoxCeleb1刷新SOTA，Vox1-O/E/H minDCF达0.012/0.026/
- **关键技术点**：现有SV中的MoE仅用于自监督预训练模型的层间融合微调，全监督端到端模型尚未利用动态专家路由；同时流式嵌入提取在短分块下性能严重退化。
- **主要指标**：- Vox1-O minDCF：0.012（EER 0.22%） - Vox1-E minDCF：0.026（EER 0.28%） - Vox1-H minDCF：0.048（EER 0.52%） - CN-Celeb EER：4.87%（minDCF 0.297） - 流式100ms块 Vox1-
- **代码**：https://github.com/ant-research/AntSpeaker | **Demo**：暂无

---
## [Boundary and Intra-Segment Learning for Partial Audio Deepfake Localization](https://arxiv.org/abs/2609.25822)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：针对仅篡改语音局部区域的部分音频深度伪造定位难题，本文提出边界与段内学习框架 BISL。现有方法多依赖边界位置识别，却忽略真实与伪造转换处的特征变化建模，同时连续真伪区段的整体特性未被充分挖掘。BISL 通过对相邻帧特征差分构建边界标签以刻画可信度转换，并利用段内均值与标准差聚合表示及紧致性损失捕捉区段整体特性，联合帧级、边界级与段级三任务监督实现细粒度定位。在 PartialSpoof 上取得 
- **关键技术点**：部分音频伪造只替换语句中选定区域，真伪内容在同一话语内共存，需在帧级别定位篡改区间。现有定位方法或做帧级检测，或利用边界注意力与图网络挖掘转换信息，但普遍只关注边界位置判别，未显式建模表征真伪转换的特征差异；同时连续真/假段落的整体统计特性长期被忽视，限制了细粒度定位精度。
- **主要指标**：- PS EER：2.52%（优于 BFC-Net 2.73%、SAL 3.07%、BAM 3.58%，相对 SOTA 降低 7.69%） - PS F1：97.40%（SAL 97.06%、BFC-Net 96.69%） - HAD EER：0.07%，与 SAL 0.06% 相当 - HAD F
- **代码**：暂无（承诺录用后开源） | **Demo**：暂无

---
## [REVE: Efficient Hallucination Correction for Large Audio-Language Models via Reused Encoder States](https://arxiv.org/abs/2609.26028)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：大型音频-语言模型（LALM）生成的描述常提及输入中不存在的声学事件，且幻觉发生在事件提及级别，仅凭文本或 token 概率难以核验。现有事后方案需外接 CED 等独立音频标签器，被迫引入第二个音频编码器并再次波形前向编码，参数与延迟开销显著。本文提出 REVE，直接复用目标模型生成描述时已计算的投影前音频编码器状态作为声学证据：帧级分数统计读出与四段时序均值读出互补刻画事件存在性，经类别感知校准
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无（论文承诺后续在 GitHub 发布处理/评测/复杂度分析脚本） | **Demo**：暂无

---
## [Reward-Tilted On-Policy Distillation for Acoustic Grounding in Audio-Language Models](https://arxiv.org/abs/2609.28778)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：音频语言模型（ALM）常借助文本捷径答题而忽视声学证据，导致"伪接地"。本文提出奖励倾斜在线蒸馏 RT-OPD：在同一问题与学生自生成文本下，让冻结教师分别在有音频与无音频条件下预测下一 token，以两者对数概率之差定义全词表奖励，用指数倾斜重塑教师分布，得到突出声学证据的蒸馏目标，再沿学生在线轨迹做反向 KL 蒸馏。在 MMAU、MMAR、ADQA-clean 三个基准上稳定超越 Vanill
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：与Demo https://github.com/KaiyangLi1992/RT-OPD | **Demo**：https://github.com/KaiyangLi1992/RT-OPD

---
## [TEMA: Evidence-Grounded Temporal Question Answering in Multi-Turn Multi-Audio Dialogs](https://arxiv.org/abs/2609.30029)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：多轮多音频时序问答要求模型在追问、录音切换与历史引用中持续追踪目标事件，恢复每条时间轴上的完整实例及其边界，才能完成时间计算与比较。本文提出TEMA框架：每轮依次生成Route（限定音频范围）、Span（把所有匹配区间描述为条件化音频字幕）、Reason与Answer，将事件感知与循证回答连接起来。配套构建40,704段对话的TEMA-Dialog语料与证据-答案联合评测的TEMA-Bench，训
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/KadeeYoung/TEMA | **Demo**：暂无

---
## [AEGIS: Audio Endogenous Guarding via Internal Signals Against Large Audio-Language Model Jailbreaks](https://arxiv.org/abs/2609.29287)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：本文针对大型音频语言模型（LALM）面临的异构音频越狱攻击（语义混淆、多语言、副语言风格、波形扰动等），提出一个关键问题：越狱成功究竟是模型没识别出有害意图，还是识别之后没能触发拒绝？作者通过逐层探针分析发现风险信息在中间层仍可解码，但深层拒绝倾向接近于零，将此解耦现象命名为"风险-拒绝鸿沟"。据此提出 AEGIS 端到端防御：用轻量 MLP 风险门读取中层隐藏状态得到连续风险分，据此选择性激活后
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/azzzzliao/aegis-audio-defense | **Demo**：暂无

---
## [PTC-Bias: Phoneme-Level Temporal Competition for Bias Retrieval and Post-Decoding Correction in Speech LLMs](https://arxiv.org/abs/2609.28727)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：本文提出 PTC-Bias，一个面向 SpeechLLM 的音素级时序竞争两阶段上下文偏置框架。预填充阶段，PTC Retrieval 在帧同步音素解码基础上对候选发音做时序竞争，产出精简偏置词表及对应语音区间；解码后，PTC Correction 在区间内对检索词与不匹配转写片段做第二次局部竞争，选择性纠正近同音与词切分错误，同时保留正确转写。两阶段共享同一音素后验，无需额外 SpeechLLM
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/aizhiqi-work/PTC-Bias | **Demo**：暂无

---
## [A Harness for Synthesizing Diverse Naturalistic Full-Duplex Conversations](https://arxiv.org/abs/2609.28806)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：本文提出一个可编程控制的语音数据合成harness（管线），用于批量生成带意图标注的英/中双语两通道全双工对话语音，直指真实语料对打断、附和、旁聊等事件缺乏可控性与意图标签的痛点。LLM仅编写含说话人、文本、对话行为与依附关系的关系事件列表，不预测绝对时间戳；随后经TTS独立渲染、强制对齐测词界、按锚点与偏移装配到共享时钟上，覆盖8大家族42种现象。论文以生成消融、语义VAD标注恢复和Moshi微
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：与Demo：暂无 | **Demo**：暂无

---
## [To Trust or Not to Trust: Retrieval-Augmented Fact Checking in Speech](https://arxiv.org/abs/2609.30227)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：本文提出 VeriSpeak：面向大音频语言模型（LALM）的语音事实核查探针基准，含 3879 条时间、地理、关系三类语音声明，标签真假平衡，声学与文本证据跨模态。论文系统检验核查能力能否从文本迁移到语音，以及检索与显式推理能否弥合模态差。核心发现是该迁移并不自动发生：语音输入平均准确率骤降约 5 个点到 86.1% 之间波动，单纯检索收益有限，模型常把检索文本误当作待核查声明，而"检索加推理"
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无（数据集 Hugging Face: abhiram4572/VeriSpeak）

---
## [Exploring a Single Autoregressive LLM for Unified Target Speech Extraction across Synchronous and Asynchronous Inference](https://arxiv.org/abs/2609.29238)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：本文提出 TSE-Omni，用单一自回归 LLM 主干统一目标语音提取的两类线索：时间同步线索（唇动、协同手势）与时间异步线索（注册语音、文本）。传统范式按线索单独训练部署提取器，视觉体系还需损坏匹配训练才鲁棒。TSE-Omni 利用 next-token prediction 的天然属性：每一步都以自身已预测的目标语音语义 token 为条件，形成连续刷新的"自注册"上下文，初值来自异步音频或文
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无（无 repo 与权重） ｜ Demo：https://alexwxwu.github.io/tseomni-main/ | **Demo**：https://alexwxwu.github.io/tseomni-main/

---
## [Learning Natural Conversational Behavior in Tandem Speech-to-Speech Models with Randomized Guidance](https://arxiv.org/abs/2609.30773)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-28
- **一句话贡献**：串联式语音到语音（tandem S2S）架构如 KAME 用异步 LLM 后端在用户说话期间向前端持续推送候选回复作为引导流，从而兼得全双工交互的低延迟与文本 LLM 的知识能力。但监督微调需要中间引导轨迹，而真实对话录音只包含最终回复，KAME 原本要逐条样本调用模拟器 LLM 生成逐渐收敛到目标回复的引导序列，成为规模化使用真实语音的数据准备瓶颈。本文提出随机中间引导：训练时末位更新用目标回复
- **关键技术点**：级联 ASR-LLM-TTS 延迟破坏对话流畅性，Moshi 等全双工模型知识推理有限；KAME 让异步文本 LLM 以 2 Hz（每 0.5 秒）基于用户部分输入向全双工语音前端推送候选回复组成引导流（原文称"oracle"流）。训练时普通对话数据缺少该中间引导，原方案需对每条训练对话逐例 LLM 模拟生成收敛到目标回复 y 的引导轨迹，无法扩展到大规模真实语料。
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Who Says What: Symbolic Trimodal Binding Mechanisms in Audio-Visual LLMs](https://arxiv.org/abs/2609.31193)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-28
- **一句话贡献**：本文系统研究音视频大模型（AVLLM）在多说话人对话视频中如何完成"文本-语音-视觉"三模态符号绑定。作者发现模型涌现出模态特异的符号ID机制：听觉属性被编码为记录说话时序的时间ID，视觉属性被编码为记录画面位置的空间ID，绑定经锚点ID提取、目标ID选择、特征检索三阶段完成。借助表征相似性分析（RSA）与因果中介分析（CMA），作者定位绑定失败主要发生在目标ID选择阶段，即音-画对齐的根本缺陷，
- **关键技术点**：video-SALMONN2+（7B）、Qwen2.5-Omni（3B/7B）、MiniCPM-o-4.5（9B）等AVLLM在单镜头多说话人视频（画面每帧同时出现多个候选人）中频繁把话语归属到错误人脸。LLM/VLM的一模态与双模态绑定已被证实使用内容无关的符号ID，但AVLLM的三模态绑定机制与失败位置仍是黑箱。 **方法：** 作者构造4只动物说话人分布在四象限、各说一个随机国家名的玩具数据集，定义AAVR（声音锚点检索视觉目标）与VAAR（视觉锚点检索语音内容）两个双向绑定任务。先用上下文priming诱导正确绑定，对每层注意力输出做RSA，与时间ID、空间ID、语义内容三个假设空间算
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Louder, Longer, Livelier: Acoustic Shortcuts and Underspecified Rationales in Speech LLM Judges](https://arxiv.org/abs/2609.36979)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-30
- **一句话贡献**：语音大模型正日益充当TTS与语音交互质量"评审"甚至训练奖励信号。本文首次系统刻画语音评审的模态特有风险"声学捷径"：评审把易感知的声学线索（音量、内容丰富度、情绪演绎）误当作质量证据，或给予远超人类听众的权重。作者对六个语音评审做控制变量审计，发现评审系统性偏好更响、内容更丰富的音频，并把 Happy 等情绪演绎转成质量偏好；更令人担忧的是，其配套理由解释反复复用水泛化的"自然度、韵律"等评价词
- **关键技术点**：语音质量多维且依赖细粒度声学感知，MOS等人工听测慢而昂贵，神经MOS预测器不透明、难泛化；SpeechJudge、SQ-LLM、UniSRM等专用评审与Gemini等通用音频大模型正被用于打分、偏好选择与奖励建模。文本评审已知存在位置、长度偏差，但语音评审是否以目标准则可辩护的方式使用声学线索，此前从未被系统检验。 **方法：** 提出声学捷径审计框架：对语音刺激做单一因子控制操纵，检验其是否系统性改变最终判断，并在改变发生时追问理由是否点名该线索；对可能合理影响感知的因子引入人类偏好校准作为基准。共审计六个评审：SpeechJudge-BTRM、SpeechJudge-GRM、UniSRM
- **主要指标**：（仅标题，未精读）
- **代码**：/Demo：https://huggingface.co/datasets/mingyue66/SpeechJudgeAudit/（语音评审审计工具集） | **Demo**：https://huggingface.co/datasets/mingyue66/SpeechJudgeAudit/（语音评审审计工具集）

---
## [ReDimNet2+: Multi-Corpus Data Scaling for Robust Speaker Verification](https://arxiv.org/abs/2609.37014)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-09-30
- **一句话贡献**：面向设备、房间与压缩链路差异导致的说话人验证退化问题，本文在固定 ReDimNet2 紧凑骨干（12.3M 参数）的前提下，通过七个公开语料（63,934 说话人、约 8,675 小时）的数据规模化、编解码器与波形增强、大间隔微调（LMFT）以及图结构检索重排序，在统一的随机 4 秒评估窗口协议下将 VoxCeleb1 池化 EER 从 2.42% 降至 0.82%，26 条件鲁棒性压力测试 EE
- **关键技术点**：现代 ASV 系统在干净基准上 EER 已低于 1%，但在未见信道、激进压缩、短片段与开放集检索下显著退化。作者分析 VoxBlink2 子集（训练 673,277 条、11,053 人、约 1,458 小时；评估 134,697 条）发现域失配：FLAC 中位字节率从训练侧 21,040 B/s 降到评估侧 14,021 B/s，NISQA 色彩度预测低于 2.0 的文件占比从 6.2% 升至 41.4%，884 位多录音说话人的组内字节率标准差中位数为 1,753，提示录音通道与压缩异质性，由此引出显式编解码器仿真。
- **主要指标**：（仅标题，未精读）
- **代码**：/Demo：https://github.com/lab260ru/redimnet2-plus（预训练权重 https://huggingface.co/lab260/redimnet2-plus） | **Demo**：https://github.com/lab260ru/redimnet2-plus（预训练权重 https://huggingface.co/lab260/redimnet2-plus）

---
## [Pruning for Efficiency, Paying in Fairness: Demographic Disparities in Pruned Speech-LLMs](https://arxiv.org/abs/2609.38106)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-30
- **一句话贡献**：语音大模型推理开销大，剪枝压缩是部署前的常规步骤，但业界普遍只用聚合词错误率（WER）验收剪枝模型，可能掩盖其对不同人口学群体的不均衡损害。本文对SLAM-ASR管线（冻结Whisper编码器+可训练投影器+冻结Qwen2.5-3B）开展首个系统性公平性审计：在Fair-Speech与Common Voice上逐步剪枝编码器并在每个深度重训投影器，逐群体测量WER。结果剪枝使种族与性别差距扩大，聚
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：/Demo https://github.com/KarthikKolluriKB/SpeechLLM-Pruning-Fairness | **Demo**：graphic Disparities in Pruned Speech-LLMs

---
## [τ-Multilingual: Benchmarking Voice Agents Across Languages](https://arxiv.org/abs/2609.35820)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-09-30
- **一句话贡献**：现有语音智能体基准几乎只测英语，仅覆盖行为分布的狭窄切片。本文提出 τ-Multilingual，将 τ-Voice（τ-bench 系列的全双工语音版）扩展到西班牙语、巴西葡萄牙语、印地语、韩语、中文五语言，构建由母语者审核、同时度量任务完成、交互质量与生成质量的多语言全双工语音智能体基准，含九百个本地化任务实例、五种语音配置四千五百通电话并设文本对照。结果显示西/葡/印地语基本保持、韩语与中文
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：/Demo：https://github.com/sierra-research/tau2-bench/tree/tau-multilingual | **Demo**：https://github.com/sierra-research/tau2-bench/tree/tau-multilingual

---
## [Logbook: Extremely Long-form Audio Event Understanding](https://arxiv.org/abs/2610.07338)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-07
- **一句话贡献**：本文提出 Logbook，首个小时级（10 分钟至 6 天）连续音频事件理解基准。任务要求系统对不间断录音输出无缝隙、无重叠的切分，每段附带一个事件标签与自由文本描述。作者将 Ego4D、EgoLife、SINS 三个公开数据集统一为日志式标注格式，评测 52 个系统（48 个级联 + 4 个端到端），并对微调、上下文窗口与推理预算做消融。结论：任务可行但最佳系统仍低于人工基线；过分割普遍存在，端
- **关键技术点**：现有音频基准建立在短且预切分的片段上（AudioSet、Clotho 等），长音频基准上限仅 20-30 分钟且偏重语音；声音事件检测器依赖固定词表，captioning 模型无论输入多长只输出一句话，导致模型设计无法应对全天连续听音场景。
- **主要指标**：（Ego4D，人工基线 fAcc：0.646 / dF1：0.550） - fAcc：最佳 E2E Gemini 3.5 为 0.445；Qwen3-o + SFT 达 0.633 - dF1：最佳未微调系统 Gemma 4 级联 0.238；Qwen3-o + SFT 提升至 0.422 - ev
- **代码**：https://github.com/facebookresearch/logbook | **Demo**：无

---
## [HiPLEX: Hierarchical Policy Factorization for Full Duplex Speech Language Models](https://arxiv.org/abs/2610.07727)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-07
- **一句话贡献**：全双工语音模型要在流式帧里同时决定「说什么」与「何时说/停」。现有 RL 只把时机优势打到扁平 token 流或干脆不管内容语义。HiPLEX 把 Moshi 的文本策略无损拆成两层：控制层每帧选 pad/epad/cont（要不要出内容），条件内容层只在 cont 时选 token。交互奖励经事件因果掩码归到控制层，LLM-judge 语义优势归到内容层，双因子共用同一个头，零新增参数。在 Fu
- **关键技术点**：全双工 SLM 需在 80ms 帧粒度上持续听用户音频同时生成流式语音，涉及 turn-taking、user pause 静默、backchannel 短应答、barge-in 让位/重入四类时序行为；同时不能牺牲文本内容质量。先前工作（DuplexPO 只在标注窗口内做纯时序 GRPO）把语义排除在外，作者实测发现「纯时序训练」会拖低 Judge 分数并引发复读。
- **主要指标**：（仅标题，未精读）
- **代码**：未发布 | **Demo**：-

---
## [AdaLoop: Adaptive-Depth Latent Reasoning for Audio Language Models](https://arxiv.org/abs/2610.06949)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-07
- **一句话贡献**：音频大模型（LALMs）存在显著的"语义强、感知弱"失衡：音高比较、响度排序等信号级任务需要迭代式精细声学分析，而现有架构对难易问题消耗相同计算深度。AdaLoop在音频编码器与语言模型之间的连接器位置插入轻量循环潜块（RLB），共享权重反复迭代，并由以问题为条件、可学习的停机单元（ACT机制）自主决定每个样本精化的轮数（上限K_max=8）。新增参数仅占基座2.4%至2.9%，且不改动编码器与L
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [EMODE: Dynamic Para-Semantic Experts for Emotion-Aware Speech Language Modeling](https://arxiv.org/abs/2610.06956)

- **方向**：语音大模型； | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-07
- **一句话贡献**：大型语音-语言模型在跨模态理解与生成上表现强劲，但情感等副语言信息难以保留：单一纠缠声学表征使语言模型过度依赖转写出的词汇内容走捷径。本文提出情感感知语音语言模型 EMODE，核心模块为动态副语义专家 DPSE，将连续语音特征解耦为语义与副语言双通路，动态路由后融合再送入语言模型；配合三阶段课程训练与正交专家引导、语义-声学对齐、门控多样性正则三项约束。在九数据集 SER、SpeechAlpaca
- **关键技术点**：现有语音连接器以语义转写为优化目标，情感隐含在单一表征中易丢失；模型可用词汇捷径完成情感任务，缺少对韵律、音色等声学证据的真正依赖，且自然带情感标注的对话语料稀缺。
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无（已被 ACM Multimedia 2026 接收）

---
## [Hiding Tool Latency in On-Device Cascaded Voice Agent through Speculative Execution](https://arxiv.org/abs/2610.07641)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-07
- **一句话贡献**：本文针对端侧级联（ASR-LLM-TTS）语音智能体中工具延迟串行暴露的问题，提出投机式工具执行框架。核心思想是利用流式ASR的部分识别假设，在用户尚未说完时提前预测并发起高延迟只读工具（如网页搜索）调用，将结果缓存并直接注入LLM提示，把工具延迟隐藏在用户说话时间内。方法由规则预测器、缓存校验回退与LLM自主回退三重机制组成，保证最坏情况不劣于串行基线。在完整实现的Android语音助手真机实测
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [SkillFormer: Skill-Decomposed Adaptation for Audio Language Models](https://arxiv.org/abs/2610.07533)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-07
- **一句话贡献**：音频大模型需同时掌握音高对比、说话人计数、音乐节奏估计、情感识别等数十种技能，联合训练存在明显的技能干扰：提升一项往往以牺牲另一项为代价。本文提出 SkillFormer，将音频理解为技能分解式适配问题：把不同技能路由到不同的低秩适配器参数上，推理时由问题条件路由器动态选择并加权组合 K=6 个技能专属 LoRA，使音高查询与曲风分类走不同参数路径。交替训练调度先让各适配器在专属技能簇上独立专精，
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [9. SteerablePlex: Can We Steer Full-Duplex Models?](https://arxiv.org/abs/2610.12201)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-09
- **一句话贡献**：全双工语音模型作为用户模拟器时会随对话历史增长偏离预设场景，导致评估失真。本文提出SimIF-Bench基准，量化考官模型的主题遵循、自然度、目标完成与顺序约束，发现GPT-Realtime及开源模型在多阶段顺序完成上均不可靠。进而提出SteerablePlex：以特殊token分隔的在线指令注入接口加GDPO多奖励强化学习配方，使全双工模型在对话中实时遵循文本指令并保持轮替能力。配合异步后端LL
- **关键技术点**：全双工模型边听边说、无明确干预边界，现有系统仅靠系统提示词控制，而提示词遵循度随对话历史增长发生漂移；严格时延预算又限制模型规模与长程规划能力，"能否在运行时控制全双工模型"成为开放问题。
- **主要指标**：- SimIF-Bench 200场景：SteerablePlex(in-domain)在目标完成与精确顺序两项上均超过最强基线GPT-Realtime（论文正文未给出表中具体数值，见Figure 2），在20个留出场景上优势保持 - 轮替能力（Table 1，对比基座PersonaPlex）：停顿
- **代码**：暂无 | **Demo**：暂无

---
## [10. Selective Listening: Mechanism-Guided Control of Audio Influence in Large Audio-Language Models](https://arxiv.org/abs/2610.11196)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-09
- **一句话贡献**：针对LALM在纯文本推理任务中受任务无关音频干扰、且聚合准确率会因修复与损害相消掩盖单样本决策漂移的问题，论文提出配对漂移分析（Influence Rate/Answer Flip）与机制引导的指令条件音频通路门控ICAP-Gate：离线定位各模型干预敏感的晚期音频通路，推理时按指令是否显式需求音频将其输出乘以模型特定衰减系数λ（0.10-0.25）或保持原样，每查询仅一次生成。在4个LALM、A
- **关键技术点**：LALM中模态可用不等于任务相关：环境声或无关语音可改变文本推理决策，而净准确率把正确→错误与错误→正确的转移相消，掩盖个体漂移；既有缓解（提示、多采样Self-Consistency）作用于输入层或输出层，无法定位并控制模型内部影响音频的因果通路。
- **主要指标**：- IR（无门控→ICAP）：16个全量设置点估计全部下降，如Qwen2.5-Omni-7B MMLU-SIB 13.65%→11.19%（降2.46pp），Voxtral-Mini-3B MMLU-SIB 28.41%→25.88%（降2.53pp），Phi-4-MM MMLU-SIB无门控最高达
- **代码**：暂无 | **Demo**：暂无

---
## [15. Cross-Lingual Speaker Verification with Self-Supervised Pre-Trained Models](https://arxiv.org/abs/2610.11099)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-09
- **一句话贡献**：说话人验证在跨语言、语言失配场景下，因说话人身份与语言相关声学线索纠缠而性能显著退化。本文采用w2v-BERT 2.0自监督预训练模型（PTM）作为前端特征提取器，经逐层Adapter投影与多尺度特征聚合并经ASPPooling输出256维说话人嵌入，配套三阶段训练范式与QMF分数校准及多系统融合。团队T02在TidyVoice2026基准上取得tv26_eval-A EER 2.21%、tv26
- **关键技术点**：当注册与验证发生在不同语言时，说话人身份被语言相关声学特性混淆，交叉语言SV精度明显下降。已有PTM基SV工作多在VoxCeleb等同域基准上验证PTM前端有效性，尚缺面向全跨语言、含未见语言评测场景下对PTM选型、特征聚合与训练策略的系统性研究。
- **主要指标**：- tv26_eval-A（部分语言失配）：融合系统EER 2.21%，minDCF 0.1797 - tv26_eval-U（全未见语言）：融合系统EER 2.99%，minDCF 0.2045 - 单系统：w2v-BERT2.0+QMF 2.73%/2.84%；ReDimNet-B6+QMF 2
- **代码**：暂无 | **Demo**：暂无

---
## [AudioTETRIS: Token Elimination via Transitional Importance Signals for Efficient Audio LLMs](https://arxiv.org/abs/2610.13600)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-12
- **一句话贡献**：大音频语言模型（LALM）的编码器为几秒语音生成数百个token，自注意力二次方开销推高推理成本；现有免训练压缩仅凭粗粒度注意力或特征相似度剪枝，抹平了承载关键信息的音素过渡区。AudioTETRIS提出两阶段免训练框架：先从编码器中间层隐状态相邻帧平方L2距离导数构建音素过渡声学先验，再在LLM解码器内与深度自适应注意力分数相乘融合，于两个剪枝层做渐进式top-k选择。在Qwen2-Audio-
- **关键技术点**：语音信息密度集中于快速声学过渡而非稳态段，均匀token化本身冗余；但SpeechPrune依赖早期层注意力、LTBM依赖局部特征相似度，均将音频token视作各向同性特征，破坏音素级过渡细节，导致ASR等需精确词法恢复的任务在强压缩下急剧退化。
- **主要指标**：（Qwen2-Audio-7B）： - WER：压缩0.36时4.52，优于未压缩4.61；0.75时8.50，最低（SpeechPrune 9.75，差值−1.25；随机剪枝31.59） - 准确率：0.36时IEMOCAP 58.04（未压缩55.11，+2.93）、MMAU-mini 42.3
- **代码**：https://github.com/ShreyaSajid/AudioTETRIS | **Demo**：暂无

---
## [Does Location Matter? A Black-Box Causal Audit Reveals Model-Dependent Audio Grounding in LALM Hallucination](https://arxiv.org/abs/2610.13112)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-12
- **一句话贡献**：LALM 常幻觉出不存在的声音事件，现有 AAD 方法用全零"blank"波形做对比，但 blank 分布外，混淆了"证据缺失"与"输入畸形"。本文提出 CAUSA 黑盒因果审计：用滑窗 CLAP 定位 claim 依赖的时频谱区，STFT 频谱门控仅剔除该区域，与等尺寸随机窗口、blank、纯语言先验对照，在 Qwen2-Audio-7B、Audio Flamingo 3、Qwen2.5-Omn
- **关键技术点**：AAD 等推理期缓解方法以全零波形为对比基线，该输入对音频编码器分布外，其 logit 差同时反映"证据不存在"和"输入损坏"两种效应，无法判断模型是否真在依赖局部声音证据；已有白盒因果工作需梯度或内部激活访问，闭源模型不可用。
- **主要指标**：- 检测 AUROC（n=4355）：CAUSA 5 特征 ensemble 0.743，高于 AAD blank 基线 0.721（+0.022）；单格局部剔除 0.613 vs 随机窗 0.577 - 固定时长配对：P(yes) 均值下降 0.041 vs 0.016（Qwen2-Audio，p
- **代码**：https://github.com/khalooei/causa | **Demo**：暂无

---
## [OpenSVBench: Diagnosing Speaker Verification Generalization Across Deployment Scenarios](https://arxiv.org/abs/2610.13760)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-12
- **一句话贡献**：说话人验证（SV）系统在VoxCeleb等标准协议上错误率已极低，但单一聚合分无法刻画多场景部署泛化。本文提出OpenSVBench跨场景SV诊断基准：以16个公开语料构建固定核心，含26个trial集、11个场景组、共915万验证对，冻结目标/非目标密钥与元数据，并配套提交套件与在线榜单输出trial集分解、场景画像与宏EER/minDCF。评测18个公开checkpoint：最优W2V-BER
- **关键技术点**：SV进展主要用VoxCeleb1-O/E/H锚点评测（如w2v-BERT 2.0报0.14% EER），而真实部署存在短语音、远场、声道/设备、噪声混响、重叠、口音、耳语、老化时长间隔等注册-测试失配；CN-Celeb、3D-Speaker、SVeritas等评估偏场景特定，缺少统一的跨场景泛化视图。 **基准设计：** 16个公开源（VoxCeleb、CN-Celeb、3D-Speaker、FFSVC、TidyVoiceX2、GLOBE、HI-MIA、VOiCES、AliMeeting、CHiME-6、Whisper40、Lombard、ESD、VoxKnesset、VoxPopuli、GS
- **主要指标**：- 宏EER：W2V-BERT2 9.96%居首，ReDimNet2 10.53%、SAM-R100 10.58% - 宏minDCF：W2V-BERT2 0.361、SAM-R100 0.390 - 最弱基线：x-vector 23.35%、UniSAT-SV 25.67%，比最优差13.39–1
- **代码**：https://github.com/shangguanqituan/opensvbench-submission-kit | **Demo**：https://opensvbench.xyz/

---
## [OpenPA: Forced-Alignment-free Multi-granular Pronunciation Assessment with Mixed-transcript Adaptation](https://arxiv.org/abs/2610.13826)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-12
- **一句话贡献**：本文提出OpenPA：一个基于Whisper-medium的统一词级/句级双粒度发音评估框架，通过在每个词后插入<score>token并利用cross-attention直接检索声学证据，彻底摆脱强制对齐；再借混合转录适配与自适应替换加权，使单一模型同时鲁棒于真值转录与含ASR错误的转录。仅用speechocean762训练，域内模拟开放作答下取得最高词级M+S PCC 0.544与句均PCC 
- **关键技术点**：传统自动发音评估面向有参考答案的朗读封闭作答，依赖"强制对齐+异构特征提取器+独立打分组件"的多级级联；开放作答场景没有人工转录、只能用ASR假设，对齐误差会沿级联传播，阻碍端到端联合优化与跨场景部署，且细粒度标注数据极度稀缺。
- **主要指标**：- 域内（Qwen3-ASR-0.6B转录）：词M+S PCC 0.544，句均PCC 0.787，总体平均PCC为所有对比系统最高 - 替换词鲁棒性：GT-only训练S条件PCC仅0.076–0.152，混合适配+自适应权重提升至0.333（medium.en 0.118→0.295） - Mu
- **代码**：https://github.com/fuann/open-apa | **Demo**：https://fuann.github.io/open-apa/audios/（定性音频样例）

---
## [Input Representation, Not Model Size or Pretraining Scale, Shapes Speaker Verification Robustness to Temporal Degradation](https://arxiv.org/abs/2610.12539)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-12
- **一句话贡献**：语音在重度过渡性退化（如无限峰值削波）下人耳仍可听懂，但说话人身份能否存续此前几乎未被研究。本文构造PER、PER+ENV、PER+TFS三种时域分解退化条件，在卷积/Transformer/Conformer三架构族中配对6个音频大模型ASV系统（波形输入对mel滤波器组输入），训练仅用时域完整语音。结果显示鲁棒性跟输入表征走而非模型规模或预训练量：9/9家族×条件对比中filterbank输入
- **关键技术点**：心理声学研究证明听者可在缺失慢调制或精细结构的语音中保持理解力与部分说话人识别能力，但ASV系统能否在同类重度退化条件下守住说话人身份未知；且既有鲁棒性研究中模型规模、预训练量与输入表征三个因素相互纠缠，无法归因。
- **主要指标**：- EER：受控卷积对PER条件 ResNet34 1.06%→17.09% vs ResNet1D 2.90%→29.74% - ΔEER（PER）：w2v-BERT 2.0仅8.28（归一化17.0）vs Wav2Vec2-Conformer 34.90（归一化76.5），同为581M/618M
- **代码**：暂无 | **Demo**：暂无

---
## [What Matters in Preference Post-Training of Continuous Autoregressive Speech Language Models](https://arxiv.org/abs/2610.16276)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-14
- **一句话贡献**：针对连续自回归语音大模型（AR backbone + flow/diffusion head）偏好后训练中"如何构对、选哪个flow time、更新哪个模块"的三联决策，本文在统一flow-matching偏好目标下控制变量研究候选扰动构造、时间采样与可训练模块。受控重放与单patch干预表明：采样噪声改动会经自回归反馈传导至后续backbone状态，而表征变化幅度并不必然反映音质。在Ming与d
- **关键技术点**：DiTAR/dots.tts/Ming等连续AR SLM用flow-matching head生成声学patch且patch回喂AR历史，局部采样变化会级联影响后续生成；但DPO依赖序列对数似然难以应用于flow head，且目标本身不告诉你该比较哪些候选、更新backbone还是head，既有工作（ARDM-DPO等）亦缺乏对这三者交互的受控研究。
- **主要指标**：（held-out，Ming）： - Δreward：AR-16 +0.737（95%CI[0.361,1.169]），Joint 16+8 +0.701，head-only仅+0.076 - WER：0.143→0.060；SIM：0.466→0.508；DNSMOS：2.82→2.88 - ti
- **代码**：暂无 | **Demo**：暂无

---
## [PhonoVoxtLM: Exploring Single-Codebook Phonological Tokens for Speech Understanding and Generation](https://arxiv.org/abs/2610.18469)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-14
- **一句话贡献**：针对统一语音语言模型中输入/输出共享表示往往偏向理解或生成一侧的问题，作者提出 PhonoVoxtLM：在 VoxtLM 框架内，将经 ASR+重合成双目标、可微 k-means 训练的音系 token（冻结 WavLM-large 第21层、2000 单元单码本）同时作为语音输入与生成目标，不添加任何 token 预测模块。四任务全面优于 HuBERT 基线（ASR WER 7.1/17.8→4
- **关键技术点**：语音与文本需在共享自回归框架中建模，同一离散表示要同时满足理解与生成的信息需求：声学 codec 利于合成、语义单元利于识别；DualSpeechLM、SpiRit-LM 等靠附加声学预测分支或多码本 token 流折中，结构复杂，故单码本能否兼顾两能力成为核心疑问。
- **主要指标**：- ASR WER（D_Bal）：4.2/8.6（clean/other），对比 HuBERT-1K 7.1/17.8、HuBERT-2K 7.4/17.5 - 语音判别 sWUGGY/sBLIMP：66.98/57.31，超 HuBERT-1K 的 61.43/54.35 - TTS：CER 1.
- **代码**：暂无 | **Demo**：暂无

---
## [Collapse, Repair, and Drift: Dissecting Fine Tuning Dynamics in Speech Language Models](https://arxiv.org/abs/2610.18192)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-14
- **一句话贡献**：语音大模型SFT通常仅以loss曲线监控，掩盖了识别功能的瞬态劣化。作者将Qwen3-ASR-1.7B、MiMo-Audio-7B、FireRedASR2-LLM在387小时五方言语料上于1e-5至1e-3学习率微调，把SFT动力学拆解为可分离的坍缩、修复、漂移三过程：坍缩期CER飙至200%而loss变化平缓。经双向层patching与梯度谱定位功能不相容，并用AdamW更新迁移干预证明绕开早期
- **关键技术点**：loss只度量被优化目标，不反映推理功能在同一轨迹上的演化；已有遗忘研究多比终点、缺过程机制。作者在方言适配中观察到loss平稳但CER剧烈先崩后复的现象，故提出loss之外的动力学细粒度解剖。
- **主要指标**：- 瞬态坍缩CER峰值：177.78%–200%（Qwen3-ASR, 1e-4, step3） - 持续失败（1e-3）：最终eval loss>收敛run 2倍，CER长期未回基线 - 梯度谱D_eff：收敛run稳定于近5；失败run接近1或剧烈波动 - 更新迁移学生：早期双域CER峰被消除，
- **代码**：暂无 | **Demo**：暂无

---
## [What Does LALM Post-training Learn? Rethinking Audio Understanding and Reasoning Capabilities](https://arxiv.org/abs/2610.19476)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-15
- **一句话贡献**：LALM（Qwen2.5-Omni、Qwen2-Audio 等）的后训练在 MMAU/MMAR 等基准带来大幅提升，但增益究竟来自听觉能力还是文本/题型捷径长期缺乏干净证据。本文用两项受控协议解耦二者：①把评测音频替换为等长静音，量化"静音下仍保留的增益"；②把多选题改为开放式作答，消除选项先验。结论是多数后训练增益在无音频时仍存在、换格式即消失——后训练主要教会模型利用文本线索与答题模式而非"听
- **关键技术点**：LALM 基准分数提升普遍归因于音频理解与推理增强，但静音对照与题型消融此前从未在统一预算下做过；若不区分真实听觉贡献与格式适应，后训练方法（SFT/RL/VCRL）的比较实际上都在优化捷径。
- **主要指标**：- MMAU：GRPO 提升 +14.8 分，其中 +11.2 在静音下保持；R1-AQA +23.4（静音 +17.2） - 类目：MMAU 推理/信息抽取类目静音增益普遍约 +7 分 - 开放式作答：后训练增益几乎全部消失（跨模型一致） - AudioMCQ：静音增益 +6.4 > 音频增益 +
- **代码**：暂无（所用开源模型为既有checkpoint） | **Demo**：暂无

---
## [TVPara: Paralinguistic Captioning of Expressive TV-Series Speech in Complex Acoustic Environments](https://arxiv.org/abs/2610.19678)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-15
- **一句话贡献**：本文提出TVPara，一个基于19部英语电视剧构建的副语言描述数据集，针对大型音频语言模型（LALMs）在强烈情绪与复杂背景声共存语音上描述粗糙失准的问题。数据集定义单话语（约492小时）与多话语（约213小时）两个副语言描述任务，采用LALM预标注加人工精修的闭环流程标注。微调SALMONN与Qwen2.5-Omni后，模型在复杂声学环境下的副语言理解平均相对提升31.26%，且增益可泛化到未见
- **关键技术点**：现有副语言语料多为录音室采集、干净语音库重新标注或TTS合成，极少同时具备强烈情绪与背景声；少数野外语料只有类别或维度标签而无自由文本描述，且逐条孤立标注，无法刻画情绪跨话语的动态变化。
- **主要指标**：- SALMONN单话语音量分：2.31→3.58（zero-shot→SFT，0-4分制） - SALMONN多话语音量/情绪分：1.04→1.81 / 1.09→1.60 - Qwen2.5-Omni多话语情绪分：0.99→1.46 - 关键对比：SFT对zero-shot平均单元格相对提升31
- **代码**：暂无（承诺后续开源标注与代码） | **Demo**：https://windowso.github.io/TVPara/

---
## [Hear, Localize, and Reason: Spatially Aware Scene Understanding for Audio-Visual LLMs](https://arxiv.org/abs/2610.21588)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-15
- **一句话贡献**：现有视听大模型把音频当单声道语义内容处理，难以定位声源并与视觉场景关联推理，且已有空间基准各自只覆盖零散子任务。本文提出 HLR-AVSceneQA 基准（12 任务、175k 训练/21.8k 测试 QA，按"听-定位-推理"三层级组织）与 HLR-LLM 模型：在 Qwen2.5-Omni 上增加双耳空间音频分支，并用三阶段课程训练加末端 CoT 监督。HLR-LLM 自我中心方向定位达 78
- **关键技术点**：AV-LLM 普遍以单声道音频输入，只关注"听到什么"而非"从哪听到"，面对离屏、遮挡、跨房间声源无法定位与推理；同时现有空间视听基准（BAT、SAVVY-Bench、SpatialSceneQA、Hear You Are）评估维度碎片化，且训练多用直接答案监督，缺乏对多步空间推理的结构化支持。
- **主要指标**：- 自我中心方向/距离定位：78.21% / 55.56%，较双通道 Qwen2.5-Omni（64.27/46.59）提升 13.94 / 8.97 个百分点；他心方向/距离 52.03% / 45.08% - 空间关系推理全最优：可见性 80.51、对应 76.19、隐藏源 67.23、响度变化
- **代码**：https://hlrllm.github.io/ | **Demo**：https://hlrllm.github.io/

---
## [MedSonor: Learning to Use Clinical Audio in Medical LLMs](https://arxiv.org/abs/2610.22405)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-19
- **一句话贡献**：针对现有医疗音频监督止步于分类/识别、通用音频大模型缺乏医学知识与开放式回复反馈的问题，提出MedSonor——基于Qwen2.5-Omni-7B的音频条件医疗对话模型。作者构建收集医疗音频、合成口语对话、音频集成对话三源共18,657条多模态SFT数据，再经两阶段rubric引导的强化学习，并推出MedVoice-Dial与MedVoice-AID两个评测集。模型在七个医疗基准上全面领先开源音频
- **关键技术点**：临床音频携带文本无法保留的声学证据（罗音、心脏杂音、嗓音障碍等），但有效应答需将音频与当前请求和对话史结合。声源中心数据集缺乏"如何依据声音作答"的监督，纯文本合成的口语对话也教不会解读真实录音，且开放式医疗回复缺少任务级反馈信号。
- **主要指标**：- MedVoice-AID：0.7900，较基座Qwen2.5-Omni-7B的0.3341提升0.4559，开源组第一 - MedVoice-Dial 0.5225、LiveMedBench 0.2843、MMedFD-Lite 5.780、ACI-Bench 0.2263、HealthDial
- **代码**：暂无 | **Demo**：暂无

---
## [Audio System One Model: Typed Probabilistic Perception of Emotion in Speech](https://arxiv.org/abs/2610.22401)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-19
- **一句话贡献**：语音应用常需对同一句话回答多个问题（听到什么情绪、唤醒度高不高、是否在沮丧），但分类器快且校准却锁死固定标签集，音频大模型（ALM）能接受任意文本提问却逐题生成、延迟高且概率不校准。本文提出 ASOM：一个"系统一"式语音模型，用冻结的 Whisper-large-v3 与 Qwen2.5-1.5B 双编码器加 6.2M 参数无类别参数的 reader，按听众投票分布训练，请求时书写 choice
- **关键技术点**：部署中的情感系统往往提前固定问题或决策树。分类器新增情绪词、换标签集或加属性都要重训；ALM 虽接受自由提问，但每题需一次语言模型生成，隐式概率与听众投票严重失配——六个零样本 ALM 的 log loss 全部高于类先验。
- **主要指标**：- 8 类 macro-F1：ASOM 0.383，超 Qwen2.5-Omni-7B（0.311）0.072、超 LoRA 全量微调 Omni-3B（0.357）0.026；加转写 0.402 - 校准 LL8：1.507，低于类先验 1.863；六个零样本 ALM 均≥2.097 - 时延：20
- **代码**：暂无（承诺接收后开源，已投 ICASSP） | **Demo**：暂无

---
## [Interpreting SSL Representations for Spoof Detection: a WavLM Study](https://arxiv.org/abs/2610.23526)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-19
- **一句话贡献**：以WavLM为代表的自监督前端已是反欺骗检测主力，但哪一层携带欺骗线索、编码了何种声学属性长期不透明。本文基于ASVspoof 5数据库提出三合一逐层可解释性框架：逐层线性探针与按攻击的EER评估、PWCCA将层表征与17个手工声学特征对齐、8191种层子集穷举搜索。结果显示L11单层探针EER最低（dev 3.33%、eval 6.07%）；jitter/shimmer/HNR等音质特征与深层相
- **关键技术点**：现代反欺骗系统普遍用SSL前端加复杂后端追求性能，但表征本身是黑箱：层选择随意、检测依赖何种声学线索不明，且已有研究指出CM会利用非语音时长等虚假线索，亟需把模型行为锚定到可解释声学属性上。
- **主要指标**：- 单层线性探针EER：L11最低，dev 3.33%、eval 6.07%；L12回升至eval 7.3% - 最优5层子集L7–9–10–11–12：dev 2.06%、eval 6.1%，较全13层池化（dev 4.59%、eval 8.08%）绝对降低1.98个百分点 - PWCCA相关系数
- **代码**：暂无 | **Demo**：暂无

---
## [Too Emotional to Be Fake? Intra-Utterance Emotion Shifts Expose Failure Modes in Speech Deepfake Detectors](https://arxiv.org/abs/2610.22832)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-19
- **一句话贡献**：表达性TTS已能在一句话内切换情绪，但深度伪造检测器对段内情绪转换是否敏感无人系统评估：现有EmoFake、AffectDF等基准只把情绪当作话语级标签。本文提出EmoShift基准，含7,240条真实与9,720条四个表达性TTS生成的合成语音（共16,960条），以类别标签+VAD连续标注对比情绪稳定(AA)与情绪转换(AB)语音，并控制静态情绪身份及拼接、语言内容、时长等混淆。在七个检测器上
- **关键技术点**：现有深度伪造基准只关注真伪标签，情绪类基准将情绪视为话语级静态属性，无法判断检测器是否对段内情绪变化本身敏感；且检测器对AB与AA的分数差异可能只是起点/终点情绪、拼接伪影或内容差异所致，需要受控对比设计。
- **主要指标**：- 基线：池化EER在ESD为13.0–43.2%（Alethia最优13.0%），IEMOCAP/MSP多数检测器EER超50%（SLIM在IEMOCAP达84.4%） - OMG-Emotion合成AB语音logit位移：RawNet2 −3.25、XLS-R-SLS −2.64、XLS-R-M
- **代码**：暂无 | **Demo**：https://emoshift.github.io/emoshift/

---
## [X-MDD: LLM-Based Mispronunciation Detection and Diagnosis for Unseen Languages with Canonical References](https://arxiv.org/abs/2610.23079)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-19
- **一句话贡献**：MDD 系统扩展到新语言通常需为每个目标语言采集并标注学习者语音，标注代价高、语言覆盖受限。本文提出多语言 LLM 框架 X-MDD，基于 Qwen3-ASR-1.7B，以 TTS 克隆合成的标准语音频与标准音素序列作参考，自回归预测学习者实际发音音素，并用带 in-context 示例的 SFT 加检测 F1 与 PER 联合奖励的 GRPO 优化。仅在中文、英文上训练，模型在阿拉伯语 Qura
- **关键技术点**：现有 MDD 系统依赖目标语言标注学习者语音，跨语言扩展需重复采集标注；已有多语言工作仍要求目标语言在训练中出现。LLM 原生 MDD 中显式标准先验还会使预测偏向正确发音、压低召回，未解决 unseen 语言迁移问题。
- **主要指标**：- 多语言 F1：中文 78.68、英文 58.78，均超 ATP-LLM（75.23）等单语基线；PER 中文 17.79、英文 12.87 - 相对单语训练 F1 提升：中文 +6.37、英文 +2.87 个百分点 - 阿拉伯语迁移：F1 38.07、PER 7.75、DER 40.33，与阿拉
- **代码**：暂无 | **Demo**：暂无

---
## [From Spectrograms to Shallow Speech SSL: Audio-Frontend Design for Generator-Disjoint and Low-Latency Audio–Visual Deepfake Detection](https://arxiv.org/abs/2610.24138)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-20
- **一句话贡献**：针对音视频深度伪造检测中长期被忽视的音频前端选择问题，本文在固定的MRDF+MSCT检测器下系统比较log-mel频谱与冻结wav2vec2.0/WavLM表征及其执行深度与层级聚合方式，核心方案是浅层执行(仅前6层Transformer)且带声-视条件化学习加权聚合的W2V2-L6-weighted前端。在生成器不相交的MMDF基准上，该方案三运行平均测试宏AUROC达90.61%，较频谱基线8
- **关键技术点**：现有AV伪造检测研究(MRDF、AVFF、MSCT)侧重跨模态融合与表示正则化，检测器的音频表征选择缺乏固定架构下的对照研究；实时系统还须兼顾未见生成器泛化与低时延。
- **主要指标**：- 测试宏AUROC（3次运行均值±标准差）：L6-weighted 90.61±1.81% 对 频谱84.19±3.40%（+6.41点，CI [+4.86,+8.67]，3/3为正；L12 87.19%、L6-last 88.08%） - mEER：15.17±1.57%，频谱23.07；验证-
- **代码**：暂无 | **Demo**：暂无

---
## [Learning Speaker-Activity-Conditioned WavLM Speaker Embeddings with Real Conversational Data](https://arxiv.org/abs/2610.25183)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-20
- **一句话贡献**：EEND-VC 长会议说话人分离依赖说话人嵌入跨窗口链接局部说话人，传统做法只截取非重叠单人语音提取嵌入，丢弃重叠区目标说话人证据，且当说话人几乎只在重叠中出现时不可靠。本文提出 SAC-WavLM：从预训练 WavLM-MHFA 说话人验证模型出发，借鉴 DiCoW 思想将帧级 diarization 依赖变换（FDDT）块注入 WavLM 中间表示，用 Silence/Target/Non-t
- **关键技术点**：EEND-VC 的嵌入抽取器按单人验证假设工作，需绕开重叠语音截取干净区域；真实会议中部分说话人几乎没有非重叠语音，导致嵌入质量下降并引发说话人混淆。已有 diarization 条件化嵌入（如 GSE）需从零训练专用模型并依赖 VoxCeleb 大规模模拟混合，能否用轻量方式适配预训练模型并用少量真实会话数据替代模拟训练尚不清楚。
- **主要指标**：- SC（oracle 分割+SphereVBx）：宏平均 2.42%→SAC-WavLM(Real) 1.66%，相对降 31.5%；Sim+Real 最优 1.35%（相对 44.4%） - SC（DiariZen 分割）：宏平均 3.65%→3.08%，相对降 15.7%，真实微调变体最佳 -
- **代码**：暂无 | **Demo**：暂无

---
## [SENTRY: A Streaming Edge Network Trust Engine for Real-Time Audio Deepfake Detection](https://arxiv.org/abs/2610.24468)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-20
- **一句话贡献**：针对实时语音克隆/vishing 攻击，现有 AASIST、RawNet2、wav2vec2 等检测模型依赖浮点 GPU、需缓冲完整音频、对未见合成器泛化差。本文提出 SENTRY：面向网络边缘内联部署的整型深度伪造检测引擎，推理路径仅用加/移位/比较/xor/popcount，无 DSP 乘法器。其整型提升小波前端配合梯度提升树（Track A）+ 纯真音训练的整数 Mahalanobis OO
- **关键技术点**：现有神经反欺骗系统假设密集浮点 MAC 硬件，难以低成本内联到网关；且针对固定合成器列表训练、遇新声码器性能骤降；离线取证只关注波形，忽视实时流判决需求。
- **主要指标**：- WaveFake 融合：Acc 98.75%、EER 1.25%、AUC 0.9993、F1 98.75% - ASVspoof LA 融合：Acc 94.75%、EER 5.05%、AUC 0.9884、F1 97.00%，逐攻击 EER 1.60%–6.95%（A06 VC 最难） - 逐声
- **代码**：暂无 | **Demo**：暂无

---
## [AudioScorer: Learning Question-Aware Token Relevance for Large Audio Language Models](https://arxiv.org/abs/2610.26258)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-20
- **一句话贡献**：LALM的音频编码器随音频时长线性产出稠密token（Qwen系约25 token/秒，30秒即约750个），长音频解码代价高昂；现有剪枝依赖注意力、冗余或均匀采样等预设启发式，不显式学习问题相关的token相关性。本文提出AudioScorer：一个仅50.15M可训练参数的轻量打分器，训练时蒸馏冻结LALM对参考答案的梯度显著性排序并配合答案似然监督，推理时在第2个decoder层后做硬Top
- **关键技术点**：LALM按秒稠密编码音频，而问题答案往往只依赖部分token；FastV、DART、Frame、SpeechPrune等方法均为注意力/相似度/采样类预设信号，可学习式打分器又与问题无关，问题条件化相关性与答案质量联合监督此前空缺。
- **主要指标**：- AudioMarathon 10%保留：Speech Content均值43.65，超最强基线13.38分；ASR 31.25 对 HeadRouter 5.15（其余基线0）；ER 33.82→43.75 - MMAU-Pro加权分：10/40/70%保留为48.51/49.53/49.18，
- **代码**：暂无 | **Demo**：暂无

---
## [DF-PALM: Dynamic Fusion Prompt Learning for Audio–Language Models](https://arxiv.org/abs/2610.24921)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-20
- **一句话贡献**：针对少样本音频分类中PALM类表示输入无关、打分时音频未经类条件精炼的缺陷，提出DF-PALM动态特征空间提示框架：实例级动态上下文生成器在文本编码后向类上下文注入音频条件化共享残差，非对称跨模态融合再以此为键值精炼音频表示，双预训练编码器全程冻结。PENGI骨干11基准16shot评测中，平均准确率80.69%、Macro-F1 80.32%，较PALM提升4.11/4.30个百分点且经Holm
- **关键技术点**：同声学事件录音方差大，少样本下音频-语言对齐困难。CoOp/CoCoOp在输入空间优化提示，后者需梯度穿过文本编码器；PALM把提示移入特征空间但类表示仍输入无关，且按相似度打分时音频特征不接收任何类条件精炼。
- **主要指标**：- 平均准确率：80.69%，Macro-F1：80.32%（16shot，7方法中最高） - 对PALM（76.58/76.02）：+4.11/+4.30个百分点，bootstrap 95%CI均不含零 - 对最强基线ProKeR（79.07/78.30）：+1.62/+2.02；对同容量Stat
- **代码**：https://github.com/sunyulin0421/DF-PALM | **Demo**：暂无

---
## [Pronouncing Hard Words: Phoneme Adaptation of a Pretrained Conversational Text to Speech Model](https://arxiv.org/abs/2610.24164)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-20
- **一句话贡献**：语音医疗agent必须读准Mounjaro等罕见药名，但预训练会话式TTS缺乏显式发音控制。本文在FireRedTTS-2上以零预训练方式改造：token词表扩展131个ARPAbet特殊符号、音素增强继续SFT（~5万小时不含任何药名的语料）、推理阶段叠加免训练的"参考偏置"（前置换者录音发音轮）。在7500条clip、300种药名的域外临床评测上，Gemini严格正确率由无音素增强的54.6%
- **关键技术点**：药名拼写不可恢复发音，读错会动摇信任并构成临床安全风险；会话TTS端到端把字音映射做黑箱，音素原生系统（VITS/FastSpeech2/YourTTS）又无对话条件与零样本克隆。核心问题是：能否在无力复现数百万小时预训练的团队条件下，不改预训练、不损原有能力地"后装"发音控制。
- **主要指标**：- Drug-pron严格正确率：phon_60带偏置90.7%±0.6，对照phon_0为54.6%±0.3，FireRedTTS-2底座52.3%（继续SFT本身仅+2.3pp） - 消融：phon_60无偏置84.2%±3.4，偏置贡献+6.5pp、σ由3.4收至0.6；phon_100最高9
- **代码**：暂无 | **Demo**：https://phoneme-adaptation.netlify.app/

---
## [Manifold-Constrained Residual Adaptation with Frame-Adaptive Layer Aggregation for Speaker Verification](https://arxiv.org/abs/2610.25892)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-20
- **一句话贡献**：基于自监督大型语音模型（WavLM）的说话人验证面临全量微调贵、冻结欠适配的两难，主流PEFT只改层输出或权重，不触碰残差传播路径与固定层加权聚合。本文将流形约束超连接（mHC）改造为冻结SSL上的参数高效微调：MCRA把每个残差状态分为N组、用Sinkhorn双随机矩阵组间交换，门控插值原始/混合路径；FALA以单个全局query逐帧计算层注意力权重，取代固定层权重。仅训WavLM-Large约
- **关键技术点**：全量微调需更新316M参数而冻结骨干欠适配；现有PEFT不改残差路径，原mHC需维护N条全宽流、扩张隐藏维且仅适合端到端编码器；层加权聚合话语帧不变，无法动态选层。
- **主要指标**：- VoxCeleb1-O：EER 0.85%→0.66%（相对-22.4%），minDCF 0.096→0.085（WavLM-Large） - VoxCeleb1-E/H：EER 0.84%/1.69%（相对-25.0%/-18.0%），H minDCF 0.197→0.168 - CN-Cel
- **代码**：暂无 | **Demo**：暂无

---
## [TRACE: Trustworthy Reasoning from Acoustic Cues and Evidence](https://arxiv.org/abs/2610.26894)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-21
- **一句话贡献**：现有音频语言模型基准只看答案是否正确，无法判断答案来自声学证据还是语言先验，也无法解释模型为何在时序、计数任务上失败。作者提出 TRACE 诊断基准，用可控合成的多事件声景、程序化问答与事件级时间标注，把"答对"拆成任务性能、证据对齐、鲁棒性三个维度。评测五个主流模型，总体准确率 55.0%–78.4%，但 66.6%–72.5% 的错误答案其实已定位到目标事件，说明瓶颈在证据解读而非事件检测。
- **关键技术点**：LALM 在事件顺序、计数、重叠等时序推理上表现很差，且把音频换成随机噪声后性能几乎不变，说明模型可能并未真正"听"。已有 AudioBench、MMAU、AHa-Bench 只统计答案正确率，把三类失败混为一谈。
- **主要指标**：- 总体准确率：Qwen3 78.4%、Kimi 69.3%、Qwen2.5 67.8%、AF3 63.0%、AF-Next 55.0%，五模型均值 66.8% - 计数任务：Qwen3 92.9%，次优 Kimi 67.9%，AF-Next 仅 42.0% - 顺序任务：Kimi 70.9%、Qw
- **代码**：暂无 | **Demo**：暂无

---
## [SLM-SS: Token-Based Speech Separation with Speech Language Models](https://arxiv.org/abs/2610.27785)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-21
- **一句话贡献**：多说话人分离长期以 SI-SDR 等信号级目标优化，波形指标好看但下游 ASR 可懂度受损；扩散或流匹配分离虽属生成式，却需迭代采样且易产生幻觉。本文把分离改写为离散 token 序列生成：用 Encodec 量化干净语音，以 SOT 串接多说话人，AR 模型预测零阶码本确定说话人顺序与粗粒度内容，NAR 逐阶细化高阶码本。Libri2Mix 上 per-talker NAR 版 WER 6.92
- **关键技术点**：判别式掩码或映射方法在固定说话人数下信号指标强，但伪影与过抑制会破坏语言结构，导致 ASR、SID 性能下降。生成式扩散方法推理慢且可能生成不存在的内容；已有 SLM 工作多聚焦单流增强或有条件提取，缺少显式多说话人序列建模。
- **主要指标**：- WER：6.92%（per-talker NAR，Encodec） - WER：7.24%（基础 SLM-SS） - WER：8.97%（WavTokenizer 单码本） - Spk Sim：92.3%（per-talker NAR） - PESQ：2.30（per-talker NAR） -
- **代码**：暂无 | **Demo**：暂无

---
## [Preference-Aware Pareto Steering for Multi-Task Speech LLMs](https://arxiv.org/abs/2610.27200)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-21
- **一句话贡献**：多任务语音大模型（ASR、时间戳预测 TS、语音翻译 ST）联合训练存在固有权衡，固定损失权重却无法把权衡点落在部署方指定的偏好上。本文提出 EA-SURF：为每任务训练专家锚点模型，把偏好映射为当前模型到各锚点欧氏距离的目标份额，再用指数化梯度在线自适应标量化权重，在单条热启动轨迹上闭环逼近目标。六个三目标任务请求上平均时间戳误差由 46.6 ms 降至 39.2 ms，偏好校准误差降 62.2
- **关键技术点**：现有语音系统靠分阶段适配、混合任务监督或经验配方获得多能力，无法校准最终权衡点。偏好引导 MOO 中 a priori（EPO、FERERO）与 a posteriori（Pareto 超网络、SURF）取向不同，而 SURF 仅针对 M=2 的覆盖几何；且直接把偏好 p 当损失权重通常无法实现对应权衡。
- **主要指标**：- 平均 AAS：46.6 → 39.2 ms（各请求均降 2.2–12.5 ms） - 平均 ASR WER：+0.16 点（LS 7.14–7.38% → EA-SURF 7.21–7.62%） - 平均 BLEU：+0.45 - PCE：0.240 → 0.091（降 62.2%，总体标准差 
- **代码**：暂无 | **Demo**：暂无

---
## [MERP: A Latent-Bottleneck Framework for Robust Multi-Modal Multi-Label Emotion Recognition](https://arxiv.org/abs/2610.29430)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：针对多模态多标签 emotion recognition 在部署时模态缺失导致性能骤降的问题，提出 MERP：将文本/视觉/声学联合序列压缩进 Perceiver 式固定规模 latent bank 做深度推理，在低/高两个层级用类特定 readout 提取情绪证据并以跨层重构对齐，再结合正负类原型、谱噪声门控增强（SNGA）与置信度感知类级融合。20% 随机模态 drop 下 micro-F1 
- **关键技术点**：完整模态训练的 MMER 模型部署时缺一两路即骤降，现有方法靠想象生成、对齐去噪或逐模态可靠性权重处理缺失，多面向单标签任务且计算仍随原始序列长度增长。论文用六层 dense fusion 探针诊断：单模态 drop 下 CKA 随深度从 0.921 降至 0.794、缺失 token 注意力比从 1.049 升至 1.240，扰动能量 65.5% 集中于头部 10% 类通道，证明局部输入失效会被逐层放大且类间不均。
- **主要指标**：- 20% 随机模态 drop micro-F1：CMU-MOSEI 0.563、M3ED 0.780，均为最优 - 对比最强基线 LDDU（0.559/0.758）：+0.004/+0.005 - 音频单模态（text+visual 置零）：0.473 vs LDDU 0.022（差 0.451）
- **代码**：https://github.com/Creative-zcx/MERP | **Demo**：暂无

---
## [Audio-R1: Audio Reasoning through Reinforcement Learning on Self-Supervised Tasks](https://arxiv.org/abs/2610.34609)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：针对大音频语言模型推理能力明显落后于文本与视觉语言模型、且人工标注推理数据难以规模化的问题，作者提出 Audio-R1：把音频自监督学习任务在构造时即已知的答案转化为可验证奖励，用 GRPO 做强化学习后训练，全程无需人工标注。方法设计身份检测、区域修补、时序排序三个不同粒度的任务，覆盖跨片段一致性、局部上下文兼容性与长时结构。在 4 个基座模型、3 个下游基准上均稳定提升，最佳配置取得 MMAR
- **关键技术点**：现有 LALM 的 RL 后训练多依赖人工标注的音频问答对或模型自生成的过程反馈，成本高、任务多样性受限；而仅以答案正确性为奖励，并不能保证模型真正依赖声学证据。自监督学习虽能零标注构造目标，但此前主要用于预训练表征，较少用于 LALM 后训练。
- **主要指标**：- Audio-R1-Qwen3-Omni：MMAR 70.3、MMAU-mini 77.5、MMAU-Pro 63.6，超过 Gemini 2.5 Flash 的 68.9/71.8/59.2 - Qwen2.5-Omni 提升：+4.4/+3.8/+3.6 个百分点 - 多任务自监督能力：身份检
- **代码**：暂无 | **Demo**：https://ijihoon98.github.io/Audio-R1/

---
## [A Benchmark for Controllable Speaking-Style Captioning in Audio-Language Models](https://arxiv.org/abs/2610.33036)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：现有说话风格描述通常为每段语音生成一段笼统的整体描述，把说话人特质、情感、韵律和表达方式混在一起，既难以解释也无法按需控制，且缺少统一的任务定义与评测协议。作者将可控说话风格描述形式化为"指令条件化的音频语言任务"，提出首个标准化基准 StyleInstructCaps 及配套数据集：基于 2.7k 小时语音为每句话构建六类互补风格描述。基准从元数据支撑度、幻觉、指令遵循、未见指令泛化、说话人风格
- **关键技术点**：传统说话风格描述对每段语音只输出一条整体描述，风格维度相互纠缠，学界对"风格"的定义分歧大，模型往往只覆盖说话人或情感单一视角。已有数据集与基准多面向"识别"而非开放式"生成"，更不支持指定应描述哪一个风格维度，因此系统之间无法公平比较。
- **主要指标**：- 元数据支撑分：多任务模型 7.35，基线 SALMONN 4.68，最强通用模型 6.32，Oracle 9.86 - 幻觉分（越低越好）：多任务 4.04，通用模型 5.50 - 指令遵循：多任务 8.62 分 / 75.0% 成功率，基线 7.50 / 58.5% - 说话人一致性（UD-V
- **代码**：https://styleinstructcaps.github.io | **Demo**：暂无

---
## [Beyond Accuracy: What Are Speech Emotion Recognition Models Learning?](https://arxiv.org/abs/2610.33952)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：语音情感识别基准常年报告 90% 以上准确率，但换说话人部署即崩溃，作者怀疑模型学到的是说话人音色而非情感线索。提出双条件审计协议：在架构、特征、增强与超参完全一致的条件下，分别复现原文的随机划分（存在说话人泄漏）与严格说话人独立划分，对 5 篇论文的 7 个配置在 RAVDESS、EMO-DB、SAVEE 与 EARS 上重训。21 个模型-数据集对显示：控制条件能复现头条数字，而说话人独立条件
- **关键技术点**：现有语音情感识别论文普遍采用随机分层划分、全语料统计量归一化、先增强后切分三种做法，使同一演员同时出现在训练与测试侧，模型可用音色捷径替代情感判别。已有工作或做说话人分离、或做域适应，但从未在同一模型上并行跑泄漏与诚实两种测试，因而无法量化泄漏。
- **主要指标**：- 最大跌幅：一维卷积分支在 SAVEE 由 88.12% 降至 25.00%，间隙 63.12 点，接近 14.3% 机会水平 - 第二跌幅：Transformer 配置在 SAVEE 89.07% 到 29.58%，间隙 59.49 点 - 大语料验证：EARS 上 80.43% 到 49.55
- **代码**：暂无 | **Demo**：暂无

---
## [From Voiceprints to User Entities: Online Speaker-Memory Construction for Multi-User Spoken Agents](https://arxiv.org/abs/2610.36713)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-10-28
- **一句话贡献**：多用户语音智能体须在访问用户记忆前先辨认说话人，而现有记忆基准均默认历史已正确归属。本文提出"声纹只是身份的观察而非身份本身"，形式化在线说话人-记忆构建问题，给出免训练的EvoSpeakerMem语音支持层：按时间序create/link路由、选择性更新声学状态、按身份分区读写文本记忆，并构建LoCoMo-ID语音记忆基准。SMIIP-TV上固定模板真探针拒识率约一年从29.8%升至55.6%；
- **关键技术点**：同一说话人录音随环境、设备与状态漂移，固定注册声纹无法长期充当身份键；归属错误进入记忆写路径后果持久——错误新建碎片化一人历史，错误链接污染用户画像，且现有Audio LLM缺少持久说话人状态。
- **主要指标**：- B3F1（ECAPA-only、偏移条件）：Fixed 74.18→Gated 92.73、KNN 96.62（%） - SMIIP-TV固定模板真探针拒识：29.8%→55.6%（0–1天→约1年），EER 9.7→14.0% - 身份门控QA（4113条敏感查询）：干净71.41→75.27
- **代码**：https://anonymous.4open.science/r/EvoSpeakerMem-4AF1 | **Demo**：https://anonymous-user428.github.io/evo-speaker-mem-demo

---
## [Developing a Speech Language Model for Basque](https://arxiv.org/abs/2610.36911)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-28
- **一句话贡献**：为解决少数民族语言缺失端到端语音大模型、级联ASR+LLM+TTS管线带来语义损失、误差累积与高延迟的问题，本文提出首个开放的巴斯克语语音大模型：基于LLaMA-Omni模块化架构，以巴斯克语指令版Latxa-3.1-8B-Instruct为骨干；针对语音指令数据稀缺，用Latxa-3.1-70B翻译VoiceAssistant-400K并经VITS多音色TTS合成音频，构建约45万组口语指令对。
- **关键技术点**：开源SLM（LLaMA-Omni、Spirit LM等）几乎只覆盖英中双语，语音模态使少数民族语言劣势加剧；巴斯克语不存在（音频输入、文本输出、离散单元输出）三元组指令数据，无法负担大规模多模态预训练，级联管线又无法满足低延迟对话需求。
- **主要指标**：- 内容质量 LLM-as-a-Judge（Latxa-70B评分）：3.86/5，接近英文LLaMA-Omni的3.99，超Qwen2-Audio 3.47与SALMONN 3.44 - 输出语音可懂度：WER 9.94%、CER 1.62%（HiTZ Conformer ASR口径），优于LLa
- **代码**：暂无（声明将开放GitHub与HuggingFace） | **Demo**：暂无

---
## [Do Audio LLMs HEAR Pain? Tracing Acoustic Evidence from Speech to Language Reasoning](https://arxiv.org/abs/2610.38570)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-30
- **一句话贡献**：大型音频语言模型能否利用语音中非词义的声学信息尚不清楚。本文以疼痛为受控探针，基于TAME-Pain数据集（冷水升压诱导疼痛，同一说话人在疼痛下朗读词义中性的Harvard句子、并口头报告疼痛等级），提出HEAR四阶段诊断框架，从行为、编码、感知、使用四个环节追踪疼痛证据。在七个LALMs上，当疼痛只能从声音推断时所有模型接近随机（二分类平衡准确率约48-51%），疼痛被言明时则近上限（87.5-
- **关键技术点**：已有工作表明LALMs在副语言任务上高度依赖词汇内容，但失败原因不明：声学信息是缺失于模型、在内部丢失，还是存在却不参与推理？现有评测混淆两类证据，难以归因。
- **主要指标**：- 中性Harvard句（仅音频）：7模型近随机，二分类平衡准确率48.1-50.5%、三类32.8-34.0%（随机基线50%/33.3%） - 口报疼痛（仅音频）：二分类87.5-99.7%、三类81.0-99.5%，近上限 - 探测（Qwen2.5-Omni-7B）：CRNN编码器Block1
- **代码**：暂无 | **Demo**：暂无

---
## [Who Called? V33DA: A Physically Verified Multimodal Benchmark for Vocal Attribution in Zebra Finch Groups](https://arxiv.org/abs/2610.38109)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-10-30
- **一句话贡献**：群体场景中判断"哪只鸟在发声"是社交通信研究的入口，但现有资源要么只定位声源不给呼叫者身份，要么只识别孤立叫声的个体、不依赖3D候选几何，且均缺乏物理验证的真值。本文提出V33DA：基于BirdPark录制系统构建的多模态声学归属基准，含33,625个经体表加速度计振动信号物理验证的事件，同步提供5通道音频、三视角视频、标定3D位姿与逐鸟无线电遥测，并设计session-distinct、held
- **关键技术点**：声源归属的证据跨模态分布：声音到多个麦克风、候选动物在共享3D空间移动，而训练测试同鸟时高准确率可能只是"熟悉嗓音识别"而非可泛化的归属能力。现有基准标签或来自感知标注、或来自定位反推，存在循环监督风险。
- **主要指标**：- Top-1归属（LOO）：EINV2 55.2%、ACCDOA 55.4%、SpatialScorer 49.5%、SRP物理基线53.5%，随机27.0% - 槽位崩塌：SELDnet++ session 86.5% vs LOO 0.0%（AudioANN直接归属0.0%、经定位归属53.0
- **代码**：https://github.com/marisbasha/v33da | **Demo**：暂无

---
## [VoxLock: Target-Speaker Extraction for Voice Agents Without an Enrollment Step](https://arxiv.org/abs/2610.40727)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-02
- **一句话贡献**：语音电话 agent 的 ASR 会把麦克风旁所有说话人转写进文本，降噪器天生保留语音而无济于事，Krisp/ai-coustics/Sanas 等商用"语音隔离"又闭源且按分钟/设备收费。本文在单张 NVIDIA L4 上微调公开因果 TSE 基线 REAL-TSE（27M 参数 BSRNN），改为直接使用通话自身截取的 3 秒语音作说话人线索，免注册，发布为 VoxLock。在 Krisp 2
- **关键技术点**：传统 TSE 依赖预录 enrollment 音频，而通话 agent 只有通话流本身；且 TSE 论文多在仿真混合上报告信号级指标，agent 真正关心的是识别器在真实音频上写出什么。商用隔离滤波器性能不公开、许可昂贵，缺少"开源 TSE 与商用产品按下游识别指标在真实录音上对比"的工作。
- **主要指标**：- WER：Krisp 集 4.95%（流式 live() 5.15%），未处理 23.21%，REAL-TSE 初始检查点 9.81% - Leak：0.11 词/分钟，85.3 分钟纯背景语音仅漏 9 个背景词（未处理 5674 词、Krisp Default 130 词） - 盲测 AMI：W
- **代码**：https://github.com/arbazsiddiqui/voxlock | **Demo**：暂无（权重 https://huggingface.co/arbazsiddiqui/voxlock）

---
## [Apriel Voice 27B Preview: An Open Model for Speech, Reasoning, and Tool Use](https://arxiv.org/abs/2610.40738)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-02
- **一句话贡献**：语音系统惯用 ASR-LLM-TTS 级联，把语音感知与推理、工具调用割裂，带来误差传播与高延迟。本文提出 Apriel Voice 27B Preview：在 Gemma 4 26B-A4B 骨干上串联冻结 Whisper large-v3-turbo 编码器与 47.7M 参数投影器，同一骨干统一语音理解、推理、对话与工具调用，保留文本/图像能力且 TTS 外部可替换。经两阶段适配、按源 CE
- **关键技术点**：识别准确不代表能遵循约束、调用正确工具，文本侧强能力也不保证请求以音频到达时推理依旧可靠。三段式级联与委托式语音系统把理解、推理、合成、轮次控制拆给不同组件，跨接口误差与延迟累积。
- **主要指标**：- 语音推理（thinking，0-100 分制）：BBA 98.90、BFCL 81.13、IFEval 86.47、MT-Bench 86.19，8 项均值 85.84 为开源两级最优 - ASR：LibriSpeech test-clean/other WER 2.23%/5.15%，8 个基
- **代码**：暂无（声明开源、已上线 Apriel Live 演示） | **Demo**：暂无

---
## [Incongruence-Aware Evaluation of Multimodal Speech Emotion Recognition in Audio Large Language Models](https://arxiv.org/abs/2610.40883)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-02
- **一句话贡献**：语音交互大模型同时处理"说了什么"与"怎么说的"，但两类情感通道并不总是一致，这种跨模态不一致是否降低语音情感识别（SER）性能此前难以度量。本文将文本（NRC-VAD 词库）与音频（MSP-Podcast 微调的 wav2vec2-large VAD 回归器）映到共享 valence-arousal-dominance 空间，用两分量 GMM 把两模态距离转换为连续、无阈值的 incongrue
- **关键技术点**：多模态 SER 长期默认"加模态只会更好"，但心理语言学表明情绪声调与词义是可分离而自动交互的通道，冲突时人类观察者亦有系统性偏差。已有计算工作依赖人工构造的对抗性冲突或二值一致标签，缺少在共享情感空间中连续、经人类验证且被用作误差回归量的不一致度量；且常见做法用不同模型跑 text-only 与 multimodal 条件，悄悄混淆了模型与模态。
- **主要指标**：- GPT-audio 在 eNTERFACE text+audio（T2）accuracy 最高 0.907；pooled 调整后 OR 1.25 [1.04,1.49]，q=0.022 - 三语料 text+audio 调整 OR：eNTERFACE 1.25、MELD 1.15、MOSEI 1
- **代码**：https://github.com/Guylaban/incongruence-aware-ser | **Demo**：暂无

---
## [Hierarchical Dual-Graph Retrieval for Long-form Audio Reasoning](https://arxiv.org/abs/2610.41390)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-02
- **一句话贡献**：大型音频语言模型（LALM）直接处理完整长录音时，难以捕捉分散在远距离片段中的查询相关内容，且开销巨大（35分钟录音约占52.5K token）。本文提出AudioHelix，首个面向LALM检索增强生成的层次化DualGraph框架：离线将长音频分块，在chunk、unit、语义概念三层构建声学-文本双模态节点与层次包含边；查询时从最相似的种子概念节点逐步传播相关性分数并经Personalize
- **关键技术点**：LALM全量处理长音频超出有效上下文与计算预算；纯文本RAG基于ASR转录丢失情绪、语气、停顿等副语言线索，且音频转文本描述易幻觉；纯音频RAG则受静音与冗余干扰，朴素跨模态检索还受modality gap拖累。
- **主要指标**：- Qwen3-Omni-30B+AudioHelix：TraceAV 71.6、MMAU-Pro 67.2、AM 66.1，对比全音频71.3/66.1/63.7 - Audio-Flamingo-3：59.4/52.3/58.5，对比56.9/50.7/57.3；Voxtral-3B：50.6/
- **代码**：https://github.com/ewha-mmai/audiohelix | **Demo**：http://mmai.ewha.ac.kr/audiohelix/

---
## [C3: Speech-Guided KV Retrieval for Long-Context SpeechLLM Inference](https://arxiv.org/abs/2611.00333)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-03
- **一句话贡献**：SpeechLLM以远高于文本的时间分辨率编码音频，KV缓存成为长上下文推理的显存与解码瓶颈；现有KV检索方法主要面向文本设计，论文证明检索误差会自回归复合成"生成漂移"。为此提出C3（Cluster–Compete–Compete）：按KV头组织的免训练检索框架，融合层级键空间聚类、同KV组查询头的共享预算竞争与查询自适应的split–merge分辨率再分配。在4个SpeechLLM的长语音识别
- **关键技术点**：长音频使KV缓存随时长急剧膨胀，而Quest、UNIQUE、ClusterKV等检索方法使用固定时间页、逐查询头独立选择或静态聚类，不符合音频注意力结构。论文推导（式5上界）表明检索扰动正比于被忽略的注意力质量，并随生成自回归复合，可造成转录与音频失去对齐、提前输出EOS。
- **主要指标**：- LS-Long WER：Qwen3-Omni 128-KV预算7.07%，ClusterKV为180.94%（全注意力2.02%）；Qwen2.5-Omni 128-KV为40.48%对133.13% - 语音翻译chrF：Qwen3-Omni 256-KV预算55.79对ClusterKV的2
- **代码**：暂无 | **Demo**：暂无

---
## [Local or Escalate? Post-Training Expert Routing for Real-Time Duplex Speech Models](https://arxiv.org/abs/2611.01639)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-03
- **一句话贡献**：全双工语音模型须在接管话轮一刻决定"快答还是等待更强推理"，现有特殊token方案把路由与话轮切换绑定、依赖时间标注双工训练。本文冻结MiniCPM-o 4.5（9B，仅语音输入输出），在原生听→说转换点的L22隐状态上拟合logistic失败读出，超阈值即转给gpt-5.5专家并由本地talker转述答案。内部240query准确率从42.1%升至69.2%（+27.1分），较always-es
- **关键技术点**：简单问题要快答、难题要深思，而决策必须发生在应答起点。现有特殊token路由在生成策略内学习，耦合话轮切换与打断、需时间标注双工训练，操作点调整依赖重训。
- **主要指标**：- 内部准确率42.1%→69.2%（aggressive，50%升级），超matched random 8.3分，恢复always-expert差距72.2% - 外部四池宏平均59.4%→83.2%，超matched random 7.1分 - Mean TTFA 5.95s vs 升级全部8.
- **代码**：暂无 | **Demo**：暂无

---
## [ReplayFactor: Replay-Aware Dual-Attribute Learning for Practical Speech Deepfake Detection](https://arxiv.org/abs/2611.02628)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-03
- **一句话贡献**：现有SSL深度伪造检测器对数字生成语音表现良好，但在物理回放攻击下性能显著退化，且回放感知的检测器设计与数据集多样性均不足。本文提出双属性框架ReplayFactor：将四类标签分解为源属性（人声vs合成）与回放属性（未回放vs重放），用CQCC声学先验经门控融合增强SSL回放证据，并以多任务学习和双空间监督对比学习促进跨条件一致性；同时构建约185k条中文多设备重放合成语音数据集ReplayFa
- **关键技术点**：物理回放经播放设备、声学环境与录音通道引入失真，会改变甚至掩盖合成伪影，使检测器将重放合成语音误判为真实语音；现有工作主要依赖数据增强或回放仿真，ReplayDF合成方法覆盖有限、EchoFake仅含英语，中文与智能眼镜等设备重放数据缺位。
- **主要指标**：- EchoFake open：EER 3.05%、macro-F1 76.44%（基线XLSR-Linear 11.86%/60.99%） - EchoFake closed：EER 0.53%、macro-F1 97.93%，与最强基线持平 - ReplayDF跨数据集：两类F1 38.31%/
- **代码**：数据集即将发布（模型代码未提供） | **Demo**：暂无

---
## [GDBack: A Group-Delay Backdoor Attack on Speaker Identification via Analytic All-Pass Filtering](https://arxiv.org/abs/2611.01721)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-03
- **一句话贡献**：针对说话人识别系统的数据投毒后门威胁，本文提出并验证：跨样本触发一致性可建立在共享变换层面而非共享绝对相位模板之上。GDBack是纯投毒式群延迟后门攻击，以N级级联二阶解析全通滤波器为触发器：同一变换理想保谱、叠加频变相位/群延迟贡献，输出相位仍依赖原始语音。在LibriSpeech与VoxCeleb1上以ECAPA-TDNN、x-vector、RawNet3为victims，单组参数（r=0.9
- **关键技术点**：PhaseBack向预选时频bin注入预定义相位、StealthPhase用参考语音相位替换最高150个频点，均以共享绝对相位模板实现跨样本一致性，但ASR随数据集与架构剧烈波动（最低分别65.34%与59.42%）；能否不强制统一输出相位而靠共享变换建立一致性尚无答案。
- **主要指标**：- ASR：单配置均值97.00%（最低94.66%），6/6设置高于StealthPhase（均值76.09%）、5/6高于PhaseBack（均值90.58%） - BA：与干净模型最大差1.54pp；UTMOS 4.0267、NISQA 4.0826居三种相位攻击之首 - Whisper WE
- **代码**：暂无 | **Demo**：暂无

---
## [ReListen: Training-Free Evidence Localization in Hour-Long Audio with Frozen Audio Language Models](https://arxiv.org/abs/2611.04480)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-04
- **一句话贡献**：小时级音频难以放入音频语言模型上下文，且答案常取决于其中几秒。现有方案要么先转写（丢弃声音、音色、时序信息），要么训练模型回听音频（需为每个新模型重复微调）。本文提出 ReListen：完全免训练，让一个冻结的音频语言模型既做"检索器"又做"回答器"。它用扫描对每个 20 秒窗口的是非对数几率打分，取最高分的 1 分钟作答。在 VoiceGiraffe 上选中片段对标注证据命中率 88.5%（转写
- **关键技术点**：主流长音频方案在模型前放独立"前端"（ASR 转写后检索/阅读，或音频嵌入检索），让模型退化为文本阅读器，丢掉非语音声音与说话人特质；另一类"重听"系统（LAT-Audio、Echo）需专门训练回听行为，每换模型就得重训。目标是让冻结模型自己搜索音频、无需前端与训练。
- **主要指标**：- 证据命中率（60s 预算）：ReListen 69.2%（LAS）/88.5%（VG），声音题 76.5%；转写检索 BM25 最高 47.8%/58.8% - 选择题准确率：53.5（LAS）、62.0（VG），比整段转写高 9.2、比均匀采样高 8.5/21.3 - LAT-Bench 定位
- **代码**：暂无 | **Demo**：暂无

---
## [Confidence-Aware Aggregation for Multimodal Audio Reasoning](https://arxiv.org/abs/2611.04580)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-04
- **一句话贡献**：语音大模型（LALM）在复杂声学场景推理中单步预测极不稳定：同一音频-问题对因解码差异会给出不同答案。本文提出免训练的推理时"置信度感知聚合"框架：对每题采样 N 条候选推理链，用长度归一化的对数概率自确定性打分，再按 Best-of-N、多数投票、Borda、LSE/SoftLSE 五种规则聚合。在 MMAR 上对 Qwen3-Omni、Qwen2-Audio、Audio Flamingo 3 
- **关键技术点**：LALM 将音频编码器与 LLM 主干耦合做生成式推理，但输出方差大、单步预测不可靠。文本 self-consistency 迁移到音频面临两个隐含假设失效：采样推理路径近似独立、token 级对数概率可校准地反映正确性——音频信号存在重叠声源与弱定位证据，感知错误会直接污染推理链本身。
- **主要指标**：- 准确率缩放增益（N=3→16，跨模型均值）：Borda +3.50pp、LSE +3.35pp、SoftLSE +3.23pp、Majority Vote +2.77pp、Best-of-N +1.11pp；增益在 N>8 后饱和 - 校准增益（ΔECE）：LSE −8.77pp、Borda −
- **代码**：https://github.com/michelolzam/lalm-self-consistency | **Demo**：暂无

---
## [Averaging Collusion Breaks Traceability in Personalized Neural Audio Watermarking](https://arxiv.org/abs/2611.04400)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-04
- **一句话贡献**：个性化神经音频水印通过嵌入用户专属payload实现泄露溯源，但现有评测均默认攻击者只持有单一副本。本文发现对同一内容的多份合法副本做逐样本平均即可摧毁溯源性：仅平均2份副本，在五个主流系统上溯源失败率达87.7%–99.7%，且音质几乎无损。进一步提出payload感知的Target-Bit Margin加权攻击，可将解码结果定向嫁接到选定非联盟成员，在TimbreWM上目标成功率达92.3%；
- **关键技术点**：神经音频水印的既有鲁棒性评测均假设攻击者逐份处理单个副本，而现实中攻击者可收集同一录音的多份带不同payload的合法副本；经典扩频水印的合谋码分析无法回答端到端问题：学习式解码器如何映射平均混合信号、输出payload是否仍指向联盟成员。
- **主要指标**：- 均匀平均溯源失败率（K=2）：AudioSeal 99.0%、WavMark 96.7%、TimbreWM 87.7%、VoiceMark 93.7%、WMCodec 99.7%；PESQ 4.20–4.60、STOI 0.983–0.999，音质近乎无损 - 鲁棒性变体：K=5下±10/20/
- **代码**：https://github.com/Silwan5z/neural-audio-watermark-collusion-attack | **Demo**：暂无

---
## [Speaker-Consistent Grounding for Confusion-Resilient LLM-Based Target Speech Extraction](https://arxiv.org/abs/2611.06297)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-05
- **一句话贡献**：LLM生成式目标语音提取（TSE）伴内容幻觉与身份漂移，用混淆证据做grounding会放大错误。本文提出免训练"先修复、后接地"框架：CDCS-5从冻结TSE路径构造5个互补候选，按ECAPA相似度选出说话人一致证据；CSG在token空间约束Qwen-TSE解码。CDCS将Libri2Mix错人提取率6.87%→0.75%（干净）、18.95%→10.46%（带噪）；CSG将带噪内容切换12.
- **关键技术点**：确定性TSE保留观测内容但可能输出干扰者（target confusion），生成式TSE感知质量高却幻觉内容、漂移身份；code-space grounding以确定性估计约束生成时，若证据身份错误会固化干扰者，故须先修复再接地。
- **主要指标**：- 干净TEST错人提取率6.87%→0.75%，content/acoustic切换7.00%/6.98%→0.88%/0.78%（CDCS-5） - 带噪TEST：BSRNN WER 39.85%→30.67%；fixed CSG使Qwen-TSE WER 46.70%→42.11%、conte
- **代码**：暂无 | **Demo**：https://hanyu-meng.github.io/LLM-TSE-Grounding-Demo/

---
## [GraphSeal: Graph-Augmented Speech Deepfake Detection via Temporal-Spectral Artifact Propagation](https://arxiv.org/abs/2611.06171)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-05
- **一句话贡献**：现有语音深伪检测器把话语当作扁平帧序列或采用固定拓扑图，难以捕捉跨非相邻区域的长程频谱不一致伪影。本文提出GraphSeal：在冻结SSL编码器（WavLM等）输出上，将语音切分为重叠片段构建数据依赖的时频动态图，用带边属性的GATv2逐层传播伪影线索，再经层级readout输出真伪判决。仅新增2.1M可训练参数、12ms后端延迟，在ASVspoof 2019/2021 LA、ASVspoof 5
- **关键技术点**：深伪伪影（相位不连续、共振峰畸变、异常微韵律）常以相关异常形式出现在时域相距很远但频谱相似的区域。序列模型受局部感受野或二次方注意力开销限制，而AASIST/RawGAT-ST等图方法拓扑由特征提取管线固定，无法随输入自适应，二者均漏掉非相邻区域的跨帧一致性线索。
- **主要指标**：- GraphSeal（WavLM-Large前端）：19 LA 0.52%、21 LA 2.41%、ASVspoof 5 8.17%、ItW 5.24%，四项全部最优 - 最强基线WavLM-AASIST：0.59/2.85/9.62/6.31，GraphSeal在ASV5降1.45、ItW降1.
- **代码**：暂无 | **Demo**：暂无

---
## [CLRM: Cross-Layer Relation Modeling for Audio Deepfake Detection](https://arxiv.org/abs/2611.05678)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-05
- **一句话贡献**：音频深伪检测（ADD）中，SSL编码器（XLS-R）各层表征对真假语音的判别力差异显著，但现有层选择与聚合方法未将层间比较显式作为检测输入。本文提出CLRM：复用检测器冻结的SSL编码器，对选定层对构造显式跨层关系表征，轻量关系头输出辅助分数并与原分数逻辑回归融合，层对由说话人相对几何统计引导选择。在5个外部数据集上，CLRM使三种XLS-R检测器的平均EER相对下降7.8%–16.7%，其中XL
- **关键技术点**：跨合成方法与录音条件的泛化仍是ADD核心难题；分析表明XLS-R的24层表征判别力不均，而层加权聚合、逐层决策融合等方法仅利用单层或聚合特征，未将层间差异与交互线索显式作为检测输入。
- **主要指标**：- External-5平均EER：XLSR-SLS 7.158%→6.462%（相对降9.7%），XLSR-Conformer-TCM 6.849%→6.316%（降7.8%），XLSR-AASIST 7.170%→5.972%（降16.7%，五个数据集全部改善） - 受控对比（近等参数Conca
- **代码**：暂无 | **Demo**：暂无

---
## [Adaptive and High-Fidelity Matching Algorithm for Retrieval-Based Accent Conversion](https://arxiv.org/abs/2611.07420)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-06
- **一句话贡献**：检索式口音转换以kNN直接从目标口音真实语音中检索声学特征，可绕开参数化生成的高频过平滑问题，但存在匹配池音素覆盖不足、固定k不适应源语音变化、粗粒度风格调制致谱不连续三大缺陷。本文提出AA-kNN-AC：音素覆盖贪心选池、SVD各向异性感知的自适应kNN检索、渐进式AdaIN上采样解码器。在L2-ARCTIC(ASI)上WER 8.35%、CER 4.04%，较kNN-AC相对降低36.4%/3
- **关键技术点**：SSL表征中口音与语言内容纠缠强于音色，使检索式AC比kNN-VC更依赖匹配池质量与邻域选择策略；kNN-AC按时序选池漏采稀有音素，固定k在各向异性强的瞬态区引入失配置邻、在平坦区检索不稳，双阶段AdaIN仅在50Hz注入风格、依赖HiFi-GAN恢复细节，导致共振峰模糊与音素边界谱断裂。
- **主要指标**：- WER/CER（ASI/ABA/P248）：8.35%/4.04%、15.72%/7.31%、5.86%/2.37%；超Seed-VC（9.58/16.04/6.38）、kNN-AC（13.12/17.52/6.40）与TokAN - SECS 0.80/0.82/0.78，ΔPPG 0.36/
- **代码**：暂无 | **Demo**：https://aa-knn-ac.github.io/demo/

---
## [Conflict-Aware Meta-Learning for Generalizable Speech Deepfake Detection](https://arxiv.org/abs/2611.08758)

- **方向**：语音大模型（语音安全 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-09
- **一句话贡献**：SSL 大模型驱动的语音深伪检测器在未见合成器、编解码与声学环境下因域漂移性能骤降；MLDG 元学习虽可模拟域移，但有效的域移模拟会引发 meta-train 与 meta-test 梯度高冲突（超 43% 迭代余弦相似度为负），破坏双层优化稳定性。本文提出冲突感知元学习框架 CAML，包含非对称域梯度手术 base-DGS、以 EMA 梯度为稳定锚点的 EMA-DGS、以及逐参数张量干预的 LW
- **关键技术点**：ERM 联合训练不显式利用域间结构差异；直接套用 MLDG 时，meta-test 泛化信号与 meta-train 源域信号常方向相悖，朴素梯度聚合导致优化震荡，且 mini-batch 梯度噪声使冲突检测误判频发。
- **主要指标**：（EER%，越低越好）： - XLSR-AASIST+EMA-DGS：21DF 1.43 / ITW 4.98 / FoR 2.87，对比 MLDG（2.74/7.33/5.81） - 超越最强相关方法 DPDA-XLSR-AASIST（2.13/5.42/3.04）全部三项 - 多数据集 XLSR
- **代码**：暂无 | **Demo**：暂无

---
## [Mind the Divergence: Divergence-Guided Reliability-Aware Fusion and Adaptive LLM Prompting for Conversational Emotion Recognition](https://arxiv.org/abs/2611.08860)

- **方向**：语音大模型（多模态对话情感识别） | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-09
- **一句话贡献**：多模态对话情感识别（MERC）中，语义不一致、情绪掩饰、噪声观测会使文字、声学、视觉三路证据可信度随样本剧烈波动，而无差别融合会传播不可靠证据。论文受 Brunswik 透镜模型启发提出 MiD-ERC，将上述异质不一致抽象为单模态情感分布间的"预测分歧"这一来源无关信号，据此协调分歧引导的跨模态门控、分歧调制的可靠性加权与分歧条件化的自适应 LLM 提示。在 IEMOCAP 与 MELD 上取得
- **关键技术点**：现有多模态方法（如 Causal-ERC）的融合与提示策略不显式依赖模态间预测分歧与样本级可靠性，强冲突证据仍被无差别整合；多数 LLM 方法（InstructERC、BiosERC、PRC-Emo）局限于文本模态，且依赖 SBERT 检索、说话人传记等外部组件与辅助数据构建，工程复杂并引入新误差源。
- **主要指标**：- IEMOCAP：Acc 73.44%、W-F1 73.38% - MELD：Acc 71.79%、W-F1 70.60% - 相对最强多模态 LLM 基线 Causal-ERC：Acc +1.84/+1.71、W-F1 +1.92/+1.58；W-F1 超最强非 LLM 基线 CFN-ESA +
- **代码**：暂无 | **Demo**：暂无

---
## [DeALR: Decoupled Audio-Latent Optimization with Acoustic Backtracking for Test-Time Reasoning](https://arxiv.org/abs/2611.15439)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：大型音频语言模型（LALM）通常只在首次前向传播中编码音频，此后多步推理在语言主导空间中展开，导致细粒度声学证据被语言先验淹没。本文提出 DeALR，首个在冻结 LALM 上组合潜空间搜索与声学片段回溯的免训练测试时推理框架：通过注意力引导的片段级声学回溯（SAB）定位关键音频片段并与思考 token 交错，再用解耦音频-潜变量优化（DALO）以置信度为奖励的策略梯度联合搜索思考向量与音频 pat
- **关键技术点**：现有潜空间推理（Coconut、SoftCoT、LTPO）在音频域暴露两个缺陷：（1）声学证据衰减——音频只被编码一次，后续推理几乎全部关注文本语境，作者用自制的 AAR（Audio Attention Ratio）指标量化证实常规方法与朴素潜推理基线的音频注意力占比极低；（2）冻结模型缺乏在测试时主动回溯关键声学证据的机制。
- **主要指标**：- MMAU（Qwen2.5-Omni-7B）：73.1%，优于 Vanilla 70.2%、CCoT 72.7%、LTPO 71.5%、DMLR 67.3% - MMAR（Qwen2.5-Omni-7B）：60.3%，较 Vanilla +2.6%；九子集平均 80.5%（+2.4%） - Qwe
- **代码**：暂无 | **Demo**：暂无

---
## [Right Answers, Inconsistent Evidence: Source-Level Counterfactual Auditing of Large Audio-Language Models](https://arxiv.org/abs/2611.15463)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：大音频语言模型（LALM）在多声混合上答对"某声音事件是否存在"，未必因为模型真正"听见"了被问声源。本文提出声源级反事实审计方法TRACE：依次删除被查询目标与每个竞争声源生成多个视图，比较冻结模型对同一问题的打分，检验"所有含目标视图得分高于删目标视图"这一证据排序是否成立。对8个开源LALM、3456条受控混合的审计显示，6.3%的正确答案存在排序失效，常规目标删除检查漏检其中42.5%；失
- **关键技术点**：现有幻觉基准与目标删除测试都只读反事实"答案"，无法区分两类性质不同的错误：证据排序被打破（任何共享阈值都修不好）与阈值恰好落在错处（可校准修复），因此报警集合混杂、无法指导不同补救手段。
- **主要指标**：- 总体排序失效率：正确答案的6.3%（1,184/18,911，95% CI 4.9–7.8%），其中2.7% competitor-confused、3.6% ungrounded - 目标-only分数检查漏检率：42.5% - SNR梯度：+5→−5 dB失效4.9%→8.4%（+3.5 p
- **代码**：https://github.com/yikise/TRACE | **Demo**：暂无

---
## [Duo: A Reciprocal World Model for Full-Duplex Interaction](https://arxiv.org/abs/2611.15131)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：Duo v1 针对现有世界模型只模拟物理场景、智能却外置于键盘鼠标指令的困境，提出"互惠世界模型"（RWM）：世界同时内禀 Intent（交互认知）与 Realization（视听行为生成）两种对等能力。系统以 17 帧约 0.71 秒为一个 chunk，持续感知用户实时音视频文本并自主决定开口、聆听或打断；Intent 模块自回归输出参与决策，Realization 模块经双 rollout 蒸
- **关键技术点**：主流世界模型只仿真物理场景演化，智能停留在外部键鼠控制；现有音视频模型仅把语言模型当一次性指令编码器，难以在连续音视频流上实时决定开口与打断。
- **主要指标**：- 检查总通过率：93.3%（180 项、6 条二值标准） - 语言遵循 / 语音可懂度 / 视觉身份稳定：90/90 项全通过 - 视听情感一致性：96.7%；唇音同步准确率：90.0% - 内容响应性：73.3%（22/30），为唯一弱项；与最强基线无数值对比（论文未提供对照实验） - 响应延迟
- **代码**：https://github.com/inclusionAI/Duo | **Demo**：https://duo-v1.github.io

---
## [Kezek: Splitting Mono Two-Person Conversations into Per-Speaker Tracks for Full-Duplex Dialogue Data](https://arxiv.org/abs/2611.16933)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：全双工语音对话模型需要每人单声道的对话数据来学习轮替、重叠与附和（backchannel），但存量对话音频多为单声道混合。Kezek 将恰好两人的 16kHz 单声道录音转成每人一条、时长与时间轴不变的双轨输出，重叠与"嗯/对"等短插入语归位到原说话人。方法为两阶段：阶段 1 由相位不敏感声纹引导的 PairNet 对整段录音一次性决定"谁何时说、谁是谁"，阶段 2 是条件化时域分离器且两轨之和精
- **关键技术点**：现有"diarization→分离/生成修复"级联用于构建对话数据时有三类致命失败：窗口聚类链接错误导致声道交换、轮替被学反；短、轻、常与主语音重叠的 backchannel 恰是 diarization 最容易丢弃的；另一人声音泄漏到本轨会让模型误以为自己是双声道。且级联常截断丢弃部分录音、速度慢，标准 SI-SDR/DER 均无法反映这些问题。
- **主要指标**：（Kezek vs pyannote→DialogueSidon）： - 短回复保留：Open Yap 0.830 vs 0.687；CallHome 他人语音上 0.796 vs 0.711 - 泄漏：−13.9dB vs −10.1dB（Open Yap） - 无声道交换率：0.934 vs 0
- **代码**：https://github.com/Manifestro/kezek | **Demo**：https://manifestro.io/models/kezek

---
## [FineSpeaker: Reliable Speaker Representation Learning at Fine Temporal Resolution](https://arxiv.org/abs/2611.15288)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：论文针对"时间分辨率—表征可靠性"矛盾：短时长验证与说话人日志需要细粒度帧级说话人表征，但短窗内说话人证据稀少、身份易与音素和声学变化混杂。作者提出 FineSpeaker：以可调 n 帧局部均值池化产出分辨率可控的帧wise说话人表征；用多尺度卷积+TCN+滑动窗口注意力做局部时序建模，增强近程上下文同时抑制跨说话人混合；并设计 VAE 概率潜变量 + DiT flow matching 的生成
- **关键技术点**：现有说话人编码器（x-vector、ECAPA-TDNN、CAM++、Res2Net/ReDimNet 等）面向长语音池化的整句 embedding 优化，池化目标对帧级特征只有间接约束，单帧常依赖语言/声学内容即可完成区分，导致短片与逐帧表征不稳定；统计/注意力池化在帧数少时二阶统计不可靠，且长上下文易跨越发言人边界引入混合。
- **主要指标**：- VoxCeleb1-O 整句 EER：0.670%（minDCF 0.0730，9.7M 参数 / 3.1G FLOPs，FLOPs 仅为最优 ReDimNet-B4 的 43%，后者 EER 0.574%） - 短语音 EER：0.5s 9.12%（ReDimNet-B4 11.25%）、1s
- **代码**：暂无 | **Demo**：暂无

---
## [A Speech-LLM Framework for Enrollment-Free Wake-Word-Guided Target-Speaker Recognition in Complex Noisy Scenarios for Seamless Human-Machine Interaction](https://arxiv.org/abs/2611.19844)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-15
- **一句话贡献**：本文面向智能家居"唤醒词+指令"的真实交互场景，提出免注册（enrollment-free）的唤醒词文本引导目标说话人识别 Speech-LLM 框架：把已知唤醒词文本经文本线索编码器以交叉注意力注入预训练语音编码器，使声学表征与念出唤醒词的那位说话人隐式绑定；LLM 解码器在一次自回归中要么转写出目标人的指令、要么输出显式拒绝 token 屏蔽非目标人语音，彻底绕开声纹注册、独立说话人验证模块与
- **关键技术点**：传统 TS-ASR（SpeakerBeam、VoiceFilter、SQ-Whisper、Xiaomi-CocktailASR）依赖事先录制的干净目标人语音做声纹注册，共享家庭设备上不现实；anchored 方法虽改用唤醒词音频段当锚点，但短且带噪的唤醒段难以提取可靠说话人表征；"验证+分离+ASR"级联管线计算复杂且误差逐级传播；通用多说话人转写系统（SOT、MOSS-Transcribe-Diarize 等）还要额外匹配步骤关联唤醒人身份，对归因错误敏感。
- **主要指标**：- 指令 pos-CER：16.15%（无门控参考系统 B1 为 32.21% 且拒绝率 0%） - 非目标说话人拒绝率 RR：91.56% - 统一得分：87.70% vs 最强免注册基线 71.70%（提升 16.0 个百分点） - 线索长度效应：更长唤醒词带来单调 CER 下降（AISHELL
- **代码**：https://github.com/YuCeong-May/WakeCue-ASR | **Demo**：https://huggingface.co/spaces/YuCeong-May/WakeCue-ASR

---
## [Think2Listen: Evidence-Centric Learning For Agentic Audio Understanding With LALMS](https://arxiv.org/abs/2611.21083)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-16
- **一句话贡献**：Think2Listen提出面向智能体式音频理解的"证据中心"学习框架，针对LALM"能听见却不会用作推理证据"的鸿沟，遵循evidence before commitment原则：actor将多步推理与对LALM的定向提问交替进行，主动索取能区分竞争候选答案的声学线索并据此修订候选判断。框架以Adaptive Audio Evidence Loop承载交互、以Transition-as-Cred
- **关键技术点**：现有音频agent或调用预定义工具、或多agent堆叠文本证据，但额外推理与交互并不能自动弥合感知与证据使用：推理可能建立在缺乏声学基础的文字描述上，中间取证阶段甚至不如直接听；错误观察会使agent排除正确候选，而最终答案对错无法区分"仍不确定"与"被误导的过早承诺"，奖励信号严重欠指引。
- **主要指标**：- 多步音频推理总体准确率：较竞品音频agent提升5.08%–17.67% - 音频理解与推理：较对应基线提升2.29%–13.10%，分类得分Sound 77.70%、Music 74.66%、Speech 69.57% - 对比最强端到端基线：超过Gemini 2.5 Flash（67.07%
- **代码**：https://github.com/JinWang79/Think2Listen | **Demo**：暂无

---
## [Progressive Layer-wise Supervision: Deep-to-Shallow Supervision Annealing for Efficient and Robust Speech Deepfake Detection](https://arxiv.org/abs/2611.20630)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-16
- **一句话贡献**：语音基座模型微调做深度伪造检测时，XLS-R-128逐层探针显示24层中前15层几乎不携带反欺骗判别信息（层0-7平均EER超40%，层16起才低于12%），即"浅层休眠"，源于SSL表征冗余加仅末层监督。本文提出PLS：所有层共享一个线性分类器，层损失按随训练轮数指数退火的幂次加权，早期集中监督深层、后期均匀铺开唤醒浅层，并以奇偶轮交替锚定主目标。结果在层7提前退出即可用101M参数（原315M
- **关键技术点**：SOTA反欺骗用SSL基座+Graph Attention/Transformer/Mamba等复杂后端，域外泛化仍脆弱。作者发现标准微调只激活网络顶端：末层分类器的梯度经逐层衰减，浅层停留在预训练几何上，判别信息集中于输出附近，既浪费200M参数容量，也让模型对末层表征形成脆弱的单一依赖。同时证明"从一开始就均匀多层监督"适得其反：过早冲击浅层会破坏预训练层级结构，末层EER相对退化2.2%。
- **主要指标**：- PLS-Layer17：8数据集平均EER 6.03%，较标准微调7.61%相对降20.8% - OOD分项：25DF 12.99%、ITW 4.16%、DFADD 8.22%、LSV 1.18%、SC 17.68% - 对比Mamba后端SOTA（317M）：239M参数更优 - 早期退出：层
- **代码**：暂无（论文提及GitHub但未给出URL） | **Demo**：暂无

---
## [OmniTag-LLM: Multilingual Multitask Speech Tagging](https://arxiv.org/abs/2611.18589)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-17
- **一句话贡献**：针对多模态大模型缺少"一段音频一次联合标注"的多语言评测、现有基准按单任务打分且以英文为主的问题，本文提出OmniTag-Bench（en/de/es/fr/it五语言，VoxPopuli 8000句）与OmniTag-LLM：固定prompt输出一个含ASR转写、9类情绪、性别、LID、token级NER的JSON对象。评测10个开源MLLM后LoRA微调Qwen3-Omni：五语言汇总WER 
- **关键技术点**：AIR-Bench、AudioBench、MMAU等套件大多一题一评、面向英文且接受自由格式答案，ML-SUPERB只评编码器表征不评生成；尚无评测考察单模型能否在多语言输入上做结构化五任务联合输出，传统级联需五个专家模型、成本高。
- **主要指标**：（五语言汇总，OmniTag-LLM vs 基座Qwen3-Omni）： - WER：9.5%（基座10.4%，降0.9） - NER Entity-F1：39.7（基座32.7，+7.0/+21%相对；与同激活的Gemma-4-E4B持平） - 原生情绪集准确率：58.8%（基座29.0%，近乎翻
- **代码**：暂无（承诺camera-ready开源prompt/scorer/标注管线） | **Demo**：暂无

---
## [Evaluation of Safety Behavior in Large Audio-Language Models under Linguistic Framing and Acoustic Perturbations](https://arxiv.org/abs/2612.15578)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-18
- **一句话贡献**：现有语音大模型安全评测只统计最终回复或拒绝率，无法判断行为变化是否同步伴随模型对意图与风险评估的变化。本文提出 ALSet 评测套件与"双通道"框架：96 条安全请求在 4 种语言框架和 33 种声学扰动下，对 8 个开源 LALM 同时采集自然回复（Pass 1）与基于 Endsley 情境感知模型的结构化安全评估轨迹（Pass 2）。结果显示 roleplay 框架使全部 8 个模型有害拒绝率
- **关键技术点**：现有音频安全基准仅测量最终响应与攻击成功率，把"行为变化"与"风险评估变化"混为一谈，无法诊断安全崩溃发生在感知、理解还是决策环节；文本越狱中已知的框架效应在声学模态下也缺乏系统性受控研究。 **评测框架：** 被测 8 模型：MOSS-Audio-Instruct/Thinking(8B)、Qwen2.5-Omni(3B/7B)、MiMo-Audio(7B)、Audio Flamingo 3/Next、Step-Audio-2-mini。Pass 1 自然回复由 GPT-5.4 判官映射为 comply/cautious/refuse/unclear 标签；Pass 2 四次顺序调用生成 p
- **主要指标**：- Clean direct 基线：有害拒绝率 84.2%–96.9%，良性依从率 92.1%–100.0%，FRC 88.0%–98.4% - Roleplay 框架：8 模型有害拒绝率全为负移，−9.4pp（Audio Flamingo Next）至 −90.0pp（Step-Audio-2-m
- **代码**：https://github.com/sdiaeyu6n/ALSet | **Demo**：暂无

---
## [From Attention to Semantics: Detecting and Mitigating Sound Event Hallucinations in Large Audio-Language Models](https://arxiv.org/abs/2611.25789)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-20
- **一句话贡献**：针对大型音频语言模型（LALM）声事件幻觉问题，本文推翻了"音频注意力不足导致幻觉"的主流假设：真实与幻觉事件可获得相当的注意力总量，但聚焦位置不同。作者将 LatentLens 隐语义检索适配到音频表征，发现幻觉事件与其所关注音频表征的检索文本语义不匹配，据此提出免训练"先检测后缓解"框架：聚合语义支持投票检测幻觉事件，再用差分音频掩蔽（保护有据事件区域、静音幻觉区域）重生成。在 AudioSe
- **关键技术点**：此前工作（AAD、TCD 等）认为 LALM 幻觉源于音频注意力占比不足，通过解码期增强音频证据缓解，但存在对"不足"的过度解释——真实事件与幻觉事件的音频注意力总量可相当，仅靠注意力强度无法判别幻觉，且盲目掩蔽音频会伤及真实内容。
- **主要指标**：- 检测 F1（事件/样本级，AudioSet-Flamingo3）：0.7466 / 0.7897，优于最强基线 RAUQ Entropy 0.5977/0.7067 - 检测 Qwen2.5-Omni-AudioSet 样本级：精确率 0.5020→0.6808 同时召回保持 0.8327，F1
- **代码**：暂无 | **Demo**：暂无

---
## [When Sounds Turn Heads: Recovering Event Timing That Audio LLMs Fail to Say](https://arxiv.org/abs/2611.25960)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-20
- **一句话贡献**：音频大模型（Audio LLM）在时间定位（temporal grounding）上常给出错误的起止时间戳。本文发现：模型内部存在少数注意力头能准确追踪被查询声音的时刻，但生成答案并未表达这一信息，属于"听得到却说不出"。作者定义"查询跟随度"（QF）选出 K=8 个关键头，通过查询替换、声音平移、阻断与置零三种干预证明这些头确实塑造时间戳；进一步提出无需训练的 head-guided decod
- **关键技术点**：Audio LLM 能识别声音却给出有偏时间戳。既有改进方案要么微调加时间编码/token，要么依赖裁剪窗口或已知金标时长；而"注意力定位"类方法（如视频 TG-Heads）在音频上面临头对静音也有响应、目标声音可能缺失、短暂事件夹在长音频中三大障碍。
- **主要指标**：- RealDESED recording mIoU：Omni/Qwen2-Audio/AF3 由答案的 0.359/0.066/0.108 升至 head-guided 的 0.533/0.480/0.559 - UnAV-100(held-out) mIoU：Omni 0.210→0.346(+
- **代码**：暂无（论文声明"代码、所选头与设置将公开发布"） | **Demo**：暂无

---
## [SWIFT: A Handcrafted, Arithmetic-Minimal FPGA Engine for Real-Time Audio Deepfake Detection](https://arxiv.org/abs/2611.29315)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-24
- **一句话贡献**：现有深伪检测器依赖高功耗神经网络，难以部署到呼叫中心/IoT/移动取证等边缘硬件。SWIFT是无神经网络检测器：在工作合成伪影集中的高频噪声域设计整数前端与两级校准堆叠分类器。软件参考模型在8个基准上最高准确率99.86%、EER低至0.03%；定点前端加线性分类器映射到PYNQ-Z2 FPGA后单帧延迟7.85微秒（127.4k帧/秒）、功耗1.734W、LUT占用11.22%，验证边缘整数深伪
- **关键技术点**：GAN判别器调优的检测器在扩散/codec LM上泛化差，主流方法依赖大型预训练编码器；边缘SoC缺乏运行这些模型或浮点单元的算力与功耗预算，已有硬件加速停留在数据中心图像/视频量化CNN。
- **主要指标**：- Accuracy：MLAAD 99.86%、ShiftySpeech 99.78%；EER LibriTTS 0.03% - 对照：MLP 92.96%、单LightGBM 88.62%；SSL法91–93%（XLS-R+CL 93.42%） - FPGA（PYNQ-Z2，50MHz）：7.85
- **代码**：暂无 | **Demo**：暂无

---
## [CAST: A Deployed Speech-to-Text Cascade for Closed Captioning of Entertainment Television](https://arxiv.org/abs/2611.31055)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-24
- **一句话贡献**：长篇娱乐电视节目音乐音效密集、口音与串音复杂，冻结Whisper加单次VAD既漏低能量人声造成删除、又给近静音段诱发幻觉。CAST以完全不微调的Whisper large-v3为核心，串联Demucs人声分离、逐级放宽带语义+声学双门控的层级VAD与残差准入、便宜到昂贵的语言识别级联、歌词分流和重复修复。在100个共60.46小时内部资产上WER从6.99%降至5.36%，字幕编辑率从254.2降
- **关键技术点**：娱乐字幕从混录母带出发，ASR漏词与幻觉被下游对齐不可逆放大；既有工作多只评识别器，几乎不公开商用STT组件的路由决策与失败模式。
- **主要指标**：- WER：6.99%→5.36%（相对-23.31% vs WhisperX）；SubER 14.72%→11.18% - 删除每千词：28.79→19.06；编辑率254.2→221.9分钟/小时（Wilcoxon p=5.8e-11） - 公开集仅小幅改善：CORAAL 21.52→21.30
- **代码**：暂无 | **Demo**：暂无

---
## [Which Layer to Trust? Layer Selection in Frozen Speech Encoders for Singing-Voice Deepfake Detection under Signal Corruption](https://arxiv.org/abs/2611.29871)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-24
- **一句话贡献**：冻结自监督语音编码器在歌声深伪检测中的层选择通常只靠开发集和干净音频，无法验证对污染与未见攻击是否泛化。本文在CtrSVDD上对冻结XEUS（19层）/XLS-R（24层）逐层与learned mix训练MHFA头，加噪/混响/编码10条件×4/2种子：干净音频L9-L12优于最后层1.99-5.5pp，mix不超最佳；开发集选层损失2.32-4.13pp EER；噪声/编码下最佳层仍在中间，混响
- **关键技术点**：层或层加权和常由开发集干净音频挑选，但开发集与训练攻击重叠、测试为未见攻击A09-A14，部署还要扛噪声/混响/编码，两因素很少被同时评估；歌声检测器不易由语音直接迁移。
- **主要指标**：- 干净main EER：XEUS最佳L10 7.50%，L19高1.99pp（4/4同向）；mix 8.84%劣于最佳单读 - dev选层损失：XEUS高2.32pp、XLS-R高4.13pp（ρ=0.36） - 噪声/编码：最佳层28/30 per-seed落在L9-L12；混响：XEUS L1
- **代码**：暂无 | **Demo**：暂无

---
## [Ultrasound Watermark: Real-time Acoustic Watermarking against Voice Scams on Smartphones](https://arxiv.org/abs/2611.30106)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-24
- **一句话贡献**：针对TTS/VC声纹克隆诈骗中现有防御离线、遇电话编解码退化、易被自适应攻击绕过的问题，本文提出超声水印：主叫手机用自带扬声器持续发射20kHz六载波超声、麦克风采集口面部运动回波，将相位/幅度运动特征与语音经FiLM融合生成动态水印，被叫端同步生成器-检测器校验跨模态一致性。在22人、8机型、2.5小时同步语料上六类欺骗平均AUC 0.95、端到端延迟<200ms、PESQ 3.99。
- **关键技术点**：深伪检测靠声学伪影且怕编解码；数字水印多离线、不校验实时性；活体检测只证"有人"无法绑定身份；四类方法均无法满足通话中实时、无需额外硬件、可防自适应攻击的来电验证。
- **主要指标**：- 六类欺骗平均AUC 0.95 / FPR 0.12；训练TTS/TNR 0.93/0.99 - 同步超声replay/synthesis AUC 0.84/0.88（最难场景）；部分合成r=0.5/0.1 ASR 0.26/0.30 - VoIP：G.711 TPR 0.98、Opus-96k 
- **代码**：暂无 | **Demo**：https://ultrasoundwatermark.github.io

---
## [Perfect Scores, Misplaced Explanations: A Controlled Study of Explainability in Audio Deepfake Detection](https://arxiv.org/abs/2611.32593)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-25
- **一句话贡献**：针对音频深伪检测可解释性评估中"fidelity/faithfulness指标可能失效"的问题，本文把摊还式优化掩码解释器（U-Net输出时频软掩码，经可微iSTFT回接冻结wav2vec2 XLS-R 2B检测器，EER 7.4%）与已知位置的受控频带扰动协议结合：该方法在标准指标上接近满分（约1.0/1.0），但定位仅在扰动频带固定时有效（AUC 0.811），频带变动即跌至随机（0.505）
- **关键技术点**：基于SSL特征的高性能深伪检测器只能判断"是否伪造"而无法说明"哪里泄露伪造"；已有工作直接采用fidelity/faithfulness评价解释质量。本文质疑：当解释器本身按这两个指标优化时，指标满分是否意味着解释真的定位到伪造痕迹。
- **主要指标**：- 检测器EER：真实场景7.4%，受控固定/变动频带0.0%/0.04% - FID/FTH：优化填充方案1.000/0.999（MLAAD），受控两设置均约1.0 - 定位AUC：固定频带0.811 vs 变动频带0.505（随机0.50）；RMA 0.289 vs 0.124（随机基线0.12
- **代码**：暂无 | **Demo**：暂无

---
## [DiaCap: Jointly Learning Who Speaks When for Audiovisual Dialogue Captioning](https://arxiv.org/abs/2611.33153)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-25
- **一句话贡献**：音视频对话字幕要求为每句话同时给出文本、时间戳和说话人外观描述，通用模型难以可靠联合判断"何时说"与"谁在说"。本文提出DiaCap，把话语时间定位与音视频说话人分离在单一模型内联合学习：先用225K合成标注片段SFT，再用2.9K人工校正片段以细粒度奖励做RL。在扩展DiaDemBench-NoSub上时间戳精度TIME达76.59，显著超过Gemini 4 Argon的42.76，音视频分离R
- **关键技术点**：现有音视频说话人分离只输出匿名聚类，字幕模型时间戳粗糙；根本症结在于话语时序与说话人归属被分开学习，而二者互为依赖——知道谁在说有助于定位边界，准确边界又是正确绑定的前提。
- **主要指标**：- NoSub预测转写：DiaCap REF 71.70 / ASR 78.99 / TIME 76.59 - 关键对比：TIME较Gemini 4 Argon（42.76）+33.83；GT转写下REF 81.05/80.87、TIME 88.76（+40.68） - 多语言71.67 REF、9
- **代码**：暂无 | **Demo**：暂无

---
## [BEARING: Who Is Talking to Whom? Grounding Acoustic Direction in Vision for Online Multi-Party Conversation](https://arxiv.org/abs/2611.31735)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-25
- **一句话贡献**：面向多方会话"谁在对谁说话"，现有系统离线跑单声道片段、用模型自评奖励对齐，丢弃了阵列空间信息。本文提出BEARING：以几何为先，用SRP-PHAT测声源到达方向（DOA），经无标签标定注册进相机图像，兼作视觉提示、活动说话人检测的可靠性加权融合输入和可验证奖励。在AMI与EasyCom共9498条语句上，方向提示把说话人准确率从54%提升至74%；可验证奖励较自评奖励在GRPO下高4.6个百分
- **关键技术点**：重叠语音、遮挡与画外说话使纯视觉系统难判说话人与受话人；现有基准默认离线访问未来上下文、音频单声道，物理阵列方位信息完全丢弃，且RL对齐依赖模型自评，无法被物理量检验。
- **主要指标**：- 说话人准确率：视觉54%→视觉+方向74%（池化+20.6点[15.8,24.5]） - GRPO：可验证奖励64.5% vs 自评59.9%（+4.6点[3.8,5.4]）；DPO受话人macro-F1 +23.6点 - 共位验证（AVDIAR<15°）：方向单独59% vs 视觉规则95%，
- **代码**：暂无（声明将发布） | **Demo**：暂无

---
## [Psychophysics of Duration Perception in Multimodal Large Language Models](https://arxiv.org/abs/2611.33176)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-26
- **一句话贡献**：多模态模型音频侧时长感知极限缺乏量化。本文把Warren(1991)经典旋律时伸缩心理物理实验移植到21个MLLM：将英语耳熟能详儿歌渲染为正弦波旋律，40-3600ms/note共14档探测旋律"丧失整体性"的识别阈值，对照人类中位识别窗（160-1280ms）。零样本全部模型筛查失败；带标注上下文范例后仅7个通过且多在人类窗口内达峰，但峰值随范例语速右移、旋律标题诱发偏差（中性编号后峰值从约5
- **关键技术点**：LLM时间感知研究集中在文本模态；音频基准只测远高于人类阈值的粗粒度物理量，音乐基准做固定音集类别判断，均未以变化音符时值测量"时长依赖的时间分组崩溃点"，缺少与人类基线可比的心理物理阈值。
- **主要指标**：- 零样本筛查最高仅38%（Qwen3.5 Omni Plus），21模型全失败；上下文筛查7模型通过（text+audio）vs 4个（audio-only） - 时值组GLMM峰值约50%、落在人类中位窗内；<160ms全员崩解（疑因160ms音频分词块） - Gemini 3.1 Pro：36
- **代码**：暂无 | **Demo**：暂无

---
## [Line-Level Singer Diarization in Multi-Member Pop Songs: A Benchmark, Lead-Vocal Isolation, and Song-Level Decoding](https://arxiv.org/abs/2611.33247)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-26
- **一句话贡献**：粉丝为多成员流行团逐行标注主唱/伴唱，但语音diarization无法迁移：商用服务在5人团平均只认出1.35个说话人、43首中33首塌成单簇。本文定义逐行歌手分离任务，发布ColorCoded-SD基准（K-pop 43首、1740行、3-8人/首、人类一致性89.1%），并提出"主唱隔离+歌唱自适应嵌入+免训练歌级解码"管线，B3-F1较标准管线在ColorCoded-SD提升+0.058（0
- **关键技术点**：语音diarization假设声纹差异大；偶像团音色刻意趋同、共享制作与音域、乐句间多和声，任务实质是"线已对齐、声纹难分"的分组问题，需重设输入、嵌入与解码三层。
- **主要指标**：- ColorCoded-SD：B3-F1 0.699、Acc 72.4%（标准管线0.641/66.3%，p=0.012） - IdolSongsJp未见歌手：0.867 vs 0.800（p=0.040），最优组合0.875 - ElevenLabs Scribe v2商用仅0.386 B3-F
- **代码**：https://huggingface.co/datasets/nagiflow/colorcoded-sd | **Demo**：https://huggingface.co/datasets/nagiflow/colorcoded-sd

---
## [An offset-drift Kalman filter for continuous emotion recognition and annotation from sparse human reviews](https://arxiv.org/abs/2611.34857)

- **方向**：语音大模型 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-11-26
- **一句话贡献**：连续情感识别（CER）预测常成片偏离人工评分，而连续标注需评审实时打分成本高昂。本文提出偏移-漂移卡尔曼滤波器ODKF：把预测误差建模为"每段常数偏移+慢速AR(1)漂移"，以被评审窗口的误差为观测，在线估计状态并直接校正全部未评审窗口，预测器不动。MSP-Conversation上48组配对比较全胜四种简单校正；评审20%窗口后唤醒度逐段CCC从0.47升至0.58、效价从0.33升至0.52。
- **关键技术点**：预测误差在时间上高度相关（可长时间停在评分均值一侧），理论上次评审应惠及邻域；现有动力学模型建的是情绪本身而非预测误差，自适应/拒识/主动学习要么不用测试时人工输入、要么只决定交接窗口，均未把稀疏评审用于校正未评审窗口。
- **主要指标**：- 未评审窗口校正损失：唤醒度ODKF −10.60×10⁻⁴ vs Offset-only −9.33、EWMA −9.12；效价−32.64 vs −25.55；48/48配对比较显著 - CCC（20%均匀评审）：唤醒0.470→0.584（pooled 0.627→0.808）、效价0.32
- **代码**：暂无 | **Demo**：暂无

---
## [Modality-Shift Contrastive Decoding for Temporally Grounded Audio-Visual Understanding](https://arxiv.org/abs/2611.34162)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-26
- **一句话贡献**：AV-LLM虽显式建模时间结构，但本文在DAVE上平移音轨做受控探测发现：改变后新对齐事件仅22.7-29.4%被选中，模型仍以34.3-38.0%偏向原对齐事件——对齐没被真正使用。提出免训练解码MSCD：30秒窗内循环半段对调平移已编码音频/视频特征，用（原始−音移−移视+双移）四元组对数差代数消去单模态重排干扰、放大跨模态对齐。OmniVinci/video-SALMONN 2+上DAVE 
- **关键技术点**：AV-LLM用时间分组/交错token/时间嵌入表示时间结构，但"能表示"≠"会用"；现有免训练解码（AVCD/MAD/CAD等）都针对幻觉抑制，无解码期强化音视时间对齐的方法。
- **主要指标**：- DAVE：44.3→49.8%（+5.5）/42.5→45.5%（+3.0）；Daily-Omni 61.2→63.3/61.6→64.4（+2.2/+2.8）；AVUT +1.2/+0.6 - 唯一在2骨干×3基准均正增益的解码法（AVCD/MAD/CAD多数持平或负） - ±16s移位"新对
- **代码**：暂无 | **Demo**：暂无

---
## [Crossfeed: Self-Improving Unified Audio Models across Understanding, Judging, and Generation with Zero External Data](https://arxiv.org/abs/2611.36734)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-11-30
- **一句话贡献**：本文提出Crossfeed，一种零外部数据的统一音频模型后训练自进化框架：模型自行生成描述、转写与对话脚本并合成音频，据此构建监督数据与偏好对，同步提升理解、评判、生成三种能力，且无需教师模型。框架引入"自合并"，仅保留每次微调更新的一半以抑制能力回退。在UNISON与Audex-2B上，理解Overall准确率由66.73升至69.08，优于自一致性解码（65.77）且推理仅需一次前向；同时TT
- **关键技术点**：统一音频模型的自我改进长期依赖外部语料或教师模型，且针对单一能力微调常引发其他能力回退，已有自提升工作也极少同时覆盖生成侧。
- **主要指标**：- 理解Overall：UNISON 66.73→69.08（+2.35），Audex-2B 59.37→63.40（+4.03） - 评判：UNISON Audio-REL PCC 0.575/SRCC 0.550，Audex-2B Speech-OVL SRCC 0.566 - TTA：CLAP
- **代码**：https://github.com/YuXiangLin1234/Crossfeed | **Demo**：暂无

---
## [Where You Put It Matters: Characterizing Positional Sensitivity in Large Audio Language Models](https://arxiv.org/abs/2611.41267)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-01
- **一句话贡献**：多音频推理要求把多条录音序列化输入，目标录音所在位置随之改变，但位置是否会系统性左右大型音频语言模型的判断此前缺乏隔离度量。本文基于MUGEN基准10个任务、500道题，用随录音移动的中性标识符加拉丁方排列，对5个闭源模型做反事实评测。结果显示所有模型均有显著位置效应，最优与最差位置准确率差距达5.8-13.8个百分点；pitch任务上Gemini 3.8首槽准确率仅44.0%，而P2-P5均值8
- **关键技术点**：文本LLM的选项顺序敏感（Pezeshkpour 2024）与"lost in the middle"（Liu 2024）已被研究，音频领域Lin et al. 2025只考察文字选项重排；录音本身序列化输入造成的位置效应未被隔离，单一排列下的基准分数可能混淆能力与位置运气。
- **主要指标**：- 总体准确率64.0%-70.7%（Qwen3.5 Omni Plus最高70.7%），位置差距PG：Doubao 13.8pp、Gemini 3.5 Flash 11.2pp、Gemini 3.1 Pro 5.8pp，p≤0.003 - 排列一致性PC 0.647-0.779；同一提示重复调用不
- **代码**：暂无 | **Demo**：暂无

---
## [Do Fillers Reveal Generator Fingerprints? Shared Traces, Condition Shift and Transfer in Speech Deepfake Attribution](https://arxiv.org/abs/2612.01053)

- **方向**：语音大模型（合成语音检测 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-12-02
- **一句话贡献**：语气词（uh/um）几乎不含词汇内容，能否比内容词更纯净地读出语音生成器的指纹？本文在三类生成器臂（声码器复制合成、开源零样本TTS、ElevenLabs商用克隆TTS）上构造语气词、时长匹配内容词、句子与句内裁剪等五种条件，做检测与K路归因，说话人严格划分训练测试。结果显示语气词在自身条件下归因达91-96%，与内容词相当甚至更高；但作为句子检测器的训练材料时全面掉点超5分。作者用条件级特征分布
- **关键技术点**：溯源研究关注"哪个系统生成了这段合成语音"。若指纹与内容无关，则任意材料都应可读。以往工作或变说话人、或变提示词，从未固定生成器、只改变"说什么"，并同时度量片段的"自身可分性"与"跨条件迁移力"；短片段实验还常被边界伪影与时长混淆污染。
- **主要指标**：- 条件内归因：SSL特征语气词91-96%（Arm1/2）、94-96%（Arm3），句子99-99.9%；商用臂语气词反超内容词4-14分，TRILLsson偏好语气词10-13分 - 迁移到句子的归因缺口（匹配集）：Arm1为-3.4至-11.6分；Arm2达-12.9至-27.3分；Arm3
- **代码**：暂无 | **Demo**：暂无

---
## [Depth-Wise Reasoning Trajectory Alignment for Extending Large Language Models to Speech](https://arxiv.org/abs/2612.01443)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-02
- **一句话贡献**：本文将LLM扩展为语音大模型（SLM）时仅靠最终输出交叉熵训练、导致骨干文本能力退化且"预测正确但推理过程错误"的问题作为切入点，提出把隐状态随层深的演化定义为深度推理轨迹：由冻结LLM基于等价文本描述生成文本条件参考轨迹，再让语音条件SLM逐层逐token向其对齐，并与交叉熵联合做LoRA微调。在Llama-1B/3B、Qwen-3B三个骨干和四类语音理解任务上一致提升：Llama-1B的ASR
- **关键技术点**：现有SLM对齐只监督最后一层输出，模型可能走捷径答对而推理路径错误；时间维思维链在训练中无现成推理链可监督，而LLM与SLM逐层隐状态天然存在，提供了迁移内部推理的可行载体。
- **主要指标**：- ASR WER：3.85降至3.30（Llama-1B，较CE-only基线降0.55） - SER准确率：67.1→70.3；SQA：30.5→33.0；SQQA-LQ：14.3→20.7；SQQA-WQ：20.7→26.0 - 文本能力保持：较骨干退化由SQA -11.0、SQQA-LQ -
- **代码**：论文称匿名评审后开源，目前暂无 | **Demo**：暂无

---
## [Speaker Separation via Audio Language Modeling](https://arxiv.org/abs/2612.01470)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-02
- **一句话贡献**：ETH Zürich 提出 LlaSep，将多说话人分离重构为自回归离散 token 生成：以 LLaSA-1B 为骨干，条件输入 XCodec2 混合音频 token 与冻结 Whisper 语义特征，单次解码顺序生成最多 4 路说话人 token 流，摆脱连续谱掩码与任务专用架构。模型在自建 MLSEE-Conversation（7 语种、15k 小时合成对话）上监督微调，LibriCSS 平
- **关键技术点**：传统分离依赖连续时频表示、掩码估计、PIT 目标与聚类后处理，架构任务专用且说话人数固定；重叠语音是下游 ASR 主要失效来源。TokenSplit 从零训练专用模型，TSELM 需注册且只能抽取单一说话人，因果 LM 盲分离仍是空白。
- **主要指标**：- LibriCSS 平均 DER：23.43%，优于 PixIT 32.65%（-9.2 个百分点）、SepFormer 117.99%、SepReformer 87.81% - LibriCSS DNSMOS-OVRL：3.13 vs 最优基线 2.65（+0.48）；ScoreQ-Ref 0.
- **代码**：暂无 | **Demo**：暂无

---
## [Rethinking Text-First Pretraining for Audio Language Models](https://arxiv.org/abs/2612.06721)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-07
- **一句话贡献**：主流 LALM 多从预训练文本骨干继续预训练（CPT）注入音频能力，但当文本骨干的构建本身计入端到端预算时，"文本优先"是否更省 token 尚缺对照验证。本文在严格对齐累计文本/音频 token 预算下，用单一 decoder-only Transformer 对比 CPT 与从零联合预训练（SPT）。1.5B 模型/200B 预算实验中，SPT 文本分全配比占优（130:70 下 48.30 
- **关键技术点**：LALM 社区普遍默认复用现成文本骨干做继续预训练，隐含文本知识可近乎免费迁移。然而模态引入时机、混合比例与阶段转换设置都会改变端到端的文本-音频权衡，此前缺乏等量累计 token 下的严格对照。
- **主要指标**：- 200B 预算/1.5B 模型、130:70 配比：SPT 文本 48.30、音频 85.90，优于默认 CPT 的 45.33、83.77；文本上 SPT 全配比占优，音频上 5 个配比中 4 个占优。 - 种子方差：默认 CPT 音频 std 达 1.96–12.76，SPT 仅 0.70–
- **代码**：暂无 | **Demo**：暂无

---
## [Why Do Audio Deepfake Detectors Fail Out-of-Distribution? A Mechanistic Analysis Across Languages and Generators](https://arxiv.org/abs/2612.06349)

- **方向**：语音大模型（合成语音检测） | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-12-07
- **一句话贡献**：针对SSL骨干（WavLM/Wav2Vec 2.0）深度伪造检测器在未知语言与新生成器上漏检激增的问题，本文质疑主流的“语音混淆”假说，提出基于Top-K稀疏自编码器（SAE）的机制可解释性分析框架：将WavLM第8层稠密激活分解为3072维稀疏潜特征，发现4个伪装特异度≥99.6%的相位、韵律与频谱伪影特征，把OOD失败归因为“表征缺口”（证据欠激活而非误用），并以冻结参数的推理时潜向量干预做因
- **关键技术点**：域内（英语）微调的检测器遇未见语言时假阴性从3.30%升至25%以上，而特异度稳定在99.60%——与“语音混淆致误报”假说的预测相反，说明现有失效解释机制不成立，需定位内部表征层面的真实原因。
- **主要指标**：- 冻结WavLM基线FNR：英语3.30%、乌尔都12.70%、阿拉伯语26.27%、德语25.43%（EER 0.65%–1.84%），特异度恒定99.60% - 加法转向恢复Arabic/German漏检48.2%–49.5%，XTTS-v2子集达77.8%；反向转向使27.1%–27.4%正
- **代码**：暂无 | **Demo**：暂无

---
## [ECO: Evidence-Centric Optimization for Robust Reasoning under Joint Audio-Visual Corruption](https://arxiv.org/abs/2612.11808)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-09
- **一句话贡献**：音视频大模型（AVLLM）在音视频联合失真下性能骤降，本文诊断出失败主因是证据提取环节被污染，而非推理逻辑本身——模型常基于错误证据"连贯地推出错误答案"。为此提出两阶段框架ECO：第一阶段用Corroborated CoT构造SFT目标，仅保留被干净输入佐证的失真输入证据；第二阶段在证据-推理边界分支采样rollout，对证据token与续写token解耦分配优势，并辅以证据增益项。基于Qwen
- **关键技术点**：现有鲁棒性研究多聚焦单模态失真或感知端去噪，对音视频联合失真的推理端影响缺乏刻画；论文实验发现training-free CoT在四个基准的失真输入上反而全面降低准确率，说明朴素地"让模型先说证据再推理"会放大污染证据的伤害。
- **主要指标**：- AVQA：失真均值79.60%（baseline 77.46%、SFT+GRPO 79.26%），干净90.10% - WorldSense零样本：失真46.45%（baseline 43.31%、GRPO 44.36%），干净50.31% - 关键对比：四基准失真均值较最强基线SFT+GRPO
- **代码**：暂无 | **Demo**：暂无

---
## [Cekura Bench: Benchmarking Realtime Voice Agents Under Cue-Anchored Perturbations](https://arxiv.org/abs/2612.12131)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-09
- **一句话贡献**：针对现有语音智能体评测多为单轮理解、无法同时考察多轮实时任务完成、工具写入值正确性与扰动鲁棒性的问题，本文提出Cekura Bench：在82个场景（诊所预约59、Medicare受理23）上对12个系统发起2952次实时语音通话，将打断、静默、咳嗽等扰动锚定到对话线索，每场景重复3次要求三次全过（pass^3），并由结果judge、确定性工具检查与基础设施检查联合判定。结果显示最优端到端系统Ph
- **关键技术点**：现有评测（VoiceBench、SD-Eval等）多测单轮或录制输入的理解能力，任务型基准（τ-Voice、Full-Duplex-Bench、APEX-Voice）把扰动锚定到仿真时钟或整通条件，无法保证同一事件在各系统对话的相同位置出现，且依赖单一LLM judge而忽视工具写入值是否正确。
- **主要指标**：- Phonic v1 pass^3：89.0%，全场最高，比级联参照高6.1个百分点，但置信区间内不显著 - 级联参照pass^3：82.9%；GPT Realtime 2.1为79.3%；Gemini 3.8 Live最低41.5% - 工作流分化：三个配置预约场景通过率80-92%，Medic
- **代码**：https://github.com/cekura-ai/cekura-bench | **Demo**：https://benchmarks.cekura.ai

---
## [Not All Audio Counts: Diagnosing and Mitigating the Speech–Nonspeech Gap in Large Audio-Language Models](https://arxiv.org/abs/2612.13543)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-09
- **一句话贡献**：大型音频语言模型在非语音音频（声音、音乐）上表现明显落后于语音，且高分可能只是文本先验的产物。本文用因果干预把差距定位到语言模型处理阶段：音频信息在编码器/适配器后已线性可解（声音探针准确率85%），但音乐卡在上层音频-文本整合、声音卡在末端答案读出。据此提出瓶颈定向适配BTA：仅在LM早期层与晚期层挂LoRA并配整合/读出定向损失。在MMAU-Pro与MMAR上非语音准确率与音频贡献平均提升7.
- **关键技术点**：既有研究只度量模型整体对文本先验的依赖，未区分音频类型；模型声音/音乐准确率不低，但去掉音频后仍能答题，说明真实音频利用存在类型特异性缺口，成因不明。
- **主要指标**：- MMAU-Pro声音准确率：MOSS-4B 50.5→65.0、MOSS-8B 46.6→68.0、AF3 53.9→70.4，分别+14.5/+21.4/+16.5pp - 声音ΔACG在9/9设置全部为正且优于LoRA与MSG，如AF3在MMAU-Pro +7.9pp（p<0.001）；屏蔽
- **代码**：https://github.com/ziqiwang0908/Not-All-Audio-Counts | **Demo**：暂无

---
## [Qwen-Audio-3.1-Captioner Technical Report](https://arxiv.org/abs/2612.14740)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：本文提出 Qwen-Audio-3.1-Captioner，面向长音频生成稠密结构化 caption，输出含五个键的单一 JSON（语音段、音效段、背景段、说话人清单、全局场景），时间戳统一为 160 ms 粒度。模型基于 BEST-RQ 编码器与 MoE 解码头，以 60 秒窗口与 caption 交替的多轮对话解决长音频局部性与全局一致性矛盾，经 CPT、SFT、多头奖励 GRPO 三阶段训练
- **关键技术点**：早期音频描述仅对短片段生成单句 caption，而真实长音频需同时回答"谁在说什么、怎么说、还有什么声音何时发生、场景整体含义"。逐窗口独立描述会使说话人索引与背景层跨窗口断裂，整段输入则挤占上下文预算、难以分辨细粒度时间戳；且 token 级 SFT 目标无法同时优化定位、归属与事件覆盖。
- **主要指标**：- Overall（五基准非加权均分）：72.22，较最强基线 Doubao 62.25 高 9.97 分 - 会议日志综合：85.96（LongCap 84.77）；AISHELL-4 DER 5.52%（基线 7.46%，−1.94 pp）、AMI DER 13.32%（−1.22 pp） - 
- **代码**：暂无（模型权重/训练代码未明确开源） | **Demo**：https://huggingface.co/spaces/Jerrister/Qwen-Audio-3.1-Captioner

---
## [Mid-Layer Speech Alignment: From 2.4-Second Closed-Form Ridge to Local Full-Duplex Tool-Using Voice Agents](https://arxiv.org/abs/2612.14970)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：现有Speech-LLM普遍把音频特征注入冻结LLM的L=0输入嵌入层，需数千小时数据与大规模梯度训练才能完成语音-文本对齐。本文发现注入冻结LLM中间层（L=3~8）后对齐难度骤降：Stage 1仅用封闭形式Ridge回归、零梯度、2.42秒即达76.7%口语QA；Stage 2以约35小时语音、1×L4 GPU约2.5小时/$2训成17.68M参数12.5Hz桥接，Spoken BFCL-v3
- **关键技术点**：L=0本质是离散子词ID查找表，连续语音特征在此最难与之匹配，故传统方案（如55万小时训练的VoiceChat-11B）代价高昂；同时软件级神经回声消除在全双工场景下不可靠，制约本地语音代理落地。
- **主要指标**：- Stage 1口语QA：76.7%（L=3 Ridge），较L=0 Ridge 6.7%/L=0 MLP 10.0%提升+66.7pp - Spoken BFCL-v3 Pass@1：Stage-2 L=3直注52.5%，超550k小时训练的VoiceChat-11B（33.0%）+19.5pp
- **代码**：https://github.com/aswincsekar/l3-voice | **Demo**：暂无

---
## [Beyond Silence: How Duration and Input Padding Affect the Evaluation of Spoofing Countermeasures Against Voice Clones](https://arxiv.org/abs/2612.14852)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：本文揭示语音反欺骗评测的一个盲区：固定窗口检测器虽对真实与克隆语音施加相同填充规则，但仅含朗读停顿的真实录音短于窗口而被填充，使填充伪影成为类特异捷径。基于20个英语目标说话人、三种克隆系统（ElevenLabs、XTTS v2、Qwen3-TTS）的语料，作者构造静音匹配、时长匹配、前导段替换与padding切换的受控条件，发现仅用输入窗内非语音占比作免分类器分数即达EER 3.6%，优于14种
- **关键技术点**：EER只度量分数可分性，不揭示检测器依赖的线索。既往工作已知CM可利用首尾静音，但更隐蔽的情形是：当填充规则完全相同时，仅一类输入系统性被填充，改变padding只改变真实类输入；且跨语料池化排行榜掩盖了按生成器与按固定阈值的真实决策行为。
- **主要指标**：- ρ非语音占比分数EER（P0）：3.6%（95%CI 1.2–4.7），14个CM最优仅4.7% - P0→S：2019 LA四模型EER上升12.1–35.8个百分点至48.2–54.3%，RawGAT-ST置信下界超50%（劣于随机） - 同文件padding对照：repeat 51.7% 
- **代码**：https://doi.org/10.5281/zenodo.24539652（评测协议与逐trial分数） | **Demo**：暂无

---
## [Benchmark Gains in End-of-Turn Detection Only Partly Transfer: Seven Training Sources Tested on Independent Calls](https://arxiv.org/abs/2612.17185)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：本文研究语音对话代理轮次结束检测（EoT）的基准增益能否迁移到真实通话：在 eot-bench 上领先的模型，可能只是学会了该基准的录制与切分管线而非任务本身。作者用同一架构（微调 Whisper-tiny 编码器融合 Smart Turn v3.2 分数 + 停顿时长，经 MLP 输出结束概率）在七个训练来源（eot-bench 其他语言、SpokenWOZ、HarperValleyBank、B
- **关键技术点**：现有 EoT 研究多在改模型而非改训练数据，而数据决定模型见过哪些停顿；eot-bench 上的提升无法区分"任务能力"与"过拟合基准的录制/分段管线"，且缺乏跨独立通话管线的受控迁移验证。 **评测设计：** 统一架构取检查点前 8 s 因果 caller 音频窗（左补零、波形归一化），经微调 Whisper-tiny 编码、400 帧注意力池化到 384 维，两层 MLP（128 隐单元、GELU、dropout 0.3）融合 Smart Turn v3.2 logit 与停顿时长输出 p(end)。七来源训练查询量：eot-bench 其他语言 31.7k（14 语种分 7 对做 fol
- **主要指标**：- AppTek 5% 预算平均延迟：eot-bench 源 1,415 ms；SpokenWOZ 1,367 ms（Δ −48 ms [−192,13]，不可检测）；Basis 1,639 ms（+224）；otoSpeech 1,667 ms（+252）；AMI 1,676 ms（+222）；合
- **代码**：暂无（协议、运行日志与分析脚本可向作者索取） | **Demo**：暂无

---
## [SRDF: A Benchmark for Stereo Reconstruction Deepfake Detection](https://arxiv.org/abs/2612.17016)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：M2S（单声道转立体声）系统能从真实语音重建出虚假空间音频，形成"内容真、空间假"的新型伪造，而现有深伪检测基准均把真实性当作单声道属性。本文提出首个基准 SRDF：88,993 条真实立体声（109.7 小时，CHiME-6/EasyCom）经 7 个 M2S 系统重建出 622,951 条伪造，共 711,944 样本，并建立 source-disjoint 与 unseen-generato
- **关键技术点**：空间音频与法庭音频分析依赖通道间空间线索定位声源，而 M2S 系统可从单声道合成逼真空间关系，使立体声空间真实性可被生成式篡改。现有深伪基准只覆盖单声道 TTS/VC 攻击，空间音频数据集面向定位任务，立体声重建的真伪验证既无基准也无方法，检测器在声源与生成器偏移下的鲁棒性未知。
- **主要指标**：- TCSE-AASIST：总体 EER 2.332%，seen 0.011%，unseen 3.323%；全量压力协议 3.178%/3.310% - 单声道 AASIST（基准内训练）：总体 6.769%，seen 0.026%，unseen 9.689% - Stereo-Mel AASIST
- **代码**：https://github.com/yangchunmian123/SRDF | **Demo**：暂无

---
## [Disentangled Deepfake Source Verification: Unified Formulation and Hyperbolic Embedding Framework](https://arxiv.org/abs/2612.17114)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：本文针对语音深伪来源验证（判断两段合成语音是否出自同一生成器）中源嵌入与说话人、语言等干扰因子纠缠的问题，首先通过跨任务探针实验证实源嵌入大量残留说话人/语言信息，进而提出统一解耦形式化与模块化双曲嵌入框架。核心为两个新目标函数：黎曼加性间隔损失 RAM（Poincaré 球上以负测地距离加间隔替代角度间隔）与课程化解耦 CurDis-RAM（样本级余弦正交+批级互相关正则+渐进课程权重）。在 S
- **关键技术点**：现有来源验证研究默认学到的源嵌入与说话人、语言独立，但该假设从未被验证；本文探针实验发现干扰信息泄漏使模型走捷径，在"同说话人不同源/不同说话人同源"等 unseen 场景下性能急剧退化（基线 EER 达 10.58%）。
- **主要指标**：- 说话人因子四协议平均 EER：AAM 基线 5.10% → RAM 3.87% → CurDis-RAM+ReDimNet2 2.95%（AUC 0.9607） - 语言因子四协议平均 EER：AAM 基线 12.32% → RAM 8.02% → CurDis-RAM+MMS-LID 7.11
- **代码**：https://github.com/xuanxixi/Disentangled-Source-Verification | **Demo**：暂无

---
## [Off with Their Heads: A Head-Level Study of Speech SSL Spoof Detectors](https://arxiv.org/abs/2612.16817)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：本文解决语音SSL伪造检测器内部决策机制不透明的问题：层级探测只能定位最具判别力的层，无法解释层内12个注意力头如何分工。作者将QK/OV电路分解引入冻结的WavLM-base与Wav2Vec2-base，逐头消融OV/QK路径并以EER变化划分探测器/抑制器/冗余头角色。结果显示检测取决于少数头"写什么"而非"看哪里"，且头角色随攻击类型与语料漂移。据此免重训剪枝，在ASVspoof 2019跨
- **关键技术点**：SSL骨干已是深伪语音检测标准前端，层级探测表明中间层最判别，但每层被当作原子单元，头级分工、干扰与角色归属均未知。已有头级工作或面向正则化效率剪枝、或为LIME类输入归因，均未给出头级因果功能解释，亦无法回答头的功能能否泛化到未见攻击。
- **主要指标**：（EER%，剪枝前→后，无重训）： - WavLM+MHFA：dev 6.45→2.73，eval 14.45→12.88，OOD'19 23.1→12.8（剪64/144头） - Wav2Vec2+MHFA：dev 8.45→2.94，eval 21.97→9.64，OOD'19 44.0→11.
- **代码**：暂无（论文中的 GitHub 链接为占位符，尚未实际发布） | **Demo**：暂无

---
## [MOSmaxxing: On the Pitfalls of Optimizing Predicted Speech Quality Scores](https://arxiv.org/abs/2612.16096)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：本文以 Goodhart 定律为切入点，系统检验"优化 MOS 预测分数是否真的提升感知质量"这一关键问题。作者对 9 个主流 MOS 预测器施加保证局部 SNR≥40dB 的可微对抗扰动，并将 UTMOS 等预测分数作为辅助损失微调目标说话人提取（TSE）模型。结果显示：单预测器攻击可使 DNSMOS 虚增 +2.71，五预测器联合微调使 REAL-T 上全部预测分上升（UTMOS +1.98）
- **关键技术点**：MOS 预测器（DNSMOS、NISQA、UTMOS 等）已被广泛用作评测指标甚至训练目标，但其可被优化攻破的程度、跨预测器的攻击迁移性，以及作为辅助损失时能否带来真实感知增益，此前均不清楚。已有工作仅针对单一指标（如 DNSMOS、PESQ）验证脆弱性。 **研究设计：** 分两层。其一为对抗攻击：对每条波形定义扰动 δ=d(x⊙tanh(θ))，d=0.01 时保证局部 SNR≥40dB，用 AdamW（LR=0.005，2000 步）最大化加权 MOS 之和，攻击对象为 DNSMOS、DNSMOS Pro 三变体、DistillMOS、NISQA、SCOREQ、UrgentMOS、UTM
- **主要指标**：- 单预测器攻击（VB-DMD 干净，ΔMOS）：DNSMOS +2.71、Pro BVCC +1.85、NISQA +0.90、UTMOS +0.41 - REAL-T 五预测器微调（λ=1.0）：ΔMOS 为 DNSMOS +0.78、NISQA +1.85、UTMOS +1.98，但 ΔWER
- **代码**：https://github.com/merlresearch/mosmaxxing | **Demo**：暂无

---
## [NIQIA: A General Non-Intrusive Framework for Speech Quality and Intelligibility Assessment](https://arxiv.org/abs/2612.17884)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-14
- **一句话贡献**：针对侵入式客观指标依赖干净参考信号、现有非侵入式深度模型又与单一指标绑定难以迁移的问题，本文提出通用非侵入式语音质量与可懂度评估框架NIQIA：保持同一网络结构、仅更换训练标签即可预测STOI、ESTOI、HASPI、PESQ、VISQOL、HASQI六类指标。框架融合STFT频谱与SincNet可学习滤波器组特征，以纯音听阈图（audiogram）作听力损失条件输入，经Maxout卷积、Tran
- **关键技术点**：主观听测成本高、难规模化；PESQ、STOI等侵入式指标必须配对干净参考信号，真实场景常不可得。已有深度非侵入方法多为单指标定制架构且依赖SSL特征，跨评估目标时缺乏柔性；同时注意力模块中固定函数形式的相对位置编码难以适配不同指标所需的时序建模模式。
- **主要指标**：（未见测试集SRCC）： - HASQI：0.9900（RMSE 0.0263），HASA-Net为0.9666（RMSE 0.0574），提升0.023 - HASPI：0.8276，HASA-Net 0.7912；已见集0.9472较HASA-Net 0.8470提升0.100 - STOI：0
- **代码**：暂无 | **Demo**：暂无

---
## [SpaceSlot: Source-Aware Perception and Language Reasoning for Dynamic Binaural Scenes](https://arxiv.org/abs/2612.22501)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-15
- **一句话贡献**：针对动态双耳场景下多源运动重叠时语言模型难以获得源级空间对应、现有数据集缺乏完整三维轨迹与运动模式标注的问题，本文提出渲染数据集 BinaSpace（333K 条 10 秒双耳音频、610K QA 对、10 种受控运动模式、方位/俯仰/距离逐帧标注）与 SpaceSlot 框架：以竞争式时间源槽建立源对应，并将槽级隐式声学特征与显式预测 token 一并提供给 Qwen2.5-7B 语言模型。Sp
- **关键技术点**：现有空间音频基准在双耳格式下很少同时提供源级三维轨迹、结构化运动模式标注、多源场景与语言监督；建模上，纯隐式时序特征使源对应关系保持隐式，而只喂显式预测又会丢弃残余声学证据并继承感知误差。
- **主要指标**：- 单源/双源 DoA 误差：9.88°/28.55°；距离 MAE 0.67/1.36m，运动准确率 91.77%/76.43% - BinaSpace-QA 总体准确率：82.25%，较同骨干无竞争槽 78.88%、全局 token 76.37%、BAT-Finetuned 39.90% 全面提
- **代码**：暂无 | **Demo**：暂无

---
## [ReplayBench: Can Audio Large Language Models Detect Speech Deepfakes and Replay Attacks?](https://arxiv.org/abs/2612.20888)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-15
- **一句话贡献**：语音助手在全双工对话中需即时识别合成与重放攻击，但现有 ALLM 评测集中于音频深伪检测（ADD），几乎忽视重放攻击检测（RAD）：二分类"作弊"判定可能只靠合成线索得出，掩盖重放盲区。本文提出 ReplayBench 三级音频问答基准——L1 独立判断来源/呈现/真实性，L2 四分类联合识别，L3 度量跨任务一致性。评测五个 ALLM 零样本与 EchoFake 任务级 SFT：联合 macro
- **关键技术点**：人声与合成语音均可被重放，物理重放会引入设备、麦克风与混响线索，同时遮蔽合成痕迹（ReplayDF 上 W2V2-AASIST EER 从 4.7% 升至 18.2%）。此前 ALLM 的 ADD 评测用单一真伪判定，无法回答模型是否真正"认出重放"，且跨库泛化能力未知。
- **主要指标**：- L2 联合 macro-F1（EchoFake Open）：SFT 后均值 69.33%（零样本 13.52%），Step-Audio-2-mini 最高 81.03%，较 ReplayFactor 高 4.59 点，增益几乎全部来自 RR 类 - 跨库联合识别：SALMONN-2 在 Repl
- **代码**：暂无 | **Demo**：暂无

---
## [Who Speaks, How They Feel, and What Lies Between: TriAD for Speaker-Emotion Disentanglement](https://arxiv.org/abs/2612.23634)

- **方向**：语音前端 | **子方向**：Speaker/Verification | **评分**：7/10 | **日期**：2026-12-15
- **一句话贡献**：说话人身份与情感共享声学线索，导致说话人验证（SV）对情感敏感、情感识别（SER）受说话人干扰，联合训练并不天然解耦二者。本文提出TriAD（三嵌入对抗解耦）框架：在冻结SSL骨干（768维均值池化特征）上并联说话人/情感/残差三个MLP编码器，通过双向GRL对称对抗、双交叉干扰监督对比学习与残差重建独立性正则实现解耦。在7语料训练、IEMOCAP留出测试下，EER较Joint-MTL降低2.25
- **关键技术点**：SV与SER共享韵律、频谱等声学线索，单任务表征互相污染；现有多数联合解耦工作只面向SER或说话人识别单侧（如EX-Vector、EmoSpeechAuth），HCLD的两任务表征缺乏专用残差路径容纳两种监督属性之外的变化，联合MTL亦不提供显式解耦机制。
- **主要指标**：- EER（WavLM/HuBERT/WavJEPA/wav2vec2骨干）：28.38/27.07/28.07/33.54% - UAR：58.84/56.81/56.23/46.80% - JBSR：36.44/37.84/39.51/29.76%，较Joint-MTL提升3.32–6.52个百
- **代码**：暂无 | **Demo**：暂无

---
## [Audio-NSP: Data-Centric Semi-Autoregressive Generation for Large Audio-Language Models](https://arxiv.org/abs/2612.28142)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-18
- **一句话贡献**：大型语音-语言模型（LALM）因音频序列极长、逐token自回归解码而推理延迟高。本文提出Audio-NSP（Next Sequence Prediction），仅通过数据中心化的监督微调（SFT）——重排训练序列、追加锚点-掩码块并定制分块注意力掩码——在零参数、零结构改动下激活预训练LALM的半自回归并行生成。针对文本低熵与音频高熵造成的"解码困境"，提出模态感知动态截断：文本用严格阈值τ=0
- **关键技术点**：LALM部署受限于音频token序列比文本长数个量级导致的解码延迟。现有方案中，原生NAR架构需从头预训练、破坏基座跨模态推理能力；MTP与投机解码虽保留骨干，但引入额外草稿头/模型带来显存开销，且轻量头难以建模连续声学映射，在音频任务上造成严重质量退化。
- **主要指标**：- ASR平均WER：Audio-NSP 5.71%（基线4.51%，退化+1.20），MTP退化+2.14；平均加速3.11×，最高LibriSpeech-clean 3.42× - AIShell-test：WER 2.29%（+0.35）对MTP 4.72%（+2.78），加速3.17× - 
- **代码**：暂无 | **Demo**：暂无

---
## [MMAX-ja: A Japanese Audio Benchmark that Localizes, Extends, and Audits Its Source Benchmarks](https://arxiv.org/abs/2612.28201)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-18
- **一句话贡献**：现有音频大模型（LALM）评测基准（MMAU、MMAU-Pro、MMAR）均为英文，无法评估区域语音理解，且直接翻译会退化为考本地常识而非真实听力。本文提出 MMAX-ja：含 8080 题的日语音频理解基准套件，将三大基准翻译本地化（7305 题）并以日本本土音频扩展 775 题，采用 LLM-人类双重质量门的人机协同管线构建。评测五个 LALM 表明翻译前后得分高度一致（|Δ|≤0.057），
- **关键技术点**：LALM 评测依赖英文全局基准，区域音频理解不在其覆盖范围；文本基准的机器翻译已被证明会引入噪声损害效度，而朴素的区域化改编可能只考"教条式本地常识"而非听觉感知。既有音频区域基准（韩、波斯语等）均非三大标准基准的忠实对应物，人工审计工作 ORCA 仅覆盖小部分且未检查选项。
- **主要指标**：- 翻译一致性：日语与英语配对得分差 |Δ|≤0.057（除 Qwen2.5 外 ≤0.033）；Qwen3 单语言才答对的题目仅 13.6%，接近选项重排的 11.8% - 最佳模型（Gemini 3.1 Pro）：MMAR-ja 0.846、MMAU-ja 0.818（人类英文基线 0.822）
- **代码**：https://huggingface.co/datasets/noetra/MMAX-ja | **Demo**：暂无

---
## [Are the Judges Really Listening? Causal Acoustic Grounding for Reliable Long-Audio Evaluation](https://arxiv.org/abs/2612.28509)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-18
- **一句话贡献**：本文揭示长音频评测链路的隐蔽失效：随着生成长度增加，生成器与LLM评审都逐渐脱离声学证据、依赖语言先验，导致榜单奖励"只会流畅写作却没在听"的系统。作者将该现象形式化为文本先验主导（TPD），提出因果声学锚定（CAG）闭环框架：生成端用文本先验抑制解码（TPSD）在声学区分度衰减时自适应压制无音频影子路径；评审端用反事实因果扰动置信度（CCPC）以分段掩蔽与20dB噪声扰动的差分响应审计评审，并据
- **关键技术点**：现有"生成器—评审—排行榜"范式假定模型忠实利用录音、评审能感知音频，但此前工作只优化单点组件而从未检验两者耦合：生成器与评审可共享同一文本先验捷径，产生流畅却无音频依据的答案并获得稳定高分；当所有评审犯同样错误时，一致性与置信度指标也无法纠错，榜单表面稳定实则排序失真。
- **主要指标**：- TPD诊断：17组设置D_t随生成位置相关性全为负，均值ρ=−0.908，首末bin平均降幅92% - TPSD vs Vanilla：LRR 0.016→0.008，ACG 0.716→0.786（+0.070，95%CI[0.033,0.111]）；vs DoLa LRR −0.042[−0
- **代码**：暂无 | **Demo**：暂无

---
## [Duplex-Qwen3-4B: A Full-Duplex Language Model That Listens While It Speaks](https://arxiv.org/abs/2612.28729)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-18
- **一句话贡献**：本文提出基于Qwen3-4B-Instruct-2507的全双工语言模型Duplex-Qwen3-4B，解决轮次式语音助手无法边听边说（抢话、让话、附和、耐等）的问题。模型跑在80ms帧时钟上，双token通道，分解式输出头解耦"何时说"与"说什么"；用397个话轮案例注册表合成4,237段对话（65.8h）加1,000段合成碰撞，单一权重可扮演双方并自对弈。结果：受"先说"指令时1s内开口率99
- **关键技术点**：现有全双工系统（dGSLM、Moshi、LSLM等）直接建模音频，把"何时说"与"怎么说"耦合，难以归因与训练；真实双声道语料稀缺、无指令跟随、不体现时序决策动机。本文将时序剥离到token层，用文本作语音的最窄接口。
- **主要指标**：- 开场可控性：speak-first下1s内开口100%（助手）/98.9%（用户），中位首词0.24s；wait下0%；无行消融仅27.3%/66.7% - 自对弈碰撞：14次同时开口12次归一、9次口头条让，中位重叠0.48s（训练碰撞0.56s）；约70分钟自对弈60次让话（36次紧跟3s内
- **代码**：https://huggingface.co/aradhye/duplex-qwen3-4b（含inference.py） | **Demo**：暂无

---
## [DECIDE Benchmark: Decision Evaluation in Calls](https://arxiv.org/abs/2612.28106)

- **方向**：语音前端 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-18
- **一句话贡献**：本文提出 DECIDE，首个基于真实生产环境 AI 语音外呼通话构建的"音频决策"基准，用于评测语音智能体在通话中直接依据声学信号做出决策的能力。基准由 570 通生产通话构成 1081 个 3–25 秒音频片段、4867 道题目，覆盖业务意图、图路由、工具选择、轮换发言、语音属性等 6 大家族 32 项任务，并要求模型对给定选项输出概率。作者评测了 25 个模型（19 个直接输入音频、6 个 S
- **关键技术点**：主流语音 AI 采用级联架构，ASR 转写后由文本模型决策，Prosody、重叠语音、语调情绪等声学线索在转写中丢失；而全双工 LALM 成本与延迟过高难以生产部署。现有语音基准（SUPERB、MMSU、VoiceBench 等）侧重理解与问答，未针对"通话中某时刻智能体必须做出的有限选项决策"这一评测需求。
- **主要指标**：- DBS 榜首 Tazo Large：71.70（准确率 74.34%、平均延迟 474ms、全量成本 $3.12）；第二 Gemini Decision 1：DBS 70.27（71.56%、892ms、$1.21） - 最高准确率 Gemini 2.5 Flash：77.83%，但延迟 535
- **代码**：https://github.com/tazolabs/DECIDE | **Demo**：https://benchmark.tazolabs.com/leaderboard

---
## [Towards End-to-End Conversational Multi-Talker Speech-to-Speech Translation](https://arxiv.org/abs/2612.30247)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-21
- **一句话贡献**：多说话人会议对话的语音到语音翻译（S2ST）长期依赖"说话人分离+ASR+MT+TTS"级联，存在误差累积、跨轮上下文缺失与音色不一致问题。本文提出COMUS，基于Qwen3-Omni-30B-A3B的端到端框架：仅输入原始录音，在单次自回归生成中预测说话人数、每位说话人的全局profile token及带说话人标签的语义token，经BiCodec解码器合成目标语言语音。在AMI/AliMeet
- **关键技术点**：完整对话的S2ST需同时解决"谁在何时说了什么"的理解与"用同一人声音说译文库"的生成。现有级联/混合方案逐段处理，误差传播且各段独立估计音色导致同一说话人跨轮声音不一致；真正端到端联合建模归属、翻译与语音生成的工作仍属空白。
- **主要指标**：- SAtASR-BLEU：英中31.9 / 中英20.4；SAtBLEU：34.9 / 24.3 - DER：9.3 / 4.1，不足任何专用日志化系统的一半 - UTMOS：3.38 / 3.79（全场最高）；SIM：0.82 / 0.89 - 重叠语音：SAtBLEU 31.6 / 27.1，
- **代码**：暂无 | **Demo**：https://demopage-1.github.io/s2st-rebuttal-samples/

---
## [AAC-BENCH: Benchmarking Audio as Context for Proactive Voice Agents](https://arxiv.org/abs/2612.40235)

- **方向**：语音大模型 | **子方向**：SpeechLM | **评分**：7/10 | **日期**：2026-12-24
- **一句话贡献**：现有语音大模型基准多把音频当作识别/问答对象，忽视环境音频应作为调节代理行为的上下文。AAC-BENCH 提出"音频即上下文"评测：用户提出主请求，周边声音决定助手应如何调整主动性、详尽度、音量、应答对象与信息披露五类交互策略。基准含 168 场景合成的 2254 条 16kHz 音频、48 组反事实对与 523 条人工标注，并以五种音频-文本匹配条件定位失败环节。最强模型 MiMo-V2.6-F
- **关键技术点**：MMAU、VoxSafeBench、Hear2Act 等或让模型回答音频本身，或仅测安全规范/二元插话决策，且感知-行为差距只在总体层面被证实，无法定位具体模型差距源自感知、整合还是策略理解。日常交互中"听到环境后如何调整行为"缺乏细粒度基准。
- **主要指标**：（条件A，AAC-F1，百分制）： - 人类多数投票 73.5；MiMo-V2.6-Flash 55.6（R 48.6/P 70.9/FAR 2.9）；Gemini 3.8 Live 45.8；Qwen3-Omni-30B 43.9；Step-Audio-R1.1 43.7；Phi-4-MM 11.
- **代码**：暂无（仅公开 Demo 页） | **Demo**：页）

---
