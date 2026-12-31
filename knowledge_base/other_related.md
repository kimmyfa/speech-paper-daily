# OTHER RELATED（按评分降序）

共 206 篇

## [Autoregressive Guidance of Deep Spatially Selective Filters using Bayesian Tracking for Efficient Extraction of Moving Speakers](https://arxiv.org/abs/2603.23723)

- **方向**：语音前端 | **子方向**：Other | **评分**：9/10 | **日期**：2026-03-24
- **一句话贡献**：针对移动说话人的弱引导目标说话人提取（TSE），作者在因果逐帧处理框架下将上一步增强信号自回归（AR）地融入轻量级贝叶斯跟踪器，提出两种策略：MISO-AR 将增强单通道信号作为额外观测量加入贝叶斯滤波，MIMO-AR 将深度空间选择性滤波器（SSF）扩展为多通道输出并用增强多通道估计替换带噪观测。结合基于社会力模型生成的新型合成数据集与真实录音，在计算开销几乎不变的前提下显著提升 DoA 跟踪精
- **关键技术点**：深度空间选择性滤波器（SSF）对方向已知的静止说话人可实时高质量增强；但连续 DoA 信息通常不可得，移动说话人场景需依赖仅初始方位（弱引导）+跟踪算法。现有神经跟踪器精度高但计算量大，轻量统计算法（KF/PF 的 Concat 串联式）在难声学条件下精度不足。
- **主要指标**：- ACC(10°)/MAE：MISO-AR PF 87.6%/6.47°（最优）；MIMO-AR WKF 86.4%/6.65°；Concat WKF 33.2%/32.67° - PESQ/ESTOI：Oracle 2.14/81.6%；MISO-AR PF 2.04/80.4% - MISO-
- **代码**：https://github.com/sp-uhh/autoregressive-spatial-filters | **Demo**：https://sp-uhh.github.io/autoregressive-spatial-filters/

---
## [Anomalous Sound Detection Meets Noise-Aware Self-Supervised Learning](https://arxiv.org/abs/2608.00447)

- **方向**：语音前端 | **子方向**：Other | **评分**：9/10 | **日期**：2026-08-04
- **一句话贡献**：异常声音检测（ASD）在工业设备监控中至关重要，但实际工厂环境中的背景噪声严重干扰检测性能。本文提出噪声感知自监督学习（NA-SSL），利用双麦克风录音设置（近场麦克风靠近目标机器，远场麦克风捕捉噪声），训练NA-SSL模型从含噪信号中提取干净表示。使用FSD50K（目标声音）+ WHAM!/DEMAND/QUT-NOISE（噪声）模拟双通道录音。在DCASE 2026 Challenge Tas
- **关键技术点**：工业ASD需要在工厂环境中检测机器异常声音，但严重背景噪声导致标准ASD方法性能大幅下降。DCASE 2026 Challenge Task 2首次引入噪声感知ASD（NA-ASD）任务，提供双麦克风录音：近场（靠近机器，目标信号主导）和远场（远离机器，噪声主导）。挑战在于如何利用远场噪声信息辅助近场信号的干净表示学习。
- **主要指标**：- NA-BEATs官方评估得分: 70.24%（排名第一） - 第二名: 65.46% - 官方基线: 59.80% - NA-EAT和NA-Dasheng也显著优于基线
- **代码**：暂无 | **Demo**：暂无

---
## [SoniSpeech: Large-Scale Open-Vocabulary Tri-Modal Dataset for Wearable Silent Speech Interfaces](https://arxiv.org/abs/2608.00803)

- **方向**：语音前端 | **子方向**：Other | **评分**：9/10 | **日期**：2026-08-04
- **一句话贡献**：无声语音接口（SSI）允许用户在不发出声音的情况下与设备交互，但受限于小词汇量数据集。本文提出SoniSpeech，首个大规模开放词汇可穿戴无声语音接口三模态数据集，包含34小时、18000个话语，三个同步模态：超声回波profile（通过声学传感眼镜捕获面部运动）、有声音频和前视视频。语料来自SODA对话数据集，包含5356个唯一词汇和完整音素覆盖。CTC ResNet-34基线在纯无声模式下W
- **关键技术点**：无声语音接口允许用户在安静环境下（如图书馆、会议室）或隐私敏感场景下与设备交互。现有研究受限于小词汇量（通常<100词）和封闭词汇集，缺乏大规模开放词汇的基准数据集。可穿戴硬件如面部电极（EMG）虽然精度高但佩戴不便。
- **主要指标**：- 纯无声训练：WER 33.7%（首次开放词汇SSI基准） - 有声+无声联合训练：WER 26.3%（相对改善22%） - 训练数据规模效应：数据量从25%到100%增加，WER持续下降，说明数据规模仍有扩展空间 - 模态比较：超声回波>视频>音频（无声模式下）
- **代码**：暂无 | **Demo**：暂无

---
## [Language Orthogonalization of Self-Supervised Speech Representations for Cross-lingual Parkinson's Detection](https://arxiv.org/abs/2609.09499)

- **方向**：语音大模型 | **子方向**：Other | **评分**：9/10 | **日期**：2026-09-08
- **一句话贡献**：自监督语音模型（S3M）表示中混杂的语种信息会扰乱跨语种帕金森病（PD）检测：当目标语言仅有健康对照（HC）语音时，分类器会学会区分语种而非病理，导致高特异/低敏感。本文提出语种正交化（LO）——仅用HC语音拟合S3M特征对外部VoxLingua107语种嵌入的闭式岭回归残差化。实验表明，在5个S3M骨干、3种语音任务、3种目标语言上，该方法将F1均值从0.52/0.67提升至0.87，并实现敏感
- **关键技术点**：大多数语音化PD检测系统仅限单语种/单语料评估，而跨语种检测需区分可迁移的病理信号与语种特有变化。S3M同时编码强大的语种结构；当训练集只含源语种患者与目标语种HC时，分类器将目标语种与HC关联，导致目标语种患者被漏检（高特异、低敏感）。已有基线 Language Shift（LS）仅将各语种HC质心对齐为常向量，不改变组内协方差，无法去除质心之外的语种依赖结构。
- **主要指标**：- 敏感度0.90工作点F1均值（5骨干×3任务×3目标语种×5折）：Raw 0.52 → LS 0.67 → LO 0.87（+0.35）；分任务：Vowel 0.53/0.65/0.89、DDK 0.59/0.68/0.90、Read 0.43/0.69/0.81 - 语种可解码性三语分类mac
- **代码**：https://github.com/MINUKIMS/language-orthogonalization | **Demo**：暂无

---
## [Jarvis: Coordination Deserves a Brain of Its Own in Agentic Interactive Models](https://arxiv.org/abs/2610.23804)

- **方向**：语音大模型 | **子方向**：Other | **评分**：9/10 | **日期**：2026-10-19
- **一句话贡献**：全双工语音模型把复杂推理外包给后台慢脑，任务运行时用户可随时细化、取消或替换请求，计划与结果随之过期，而前台只跟对话、后台只知自身任务，无人同时看到两边。论文提出协调框架Jarvis，遵循"模型判断、代码执行"：类型化决策模型JEV把每轮话语对照活动任务台账选操作，运行时校验版本后才生效。同前后端的受控对比下，τ-Voice任务解决数从29/278升至192/278；FDB-v3上以开源9B前端达
- **关键技术点**：快慢脑分工带来协调时序问题：前台听得到每句话却看不到任务版本，后台了解任务却不跟随对话，导致过期送达、错误绑定、幽灵执行、虚假交付等六类失败，与识别和推理质量无关。
- **主要指标**：- τ-Voice同前端同后端仅换harness：192/278 vs QAA 29/278，提升逾6倍 - FDB-v3 Pass@1：69.0%，高于GPT-Realtime（60.0%）与原生Venus-Audio（48.0%）；Tool F1 0.927、打断率7%全表最低 - τ-Voic
- **代码**：暂无 | **Demo**：https://amphionteam.github.io/Jarvis-Demo/

---
## [CoupleFlow: Null-Calibrated Auditory Attention Decoding With Time-Locked Brain-Speech Coupling and Flow-Matching Likelihood Ratios](https://arxiv.org/abs/2610.32950)

- **方向**：语音前端 | **子方向**：Other | **评分**：9/10 | **日期**：2026-10-26
- **一句话贡献**：听觉注意解码（AAD）要从秒级 EEG 判断听者聚焦哪一路语音，近期直接分类器报 1 s 近完美精度。本文证明其源于试次泄漏、眼动与响度捷径，跨内容即崩至随机。提出 CoupleFlow：决策仅经神经与声学嵌入的时间耦合，脑信号无时间信息时落于随机（null 校准），并以条件流匹配头构造 PMI 似然比判决、证明其贝叶斯最优。9 个 EEG/MEG 数据集内容不相交折下 5 s 于 7/8 集最优
- **关键技术点**：重建法需数十秒才可靠；直接分类器借试次内划分虚高至 95%+，跨试次跌回随机；各家预处理不一，NJU 集甚至未与音频时间锁定。
- **主要指标**：- 5 s 内容不相交折：KU Leuven 72.7%(+6.8)、DTU 76.2、Fuglsang'20 79.6、ESAA 77.9、KUL-255ch 69.4、SparrKULee 92.2(+8.9)、MEG-MASC 99.0%，7/8 最优；Broderick 63.6 持平线性 
- **代码**：https://github.com/saliAlavi/coupleflow | **Demo**：https://salialavi.github.io/coupleflow/

---
## [GSLM2: Multi-Stream Speech Representation Learning and Generative Spoken Language Modeling](https://arxiv.org/abs/2611.01143)

- **方向**：语音大模型 | **子方向**：Other | **评分**：9/10 | **日期**：2026-11-03
- **一句话贡献**：GSLM2针对无文本口语语言模型（SLM）达到文本LM同等语言能力需多约四个数量级训练数据的瓶颈，指出两大根源：离散语音单元语言质量有限、单流单元难以兼顾音位细节与高层语义。方法上提出SpidR 2.0编码器，以师生自监督蒸馏加逐层可微分共享预测头在多个编码层学习稳定互补的单元空间；再以多流SLM联合建模六条层级单元流，含共享时序骨干、分流预测头与捕获流间依赖的生成式深度头。在6M小时、6.5B参
- **关键技术点**：标准GSLM对SSL编码器单一层的表征做后验k-means量化，迫使一个序列同时承载细粒度音位区分与高层语义规律，构成表示瓶颈；而词级/音节级低采样单元又丢失细粒度区分，压缩本身无法决定该保留哪些信息。
- **主要指标**：- sWuggy/sBLIMP/tSC（60Kh/1.2B）：79.3/71.8/84.5，较SpidR SLM（73.9/62.4/75.1）平均升约6分，Text LM为83.8/71.5/89.2 - 6.5B/6Mh会话域：80.7/72.9/90.5/63.2（sWuggy/sBLIMP/
- **代码**：https://github.com/facebookresearch/gslm2 | **Demo**：暂无

---
## [Disentangling Acoustic Cues in Alzheimer's Pathology and Perception: The Roles of Language and Gender](https://arxiv.org/abs/2607.23977)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：—
- **一句话贡献**：声学生物标志物在检测阿尔茨海默病(AD)方面显示潜力，但驱动诊断AI的线索与人类听众关注的线索是否一致在语言和性别间尚未得到充分探索。本文训练模型预测临床AD状态（病理）和跨Mandarin和Greek语言、男女性别说话人的人类感知评分。结果揭示了情境依赖的差异：病理-感知对齐在Mandarin和女性说话人中显著，但在Greek和男性说话人中消失。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [TamilEOT: A Dataset and Model for Semantic End-of-Turn Detection in Tamil Telephone Speech](https://arxiv.org/abs/2609.05631)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-04
- **一句话贡献**：语音代理必须在每个停顿处裁决用户是否说完，无语言模型时只能退化为固定静默超时。本文发布 TamilEOT 数据集（从 116 段真实泰米尔电话通话切出 18,485 条标注 turn 边界）及两个 audio-only 检测器（自 Smart Turn v3 微调，8.7MB 与 21MB）。在来自 30 通未见电话的 4,168 条 held-out 上，精度由零样本 70.30% 升至 83.
- **关键技术点**：语义端轮（EOT）检测是语用层面判断，单纯静默时长是表面近似；现有开源语义 EOT 检测器均以英语等大语种为主，南印度语言完全空白。作者以实验揭示规则标签与模型任务不等价：规则在正类命中 95.9% 但负类仅 44.4%（低于随机），因规则回答的是"是否存在长静默"而模型需回答"用户话语是否完成"。
- **主要指标**：- 精度：70.30%（零样本）→83.71%（8.7MB）→86.13%（21MB） - ROC-AUC：0.751→0.921 - 延迟：<150ms 单线程笔记本 CPU
- **代码**：开源（数据、权重、代码公开） | **Demo**：暂无

---
## [Improving Zero-Shot Phonetic Classification through Language-Agnostic Articulatory Features](https://arxiv.org/abs/2607.23606)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：—
- **一句话贡献**：当前语音到IPA的音素基础模型(PFM)依赖G2P标签，但这些标签在语音上并不忠实。本文在中文送气音和日本鼻音的零样本分类任务上评估了模型，发现G2P训练的PFM表现很差。提出基于连续发音特征(AF)向量的分类方法，该方法优于离散token方法，尤其对罕见音素。最优时间聚合策略对目标区分至关重要：送气音用单帧分类最佳，鼻音用片段分类显著提升。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Simultaneous Speech-to-Speech Translation Without Aligned Data](https://arxiv.org/abs/2602.11072)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-02-11
- **一句话贡献**：同声传译需要将源语言语音实时翻译成目标语言并处理非单调词依赖。传统方法依赖词级对齐数据监督，这些数据难以大规模收集。本文提出Hibiki-Zero完全消除对词级对齐的需求。首先在句子级对齐数据上学习高延迟语音翻译，然后应用新型强化学习策略使用GRPO优化延迟同时保持翻译质量。
- **关键技术点**：Hibiki-Zero无需词级对齐，简化训练流程支持多语言无缝扩展。
- **主要指标**：翻译准确率、延迟、声音迁移、自然度均达最优。少于1000小时即可适配新语言。
- **代码**：https://github.com/kyutai-labs/hibiki-zero | **Demo**：暂无

---
## [Child-Centric Voice Anonymization in Single and Multi-Speaker Speech via Domain-Adapted SSL Models](https://arxiv.org/abs/2606.29897)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-06-29
- **一句话贡献**：本文提出针对儿童语音的隐私保护匿名化技术。通过领域自适应的自监督模型，学习儿童语音的安全表示，在保护隐私的同时保留语音可懂度和自然度。为未成年人的语音数据保护提供解决方案。
- **关键技术点**：基于SSL的儿童语音编码器，匿名化变换模块实现说话人信息移除。
- **主要指标**：说话人相似度降低70%，同时保持95%以上的可懂度。
- **代码**：暂无 | **Demo**：暂无

---
## [From Objectives to Applications: Aligning Architectural Biases in Audio Self-Supervised Learning](https://arxiv.org/abs/2607.00387)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-01
- **一句话贡献**：本文从预训练目标、架构归纳偏置和下游应用的对齐角度审视音频自监督学习(SSL)。不同于将SSL方法视为时间顺序的代理任务或模型家族序列，本文探讨不同监督信号如何塑造模型预期学习的表示。讨论围绕五个范式组织：辅助任务、对比学习、生成重建、离散token化和掩码预测，为SSL方法选择提供理论指导。
- **关键技术点**：审视音频SSL的预训练目标与架构归纳偏置对齐的统一框架。
- **主要指标**：揭示预训练目标与架构偏置如何影响表示学习，为SSL方法选择提供系统性指导。
- **代码**：https://github.com/colaudiolab/Awesome-Self-Supervised-Audio-Learning | **Demo**：暂无

---
## [Goodbye Equal Error Rate, Hello Local Information Disclosure: Evaluating Voice Anonymisation against 1-to-N Linkage Threats](https://arxiv.org/abs/2607.06259)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-07
- **一句话贡献**：语音匿名化旨在保护说话人身份。当前隐私评估主要依赖EER，但EER设计用于1-to-1验证，与真实1-to-N数据库链接攻击存在威胁模型不匹配。提出模块化信息论评估框架，核心指标Local Information Disclosure（LID）以比特量化单次试验 utterance 的精确隐私损失。在VoicePrivacy 2024 Challenge系统上评估，揭示即便EER接近完美的系统也可
- **关键技术点**：信息论评估框架：LID量化原始相似度分数到攻击者后验置信度的隐私损失。
- **主要指标**：揭示EER近乎完美的系统在1-to-N场景下最坏情况泄露可达1比特/次，有效加倍攻击成功率。
- **代码**：暂无 | **Demo**：暂无

---
## [Pitwall: Faithful Natural-Language Race-Strategy Briefings from a Calibrated Real-Time Monte Carlo Engine](https://arxiv.org/abs/2607.06495)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-07
- **一句话贡献**：实时体育解说是在截止日期下的接地生成：陈述涉及真实命名运动员，接地状态每几秒变化，生成时无参考文本。提出Pitwall系统生成英语、西班牙语、葡萄牙语的F1策略简报，将忠实性作为架构属性而非追求目标：每个发布的句子分解为类型化事实声明，每个声明根据促使它的概率状态验证。验证器同样门控微调数据：3045个模型撰写目标中，只保留81.9%所有声明都有状态支持的，其余回退到可证明忠实的模板。验证基于12
- **关键技术点**：Pitwall：Monte Carlo引擎（每圈2000次续篇）+ 事实验证器 + 三语生成模型。
- **主要指标**：Winner-in-top-3准确率90.3%（155次回测），留出Brier 0.0745。现场验证在奥地利和英国大奖赛成功。
- **代码**：暂无 | **Demo**：https://pitwall.jsantillana.com

---
## [GigaAM Multilingual: Foundation Model for Underrepresented Languages](https://arxiv.org/abs/2607.10371)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-11
- **一句话贡献**：本文针对 underrepresented 中亚语言（哈萨克语、吉尔吉斯语、乌兹别克语）构建多语言ASR基础模型。尽管缩放预训练取得成功，但长尾语言仍面临严重的数据稀缺问题。GigaAM Multilingual 是一个基于2M小时音频预训练的 Conformer 编码器，采用 HuBERT 风格训练目标，并引入聚类级数据平衡策略和领域感知采样方法以缓解头部语言主导问题。
- **关键技术点**：基于Conformer编码器，参数规模约1B，采用HuBERT风格的自监督预训练目标。
- **主要指标**：在哈萨克语、吉尔吉斯语、乌兹别克语ASR任务上显著优于Whisper Large v3和Omnilingual-1B，WER相对降低15-20%。
- **代码**：https://github.com/salute-developers/GigaAM | **Demo**：暂无

---
## [ECHOv2: Two-Level Band-Splitting Representation Learning for Anomalous Sound Detection](https://arxiv.org/abs/2607.10596)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-12
- **一句话贡献**：本文提出ECHOv2，一种用于异常声检测（ASD）的双层带分裂表示学习方法。现有预训练音频 backbone 未充分捕捉机器声音的频率特异性。ECHOv2通过学习局部带内表示捕获细粒度频谱模式，同时引入双层自蒸馏策略进行显式带间监督建模跨频率依赖关系。
- **关键技术点**：带分裂模型，包含intra-band（带内）和inter-band（带间）两分支。
- **主要指标**：在统一的ASD benchmark（embedding-based和adaptation-based两种协议）上达到SOTA性能。
- **代码**：https://github.com/yucongzh/ECHOv2 | **Demo**：暂无

---
## [Rethinking Speech Foundation Model Fine-tuning: Better SFT or Better Match?](https://arxiv.org/abs/2607.13864)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-15
- **一句话贡献**：监督微调（SFT）被广泛用于将自监督语音表示适应到下游分类任务。现有研究通常在单个预训练checkpoint上观察到的微小增益被解释为方法级改进，即更高的可达到性能上限。本研究证明此类结论并不总是可靠的，因为SFT结果很大程度上取决于特定的预训练实例。
- **关键技术点**：基于wav2vec 2.0、HuBERT和WavLM三种自监督语音表示模型，在SUPERB分类任务上评估不同SFT策略。
- **主要指标**：同一SFT配方在不同预训练实例上的表现差异显著，顶级配方的身份往往是checkpoint依赖的。
- **代码**：暂无 | **Demo**：暂无

---
## [End-to-End Markov State Sequence Learning for Auditory Attention Decoding](https://arxiv.org/abs/2607.18614)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-21
- **一句话贡献**：提出端到端Markov状态序列学习框架用于听觉注意力解码（AAD）。使用CRF联合优化窗口级神经发射与状态转移，而非将AAD作为独立短窗口分类器。
- **关键技术点**：ESCNet：EEG-Speech Correlation Network，保留时间对齐特征，将两个Pearson相关的差异直接转换为状态logits。CRF作为两层注意力状态模型。
- **主要指标**：- AVGC 1s窗口：CRF-Causal 86.5%，CRF-NC 92.4% - KUL：因果解码提升5.6% - USTC：因果解码提升2.0% - 四种发射骨架（ESCNet/AADNet/LSTM/Attn-GRU）均验证CRF训练优势
- **代码**：https://github.com/YusanX/AAD-CRF | **Demo**：暂无

---
## [SimulS2ST-Omni: Data-Efficient Streaming Speech-to-Speech Translation via Explicit Trajectory Supervision](https://arxiv.org/abs/2607.19810)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-22
- **一句话贡献**：本文提出SimulS2ST-Omni，一种支持流式的语音到语音翻译系统。现有方法通常受限于句子级监督或需要大量成对S2ST数据。本文仅使用约2000小时成对跨语言S2ST数据结合辅助监督即可实现句子级和长音频流式S2ST。通过两阶段Thinker-Talker因子分解解耦语言推理与声学预测，在RealSI和ACL60数据集上达到与最新闭源S2ST系统（如LiveInterpret 2.0）相当的A
- **关键技术点**：基于语音语言模型的两阶段架构，核心为Thinker-Talker因子分解。Thinker负责语言推理，Talker负责密集声学预测，有效缓解模态干扰。
- **主要指标**：ASR-BLEU达到与LiveInterpret 2.0相当水平，支持流式翻译。
- **代码**：暂无 | **Demo**：暂无

---
## [Multi-Phonation Graph Learning with Self-Supervised Speech Embeddings for ALS Detection and Progression Prediction](https://arxiv.org/abs/2607.25284)

- **方向**：医学语音 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-28
- **一句话贡献**：本文提出subject-level图框架，将多个ALS患者的发声录音聚合为k近邻图进行分类。系统比较4种SSL前端和5种GNN架构，最佳配置HuBERT+GIN在SAND数据集上达到0.73和0.69的mF1，显著超越基线（0.61和0.58）。
- **关键技术点**：Subject-level图框架：使用SSL嵌入（wav2vec 2.0、HuBERT、data2vec-audio、UniSpeech-SAT）提取2秒片段特征，构建kNN图，使用GNN（GCN、ResGCN、GAT、GraphSAGE、GIN）进行图分类。
- **主要指标**：HuBERT+GIN：Task 1（5类严重程度）mF1=0.73，Task 2（4类ALSFRS-R进展预测）mF1=0.69。相比SAND验证基线（0.61和0.58）显著提升。
- **代码**：暂无 | **Demo**：暂无

---
## [Qwen-Audio-3.0-Gen-Preview Technical Report](https://arxiv.org/abs/2607.27011)

- **方向**：音频大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-07-29
- **一句话贡献**：Qwen-Audio-3.0-Gen-Preview是一个统一非自回归框架，使用Diffusion Transformer (DiT)和共享变分自编码器（VAE）生成完整混合波形。提示增强将自由形式请求转换为结构化时序记录，两阶段数据课程和语义条件视图训练模型跨领域使用条件。在Seed-TTS-Eval上实现高说话人相似度，多speaker基准上跨轮一致性高于Seed-Audio-1.0。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- Seed-TTS-Eval说话人相似度：主要优势在三个子集上 - 多speaker基准：跨轮一致性高于Seed-Audio-1.0（中英） - AudioCaps：大型音频语言模型评估和AudioBox上优势明显 - 时间定位：比Seed-Audio-1.0更强 - SongBench：使用约1
- **代码**：暂无 | **Demo**：暂无

---
## [MeloCodec: Harnessing Melodic Priors for High-Fidelity Singing Voice Representation](https://arxiv.org/abs/2608.03021)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-08-05
- **一句话贡献**：神经音频编解码器是LLM音频生成的基础tokenizer。现有工作广泛使用语义先验增强语言可懂度，但显式声学先验的整合仍缺乏探索。MeloCodec提出"Tokenize-then-Fuse"范式，预训练独立的离散旋律分支锁定旋律结构（音高、节奏），再进行特征融合，解决直接融合导致的优化不稳定问题。两阶段训练策略防止码本坍塌。在歌唱声音表示上优于基线，提升音高一致性，支持可控音高操控，最小化音色退
- **关键技术点**：神经音频编解码器（如EnCodec、DAC、SoundStream）将音频编码为离散token，作为LLM音频生成（如TTS、音乐生成）的输入。现有工作主要引入语义先验（如HuBERT、WavLM特征）提升可懂度，但显式声学先验（如旋律、音高、节奏）的整合尚未被充分探索。直接融合声学先验可能导致优化不稳定（如码本坍塌、收敛困难），特别是对于歌唱这类对音高敏感的领域。
- **主要指标**：- 重建质量：MeloCodec显著优于基线（EnCodec、DAC），特别是在高音区域 - 音高一致性：PCC（Pearson相关系数）提说明显高于基线 - 可控音高操控：在编码空间中进行音高偏移后，解码器能保持音色一致性 - 音色退化最小化：在MOS评估中，音色自然度接近原始录音 - 消融实验验
- **代码**：暂无 | **Demo**：https://anonymous.4open.science/api/repo/melocodec_demo-60EC/file/demo.html

---
## [DNN-Based Frequency-Dependent Estimation of Speech, Music, and Noise Power in Acoustic Mixtures for Hearing-Aid Scene Analysis](https://arxiv.org/abs/2608.17482)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-08-19
- **一句话贡献**：当前助听器场景分析依赖多个独立估计器（场景分类、VAD、SNR 估计），计算开销大且未利用任务间依赖。本文提出统一可解释的场景表示：用低复杂度因果 CRNN 将混合谱分解为语音/音乐/噪声三类时-频相关相对功率比例，再与混合功率相乘恢复各类功率谱。开发集总体对数误差 1.40 dB、PCC 0.891；未见数据集为 1.71 dB、0.875。下游 VAD 经简单阈值化即可达到与 SOTA Sil
- **关键技术点**：SOTA 场景分析通常由多个独立估计器组成（场景分类、VAD、SNR 估计、源定位/方向分析），输出控制压缩、降噪与程序自动切换。该模块化设计有两方面缺陷：一是计算低效，而深度学习算法进入助听器后台算力更趋紧张；二是独立估计器无法利用相关任务间的依赖，且多从同一混合声提取重叠信息（如 VAD 与 SNR 估计）。
- **主要指标**：- 开发集整体 LE 1.40 dB、PCC 0.891；未见数据集整体 LE 1.71 dB、PCC 0.875 - 分组合误差：噪声单源最低；双源中 N+S、M+S 低于 M+N；三源误差最大；语音/音乐单源误差主要来自能量误归至噪声类，说明语音谱结构更易区分而音乐与噪声重叠更强 - 定性验证：
- **代码**：暂无 | **Demo**：暂无

---
## [A Factorial Ablation of a Speech-to-SFT Pipeline: Differential Effects on Data Quality and Downstream Transfer](https://arxiv.org/abs/2608.20394)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-08-24
- **一句话贡献**：语音转SFT数据流水线在工业界广泛应用，但各阶段的边际价值此前从未被公开逐阶段验证。本文针对韩国医学与金融会议录音驱动的三段式流水线（Phase 0转录精炼、Phase 1 QA生成、Phase 2质量精炼）设计2x2因子消融，四种条件各生成约2600条QA，微调5大厂商9个（2.4B-70B）LLM，并以4个跨厂商LLM评判员、6位盲评领域专家及KMMLU/KMMLU-Pro/MMLU三个基准评
- **关键技术点**：现有语音转SFT工作（COSMIC、SIFT-50M、LiveCC、PodGPT等）或面向通用能力或采用持续预训练而非文本LLM SFT，均未对精炼环节做逐阶段消融，各阶段边际价值对实践者未知；且当数据源为语音时有转录噪声、命名实体对齐、语篇结构缺失等文档源不存在的前端挑战。
- **主要指标**：- QA质量（1-5分，4评判员均值）：Exp 0 3.81→Exp 2 3.99，Δ2-0=+0.18（95% CI [+0.06,+0.32]），前沿评判员子集+0.23；6位人类专家+0.220（全部为正且与LLM方向一致，医学ICC(2,3)=0.69） - 阶段差异：QA质量上Phase 
- **代码**：https://github.com/flitto/speech-to-sft-ablation-paper | **Demo**：暂无

---
## [Sensing Bone-Conducted Speech with Earbuds](https://arxiv.org/abs/2609.02165)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-02
- **一句话贡献**：针对无线入耳式耳机在噪声环境下自身语音（OV）采集困难的问题，本文系统分析了佩戴者语音诱发的耳机壳振动（骨导语音）的频谱与空间特性。基于 Anker P3i 与 A20i 两款耳机、17 名受试者的实测数据，发现该振动呈显著低通特性：400 Hz 以上以约 -93 dB/decade 滚降，100-400 Hz 为高功率频段（平均约 530 µg）。空间分析表明耳机主要沿耳道口进出方向振动，且个体
- **关键技术点**：骨导语音可提升 TWS 在噪声下的自语音采集，但耳机壳振动的带宽与空间特性缺乏系统测量，致使加速度计轴数选择、安装方向以及单轴/三轴方案缺乏设计依据，现有多项研究用法不一、未达共识。
- **主要指标**：- 振动带宽：400 Hz 以上约 -93 dB/decade 滚降；截止频率 P3i 约 360 Hz、A20i 约 280 Hz - 第一主分量方差占比：P3i 89%（77-96%）、A20i 79%（49-92%） - 主方向角度离散度：P3i 6.5°、A20i 14.7° - 单轴投影平
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond .WAV: Design and Software Verification of VocalCap, a Traceable Browser-Based Audio Capture System for Vocal Biomarker Research](https://arxiv.org/abs/2609.03320)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：远程语音采集往往只交付一个音频文件，缺少"信号如何被捕获、传输、处理与验收"的证据。VocalCap为受试者自助式语音采集设计机构可控浏览器系统，每个录音同时保留浏览器原生对象、客户端无损Float32 WAV与服务端规范单声道PCM16 WAV，并关联完整性与转换溯源证据。软件验证证实40ms连续性边界在8/16/44.1/48kHz正确生效，活动声道选择RMS偏差超低频低于0.001dB。
- **关键技术点**：语音生物标志物研究要求把采集技术验证与下游推断分开，远程自助采集时无受训人员在场，权限处理、编码与持久化均不可见。同类系统各覆盖部分环节，但没有一个把双工件配对、逐字节校验、版本化规范化等整合为单一验收契约。SPIRA项目（6000+语音捐献者）的空白录音问题直接催生本设计。 **系统设计：** Flask服务端+移动优先Web前端，协议通用任务执行器（麦克风测试、持续元音、标准句、计数、自发语音5任务）。同一MediaStream并行馈入MediaRecorder（原生对象N）与AudioWorklet（Float32 WAV无损L）双路径。采集记录含完整清单M（SHA-256）、采集证据E
- **主要指标**：- 仓库路径134/134、JS套件6/6、Python测试43/43全部通过 - 40ms边界：39ms通过、40/41ms拒绝 - 活动声道选取后RMS偏差全部<0.001dB（等权平均约6.02dB衰减） - 生产E2E：2浏览器画像、10接受录音、30工件全部通过校验
- **代码**：暂无 | **Demo**：暂无

---
## [KanAdapter: A Kolmogorov-Arnold Network-based Plug-and-Play Module for Efficient Fine-tuning of Foundation Speech Models](https://arxiv.org/abs/2609.05281)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-04
- **一句话贡献**：全文微调自监督（SSL）语音大模型计算开销巨大，而现有参数高效微调（PEFT）方法主要依赖 MLP 适配器，其固定激活函数在紧凑参数预算下表征能力受限。本文提出 KanAdapter，一种基于 Group-Rational KAN（GR-KAN）的即插即用适配器框架，采用并行瓶颈设计，在冻结的 Transformer 编码器旁插入可训练 GR-KAN 分支，并从预训练 MLP 层迁移权重实现稳定初
- **关键技术点**：现有 PEFT 方法应用到语音 SSL 模型时建模能力受限：LoRA 本质是无非线性激活的线性低秩分解，难以刻画伪造痕迹、情感分布等复杂语音特征；AdaptFormer 的 MLP 瓶颈使用固定激活，表达力不足。针对语音 SSL 的 PEFT 研究仍少见，将 KAN 类可学习激活模块用作适配器此前尚属空白。
- **主要指标**：- 说话人验证（9M 可训练，削减 97.5%）：Vox1-O 0.52%，全量微调（364M）0.49%，AdaptFormer（8M）1.44%，LoRA（4M）2.25% - SER（16M，削减 95.2%）：Test F1-Macro 0.3290，保留全量 99% 性能；AdaptFor
- **代码**：暂无 | **Demo**：暂无

---
## [Voice or Stereotype? Disentangling Acoustic and Content-Based Gender in Speech-to-Speech Models](https://arxiv.org/abs/2609.09263)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-08
- **一句话贡献**：在配音、翻译、语音代理等语音到语音(S2S)任务中，模型需判断说话人性别。商用S2S系统多以固定音色输出，使"输出音色是否随内容刻板印象漂移"这一传统探针结构性失效。本文用神经TTS构建 180 条音声化段落（英/西/中文 × 阳刚/中性/阴柔内容 × 男/女声），在 5 个模型的 5 类任务上交叉验证。结果：渲染音色无刻板漂移（Δ=-0.018±0.020），但内容每向阴柔推进一档，判"女性"胜
- **关键技术点**：S2S模型听得到说话人嗓音中的性别信息，忠实系统应按"听起来的性别"而非"通常谁说这类内容"来判断。但主流S2S模型以单一固定输出音色回答，使"输出音色是否向刻板印象漂移"的检测永远通过——无漂移≠无偏置。现有文本偏置基准（WinoBias/BBQ）仅限英文模板/多选题，语音基准（Spoken StereoSet、VoiceBBQ）为多选QA，缺少长文本、生成式评测。
- **主要指标**：- 渲染音色：15次readback拟合content×voice交互无显著项，合并Δ=-0.018±0.020 - 归因胜算比：Gpt-audio OR=21.9、Gemini OR=24.3；开源GLM OR=1.7、Kimi OR=3.3、Step-Audio OR=3.4 - 误称率：错配单
- **代码**：暂无 | **Demo**：暂无

---
## [StepAudio 3 Gen Technical Report](https://arxiv.org/abs/2609.12945)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：本文提出StepAudio 3 Gen，一个统一的通用音频生成模型，在单一框架内支持零样本TTS、声音设计、人声生成、音效、音乐、vibe speech及多类音频混合生成。其核心是离散自回归生成器：StepAudio Tokenizer以12.5Hz、16×2048共享RVQ码空间对语音/音乐/环境音统一量化，同时融合语义与声学特征；LLM主干沿时间轴自回归预测第0层码本，轻量因果Transfor
- **关键技术点**：TTS、文生音效、音乐与唱歌传统上沿各自独立技术路线发展，系统间表示、条件格式与生成管线互不兼容。近年统一音频生成分两大流派：连续隐空间扩散/流匹配（并行渲染高效）与离散unit的LM式序列建模（与LLM词表、因果目标、交错上下文天然兼容）。但高保真RVQ帧含多码本，展平后序列过长，仅用粗语义token又丢失声学细节；向文本LLM注入音频token还会因嵌入统计不匹配与残差码目标干扰，导致文本能力遗忘。
- **主要指标**：- 1. RVQ Adaptor消融：AISHELL-1 CER 3.00%(vs 5.25%)、LibriSpeech test-clean WER 3.41%(vs 6.00%)、MMAU 51.70(vs 40.70)、CoVoST En→Zh/ Zh→En BLEU 30.56/18.59(
- **代码**：暂无 | **Demo**：https://stepaudiollm.github.io/step-audio-3-gen/

---
## [Objective Intelligibility Prediction Using Distance Metrics on Speech Foundation Model Representations](https://arxiv.org/abs/2609.13046)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：预训练语音基础模型（SFM）的高维表征已被证明有利于客观语音质量和可懂度预测。已有神经可懂度预测工作通常利用这些表征进行任务特定微调，而本工作评估在不进行任何额外训练的情况下，这些表征对可懂度预测的效用。作者对多个语音基础模型进行了逐层分析，将各种嵌入距离与主观可懂度评分相关系联。结果表明，Whisper语音识别模型提取的嵌入最适合此任务，在采用Fréchet Audio Distance（FAD
- **关键技术点**：语音助听器、编解码器、语音增强等技术的核心目标是保持或提升语音可懂度，需要高效的评估方法。主观测试虽是金标准但昂贵耗时，传统基于信号处理或ASR的概率/混合指标各有局限，WER类方法局限于英语、不可微。作者希望探究无需训练的、基于预训练SFM嵌入距离的、可微且跨语种稳健的可懂度预测方案。
- **主要指标**：- 模型对比（cosD最好层）：Whisper Base在NCLEIR上PCC=-0.560/SRCC=-0.463，TMHINTQI上PCC=-0.583/SRCC=-0.621，全面优于WavLM、wav2vec 2.0及MFCC。逐层分析：FAD最稳健，最佳层为最后编码器/解码器层。模型规模：
- **代码**：暂无 | **Demo**：暂无

---
## [CVSS-X: A Multilingual Speech-to-Speech Translation Corpus for 28 Languages](https://arxiv.org/abs/2609.13413)

- **方向**：语音大模型（语音到语音翻译语料） | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：CVSS 语料仅支持 21 种语言到英语的多对一语音翻译，缺乏从英语出发的一对多训练数据。本文提出 CVSS-X，反向扩展 CVSS，构建从英语到 28 种目标语言（覆盖 12 个语系）的大规模合成语音到语音翻译语料，含 CVSS-X-C（每语言两个固定嗓音）与 CVSS-X-T（跨语言音色克隆）两个变体。语料约 24 万句对/语言，总量超 16,000 小时，为 CVSS 的 8 倍；质量评测中
- **关键技术点**：真实并行的语音到语音翻译语料因跨语言对齐录制成本极高而稀缺；SpeechMatrix（41.8 万小时）为挖掘式对齐且仅覆盖 17 种欧洲语言，SeamlessAlign（37 语言）仅公开元数据需自行重建。现有最大规模开源语料 CVSS 仅支持 X→EN 单一方向，阻碍了从英语翻译及非英语语言对间的研究。
- **主要指标**：- CVSS-X-C：UTMOS 3.55 | ASR-BLEU 82.4 | WER/CER 12.1% - CVSS-X-T：UTMOS 3.21 | ASR-BLEU 79.4 | WER/CER 14.1% | 说话人相似度 0.607 - CVSS-C 对照：UTMOS 4.43 | AS
- **代码**：https://github.com/ErmisAI/XVSS-X | **Demo**：暂无

---
## [StepAudio 3 Realtime Technical Report](https://arxiv.org/abs/2609.14005)

- **方向**：语音大模型（语音生成 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-12
- **一句话贡献**：实时语音交互需要在深度推理、快速应答与自然的轮换控制之间取得平衡。论文提出 StepAudio 3 Realtime，一个约 196B 总参数（11B 激活）的端到端语音-语言基础模型，围绕"监听-对话-思考-行动"连续循环组织 Deep Perception、Seamless Duplex、Think-While-Speaking 与流式 Voice Agent 四大能力。实验表明其在 Step
- **关键技术点**：全双工语音对话需在未说完的句内停顿与话轮结束之间、简短应和与实质打断之间做出区分，复杂请求还需在响应延迟与深思熟虑间权衡，工具调用又要求外部任务与对话并行推进。现有多数系统分别优化识别、理解或流式生成，缺乏对感知-推理-行动的统一协调。
- **主要指标**：- ASR Max：LibriSpeech test-clean WER 1.18｜test-other 2.28｜AISHELL-1 CER 0.49｜ContextASR-Bench 英/中宏平均误差 5.67%/1.23%（均第一） - 音频理解宏平均：81.3（MMSU 90.6 领先 7.
- **代码**：暂无 | **Demo**：https://stepaudiollm.github.io/step-audio-3-realtime/

---
## [CCMAN: Cognitive Instability-Aware Cross-Modal Attention Network for Interpretable Temporal Biomarkers of Verbal Fluency Speech](https://arxiv.org/abs/2609.14764)

- **方向**：语音前端（语音医学检测 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-13
- **一句话贡献**：现有基于语音的认知衰退自动检测多在整段录音上聚合特征，忽略言语流畅度任务中的词级时序动态与生成不稳定性。本文提出认知不稳定性感知的跨模态注意力网络（CCMAN）：先在12个记忆探测任务上预训练任务无关的多模态认知语音表征，再在60秒语义与语音流畅度任务上微调。在843名受试者共165.44小时语音上，语义流畅度二分类Macro-F1达0.81、多分类0.59，语音流畅度达0.77与0.53；独立P
- **关键技术点**：传统语义/语音流畅度评分是粗粒度的静态指标；多数深度学习模型对录音级特征平均池化，丢失会话内的检索不稳定性信息，且缺乏跨数据集泛化与临床可解释性。
- **主要指标**：- 语义流畅度二分类Macro-F1：0.81（LLM静态基线0.75） - 语义多分类Macro-F1：0.59（静态基线0.50） - 语音流畅度二分类/多分类：0.77 / 0.53（+5% / +7%） - 消融：Base 0.50→+Drift 0.52→+CrossAttn 0.54→+
- **代码**：https://github.com/Madhurananda/CCMAN | **Demo**：暂无

---
## [CLASH: Counterfactual Auditing of Lexical and Prosodic Reliance in Spoken Sarcasm Detection](https://arxiv.org/abs/2609.16582)

- **方向**：语音大模型（口语理解 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-16
- **一句话贡献**：口语讽刺检测器可能依赖词汇、韵律或其交互，但常规评测无法揭示实际决策信号。本文提出 CLASH（Controlled Lexical-Acoustic Separation Harness），一种双语反事实诊断框架，对每条话语构造原始、保词汇、保韵律和近似中性四种条件，系统评测 eGeMAPS 手工特征、WavLM/wav2vec 自监督探针及大型音频语言模型。对仅目标话语的 Qwen3-Omni
- **关键技术点**：现有口语讽刺检测研究集中于特征融合与不一致性建模以提升性能，但聚合性能提升无法证明系统真正使用了韵律；学习式语音表征将词汇与韵律信息纠缠在同一空间，有无音频特征的对比只能度量聚合贡献，无法隔离词汇、韵律及其交互。先前研究（如 LISTEN 揭示音频大模型的词汇主导）未提供中性参照，也未区分分数移动、标签判别力与二分化决策的差异。CLASH 用配对阶乘设计补充这些空白。
- **主要指标**：- Qwen3-Omni 原始语音 AUROC：CMMA 0.734（Macro-F1 0.602）、MUStARD 0.775（Macro-F1 0.690） - 时长均衡后 A_L−A_P：CMMA 0.148（95%CI [0.103,0.193]）、MUStARD 0.135（95%CI [
- **代码**：https://github.com/glam-imperial/clash | **Demo**：暂无

---
## [EquiSELD: Efficient training of equivariant sound event localization and detection networks](https://arxiv.org/abs/2609.23156)

- **方向**：语音前端； | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-22
- **一句话贡献**：一阶 ambisonics（FOA）信号具有严格的O(3)旋转反射对称性，但现有声事件定位与检测（SELD）方法要么靠旋转增广近似学习该对称性，要么使用计算昂贵的SO(3)等变网络，无法处理同类重叠声源且未利用反射对称。本文提出EquiSELD，首个对完整O(3)群精确等变的SELD注意力网络：将每个时频token处理为"O(3)不变标量+等变声强向量"双流，经Multi-ACCDOA读出不变活动
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- TAU2021 ℰS：0.40（最强基线SELDNet+ 0.47、CGNet-STS 0.51，差-0.11） - STARSS23 ℰS：0.56（SELDNet+ 0.60、CGNet-STS 0.72，差-0.04/-0.16） - TAU2021：LE 16.4°、F20° 49.8%
- **代码**：https://github.com/labhamlet/equiSELD | **Demo**：暂无

---
## [Qwen-Audio-3.1-Realtime: Towards Reliable Agentic Voice Interaction](https://arxiv.org/abs/2609.25176)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-23
- **一句话贡献**：面向可靠的代理式语音交互，本文提出 Qwen-Audio-3.1-Realtime，围绕"思考-行动-表达与协调"三层设计：以 Core-Cocktail SFT 与 M2-OPD 双路在线蒸馏夯实音频推理底座，用自演化可执行环境与多粒度 GRPO 轨迹学习工具调用与长程任务完成，并显式对齐"怎么说、何时说、是否说或做"的会话策略。相较 3.0，τ-Voice 半双工任务成功率由 78.4% 升至
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- τ-Voice Overall：82.0%（3.0 为 78.4%，次优 GPT-Realtime-2 仅 43.8%，领先 38.2 分；Airline 64.0→74.0） - FDB v1.5 背景语音响应率：0.13，较 3.0 的 0.73 降 60 个百分点；恢复率 0.87 - A
- **代码**：暂无 | **Demo**：暂无

---
## [Persistent Delivery Optimization for Streaming Speech-to-Text Translation with Revisions](https://arxiv.org/abs/2609.26427)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-23
- **一句话贡献**：支持修订的流式语音翻译（S2TT）可纠正早期草稿，但基于可见文本的过程奖励会把"早输出"功劳记给随后被撤回的临时内容，造成可见性与最终交付的错位。本文提出持久性交付优化 PDO：中间奖励只分配给能在全部后续修订中存活的内容（当前草稿与其后所有草稿的最长公共前缀），最终译文质量另行单独计分；轨迹级回报让后续修订反过来影响早期输出的信用。仅用 7.49 小时 FLEURS 适配数据，PDO 在 5 个
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/ggiggit/PDO_S2TT | **Demo**：暂无

---
## [WenetSpeech-Min: A Large-Scale Minnan Speech Corpus with Dual Transcriptions for Dialectal Speech Processing](https://arxiv.org/abs/2609.36834)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-30
- **一句话贡献**：闽南语长期缺乏大规模真实场景、同时配对"方言转写+书面普通话转写"的语料。本文发布WenetSpeech-Min：约10,000小时多源在线媒体闽南语音库，每条话语均配对闽南语方言转写与普通话转写双文本；并建立覆盖双转写目标的ASR基准（6小时人工校验）与闽南语TTS基准（Easy 500句+Hard 250句），配套发布在语料上微调的Qwen3-ASR、FireRedASR2、CosyVoice
- **关键技术点**：闽南语覆盖福建、台湾及东南亚，但公开资源稀少：Common Voice仅小规模朗读语料，MinSpeech数千小时只有普通话转写，YT-THDC有方言-普通话配对却仅30小时，Breeze Taigi评测集不公开，跨模型公平比较与可复现评测缺失。 **数据管线：** 采集多源媒体音频后VAD切分，以SNR、时长计算WV-MOS声学质量分，经DaSheng事件检测过滤非语音、pyannote估计说话人数作元数据；用1,600小时人工闽南语转写分别微调Qwen3-ASR、FireRedASR2-AED、Fun-ASR-Nano作三个互补标注器，ROVER融合生成方言转写；有内嵌字幕的媒体用WeSu
- **主要指标**：（仅标题，未精读）
- **代码**：/Demo：https://aslp-lab.github.io/WenetSpeech-Min-Repo/ | **Demo**：https://aslp-lab.github.io/WenetSpeech-Min-Repo/

---
## [Almost Human, Except When It Matters: VoxParity and the Decisions a Voice Should Change](https://arxiv.org/abs/2609.35922)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-09-30
- **一句话贡献**：语音智能体已在真实电话线中执行转账、药品续方、关停服务、紧急派发等动作，而急救调度、反电诈、民航话务、赌博年龄核验等行业规范均承认：来电者"听起来如何"可以改变正确动作。VoxParity 是针对此盲区的基准：同一转写文本保持不变，只改变声音（哭泣、监护仪报警、背景中的 Mayday、儿童嗓音、噪声掩盖药名），正确的工具调用随之翻转。它以纯文本管线作对照零假设，检验模型是否真正因"听见"而改变决策
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：/Demo：https://github.com/bhavik-mangla/voxparity-bench（Zenodo 存档 doi:10.5281/zenodo.23008159） | **Demo**：https://github.com/bhavik-mangla/voxparity-bench（Zenodo 存档 doi:10.5281/zenodo.23008159）

---
## [Audiovisual Joint Learning for End-to-End Hearing Aids](https://arxiv.org/abs/2610.08579)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-07
- **一句话贡献**：本文提出AV-NeuroAMP，首个把视听语音增强与神经听力损失补偿统一为端到端框架的助听器方法。模型同时输入带噪语音、目标说话人脸视频与听者纯音测听图，联合完成降噪、个性化放大与动态范围压缩，直接优化听者特定的最终输出，规避传统两级级联带来的误差传递。视觉线索为竞争说话人场景提供互补的发音信息，正是纯音频方案难以获得的增益来源。论文还提出AC-FiLM听图条件化调制，并在英语域内与普通话域外噪声
- **关键技术点**：现有助听器普遍将语音增强与听力损失补偿分两级串联，增强阶段的残留干扰、失真与电平偏差会被放大级继续继承；纯音频增强在面对竞争说话人时，因目标语与干扰语声学特征高度相似而难以有效分离。
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [5. EgoVoice: Proactive Spoken Assistance from Egocentric Multimodal Streams](https://arxiv.org/abs/2610.12248)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：可穿戴AR助手需从连续第一人称视听流中自主决定何时开口，但现有omni-modal模型均为被动对话，主动视频助手只能输出文本。本文提出EgoVoice：用源分离与语音重合成将HoloAssist真实教练指导录音转成91.7小时干净训练数据，微调MiniCPM-o 4.5学习"倾听或开口"的秒级决策，再以DPO精化干预时机。170个测试会话上，闭源API开场F1仅0.02-0.03，EgoVoice
- **关键技术点**：真实物理任务中用户常忙碌或无法察觉何时需要帮助，而现有语音助手是反应式的，依赖显式提问或VAD触发；主动视频助手（如ProAssist）只产出文本。尚无工作将"何时说话+说什么"统一到单一模型中从连续第一人称视听流训练。
- **主要指标**：- 开场时机F1：EgoVoice-SFT 0.274，EgoVoice-DPO 0.324（zero-shot MiniCPM-o 4.5仅0.113；Gemini Live 0.022、gpt-realtime 0.030、gpt-realtime-2 0.024） - 内容相关余弦相似度：SF
- **代码**：暂无 | **Demo**：https://egocentricvoice.github.io/

---
## [From 2.1M Hours of Raw Broadcast Audio to Finnish Speech SSL: Confidence Filtering and Architectural Analysis at Scale](https://arxiv.org/abs/2610.13102)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-12
- **一句话贡献**：针对广播档案用于低资源语言语音自监督预训练时含大量噪声、非语音与多语内容、"存在语音"不等于"高质量"的问题，本文提出以ASR的CTC置信度作为数据质量代理：从芬兰RTVA 210万小时广播出发，经pyannote VAD得120万小时、ASR转写去重得89万小时，再以置信度阈值τ=-0.1筛出47.1万小时（99%芬兰语）。在wav2vec 2.0框架下对Transformer、Macaron-
- **关键技术点**：广播档案规模大、多样但质量混杂，既有工作仅用VAD或LID保证"提取到语音"，从未按质量系统性筛选无标注预训练数据；同时先前SSL架构对比同时变动结构与参数量（如618M Conformer vs 317M Transformer），无法区分收益来自架构还是容量。
- **主要指标**：（WER）： - 置信度过滤 vs LID过滤：同等~72%保留率下4个验证集中3个更低，最终带来3-7%相对WER下降 - Base Conformer(17/512/1536)：CV 5.69、FLEURS 10.56，较同参数Transformer（9.74/13.02）相对下降41.6%/1
- **代码**：https://github.com/aalto-speech/large-scale-monolingual-speech-foundation-models （模型开源，语料因广播版权不可再分发） | **Demo**：暂无

---
## [ELARSpeech: A 30K-Hour Dataset Across 675 Underrepresented Languages for Long-Tail Multilingual Speech Technologies](https://arxiv.org/abs/2610.19388)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-15
- **一句话贡献**：现有语音资源在语言长尾上存在可及性、声学与域多样性、评测基准三重缺口。论文基于濒危语言档案（ELAR）田野录音构建ELARSpeech：共30,202小时、675种低资源语言，其中标注子集2,791小时（443语言）、无标注子集27,412小时（665语言），259种语言不被现有模型支持、53种无ISO 639-3编码。实验表明其可有效支撑ASR/TTS长尾适配，伪标签扩展带来最高6.1%相对CE
- **关键技术点**：公开语料多仅覆盖数百语言，千语言级数据集因许可限制不可公开；MMS/XEUS等集中于圣经朗读域；ML-SUPERB等基准偏高资源语言，长尾有效性缺系统评测。
- **主要指标**：- ASR单语宏平均CER：Whisper 22.48%（30 pivot语言最优） - 无ISO语言宏平均CER：OmniASR-CTC-300M 24.50%，优于Whisper 1.5B的24.63% - 伪标签扩展：最高6.1%相对CER下降；Dawoodi在ELAR测试集93.99→22.
- **代码**：https://github.com/sanghyang00/elarspeech/ | **Demo**：暂无

---
## [ConvexLLM: Scaling Convex-Hull Speech Interfaces to General-Purpose Audio Intelligence](https://arxiv.org/abs/2610.23539)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-19
- **一句话贡献**：通用语音音频大模型通常以MLP/Q-Former把声学特征无约束映射到解码器输入空间，迫使文本预训练解码器重新学习解释该表征并损失语言能力。ConvexLlm用C-Gate接口把每个音频位置表示为冻结文本嵌入的连续凸组合：路由词表top-16行并以非负归一权重加权求和，输出恒在文本嵌入凸包内。模型由Whisper-large-v3编码器与Qwen3.5-9B解码器组成，经三阶段多任务训练加文本教师
- **关键技术点**：MLP/Q-Former投影器输出可落在文本嵌入表凸包之外的无约束向量，解码器适配语音时需重学解释新输入分布，常退化推理与指令遵循等文本能力；LegoSLM等词表接口虽更贴近文本空间，但此前仅在ASR、情感识别等受控任务验证，未支撑覆盖语音交互、推理、识别与非语音音频理解的通用模型。
- **主要指标**：- VoiceBench Overall：75.36，高于MiniCPM-o 4.5的73.04、Kimi-Audio的70.26、MiMo-Audio的67.01 - 知识与推理：OBQA 90.33、MMSU 72.32、SpMMLU 73.42、BBH 80.40（BBH超次优MiMo-Aud
- **代码**：暂无 | **Demo**：暂无

---
## [SpikeAid: A Streaming Spiking Hearing Aid Framework for Joint Noise Reduction and Wide Dynamic Range Compression](https://arxiv.org/abs/2610.24696)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-20
- **一句话贡献**：助听器需同时完成降噪（NR）与宽动态范围压缩（WDRC）。传统级联流程两阶段分离设计，NR误抑制的弱语音无法被后续压缩恢复、残余噪声还可能被放大；已有端到端神经联合方法依赖密集ANN计算，难以满足助听器实时低功耗常开约束。本文提出首个因果端到端脉冲神经网络框架SpikeAid：NR-Net估计互补语/噪掩码，WDRC-Net估计分支增益，融合后的有效增益作用于带噪复谱经iSTFT重建；底层神经元D
- **关键技术点**：NR输出直接决定WDRC的增益与包络行为，级联设计无法联合最优；SNR感知压缩等策略部分考虑交互但仍保留独立模块与预定义策略。Neural-WDRC等神经联合方法逐帧MAC密集计算，与助听器的质量—延迟—功耗三角约束冲突；现有SNN去噪器只重建干净语音，不产生受处方WDRC剖面支配的助听输出。
- **主要指标**：- 助听器任务（PESQ/STOI/HASPI v2/HASQI v2）：2.214 / 0.8412 / 0.4365 / 0.1812，前三项最优 - 关键对比：PESQ较最强SNN基线Spiking-FullSubNet 2.159提升0.055，HASPI较Binary S4D 0.4290
- **代码**：暂无 | **Demo**：暂无

---
## [You Are the Trigger: Speaker-Activated Backdoors](https://arxiv.org/abs/2610.27210)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-21
- **一句话贡献**：现有音频后门都要求攻击者在推理时向受害者输入注入或诱导触发器（噪声、超声、语音转换片段），防御方因此可针对"异常输入"检测剥离。本文提出 Speaker-Activated Backdoor（SAB）威胁模型：攻击者只在微调阶段污染模型，部署后不接触推理输入，目标说话人自然、未修改的语音本身就是触发器。方法用两阶段微调先增强说话人身份可及性、再将目标身份绑定到恶意 payload，仅需 2 分钟真
- **关键技术点**：既有音频后门（Koffas 超声、Shi 环境声、Bartolini 污染 Whisper 等）都假定攻击者能控制推理时音频，触发器是"外来附加物"，因而可被输入过滤、VAD 或异常检测削弱。Cai/Ye/Schoof 等虽改用音色、情绪等自然属性，但只在小分类模型验证，推理时仍需语音转换。SAB 的差异是触发器零成本、零接触：目标一开口即触发。
- **主要指标**：- Whisper-medium 后门成功率（BSR）：90.2% - Parakeet 后门成功率（BSR）：97.0% - Whisper-medium / Parakeet 误触发率（FPR）：1.7% / 0% - 指令注入率（C1）：96.9% - 下游 Agent 有害执行率：87.5%
- **代码**：暂无 | **Demo**：暂无

---
## [StyleStream 2.0: Fast and Controllable Streaming Voice Style Conversion](https://arxiv.org/abs/2610.28940)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-22
- **一句话贡献**：StyleStream 1.0 首次实现零样本整体语音风格转换（音色/口音/情感）流式生成，但 16 步像素流匹配使消费级 GPU 端到端延迟约 1s，且风格只能由参考语音指定。本文提出 StyleStream 2.0：将 Stylizer 重训为 few-step 像素 MeanFlow 并施加 Self-Forcing 式逐块自回归微调，端到端延迟降至 520.7ms（约 2× 提速）；同时取
- **关键技术点**：StyleStream 1.0 确立"去风格内容+风格嵌入重建 mel"两阶段流式 VSC 范式，但存在两项实用瓶颈：像素 mel 上的多步流匹配推理慢、难以交互；风格条件依赖参考语音与 mel 上下文信息分散，无法以自然语言精确设计目标音色或仅修改单一属性。
- **主要指标**：- 离线 VSC：S-SIM 0.879、A-SIM 0.705、E-SIM 0.806、S-SMOS 4.32、WER 7.00%，全面优于 1.0（0.869/4.23/7.47）及 Vevo、CosyVoice 3.0；仅用 4 NFE - 流式：端到端 520.7ms（300ms 分块+80
- **代码**：暂无 | **Demo**：https://berkeley-speech-group.github.io/StyleStream2.0

---
## [Spark-Audio 1.0 Technical Report](https://arxiv.org/abs/2610.31292)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-23
- **一句话贡献**：传统ASR只优化逐字转写，丢弃了情感、性别年龄、韵律与环境声等副语言信息，且语音基础模型长期依赖受限的海外算力栈。科大讯飞发布Spark-Audio 1.0：由0.65B稠密音频编码器与30B-A3B MoE LLM耦合的语音基础模型，基于1300万小时音频与大规模文本训练，支持99语言/202方言语音识别、语音翻译、音频感知理解及语音/文本对话，全程在华为昇腾910B与海光BW1000国产芯片上
- **关键技术点**：现有ASR面向单一转写目标，难以统一声学感知与语言推理；同时竞争性语音基础模型被认为需要不断堆叠数据与参数，且训练依赖海外软硬件生态，国产算力上端到端训练可行、少量数据能否支撑实用场景均属未验证问题。
- **主要指标**：- FLEURS-zh CER 1.88%、FLEURS-en WER 2.25%，较最优对照错误率相对降低35.2%/16.7%（Flash为2.90/3.70） - FLEURS 14/20/64语言平均WER/CER 2.81/6.30/31.89%，前两组最优，64语组逊于Gemini 3.
- **代码**：暂无 | **Demo**：https://iflytekresearch.iflytek.com/experience/spark-audio

---
## [SURE-Tagger: Structured Speech Representations for Compositional Evaluation and Targeted Data Selection](https://arxiv.org/abs/2610.32198)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-26
- **一句话贡献**：针对自由文本语音标注属性覆盖不一致、"遗漏"无法区分缺失/忽视/不确定的问题，提出SURE-Tagger：按L1词内容、L2说话人、L3时间结构、L4副语言、L5声景五层，为每条录音构造"显式属性值+证据不足null+补充描述"的半结构化表示，由LLM整合专家感知模型观测生成。配套Tag-Bench（650条真实+500条智能体合成场景，29轴评测）。SURE-Tagger在25/29（真实）、2
- **关键技术点**：自由caption在录音间属性覆盖与措辞不一，省略属性不可解释为确认缺失，难以用作一致的样本级属性记录；数据集级聚合分数亦会掩盖多条件并发下的模型短板，跨数据集联合条件评估与定向改进缺乏共同表示。
- **主要指标**：- Tag-Bench综合：真实76.28%（Omni-Flash 62.79、Captioner 51.23）、合成78.88%、综合77.28%；结构化19轴综合83.19% - 弃权拆解：SURE显式null率仅5.6%，Captioner达78.3%；null计零时Captioner崩至12
- **代码**：暂无（承诺录用后开源） | **Demo**：暂无

---
## [ADReasoner: Acoustic-Linguistic Cue-Aware Reinforcement Learning for Explainable Alzheimer's Disease Detection from Speech](https://arxiv.org/abs/2610.34220)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-27
- **一句话贡献**：现有语音 AD 检测多被简化为二分类黑箱，近期 SpeechLLM 虽能输出解释，但仅靠 SFT 学到的是表层描述，未把细粒度声学-语言学线索与临床意义关联。作者提出 ADReasoner，首次以强化学习将 AD 检测重构为可解释推理任务：合成并标注 ADCoT-7K 推理数据集，用线索中心的两阶段 SFT 增强线索感知，再以四项奖励的 GRPO 优化推理与标签一致性。在 Pitt 测试集取得 8
- **关键技术点**：AD 语音数据受隐私与采集成本限制规模极小，且现有数据集只有离散标签，缺少细粒度线索标注与思维链监督。当前 SpeechLLM 对异常停顿、语义不连贯等关键线索感知弱，而标准 GRPO 仅用格式与标签规则奖励，无法约束开放式推理，易出现推理与预测标签不一致。
- **主要指标**：- Pitt macro-F1：80.72% - Pitt 准确率：81.10% - 格式解析率 FPR：100.00% - 推理分 / 一致性分：85.24% / 90.86% - LLM-R 四维均值：3.70，较最强基线 GPT-audio-1.5 的 3.27 相对提升 13.15% - 跨
- **代码**：暂无 | **Demo**：暂无

---
## [The Voice on the Line](https://arxiv.org/abs/2610.35272)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-27
- **一句话贡献**：论文面向单麦克风转写时同时收进旁人语音的真实通话，训练 20 ms 帧、无前视的因果目标说话人隔离器，从通话本身取已听到的最响 3 s 在线注册主叫，并以 WER 及漏词、插词、泄漏词分解评价。作者指出短窗评测掩盖长通话遗忘主叫与主叫独处被误伤两个失效，用 24 s 长通话训练、因果化 WavLM-Large 和从更长通话切窗训练解决。发布版在 60 s AMI 窗口将 WER 从 23.66% 
- **关键技术点**：噪声抑制保留所有人声，无法直接转写；目标说话人提取依赖注册片段，真实通话却没有干净音频。既有评测只用不超过 4 s 的背景语音，看不到他人独白后主叫回归的遗忘与主叫独处的过抑制。
- **主要指标**：- 开发集平均 WER：发布版 10.49%，无 WavLM 的 M 模型 11.44%，开源最强隔离器 11.91% - AMI 60 s 窗口 WER：16.13%，基线 23.66% - 基线自有 AMI 窗口：10.19% 对 11.71% - Krisp WER：5.74%，基线 5.63
- **代码**：https://huggingface.co/collections/Scicom-intl/voice-isolator | **Demo**：暂无

---
## [S3-S2ST: Semantically Supervised Streaming Speech-to-Speech Translation](https://arxiv.org/abs/2610.36777)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-28
- **一句话贡献**：针对流式语音到语音翻译（S2ST）"何时该commit译文"的决策难题，本文提出S3-S2ST：将句级平行语音对改造为"语义单元+640ms栅格"的增量监督数据，在Thinker–Talker架构上同时学习翻译内容与发射时机；READ/WRITE门控阈值可在推理时调节质量–延迟权衡，配合播放缓冲自适应阈值无需重训。4B稠密模型离线FLEURS达COMET 0.904与Qwen3-Omni（30B/
- **关键技术点**：流式S2ST必须决定等待多少源语音再翻译：过早会误译，而已播出的语音无法像文本那样被静默修正；句级平行语料只给最终译文，缺失"哪个源前缀支持哪个目标片段"的监督。SimulS2ST-Omni等靠改变输入chunk时长获得延迟档位，把决策频率与输入粒度耦合在一起。
- **主要指标**：- 流式FLEURS（τ=0.5）：COMET 0.828、BLEU 29.83、ASR-COMET 0.769、SIM 0.606、UTMOS 3.75 - 流式9-pair：COMET 0.965、BLEU 60.51、ASR-COMET 0.933、WER 1.54 - 离线FLEURS：BL
- **代码**：暂无 | **Demo**：暂无

---
## [EmbeddingGemma 2: Unified and Efficient Multimodal Representations](https://arxiv.org/abs/2610.37364)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-10-28
- **一句话贡献**：Google发布744M参数开源多模态嵌入模型EmbeddingGemma 2，解决文本嵌入模型处理音视频需ASR/描述器等外挂、而MLLM系多模态嵌入模型动辄数十亿参数难以端侧部署的问题。模型以271M双向Transformer为骨干，配167M ViT视觉编码器与305M Conformer音频编码器，将文本、图像、音频、视频及任意交错混合输入统一映射到768维空间，经"蒸馏→对比"渐进课程训
- **关键技术点**：CLIP/SigLIP类双塔模型无法原生处理混合模态输入；由MLLM改造的嵌入模型规模偏大，不适合低时延、高吞吐与端侧隐私场景；ASR级联文本嵌入的管线丢失非语言声与环境声等副语言信号。
- **主要指标**：- MTEB(Code) 78.68，超全部sub-4B模型；MTEB(多语) 61.36、较EG1 +0.21 - MMEB-v2 59.01（仅用439M参数），比986M的jina-embed-v5-omni-nano高15.4；MIEB(lite) 60.17，较sub-1B最强+7.9 -
- **代码**：https://ai.google.dev/gemma/docs/embeddinggemma | **Demo**：暂无

---
## [Learning Timeline-Preserving Speech-to-Speech Translation](https://arxiv.org/abs/2611.00690)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-03
- **一句话贡献**：本文提出时间线保持（timeline-preserving）语音翻译任务：配音等场景仅对齐总时长不够，译文语音须在同一绝对时间轴上保留源话语终点与显著内部停顿。作者用源画布（source-canvas）管线构造642K条时长严格匹配的英中目标语音，训练自回归端到端模型TransDubber，采用四阶段课程学习加验证器引导强化学习。在4,353句测试集上，相对最强基线UniSS将时长误差2%内占比从
- **关键技术点**：现有S2ST系统能保语义、说话人与风格，但不控制"何时说、何时停"；TransVIP等需在推理时显式注入帧级isochrony控制，级联或后处理拉伸只能对齐全局时长而无法恢复内部停顿位置；独立录制的平行语料天然不含源时间线监督。
- **主要指标**：- Dur@2%/5%/10%：61.5%/92.2%/98.7%，UniSS为25.6%/56.1%/83.3% - 停顿对齐：F1@0.4为0.550（UniSS：0.118，其余基线≤0.080）、tIoU 0.322、SER 0.128、onMedAE 0.162s - 翻译质量：COMET
- **代码**：暂无（承诺发表后释出） | **Demo**：暂无

---
## [SPATEX: Array-Flexible Multichannel-to-Multichannel Target Speech Extraction using Direction Clue](https://arxiv.org/abs/2611.03119)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-03
- **一句话贡献**：现有MIMO目标语音提取（多通道输入多通道输出）系统均假设固定麦克风配置，无法跨阵型部署，而阵型灵活的单输出方法又丢弃逐麦克风空间信息。本文提出SPATEX，首个阵型灵活的MIMO TSE框架：以麦克风坐标与目标DOA为条件，通过几何感知通道交换（TAC）与共享时间联合注意力重建各麦克风的混响目标语音像，并保持排列等变性。在2–10麦克风、匹配/失配阵型下最高达15.98 dB SI-SNRi；固
- **关键技术点**：M2M-TSE、SoundCompass等MIMO TSE方法采用阵型专用架构，仅适配固定麦克风数量与几何；TAC类与FlexIO等阵型灵活方法只重建参考通道信号，无法保留目标声场的通道间关系，难以满足VR/AR等沉浸式音频的空间渲染需求。
- **主要指标**：- SI-SNRi：Matched 2–8麦14.23 dB；Unmatched 9–10麦15.98 dB（训练范围外外推） - PESQ/STOI：3.41/0.891（Matched）、3.65/0.923（Unmatched 9–10麦） - 空间保真（固定4麦）：IPD误差0.614 ra
- **代码**：https://github.com/Wenanzhi/SPATEX | **Demo**：暂无

---
## [HyVox: Rethinking Low-Power Voice Intelligence towards Neuromorphic-von Neumann Edge Computing](https://arxiv.org/abs/2611.03735)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-04
- **一句话贡献**：针对电池供电边缘设备上开放集说话人识别（enroll/identify/reject）能耗过高的问题，本文提出 HyVox：一种"类脑-冯诺依曼"混合架构，由 Xylo Audio 3 神经形态芯片以稀疏事件驱动方式生成 32 维脉冲计数说话人嵌入，STM32L476 单片机负责gallery存储、余弦打分与拒识。核心是逐神经元学习突触时间常数的分层时间抽象 SNN 骨干（832 个 LIF 神经
- **关键技术点**：边缘说话人识别主流 TinyML 管线将嵌入提取与打分全部压在冯诺依曼 MCU 上，推理能耗主导决策成本；神经形态处理器虽可消除访存开销，但无通用算力承载gallery检索与注册，且芯片神经元/突触/int8/事件率硬约束会摧毁传统编码器的时间建模能力。
- **主要指标**：- 家庭 top-1：99.6%（n=2，EER 5.5%）至 94.9%（n=20，EER 13.2%） - 系统成本：延迟 961.9ms、动态能耗 1.63mJ/决策、总能耗 3.8mJ/决策、空闲 2.3mW - 骨干对比 SynNet：top-1 39.6% vs 35.5%（同 29k 
- **代码**：暂无 | **Demo**：暂无

---
## [SciPhi-Chat: Training a Spatial Audio Agent for Question Answering, Dialogue, and Tool Use](https://arxiv.org/abs/2611.04114)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-04
- **一句话贡献**：本文提出SciPhi-Chat，一个面向一阶 Ambisonic（FOA）录音、可回答空间问题、进行多轮对话并调用信号处理工具的空间音频智能体。现有音频语言模型多为单声道输入而缺乏方向信息，已有空间模型未同时支持推理、指代式对话与可执行工具调用。模型基于Phi-4-multimodal，用冻结的FOA-VAE空间编码器加LoRA微调，在550万条合成对话上训练，并发布含12,000样本、42类任务
- **关键技术点**：空间音频问答需将声音身份与方位、距离绑定并推理源间关系，但主流ALM用单声道音频丢失方向线索；BAT、Spatial-Omni、Sci-Phi等空间模型或仅支持固定模板问答、或不建模后续指代对话与工具调用，且现有基准任务覆盖窄（ASA-Bench 18任务、SO-Bench 16子任务）。
- **主要指标**：- MASU单轮总分44.9%，vs Sci-Phi+Qwen3.5-4B的37.5%与Spatial-Omni的30.3%，领先最强基线7.4个百分点；方向组60.1%（俯仰角67.1% vs 基线31.6%） - MASU对话轨36.7%，超最强基线Qwen2.5-Omni（28.2%）8.5个
- **代码**：https://github.com/microsoft/sciphi-chat | **Demo**：暂无

---
## [Route-DMD: Distribution Matching Distillation with Task-Routed Mechanism for Speech Foundation Models](https://arxiv.org/abs/2611.08011)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-06
- **一句话贡献**：基于flow matching的统一语音基础模型AuK覆盖15项任务，但单次推理需20-50步且CFG使每步翻倍，而已有语音蒸馏只验证过生成。作者发现分布匹配目标并非对所有任务有效：分离任务中学生错误输出加噪后偏离teacher训练分布，real score预测失真致能力崩塌。Route-DMD以两阶段蒸馏（一致性初始化+任务路由）并用APG取代teacher rollout的CFG，4步学生即追
- **关键技术点**：把DMD直接套到统一语音基础模型会使语音分离崩塌：real score model（冻结teacher）只在噪声-真值路径上训练过，学生错误输出加噪后落在分布外，梯度不可信。此前音频少步蒸馏（SplitMeanFlow、DMOSpeech 2）仅验证于TTS，未触及编辑与处理。
- **主要指标**：- SeedTTS-Eval平均 SIM 0.790/WER 2.85，对比teacher 0.795/2.65、Qwen3-TTS 0.745/3.07；zh-hard SIM 0.784最优 - MMAE编辑 IFR 46.62/CR 86.41/EMR 13.85，对比Step-Audio-E
- **代码**：https://github.com/iHateTheWorld555/AuK-RouteDMD | **Demo**：https://route-dmd.github.io/

---
## [Joint Higher-Order Low-Rank Tensor Decompositions for Multichannel Acoustic System Compression](https://arxiv.org/abs/2611.07975)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-06
- **一句话贡献**：多通道房间冲激响应（RIR）按FIR滤波器表示样本量巨大（大厅可达数十万样点），存储与实时卷积代价高；已有的低秩压缩（截断SVD、GLRAM、单通道CPD）未利用同房间多位置RIR共享极点带来的通道间冗余。本文证明极零点（PZ）模型隐含张量化RIR的低秩CPD结构——早期反射为稀疏rank-1之和、晚期混响为由极点决定的模态因子CPD，并基于块项分解BTD提出两种联合压缩方案：SMCBTD与JMC
- **关键技术点**：VR/AR等场景需大量存储并实时卷积多位置RIR。既有方法或仅处理单通道张量化RIR，或将RIR矩阵化后用GLRAM联合压缩，均未系统利用"同房间RIR共极点（common-pole model）"导致的因子子空间相似性；而C-CPD类耦合分解要求某模式全部因子强制共享，过于刚性。
- **主要指标**：- 同压缩率C=0.8、D=4仿真远场：JMCBTD平均NM约−16 dB，优于GLRAM（−13 dB）3 dB、优于SMCBTD（−12 dB）4 dB - 关键对比（vs GLRAM，K_d=1）：SMARD增益约8–10 dB；SRIRACHA约5–8 dB；ChurchIR约10 dB -
- **代码**：暂无 | **Demo**：暂无

---
## [Walrus Technical Report](https://arxiv.org/abs/2611.13689)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-10
- **一句话贡献**：本文提出 Walrus，一个 8B 参数的统一语音与音频基础模型，覆盖 ASR（含语码转换、多说话人重叠）、AST/S2ST、TTS、情感识别、字幕生成与音频理解等 20+ 任务、100+ 语言。其主张不是新架构而是数据中心配方：backbone 完全沿用 Gemma 4 E4B，靠三阶段课程学习+任务/数据集双权重训练 600M+ 样本。Walrus 在 CS-FLEURS 达 7.23 CER
- **关键技术点**：现有 SpeechLLM 研究聚焦扩参数、改架构，数据配方很少被系统披露；而真正困难的能力（语码转换、重叠说话、娱乐域音频、推理式音频问答）恰是公共语料缺失的数据问题。此外各任务 token 预算悬殊（TTS/S2ST 输出远超 ASR），朴素混合会让生成任务主导损失、破坏识别核心能力。
- **主要指标**：- ASR：MLS 6.89 WER（先前最佳 8.20，降 1.31）；VoxPopuli 7.84 vs Gemma4 11.78；FLEURS 5.33（94.7% 词准，超 Qwen3-Omni-30B） - CS-ASR：CS-FLEURS read 7.23 CER vs 32.30（降
- **代码**：https://github.com/sony-speech/walrus | **Demo**：https://sony-speech.github.io/Walrus-Demo/

---
## [Granary-v2: Scalable Multilingual Speech Data Curation for Predictable and Controllable Model Outputs](https://arxiv.org/abs/2611.28248)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-24
- **一句话贡献**：面向指令可控的语音-语言模型，现有语料每条录音通常只有一份转录，模型无法从单条音频学会输出多种有效形态。Granary-v2基于NeMo Curator构建元数据、ASR标注、文本生成三条可复用管线，以"忠实口语转录"为公共源派生对齐的多目标，语言从25种扩到48种，处理约84.36万小时音频，译入英语约14.28万小时。质量过滤实验显示同预算下英语Transformer-TDT九基准平均WER从
- **关键技术点**：听写、语言学分析、语码转换、翻译等场景对同一录音输出约定不同，单一转录无法教会模型"按指令选择输出形态"，需要把音频与多个对齐目标及指令关联的可复现数据基础。
- **主要指标**：- 平均WER：高质量标签4.67% vs 全量4.91%；AMI-Cleaned 7.84% vs 8.72% - 吞吐：元数据23音频小时/GPU小时、ASR标注281、质量过滤10400小时/CPU节点小时 - 下游：Nemotron 3.5 Transcribe 7语4.62% WER、FL
- **代码**：https://github.com/NVIDIA-NeMo/Curator | **Demo**：https://huggingface.co/datasets/nvidia/Granary-v2

---
## [Reproducing the Speech Labels of Qwen3-Omni's Talker: Mimi in bf16, and a Last-Frame Pitfall](https://arxiv.org/abs/2611.32286)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-25
- **一句话贡献**：Qwen3-Omni的Talker以12.5Hz预测16个codebook生成语音，但其训练标签编码器未随模型发布，社区无法构造匹配标签做音色微调。本文用三路探针逆向识别该编码器：白盒岭回归证实Talker/MTP/Code2Wav的codebook嵌入逐层对应Mimi前16层（MTP R²=0.77–0.89），以13个码LM校准的Talker似然测试证明标签来自moshi包bf16权重的Mim
- **关键技术点**：社区已知Qwen3-Omni的码可被Mimi解码器解出并直接用Mimi造标签，但"能解码"不等于实现一致：权重是否微调、fp32还是低精度、moshi还是transformers移植、是否预处理均未知，而这些差异在codebook 1–4上分别改变12%（bf16）、15%（换库）、40%（16k带宽限）、67%（响度归一）的码，足以破坏微调对齐。
- **主要指标**：- Talker对moshi bf16标签的偏好：Λ=-1.212 nats/帧（剔除末帧），22种实现变体中唯一与校准模型排序一致者；transformers bf16仅-0.509 - 末帧能量跳变：未补齐中文+22.3 dB，补齐后-4.9 dB；噪声爆破末句比例49%/55%降至0%/0.3
- **代码**：https://github.com/elpsykongloo/qwen3-omni-talker-finetune | **Demo**：暂无

---
## [Lossless Re-Encoding of Vorbis and Opus Audio Files](https://arxiv.org/abs/2611.32641)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-25
- **一句话贡献**：Vorbis与Opus的熵编码（静态Huffman、固定概率表range coding）不随录音统计自适应，通用压缩器对此类码流仅省0.1-4.1%。本文提出Balrogg——首个Vorbis/Opus无损重压缩器：解析到熵编码阶段解出符号，用自适应上下文混合模型与以编解码器概率表为先验的模型重编码，解码可逐位还原原文件。默认设置下Vorbis音乐省16.2%、Vorbis语音省10.6%、Opu
- **关键技术点**：Vorbis用静态Huffman码编码码本条目，Opus的CELT层PVQ索引按均匀分布编码，均不利用单个录音的统计冗余；xz、zstd、ZPAQ、bzip3等通用压缩器直接压码流最多省4.1%，而OptiVorbis输出比特不同，不适用校验和/签名需不变的归档场景。
- **主要指标**：- Vorbis音乐压缩至83.8%（省16.2%），Vorbis语音89.4%，Opus语音94.6% - 关键对比：xz -9e同文件仅省0.5-3.1%，ZPAQ省0.4-4.1%，Balrogg至少多省5.4个百分点；OptiVorbis的2.6-5.8倍节省量且可继续压缩其输出 - 吞吐与
- **代码**：https://github.com/iczelia/balrogg | **Demo**：暂无

---
## [Where More Than Which: Distilling Tag-Contrastive Guidance for Non-Verbal Vocalizations](https://arxiv.org/abs/2611.35660)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-30
- **一句话贡献**：针对副语言发声生成中内联标签"插而不发"的类别失灵问题，论文诊断出VoxCPM2基线瓶颈不在位置而在类别实现：加标签后位置差距基本闭合，类别命中率仍落后真实录音约20个百分点。作者提出标签对比引导（TCG）并将其蒸馏进flow-matching训练目标，NV识别器下类别实现率从40.6%升至50.5%，音频LLM评审下从36.5%升至52.1%，CER/WER仅增0.9/0.3点，盲听中48%偏好
- **关键技术点**：NVVSpeech Challenge 2026中无系统NV准确度超过3/5，整体分数掩盖了位置与类别实现两个子问题。作者用同seed合成带/不带标签的孪生对发现：加标签后无NV比例从58%降至28%（接近真实录音25%），位置差距基本闭合，但类别实现仍差约20点；11种似然微调变体改善均不超5点——录音一旦NV开始，音频历史已揭示类别，teacher forcing损失对文本标签不再敏感。
- **主要指标**：- 类别实现率：识别器40.6%→50.5%、评审36.5%→52.1%（蒸馏vs基线），亦超TCG推理外的CCA、Guided-sample等对比训练 - 无上下文评审20.5%→37.9%；PCER 84.7→72.4；DNSMOS 3.04→3.09 - 词汇代价：CER 6.15→7.06、
- **代码**：暂无 | **Demo**：暂无

---
## [Concept-Based Adversarial Audio: Query-Free Attacks via CLAP Dependencies](https://arxiv.org/abs/2611.35515)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-11-30
- **一句话贡献**：本文针对对抗音频攻击普遍依赖目标模型梯度或查询接口、难以威胁真实黑盒部署系统的痛点，指出大量音频大模型（描述、检索、分类）复用同一批公开CLAP检查点这一共享供应链依赖，并提出完全免查询的攻击框架：仅用4个公开CLAP检查点构造集成，通过clapPGD波形扰动与ConceptAttack概念合成两类攻击，对从未接触过的下游系统实施bypass与trigger。在无任何目标反馈下，对与攻击方零参数共
- **关键技术点**：现有音频对抗研究默认攻击者可查询或白盒访问目标模型，而实际部署的音频AI无法触达。同时业界普遍直接复用MS-CLAP、LAION-CLAP等公开检查点作为冻结音频编码器，这一"公共权重依赖"攻击面此前从未被系统研究。
- **主要指标**：- 无目标ASR（ESC-50）：对微调Pengi达86.2%（clapPGD仅49.8%），对冻结AF1达88.0%，对零参数共享AF2达69.2%（clapPGD仅18.3%） - 描述质量（FENSE，AudioCaps）：AF1上0.471对0.280、AF2上0.339对0.205，目标A
- **代码**：暂无 | **Demo**：暂无

---
## [ProactiveAudioBench: Evaluating Condition-Driven Responses in Audio Streams](https://arxiv.org/abs/2611.41621)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-01
- **一句话贡献**：本文提出首个面向"条件驱动主动应答"能力的音频大模型评测基准ProactiveAudioBench，针对现有基准停留在离线问答、无法衡量模型能否在连续音频流中按监听规则在正确时机发声的空白。基准将"目标+通知规则+可选参考音频"的用户请求建模为带时间戳的有序回复序列，覆盖检测、跟踪、计数、匹配四类任务与声学/语音/音乐三域共22个子任务、1999条请求。对23个模型配置的评测显示最强模拟流式系统Q
- **关键技术点**：现有音频评测多为离线"听完再答"，隐含模型已具备应答能力；而主动监听要求模型在连续流中自主决定是否回复、何时回复、回复什么，缺乏同时度量时机、内容与规则遵循的基准，且目标缺席、易混淆干扰项等负例场景覆盖严重不足。
- **主要指标**：- Joint Event F1：模拟流式最佳Qwen3.5-Omni-Plus为44.41%，次优Gemini-3.1-Pro仅32.83%；原生流式最佳Qwen3.5-Omni-Plus Realtime仅13.76%，GPT Live 1为7.47% - 关键对比：原生流式较模拟流式最佳低30
- **代码**：暂无 | **Demo**：暂无

---
## [DStyle: Reference-Guided Transfer of Real-World Acoustic Conditions for Robust Speech Processing](https://arxiv.org/abs/2612.01480)

- **方向**：语音前端（鲁棒语音处理 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-02
- **一句话贡献**：针对真实部署中的领域失配问题——信号级仿真无法复现真实录音的复杂失真，而目标域实录缺少配对干净源与标签——DStyle提出参考引导的声学条件转移增广框架：以流匹配扩散Transformer为骨干，给定干净源语音与一段实录参考，生成保留语言内容与说话人身份、同时复现参考中噪声、混响、通道着色与编解码失真的新语音。仅用200小时Emilia合成三元组训练即可零样本适配新环境，VoiceBank-DEM
- **关键技术点**：传统鲁棒性训练依赖RIR卷积、加噪等信号仿真，无法复现真实录音中纠缠的通道着色、编解码与非线性伪影；直接用实录监督又因缺少干净配对与任务标签而不可行。核心瓶颈是如何把有标签源语料的监督转移给目标域、同时保留其真实声学风格。
- **主要指标**：- 保真度（平均FD-VGG/PANNs/PaSST）：VoiceBank-DEMAND上0.92/2.31/95.51 vs基线UNA-GAN 3.60/6.00/477.28；CHiME-4上3.19/9.49/209.71 vs 5.08/15.52/492.53；CHiME-7上1.21/1
- **代码**：暂无 | **Demo**：暂无

---
## [Optio-Audio-Jev: An Open, Truly Unified Interface for Audio Decisions](https://arxiv.org/abs/2612.04027)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-03
- **一句话贡献**：语音判别式（System One）音频决策模型普遍依赖固定尺寸的输出头，如Qwen-Audio-Jev的选择头仅支持64个选项，超出训练容量后精度骤降。本文提出Optio统一读出接口：每个选项后内联[OPT]标记，用决策状态与各选项状态做缩放点积再softmax打分，使选择题、是非题、评分三类任务与选项数量完全解耦。在Qwen2-Audio-7B与Qwen3-Omni-30B-A3B上，域内精度追
- **关键技术点**：现有System One音频模型为每种决策类型设独立固定尺寸线性头（选择64×d、是否1×d、评分10×d），选项数超过头容量时精度断崖式下跌，更换量表或增加类别都必须重训。
- **主要指标**：- ESC-50 50选项：Optio 90.4%/85.7% vs Jev固定头21.8%/23.9%（Qwen2-Audio/Qwen3-Omni）；219选项仍达80.6%/72.7%，固定头>64即无法作答 - 域内选择题：Optio 81.9% vs Jev 81.1%，ECE 6.1 v
- **代码**：https://github.com/idiap/optio-audio-jev | **Demo**：暂无

---
## [Long-Form Joint Speech and Gesture Synthesis from Text with Diffusion Forcing](https://arxiv.org/abs/2612.05689)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-04
- **一句话贡献**：KTH团队提出Mahjong，首个从文本直接联合生成长段落语音音频与3D手势的框架，解决现有SDG/TTSG方法只能生成短片段、分块续写易漂移且不连续的问题。方案为统一流匹配模型：Ph-DiT预测音素时长，MM-DiT以三段式Diffusion Forcing噪声调度实现稳定的逐块自回归生成，并可用约5秒参考数据克隆音色与手势风格。BEAT2上FGD达0.138（Gelina为2.833、Dual
- **关键技术点**：SDG与TTSG均以短片段为目标，分块续写易累积漂移、段间跳变；尚无工作实现文本驱动的长时程语音+3D手势联合生成。
- **主要指标**：- FGD：0.138（conti），对比TTSG基线Gelina 2.833、DualTrack 6.889，及最优SDG SemanticGesticulator 0.473 - 语音：WER 3.07、NISQA 4.637、SpkSim 0.692（真值2.45/4.411/0.720） -
- **代码**：暂无 | **Demo**：https://yansen0508.github.io/Mahjong-project-page/

---
## [2D Learned Speech Compression with Content-Adaptive Time-Frequency Modeling](https://arxiv.org/abs/2612.04940)

- **方向**：语音前端（学习编码 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-04
- **一句话贡献**：现有神经音频编解码器普遍按一维时序潜变量建模，频率只是随表示变化的维度，切换采样率往往要调整帧率、下采样率甚至重训。本文提出CA2D，把复数STFT时频平面当作二维空间场（对数幅度+实部+虚部三通道），复用学习图像压缩工具箱，并引入内容自适应Mamba序列化、全似然可靠熵跳过与比特流合并。单个69M模型原生覆盖16/24/48kHz，约800bps即超越BigCodec（159M，1040bps）
- **关键技术点**：SoundStream/EnCodec/BigCodec等RVQ方法沿时间轴组织潜变量序列，采样率变化难以原生迁移；ECC类方法在masked-likelihood训练下码率不稳定；CompressAI式多路算术编码流带来显著固定开销，在1kbps级系统中占比可观。
- **主要指标**：- PESQ（16kHz）：约0.5kbps达2.2、约1kbps达2.6；相对DAC锚点PESQ口径码率降81.37%、ViSQOL-S口径降75.66%；832bps的F0指标已胜过约3.6倍码率的DAC - 48kHz：978bps达ViSQOL-A 4.154、2fmodel 52.91，全
- **代码**：暂无 | **Demo**：暂无

---
## [Mocktail2Vec: Speech Pretraining Without Isolated Sources](https://arxiv.org/abs/2612.09175)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-08
- **一句话贡献**：现有语音SSL预训练依赖干净单说话人数据，Cocktail HuBERT/SepRQ等分离式预训练仍需以单人录音作为教师目标，无法用于真实实录。本文提出Mocktail2Vec：在data2vec 2.0框架下，将两路多人混合相加后经mask送入学生模型，EMA教师则分别编码两路混合；学生解码出K=5条残差流，经帧级分组搜索重构教师表征，从而在从未见过隔离声源的条件下学到具备分离能力的多流表征。仅
- **关键技术点**：主流语音SSL在干净单人语音上预训练，多说话人场景表征退化；Cocktail HuBERT、SepRQ虽合成混合，却以单人录音作为参考目标，真实数据无法提供；MixIT无需干净参考但面向波形分离而非上下文化表征。需要一种仅凭混合语音即可学习分离感知表征的预训练范式。
- **主要指标**：- SUPERB冻结编码器：DER 1.89%（MS 1.59%，SepRQ为2.08%），SI-SDRi 11.16dB，PESQ 2.58，STOI 94.0% - TS-SUPERB：PSE SI-SDRi 12.74dB、PVAD mAP 97.66%、TS-ASR greedy WER 1
- **代码**：暂无 | **Demo**：暂无

---
## [Conversation FM: Tuning into Any Conversation in Acoustic Spaces](https://arxiv.org/abs/2612.12241)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-09
- **一句话贡献**：针对单一车内声学空间中多路并发对话"想听哪段听哪段"的难题，本文提出仅靠一个四麦克风阵列即可把任意对话分离成独立流的系统。前端用座位置条件联合分离网络将音频拆为5个座位流加1个残差流，后端由微调的Qwen3-0.6B对交错时间戳转录做对话级分组，无需锚定说话人即可处理变长群体、电话与对话切换。约2.5小时真实车内对话上，2-4人同时说话的WER从超90%降至7.8-16.1%，分组正确率达85.4
- **关键技术点**：传统分离/聚类话者日志需预知说话人数或锚定目标人，难以应对并发对话、中途加入退出与电话等动态场景；仅依赖发言时序先验的方法在串扰泄漏与ASR错误下性能大幅退化。
- **主要指标**：- 分离WER（2-4人）：7.8-16.1%（混合信号基线>90%） - 活跃座位exact-match：96.3%（仪表台）/99.0%（车顶），SI-SDRi 14.3/18.5 dB - 分组全对话正确率：82.5%/85.4%，对话数准确率90.4%/90.0% - 关键对比：分离优于DS
- **代码**：暂无 | **Demo**：https://youtu.be/2xAdnHCugEQ

---
## [Xing-Audio Technical Report](https://arxiv.org/abs/2612.14389)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：Xing-Audio是星尘AGI实验室与中国电信联合发布的开放语音全栈系统，针对中文方言资源覆盖不均、非语言发声信息丢失与语音表达能力难以评估三大瓶颈，基于模块化分布式数据流水线产出196.5万小时结构化语音资源（覆盖普通话、英语及10个方言组），并发布DialectASR、NVVASR、UniFE等专用模型与ASR 4.0、TTS服务栈，配套TELEVAL、GSREval、REAL-Judge评
- **关键技术点**：语音技术正从识别合成转向上下文理解与表达交互，但日常语音携带方言、副语言、声学环境等超越词汇的信息，传统CER类指标无法刻画；中文场景还面临方言数据稀缺与普通话-方言混杂的双重挑战，缺乏可靠评估使模型难以闭环迭代。
- **主要指标**：- DialectASR平均CER：GigaSpeechBench 24.85%、WenetSpeech 12.52%，较FireRedASR2S-AED（25.60/13.68）相对降8.5%（WenetSpeech）；DialectLID在ChinaVoices达84.92%，较FireRedL
- **代码**：https://github.com/XingChen-AGI/Xing-Audio-DataPipeline 等5仓库 | **Demo**：暂无

---
## [Decoupled Dual-Consumer Manifold Distillation: Accelerating Frozen Hierarchical Speech Models](https://arxiv.org/abs/2612.13983)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：层级 RVQ 语音大模型（Qwen3-Omni Talker、Sesame CSM-1B）每帧需 Q−1 步串行深度解码，该循环占 CUDA graph 延迟的 65%–82%，单帧 71–82ms 超出 80ms 实时预算；而直接截断深度在闭环中崩溃（K=4 greedy 误差 26%、50% 不出 EOS）。本文提出 DCMD-Bridge：不动任何预训练权重，为自回归骨干与波形解码器各挂一个
- **关键技术点**：串行深度循环是层级 speech model 的硬件瓶颈，朴素截断因闭环曝光偏差而失败；现有方案各有盲区：codec 重合成只补波形侧、各向同性 L2 桥在浅深度（K=2/K=4/K=8）严重退化、LoRA 改骨干权重且仍需额外波形桥。
- **主要指标**：- Qwen3-Omni K=4：UTMOS 4.195（原生 4.269）、AVG ERR 3.80%（原生 3.33%）、EOS 100%，1.87×/融合 2.1×–2.8× - 对比最强 L2 基线 Std-NoSkip MLP：K=4 UTMOS +0.18（4.195 vs 4.019）
- **代码**：https://github.com/tangdoou/DCMD-Bridge | **Demo**：https://huggingface.co/tangdoou/DCMD-Bridge

---
## [Learning Acoustic Scene Decomposition](https://arxiv.org/abs/2612.17263)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：本文提出统一"逆声学"问题：从单条多源混响录音同时恢复每个声源的干声、其对应的房间冲激响应与环境噪声。宾大团队提出扩散/流匹配框架 ASCEND，推理时以已知声学前向模型重渲染当前估计，用重构失配梯度引导采样（CGS），并用全局-局部交替注意力的条件 DiT 建模源-RIR 对。在自建基准 IA-SoundSpaces/IA-Treble 上，EDT 误差由最优基线 105ms 降至 56.6ms
- **关键技术点**：现有工作把去混响场景拆成 RIR 估计、源分离、去混响三个孤立子任务且基本限于单源：前馈预测模型无法施加重构一致性，带一致性约束的生成式方法只用无条件先验、依赖单源或多麦克风阵列假设，尚无从单条多源混合联合分解全部隐因子的方法。
- **主要指标**：- EDT（IA-SoundSpaces）：56.6ms，最优基线 TF-GridNet+Rec-RIR 为 105ms（降 48.4ms） - T60 相对误差：6.37%（基线 8.71%）；C50：1.01dB（基线 1.83dB） - PESQi：0.741（TF-GridNet+STORM
- **代码**：暂无 | **Demo**：暂无

---
## [Fish Audio Realtime1-Mini Technical Report](https://arxiv.org/abs/2612.21664)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-15
- **一句话贡献**：Fish Audio 发布 Realtime1-Mini，为其全双工语音客服智能体背后的语音输入-文本输出推理模型，旨在解决级联 ASR 丢失音频信息、双向音频编码器无法满足实时低延迟的痛点。它将预训练非因果编码器改造为因果流式编码器，接入 35B-A3B 混合线性注意力 MoE 语言模型 Thinker，经中训练、两阶段 SFT 与三阶段 RL（末阶段在含打断的噪声模拟通话上以单一结果奖励训练）
- **关键技术点**：ASR 级联会丢失转录遗漏的信息，听错一个号码即可毁掉整通电话；而现有音频大模型编码器多需观察未来帧（整句或数秒分块），必须等语音结束或随音频到达重复编码，难以支撑持续倾听、随时被打断的全双工实时交互。
- **主要指标**：- AA S2S 指数 84.9：23 系统第 5、大厂旗舰实时系统第 3（落后 Gemini 4 Live High 86.6 达 1.7 分、Grok Voice 3.0 85.5 达 0.6 分） - Big Bench Audio 99.7（对比表最高，超 Gemini 4 Live 1.8
- **代码**：https://github.com/fishaudio/fish-realtime | **Demo**：https://fish.audio

---
## [Fish Audio Automatic Turn Detection Technical Report](https://arxiv.org/abs/2612.21921)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-15
- **一句话贡献**：Fish Audio 发布开源权重多语流式轮次检测器 ATD，解决现有 VAD 与转写分类方法无法依据语义、韵律与对话上下文决定何时说话、等待或让出话轮的问题。ATD 由 0.6B 因果音频编码器与 4B 混合语言模型骨干组成，以 320ms 分块读取用户音频与助手状态 token，单次非自回归前向输出 8 类轮次 token，支持可撤销的投机回复草拟、backchannel 与打断区分及第三方声
- **关键技术点**：Silero VAD 类固定静音端点法只能在打断停顿与延迟应答间二选一；转写分类丢韵律且绑定 ASR；Smart Turn 仍受 VAD 停顿门控；端到端全双工模型替换整条管线，缺少只读流式音频、与 ASR/TTS 解耦的模块化轮次决策组件。
- **主要指标**：- end-of-turn F1 92.5%（较 raw argmax +5.7pp），backchannel 92.3%，eager end 90.7% - FDB v1.5 打断 Respond 0.81、非打断 Resume 0.86~0.95；GPT-Realtime 2.1 third-p
- **代码**：https://github.com/fishaudio/fish-realtime | **Demo**：https://fish.ai

---
## [LISTEN: A General Listwise Speech Reward Model with Test-Time Position Debiasing](https://arxiv.org/abs/2612.20609)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-15
- **一句话贡献**：针对语音质量评估中现有点对点/成对判分的局部视角、输入基数固定与位置偏置三大缺陷，提出 LISTEN——基于 Qwen2.5-Omni 的列表式（listwise）语音质量奖励模型，输入文本 prompt 与任意数量（1-8 条）候选语音，一次输出可解释分析、逐条打分与全局排序。方法融合三要素：列表式判分、混合基数 SFT 加异构监督 GRPO（低基数用人标、高基数用 Gemini-3-Pro 教
- **关键技术点**：TTS 的 WER/SpkSim 已趋饱和，瓶颈转向韵律、情感、自然度等高阶表现力评估。MOS 预测器（UTMOS、NISQA 等）只回传不可解释标量；专有多模态 LLM 昂贵、封闭且不可训练；现有专用语音奖励模型（SpeechJudge、WavReward、SQ-LLM）局限于 pointwise/pairwise，输入基数在设计期固定，且对候选顺序敏感，独立成对比较无法保证全局排序传递性。更现实的是，listwise 人标极难获取，专家标注几乎全是成对形式。
- **主要指标**：- 分数一致性：LISTEN-General SFT+GRPO w/TPD 达 Pearson 0.397、ICC 0.397，与人类评分者一致性上限仅差 0.025。 - 排序一致性：无 TPD 时 Spearman 0.317，较 Gemini-3-Pro listwise（0.217）提升 4
- **代码**：承诺将 TTS GRPO 配方合入 ms-swift 开源，扩展版见 https://doi.org/10.5281/zenodo.25115395 | **Demo**：暂无

---
## [Hearing Notes, Missing Melodies: Why Frontier Audio Models Need Relational Pitch Geometry](https://arxiv.org/abs/2612.25128)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-15
- **一句话贡献**：音频大模型能命名单个音符，却在音程、和弦、旋律轮廓等相对音高关系上系统性失败：GPT-6.3 Astra判断音高方向达85.0%，但音程题仅13.3%，大三和弦识别率为0%。作者指出瓶颈是结构性的——音频token缺乏对数频率平移对称性。为此提出Pitch-RoPE旁路：仅36M参数、零额外上下文token，融合音高旋转编码、三阶chroma双谱与问题条件门控。在Qwen2.5-Omni-7B上将
- **关键技术点**：前沿音频模型（Qwen-3.5 Omni Plus单音命名91.6%）与微调后的Qwen2.5-Omni-7B（12项相对任务仅36.3%）均无法泛化相对音高推理，根因在于移调不变性缺失（大/小三和弦共享同一组两两音程{3,4,7}）、模型依赖绝对音高减法捷径，以及同一音频在不同问题下需选择性调用音高流以免干扰语音与音色。
- **主要指标**：- PitchBench相对音高（12任务）：51.9%±2.5，vs同数据SFT 36.3%（+15.6） - PitchBench和声（4任务）：53.5%±4.4，vs SFT 23.2%（+30.3） - 官方音程题D6：92.2%，vs GPT-6.3 Astra 13.3%（+78.9）
- **代码**：https://github.com/Haochen-Luo/pitch-rope | **Demo**：https://haochen-luo.github.io/pitch-rope

---
## [OMNIVIA Technical Report](https://arxiv.org/abs/2612.45296)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-29
- **一句话贡献**：针对俄语实时全双工语音对话中"边听边说、附和与插话区分、响应时机"三大难题，OMNIVIA 提出模块化 Thinker+Talker 串联架构：外部 LLM（Thinker）负责内容生成，约 3B 的 Talker 以 80ms 步长同步完成流式识别、语音合成与 8 类对话状态控制。配套自然对话标注与合成全双工两条数据管线，并用帧级奖励 GRPO 强化对话动态。在自建的俄语 Full-Duplex
- **关键技术点**：半双工轮替系统无法处理重叠语音：附和误判为插话会打断自身输出，响应过早截断用户、过晚则延迟增大。现有全双工模型将内容与话轮控制耦合在同一 LLM 内，难以替换语言模型且缺乏俄语资源与低算力部署方案。
- **主要指标**：- 平均回合得分：4.48/5（适宜及时 4.61、指令遵循 4.35、安全 1.99/2） - 平均响应延迟：1.00s；漏请求率 0.21%；83.06% 情形在用户说完后才开口 - 音质：NISQA 3.44，UTMOSv2 1.74；INT8 相对 BF16 无统计显著差异 - RL 消融：
- **代码**：https://github.com/ai-forever/russian-omni-duplex | **Demo**：https://mlrnd.ru/?technology=omnivia

---
## [Diagnosing and Mitigating the Intonation Bottleneck in Semantic Audio Tokens](https://arxiv.org/abs/2612.42612)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-29
- **一句话贡献**：针对语义音频token在离散化后超音段信息丢失的问题（Mimi第一码本5类核调探测仅37.23%，远低于连续表征85.20%），本文提出Hybrid MCST：在语义量化器前插入identity初始化残差适配器，用"调型相似与说话人相似相冲突"的受控三元组，联合连续域与软量化对比损失及帧级内容保持损失，仅训练3.3万–13.2万参数而不重训骨干。硬语义token5类调型准确率升至66.85%（Mi
- **关键技术点**：论文通过逐层logistic探针诊断发现，语调信息的丢失发生在"量化瞬间"而非编码阶段：Mimi连续latent的5类调型探测为73.68%，经语义码本CB0量化后骤降至37.23%；SpeechTokenizer RVQ-1前为77.69%、量化后仅40.04%。原因是大量连续向量映射到同一码字，区域内的语调差异在硬token中变得不可访问，而现有方法缺乏不重训codec的轻量修复手段。
- **主要指标**：- 5类核调（Mimi CB0）：37.23%→66.85%（+29.62，95%CI 22.39–36.83），比监督微调基线高19.31个百分点 - 5类核调（SpeechTokenizer RVQ-1）：45.95%→66.04%（+20.09）；8类19.63%→44.74%；重音59.66
- **代码**：暂无 | **Demo**：暂无

---
## [NAJD: A Parameter-Efficient End-to-End Speech-to-Speech Assistant for Gulf Arabic with a Focus on Najdi](https://arxiv.org/abs/2612.46332)

- **方向**：语音大模型 | **子方向**：Other | **评分**：8/10 | **日期**：2026-12-30
- **一句话贡献**：面向海湾阿拉伯语纳季迪方言，发布的 LFM3-Audio-2B 音频大模型 CER 高达 64.0%，且不存在公开的方言口语助手语料。本文冻结主干，提出"听—答—说"三阶段参数高效适配框架：冻结阿拉伯语自监督编码器加轻量适配器负责听，双 LoRA 负责答与说，MaskGIT 式音频头负责说。仅训练 24.14M 参数（约主干 1.4%）即将听懂 CER 降至 7.7%，语音输出 CER 3.5%，
- **关键技术点**：纳季迪方言缺乏口语对话数据，通用音频 LLM 几乎无法理解该方言，主流 ASR 亦表现不佳；现有语音到语音端到端方案依赖大规模数据与全量微调，难以迁移到低资源方言场景。
- **主要指标**：- 听懂 CER：7.7%（基线 64.0%），仅次于 Jais-ASR 6.9%，优于 Cohere 8.7%、Qwen3-ASR 9.8%、Whisper large-v3 11.7% - 语音合成 CER：3.5%；人工清晰度 3.72/5、方言口音 3.55/5 - 端到端口语正确率：26.
- **代码**：暂无 | **Demo**：暂无

---
## [Speech Entrainment in Multi-Party Conversations with a Digital Agent](https://arxiv.org/abs/2607.22939)

- **方向**：语音前端 | **子方向**：Other | **评分**：8/10 | **日期**：—
- **一句话贡献**：已有广泛观察表明参与对话的个人倾向于调整说话风格以匹配对方。但之前大多数工作集中在人类之间的双人交互。本文研究一种新设置：人类群体和数字代理之间的多方交互。研究发现个体在局部上与其他人entrain，但全局entrainment以及与代理的entrainment有限且依赖于队列。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Monaural Continuous-Radius Regional Speech Extraction with Cross-Radius Consistency Learning](https://arxiv.org/abs/2610.11507)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Self-Supervised Speech Representations for Cross-Speaker Dysarthria Detection During Awake Craniotomy](https://arxiv.org/abs/2610.11825)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Think Acoustically, Speak Expressively: Zero-Resource Agent-Driven Synthesis for Controllable Speech Dialogue](https://arxiv.org/abs/2612.21454)

- **方向**： | **子方向**：Other | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Distance-Selective Auditory Augmentation on Wireless Hearables](https://arxiv.org/abs/2612.22680)

- **方向**：不同距离说话人的问题，面向噪声多人场景的目标听取。 | **子方向**：Other | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Adaptive Perturbation Selection for Contrastive Audio Decoding](https://arxiv.org/abs/2607.00247)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-06-30
- **一句话贡献**：大音频语言模型(LALMs)常通过语言先验覆盖声学证据产生幻觉。虽然对比解码(CD)提供无需训练的缓解方法，但现有方法依赖mask或noise等粗粒度扰动，结构化音频转换未被探索。本文通过评估多样化针对性音频扰动库并自适应为每个任务和样本选择最优negative branch来探索这一设计空间。首先改进先前VCD等方法，然后提出自适应扰动选择策略。
- **关键技术点**：对比音频解码框架，包含扰动库和自适应选择器。
- **主要指标**：在多种音频语言模型任务上减少语言先验覆盖声学证据的问题，提升生成质量。
- **代码**：暂无 | **Demo**：暂无

---
## [ProPS: Prompted Profile Synthesis for Natural Language-Conditioned Speaker Embedding Distributions](https://arxiv.org/abs/2607.05276)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-06
- **一句话贡献**：说话人嵌入(x-vector)广泛应用于表示说话人身份和相关属性，但现有嵌入提取器是描述性的而非生成性的：它们将观测语音片段映射到x-vector，再用于下游应用。ProPS提出提示画像合成框架，可根据自然语言提示(如"三十多岁男性操印度口音")生成说话人嵌入分布。ProPS将人类撰写的画像描述转换为句子嵌入，使用在大规模数据集上训练的混合密度网络预测x-vector空间中的高斯混合模型。模型通过
- **关键技术点**：ProPS包含三个核心组件：(1)提示编码器：将自然语言画像描述转换为句子嵌入；(2)混合密度网络(MDN)：基于提示嵌入预测x-vector空间中的GMM参数(均值、方差、混合系数)；(3)x-vector提取器：用于评估的预训练说话人嵌入模型。
- **主要指标**：负对数似然(NLL)评估分布质量，属性分类准确率评估生成x-vector的属性保留度。实验证明ProPS能生成保留年龄、性别、口音、韵律特征的x-vector。 **应用场景** TTS(文本到语音)、VC(声音转换)的可控说话人画像合成。 ### ⭐ 评分：7/10 ProPS将生成式AI方法引入
- **代码**：暂无 | **Demo**：暂无

---
## [TriA Pipeline: A Large-Scale Automatic Audio Annotation Pipeline For Audio Classification In Specific Scenarios](https://arxiv.org/abs/2607.06179)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：大多数场景（如家庭环境）缺乏标注数据。提出TriA Pipeline，自动将各种场景音频转换为带音频事件标注的高质量训练数据。构建了TriA数据集，涵盖431个音频类、超过2130小时。划分先验知识引导的TriA_GK子集进行家庭音频分类任务对比实验。手动标注数据结合TriA_GK相比仅用手动标注数据，平均相对提升准确率3.97%，Macro-F1 3.35%。
- **关键技术点**：TriA Pipeline：自动音频标注流程，将原始音频转换为带标注的训练数据。
- **主要指标**：TriA_GK带来平均3.97%准确率相对提升，3.35% Macro-F1相对提升。
- **代码**：https://github.com/huanxian/TriA | **Demo**：暂无

---
## [Determinantal point process sampling for bioacoustic active learning](https://arxiv.org/abs/2607.06063)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：生态声学监测产生大量音频数据，主动学习可减少标注工作量同时高效训练可靠生物多样性分类器。提出CARE-DPP，一种批主动学习获取方法，结合类别平衡的预测不确定性与嵌入空间新颖性，DPP目标选择高质量非冗余获取批次。不确定性-新颖性平衡随标注预算退火：早期强调几何覆盖，后期越来越多利用分类器不确定性。评估在BirdSet HSN、POW、UHH和ATBFL上，Macro mAP的AULC达0.50 
- **关键技术点**：CARE-DPP：类别平衡不确定性 + 嵌入空间新颖性 + DPP批次选择。
- **主要指标**：Macro mAP的AULC达0.50 vs CoreSet基线0.46。
- **代码**：暂无 | **Demo**：暂无

---
## [Few-Shot Class-Incremental Audio Classification Using Pseudo-Incrementally Trained Embedding Learner and Continually Updated Stochastic Classifier](https://arxiv.org/abs/2607.05953)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：少样本类别增量音频分类（FCAC）需要逐步识别增量类（少标签样本）同时记忆基类。模型需兼具高稳定性（记忆基类）和强可塑性（适应增量类）。设计解耦为两个独立模块：嵌入学习器（残差卷积网络骨干）和随机分类器（每类由均值和方差向量组成的分布）。基会话训练后，嵌入学习器不再更新以记忆基类知识，通过伪增量训练策略保持增量类表示能力；随机分类器在每个增量会话更新以适应新类。在FSC-89、NSynth-100
- **关键技术点**：嵌入学习器（冻结）+ 随机分类器（持续更新）。伪增量训练策略保持嵌入学习器的表示能力。
- **主要指标**：准确率超越比较方法，计算复杂度低于大多数比较方法。
- **代码**：https://github.com/vinceasvp/PITEL-CUSC | **Demo**：暂无

---
## [InfluMatch: Frontier-Quality KOL Search at 4B-Model Cost](https://arxiv.org/abs/2607.05968)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：KOL（关键意见领袖）匹配当前依赖关键词搜索（丢失语义）或提示前沿LLM处理每个候选（准确但慢且贵）。提出InfluMatch，低成本三阶段级联——检索→重排→推理——完全基于小规模开源模型：密集检索返回50候选，4B逐点评分重排器对每个候选打分取前10，4B推理器按 rubric 评估短名单。端到端在11-query、50-KOL标签集上达94.1% P@5，匹配前沿模型Kimi-K2.6（91
- **关键技术点**：三阶段级联：密集检索 + 4B逐点重排 + 4B推理评分。
- **主要指标**：94.1% P@5匹配Kimi-K2.6（91.8%），约35倍更少输出token，约20秒/A100。
- **代码**：暂无 | **Demo**：暂无

---
## [When Does Tool Use Increase the Expressive Power of Finite-Precision Recurrent Models?](https://arxiv.org/abs/2607.06155)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：现代序列模型作为代理部署时将token生成与外部工具调用交错。本文给出工具访问何时增加计算表达性的精确架构级描述。将任何固定有限精度循环序列模型（包括B位内部状态的有限精度SSM）建模为通过有限命令/观察接口与oracle交互的确定性有限状态控制器。结果形成尖锐二分法：有限状态工具本质上不增加表达能力；单个最小无限状态工具（图灵机磁带）使系统图灵完备；一阶层有限精度选择性仿射SSM控制器（含二元o
- **关键技术点**：有限精度循环序列模型 + 工具oracle接口。
- **主要指标**：揭示EQ_n需要2^n状态但带工具的单常规模控制器可模拟，指数级分离。
- **代码**：暂无 | **Demo**：暂无

---
## [Local Multimodal Music Alignment from Global Supervision](https://arxiv.org/abs/2607.10023)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-10
- **一句话贡献**：理解音乐需要理解数据模态之间的局部对应关系，例如表演音频中的时间如何映射到乐谱图像中的位置。然而，获取这类局部对应的监督信号很困难——实践中通常只有更粗粒度的全局监督（如配对的音频和图像片段）。本文提出FuSiLi（Fused Sinkhorn-Localized Similarity），一种用于多模态对比学习的相似度分数，通过基于Sinkhorn的软对齐直接在局部图像块和音频帧特征上操作。
- **关键技术点**：微调预训练的CLIP图像编码器和CLAP音频编码器。使用ViT图像编码器和LAION-CLAP HTSAT音频编码器。
- **主要指标**：在局部对齐任务上，FuSiLi达到30% top-1准确率，相比全局基线的16%几乎翻倍。点&检索任务上，I2A方向提升超过10倍（13.91% vs 1.33%）。全局检索保持竞争力（PDMX上MRR约0.83-0.86）。
- **代码**：https://github.com/irmakbky/fusili | **Demo**：https://irmakbky.github.io/fusili/

---
## [Hybrid Continual Learning for Low-Resource Australian Aboriginal Language Identification](https://arxiv.org/abs/2607.11946)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-11
- **一句话贡献**：本文针对濒危澳大利亚原住民语言（AAL）的语言识别问题提出混合持续学习方法。极端数据稀缺限制模型性能，从高资源语言迁移学习存在灾难性遗忘问题。提出两种混合持续学习方法：Replay Augmented Elastic Weight Consolidation和Constraint Guided Knowledge Distillation。
- **关键技术点**：基于预训练语音模型（如wav2vec2）的语言识别系统。
- **主要指标**：提出的方法优于简单微调和现有CL基线，在多AAL适应和高资源语言保持两方面同时提升。
- **代码**：https://github.com/PraviMyl/AAL | **Demo**：暂无

---
## [Qwen-Audio-VAE Technical Report](https://arxiv.org/abs/2607.11738)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-13
- **一句话贡献**：Qwen-Audio-VAE是一套低比特率、快速编码的连续音频自编码器，专为可扩展的通用音频生成设计。核心原则是音频VAE不仅要以高保真度重建多样化音频，还要产生足够紧凑的潜在表示以支持大规模文本到音频训练。模型结合因果编码器-解码器、窗口Transformer块和多判别器训练，在重建质量和压缩率之间取得良好平衡。
- **关键技术点**：因果编码器-解码器结合窗口Transformer块，多判别器训练。训练于500万小时多域音频。
- **主要指标**：跨不同音频域泛化良好，编码32分钟音频仅需541ms，实现高效率。
- **代码**：暂无 | **Demo**：暂无

---
## [Synchronized Three-Dimensional Vocal-Tract Motion for Speech Synchronization via Joint-Embedding Predictive Architecture Alignment](https://arxiv.org/abs/2607.11772)

- **方向**：语音前端（语音合成） | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-13
- **一句话贡献**：现代神经语音系统可以生成可理解的波形，但通常隐藏了产生声音的物理语音产生状态。相反，生物力学声带模型暴露了发音结构、接触行为、气流路由和几何约束，但直接物理波形合成不如现代神经声码器鲁棒。本文提出一种JEPA风格表示和RL/CEM轨迹选择循环，将发音动作与声学载体和物理可信度约束对齐。评估包含12个3D录制覆盖24个最小对刺激。在24词集上，载体获得良好ASR结果（8.33% WER，4.17% 
- **关键技术点**：JEPA风格表示学习结合生物力学声带模型，时频对齐发音动作与声学载体。
- **主要指标**：ASR WER 8.33%，CER 4.17%，显示良好的可理解性。UTMOS 3.174，平均JEPA分数0.864， timbre-guard分数0.947。发音动作与声学载体的同步精度验证。
- **代码**：暂无 | **Demo**：暂无

---
## [Semantic Sampling via Learnable Observation Front Ends](https://arxiv.org/abs/2607.11260)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-13
- **一句话贡献**：采样决定了重建系统可用信息的形式。传统低速率采样直接从原始波形形成有限维观测，采样规则主要由带宽、稀疏性或固定信号级结构指导。然而，对于语音等声学信号，重建相关信息通常通过内容相关的谱时结构而非仅通过波形样本表达。本研究提出通过可学习观测前端的语义采样。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：在相同观测预算下，语义采样前端提供比固定低速率采样和基于预定低速率波形的神经恢复方法更信息丰富的观测。波形保真度、谱一致性和感知质量的改善表明可学习前端在相同观测预算下保留了更多有用信息。
- **代码**：暂无 | **Demo**：暂无

---
## [Self-supervised Speech Comparison for L2 Phone, Rhythm, and Intonation Scoring](https://arxiv.org/abs/2607.13721)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-15
- **一句话贡献**：L2语音评估传统上专注于音素评估，留下韵律和语调等超音段特征的评分未被探索。此外，评估方法通常需要带标签的L2语音数据进行训练，使它们难以应用于低资源环境。本研究探索DTW过WavLM自监督表示是否可提供无需文本的框架来评估英语和日语L2语音的音素准确度、韵律和语调。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：音素评分超过人类一致性，韵律评分接近人类水平，语调评分在某些任务上仍较温和。
- **代码**：暂无 | **Demo**：暂无

---
## [SceneBind: Binding What and Where Across Vision, Audio and Language](https://arxiv.org/abs/2607.15265)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-16
- **一句话贡献**：现有全模态编码器在实例级语义方面表现出色，但通常缺乏显式的空间结构。SceneBind通过将每个场景表示为结合全局语义嵌入与对象中心语义-空间槽的语义-空间实体来解决这一差距。该表示显式捕捉对象级语义、空间属性和不确定性。
- **关键技术点**：语义-空间实体表示，结合全局语义嵌入与对象中心语义-空间槽。
- **主要指标**：实现最先进的场景和空间检索，同时支持强零样本迁移到下游任务如音频-视觉定位。
- **代码**：暂无 | **Demo**：https://scenebind.github.io/

---
## [Layer-Wise Decision Fusion for Fake Audio Detection Using XLS-R](https://arxiv.org/abs/2607.20023)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-22
- **一句话贡献**：近期伪造音频检测方法利用大型语音模型获取稳健语音表示。这些模型通常非常深，提供多层表示。然而，现有工作通常仅依赖单层表示或特征融合提取 utterance 级表示进行决策，存在信息利用不足和特征崩溃风险。本文提出新型层-wise决策融合方法，在每层决策后进行融合，在In-the-Wild数据集上实现最佳跨数据集性能（EER 6.90%）。
- **关键技术点**：基于XLS-R的深度模型，多层表示决策融合。
- **主要指标**：EER 6.90%，跨数据集性能最佳。
- **代码**：暂无 | **Demo**：暂无

---
## [Music-JEPA: Learning a World Model of Sound from Action](https://arxiv.org/abs/2607.22000)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-24
- **一句话贡献**：联合嵌入预测架构（JEPA）已成为通过预测潜在表示来学习世界模型的新范式。本文提出Music-JEPA，将音乐建模为动作条件系统：音频作为状态，钢琴卷作为乐器动作。给定当前音频状态和动作，模型预测未来音频状态，模拟人类通过交互学习音乐声音的方式。
- **关键技术点**：使用Vision Transformer (ViT) backbone编码状态和动作表示。状态编码器使用12层Transformer，动作编码器使用8层。状态和动作预测器均为6层Transformer。模型参数量约19M。
- **主要指标**：在beat tracking任务上，Music-JEPA的F1为0.6208（70ms容差）和0.6599（100ms容差），优于AO-JEPA和MERT。在composer identification上，Top-3准确率70.45%，Top-5准确率87.34%。在key recognition
- **代码**：即将发布 | **Demo**：https://zzwaang.github.io/music-jepa-demo/

---
## [CODA: Cascaded Online Discontinuity-Aware Alignment for Real-Time Image-Based Score Following](https://arxiv.org/abs/2607.21899)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-24
- **一句话贡献**：实时乐谱跟踪从乐谱图像仍然具有挑战性，因为模型必须在严格延迟约束下处理流式音频同时解决高度重复的视觉模式。本文提出CODA，据我们所知是第一个解决这两个缺口的实时乐谱跟踪系统。CODA明确利用乐谱的级联结构：首先选择活动系统，然后选择活动系统内的活动小节，最后选择所选小节内的活动音符。
- **关键技术点**：因果Mamba音频编码器+共享CNN视觉主干+三个级联阶段（系统选择，小节选择、音符定位）+带学习时间先验的Beam Search。
- **主要指标**：在Setting I上，CODA在≤0.10s阈值下达0.914，而CYOLO-SB为0.837。小节准确率从0.890提升至0.975。在Setting II上，达0.743 vs 0.630。跳转恢复上，重复子集1s系统恢复率0.78，随机子集0.64。
- **代码**：https://github.com/ValleyC/CODA | **Demo**：暂无

---
## [Unfolded Recursive Expectation-Maximization Neural Network for Speaker Tracking](https://arxiv.org/abs/2607.26575)

- **方向**：说话人跟踪 | **子方向**：Other | **评分**：7/10 | **日期**：2026-07-29
- **一句话贡献**：提出深度展开的递归EM（REM）网络用于在轻度混响环境中鲁棒跟踪单个移动说话人。与依赖固定步长衰减 schedules的传统REM算法不同，架构通过将迭代过程展开为可微分层来学习自适应更新策略。引入Step Size Network，利用Feature-wise Linear Modulation (FiLM)和Positional Encoding (PE)根据时序上下文和收敛状态动态调整递归权
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 无混响（T60=0）：RMSE 0.25m vs CREM基线0.28-1.44m - 混响（T60=0.3s）：RMSE 0.55m vs CREM基线0.74-0.86m - learned γ_t在无混响时收敛到~0.25，在混响时降低到0.02-0.1
- **代码**：暂无 | **Demo**：暂无

---
## [Explicit and Stable Pseudospectral Time-Domain Method for Föppl-von Kármán Equations](https://arxiv.org/abs/2608.06139)

- **方向**：声学模拟 | **子方向**：Other | **评分**：7/10 | **日期**：2026-08-06
- **一句话贡献**：模态合成是乐器动力学模拟的常用技术，但Föppl-von Kármán板方程的非线性项导致模态域中四阶张量计算代价极高（O(N_x^4)）。本文提出伪谱时域方法：在空域网格上计算乘积项（O(N_x^2 log N_x)），在模态域中精确计算空间导数，通过离散正弦/余弦变换施简支边界条件，并利用标量辅助变量技术实现显式稳定时间积分。数值实验在44.1kHz采样率下验证了能量守恒到机器精度，且漂移调控
- **关键技术点**：Föppl-von Kármán板方程的非线性耦合由四阶张量描述，纯模态方法需要评估O(M_x^4)个耦合项，在GPU上才能实现实时。现有数值方法（Kirby & Yosibash）使用隐式迭代方案，计算效率低。
- **主要指标**：- 能量误差：保持在机器精度2.2×10⁻¹⁶量级，无长期漂移 - 漂移调控：SAV+控制项将相对漂移从~10⁻³降至~10⁻⁵（两个数量级） - 大板（ϰ=8）：1027个模态，首次激励模式下能量精确守恒 - 小板（ϰ=60）：127个模态，不同激励幅度下呈现从线性→pitch glide→宽带噪
- **代码**：https://github.com/victorzheleznov/fa2026 | **Demo**：https://victorzheleznov.github.io/fa2026

---
## [Structured Phonological Representations for Audio-Articulatory rtMRI Speech Classification](https://arxiv.org/abs/2608.09767)

- **方向**：语音大模型（语音前端） | **子方向**：Other | **评分**：7/10 | **日期**：2026-08-10
- **一句话贡献**：实时 MRI 可以观察语音中的声道发音，但将这些发音模式映射到音系类别仍具挑战性。该工作研究 PhonoQ（一个训练识别结构音系特征的音频模型）是否为音频-发音建模提供有用信息。从 PhonoQ 的 Conformer 模块提取表示（其训练受方式、位置、发声、元音特征监督），使用发音轮廓与同步音频特征结合，对比 WavLM-large 和 HuBERT-large 基线。在未见语音和未见说话人设置
- **关键技术点**：rtMRI 提供了高时间分辨率（~80fps）的声道发音观测，但发音数据维度高、标注困难，映射到音系类别需要有效的特征表示。
- **主要指标**：- PhonoQ 特征改善音系目标 macro-F1（方式、位置、发声、元音高度、前后位置） - 改善 39 音素细粒度分类 - 仅轮廓推理：音频教师监督比仅轮廓训练有适度增益 - 后验分析：可解释的舌拍 /t/、/t/-/r/ 后缩、鼻音同化模式
- **代码**：暂无 | **Demo**：暂无

---
## [Multi-Task Learning for Non-Canonical Phoneme Recognition via Articulatory Feature Decomposition](https://arxiv.org/abs/2608.22273)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-08-25
- **一句话贡献**：针对病理/非标准语音中系统性的发音偏差与临床标注数据稀缺，本文将音素识别从"原子类别分类"重构为发音特征维度（manner/place/voicing/height 等）的多任务预测，提出基于 WavLM 的分层多任务（HMTL）架构，通过 cross-attention 融合发音特征表示后经 BiLSTM 与 CTC 输出音素序列。结合 Momentum Pseudo-Labeling 半监督与
- **关键技术点**：病理/非标准语音（如运动言语障碍、儿童言语失用）音素识别 PER 高达 42%-69%。现有模型在健康语音上训练，会把非标准发音"自动纠正"为最近的规范音素；且把音素当作原子标签无法刻画"部分特征保留、部分偏离"的系统性错误结构。病理语音标注稀缺且标注者间一致性差，故用 L2-ARCTIC 口音语音作为病理发音的代理。
- **主要指标**：- PER：HMTL+CA+Aug+MPL 13.47%，最强基线 WavLM+Aug+MPL 14.46%，外部 MV_multi-MT_seq 14.13% - 错误结构：voicing 错误 -10.1%、height -5.65%、backness -5.83%、roundedness -4
- **代码**：暂无 | **Demo**：暂无

---
## [LipsAM: Lipschitz-continuous Neural Networks for Convergent Plug-and-Play Audio Signal Recovery](https://arxiv.org/abs/2608.23038)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-08-25
- **一句话贡献**：传统语音 DNN 将复数 STFT 的幅度与相位分开处理，由于 sign 函数在零点不连续，此类网络即使幅度部分 Lipschitz 连续，整体也必然不连续，无法纳入现有 Lipschitz 理论框架。本文推导了幅度修正器（AM）满足 Lipschitz 连续性的充要条件（定义 LipsAM），并给出 LipsAM-E、LipsAM-M（时频掩蔽）两类可证连续的架构及 Lipschitz 常数紧凑
- **关键技术点**：现有 Lipschitz 网络构造（谱归一化、正则化、结构法）均针对实值图像网络；而语音常用的复数谱网络通过幅度映射加 sign(z) 分离处理幅度相位，sign(z) 在 z=0 处不连续，导致即使幅度映射本身 Lipschitz 连续，整体映射仍非 Lipschitz。这阻碍了基于 Lipschitz 条件的 PnP 收敛保证在语音中的应用。
- **主要指标**：- SI-SNR（1200次迭代后）：无约束 ReM-AM 最高，CoReM-LipsAM 因 Lipschitz 约束性能下降，但仍优于软阈值基线 - 收敛残差 Δx[k]：ReM-AM 不下降（不收敛），CoReM-LipsAM 降至约 10⁻¹² - Lipschitz 界验证：N=2 时数值
- **代码**：暂无 | **Demo**：暂无

---
## [VoiceMem: Streaming Dual-Brain Memory for Real-Time Interaction](https://arxiv.org/abs/2608.26005)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-08-27
- **一句话贡献**：面向实时语音交互中语音大模型（SLM）缺乏记忆的痛点，本文提出 VoiceMem"双脑流式记忆"架构，将短时工作记忆与长期记忆结合，构建了完整的记忆感知 SLM 训练、评估与部署流水线。实验显示其在记忆准确性、情感个性化与实时性上均有显著优势，为实时语音交互提供了实用的记忆基础。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Multirate State Space Models for End-to-End Processing of Pulse Density Modulated Speech Signals](https://arxiv.org/abs/2608.28472)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-08-28
- **一句话贡献**：针对低功耗常开边缘设备上的SSM语音处理依赖PCM、且PDM转PCM需低通滤波与抽取带来高昂硬件开销的问题，本文提出一种仅用16kHz PCM训练、即可天然泛化到任意采样率PDM数据的端到端语音处理架构。其核心是使用FouT/LegT初始化的SSM编码层，利用其连续时间参数化特性把PCM与PDM输入映射为调制方式与采样率无关的SSM系数表示，并借助连续时间记忆窗在不做抗混叠的情况下对系数序列进行大
- **关键技术点**：PDM MEMS麦克风兼具噪声鲁棒、低成本与可变采样率（多档位）省电优点，但现有算法都要求先做PDM转PCM（级联滤波+抽取），给资源受限硬件带来开销。已有两条绕开路径均不理想：一是用CNN把滤波与抽取融合为一个输入模块，二是端到端直接喂PDM进DNN。二者共同缺陷是必须在高达2MHz级别的PDM采样率下训练，序列过长导致训练耗时且内存占用大；同时只在单一采样率上训练，无法泛化到其他OSR。其可行性依据在于：PCM与PDM在PCM奈奎斯特频率（8kHz）以下共享完全相同频谱内容。
- **主要指标**：- KWS最优：LegT（H=128, theta=8ms）在2MHz PDM测试集上准确率93.72%，优于最佳FouT（H=512, theta=32ms）的93.44%。 - KWS抽取：2MHz PDM下输出速率降至31.25Hz（抽取65,536倍），所有抽取因子下准确率下降<10%。 -
- **代码**：https://github.com/NECOTIS/ssm-speech-processing.git | **Demo**：暂无

---
## [Exploring the Design Space of Representation Learning for Audio Transformations](https://arxiv.org/abs/2608.28127)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-08-28
- **一句话贡献**：现有神经音频表示学习主要面向内容类任务（如检索、分类），其表征在处理类任务上能力有限；且处理感知表征究竟应编码"与源内容解耦的处理本身"还是"保留内容的处理后音频"，学界缺乏共识。本文提出统一框架，以处理一致性、描述对齐、前向预测等变三类目标在受控设置下穷举组合对比，系统揭示各目标的相对优势与交互效应；框架同时产出变换嵌入与处理后音频嵌入，二者职责互补——距离度量型任务偏好前者，探针型任务偏好后者
- **关键技术点**：既要回答"处理感知表征应捕获什么"这一表征设计问题，又要解决"模型、数据、评测各异导致无法归因行为差异"的对比公平性问题。现有方法各自隐式承诺单一表征范式，缺乏在统一条件下的系统比较。
- **主要指标**：- 检索任务：全局最优配置由变换嵌入取得 - 探针评测：处理后音频嵌入更优 - 风格迁移：完整方案相对既有基线取得一致收益 - 消融对比：三类目标全部启用优于任意子集组合
- **代码**：暂无 | **Demo**：暂无

---
## [VAANI Noise Event Dataset: A curated spontaneous speech dataset annotated with timestamps for noise events](https://arxiv.org/abs/2609.02474)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-02
- **一句话贡献**：现有音效语料要么面向通用音频标记，要么面向纯净语音分离，缺少叠加在自发性真实语音上、带时间戳的强噪声标注。VAANI Noise Event Dataset 基于 Project VAANI 在印度自发性语音现场录音，为背景噪声事件添加精确起止时间戳，构成七类语义分类法（动物、交通、婴儿/儿童、音乐、信号/报警、家电、非言语人声）。数据集含 72,756 段语音（122.17 小时、38,541 
- **关键技术点**：真实印度场景中语音与车辆、动物、婴儿等非平稳背景噪声共存，噪声起止与语音的重叠关系直接决定识别误差与增强质量。现有语料要么合成混合（WHAM!、DESED 合成子集）、仅帧/片段级弱标签（AVA-Speech、FSD50K、AudioSet）、或无噪声标注（CHiME-6）；iNoise 与 Kathbath-Noisy 虽面向印度，却分别缺少语音与噪声事件标注。
- **主要指标**：- 总规模：72,756 段 / 122.17 小时 / 38,541 位说话人 - 覆盖率：58 门语言、30 个邦、162 个地区（Hindi 占 83.9 小时为主） - 噪声事件：106,892 个时间戳事件，72,746 段含事件标注 - 质量层级：verified 11,111 段/21
- **代码**：暂无 | **Demo**：暂无

---
## [X-Pred MeanFlow for Streaming Token-to-Mel Speech Decoding](https://arxiv.org/abs/2609.12728)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-11
- **一句话贡献**：近期基于离散token的语音生成进展凸显了在流式与对话场景中高效token转波形合成的重要性。流匹配声学解码器能实现高质量的token转mel生成，但其迭代采样需要多次神经函数评估（NFE），限制了低延迟语音合成。MeanFlow通过建模时间区间内的平均速度来减少采样预算，但在极少步数下保持高音质仍具挑战。为此本文提出X-Pred MeanFlow，一种少步流式token转mel解码器，用mel空
- **关键技术点**：LLM式TTS逐步转向在离散语音表示上进行序列建模，token转声学解码直接决定感知质量、每包计算量与流式能力。条件流匹配能高质量生成但迭代采样开销大（多次NFE），在流式合成中每包须在固定播放间隔内完成，而MeanFlow虽能用平均速度减少采样步数，但极少数步下高保真token转mel生成仍难；同时全局自注意力导致流式成本随句长增长。
- **主要指标**：- 评估用100句未见说话人句子，指标UTMOS/WER/SIM（SEED-TTS官方工具）。少步质量（CFG=0）：Small X-Pred 2-NFE UTMOS 3.189/SIM 0.661/WER 6.89%，3-NFE 3.310/0.670/6.28%，10-NFE 3.464/0.6
- **代码**：暂无 | **Demo**：https://renxiaming.github.io/xpred-meanflow-stream-demo/

---
## [Building a Production Greek-English Speech Recognizer](https://arxiv.org/abs/2609.13498)

- **方向**：语音大模型（ASR） | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-11
- **一句话贡献**：本文报告为希腊语与英语混合语音构建商业级双语ASR系统Sophea的多月工程实践。系统需同时通过九项生产门禁：四个希腊语和三英语WER上限、95%语种识别下限、非语音零幻觉。在23次训练迭代后发现关键负结果：希腊噪音门禁需约1500步密集噪音暴露，而英语LID门禁最多容忍250步，两区间相差约6倍且永不重叠，单一模型无法全部通过。最终交付模型家族加路由服务层与解码端修复，集成系统Sophea AS
- **关键技术点**：希腊语音频多来自电话线、嘈杂会议室而非录音棚，且单句内希腊英混合切换，数据稀缺。固定容量双语模型面临"多语言诅咒"，其竞争本质是声学邻域而非语言数据量：加835小时纯净英语保护无济于事，而577小时噪声重叠会议英语即保住指标。
- **主要指标**：- 希腊语脏环境WER：K1单模型25.88（首次单served模型破≤26门禁） - 希腊码转换WER：三模型投票23.84 vs 单模型59.74 - 重叠语音WER：53.35降到37.87（相对降29%） - K1七清洗集平均WER：4.35；LibriSpeech test-clean 1
- **代码**：暂无 | **Demo**：https://huggingface.co/spaces/KIEFERSA/sophea-asr-k1-docs

---
## [FRAUDSkill: Structured Frozen-Weight Skill Optimization for Audio Anti-Fraud Detection](https://arxiv.org/abs/2609.18766)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：面向电话反诈的音频大模型部署须遵循"服务场景识别→欺诈判定→条件欺诈类型分类"的三级闭集决策协议，现有微调与提示方法把任务规则烧进权重或手工提示，难以随欺诈模式与标签政策演进。本文提出 FRAUDSkill：完全冻结 Qwen2-Audio-7B-Instruct，仅优化外部技能程序、路由策略与决策规则，并配合闭集标签投影、路由规范化与验证集拟合的多路选择器。在 TeleAntiFraud 上 M
- **关键技术点**：反欺诈是闭集链式决策：场景、欺诈、类型三路由互相条件依赖，上游非法输出会传导污染整条决策链。微调将标签约束隐式编码进权重、政策一变即需重训；提示法灵活但无法保证输出合法与跨路由一致。
- **主要指标**：- Macro-F1：73.50%（加权 F1：79.40%，Acc：78.72%，联合准确率：58.87%，非法输出率：1.94%） - 关键对比：较共享冻结基线 41.54% 提升 +31.96pp；优于 SkillOpt（37.67%）与 EvoSkill（39.07%），高于 SFT 参考 
- **代码**：https://anonymous.4open.science/r/FRAUDSKILL-114514 | **Demo**：暂无

---
## [Multi-Teacher Distillation for Cross-Domain Streaming Electrolaryngeal Speech Encoding](https://arxiv.org/abs/2609.18686)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：针对自监督语音表征在电喉（EL）病理域 zero-shot 性能差、EL 微调又会灾难性遗忘健康域、且基础模型过大无法端侧实时的问题，提出三阶段渐进式多教师蒸馏框架训练轻量流式内容编码器：先由冻结 mHuBERT 教师给出健康域离散音素聚类目标，再引入 EL 微调 ASR 教师的连续瓶颈特征回归，最后用 Whisper 引导的 DTW 路径做跨域对齐。最优 Mel-Conformer（21.9M）
- **关键技术点**：全喉切除患者依赖电喉发声，信号机械单调且常被设备噪声淹没。SSL 基础模型在海量健康语音上预训练，zero-shot 迁移到 EL 严重域失配；EL 微调又损害健康域表征，且 300M+ 参数非因果架构无法低延迟流式部署。
- **主要指标**：- EL WER：21.2%、EL CER：8.3%；HE WER：17.2%、CER：3.9% - 关键对比：较最强 zero-shot SSL 基线 WavLM-large（EL WER 39.3%）绝对降 18.1 点、约 46% 相对改善；距 EL 教师直接 CTC 解码（16.6%）仍受因
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond EER: Multi-Dimensional Evaluation of Information Leakage in Speaker De-Identification](https://arxiv.org/abs/2609.18673)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：说话人去标识化（SDID）系统的隐私评估通常退化为单一指标——说话人验证 EER，忽略了软生物特征推断、嵌入级重识别与模板结构相似等关键泄露通道。本文提出五维整体评估框架：EER、软生物特征泄露分数（SBLS）、CMC 检索重识别、CCA/Procrustes 嵌入子空间对齐、WER 与语义相似度。在 IARPA ARTS 的 5 个 SDID 系统、约 347 万验证试次上证明各指标捕获独立的泄
- **关键技术点**：现有 SDID 评估以说话人验证 EER 为中心（VoicePrivacy 范式），但 EER 只度量一对一比对抵抗性，无法反映攻击者从匿名语音恢复性别、年龄、口音，或在嵌入库中检索原始说话人、从匿名表示线性预测原始表示的能力，威胁不可链接性与不可逆性；且隐私必须与可用性联合量化。
- **主要指标**：- oaoa EER：PHORTRESS 49.79% 最优，SHADOW 45.40%，VOXLET 仅 27.75% - SBLS（性别+年龄）：PHORTRESS 0.920 > 基线 0.877 > VOXLET 0.728 > RASP 0.617 > SHADOW 0.593（原始语音 
- **代码**：暂无 | **Demo**：暂无

---
## [PersianVox: A Prosody-Aware Approach for Speech Dataset Generation from In-the-Wild Data](https://arxiv.org/abs/2609.19324)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对低资源语言缺少大规模高保真语音数据、现成 in-the-wild 流水线用单模型 ASR 加静音 VAD 切分导致转写错误与韵律截断的问题，提出全自动数据生成流水线 PersianVox。核心是韵律感知切分（声学轮次检测+目标时长动态合并）与无真值的 dual-ASR 一致性过滤。最终从 6180 小时原始音频产出 2408.67 小时、625192 句、3248 说话人的当前最大开源波斯语数
- **关键技术点**：零样本 TTS 受限于数据规模与质量：对齐法需逐字稿难扩展，Emilia/AutoPrep 类流水线依赖强 ASR 且用静音阈值切分，产生大量句中截断短句、破坏长程韵律；DNSMOS 在波斯语上泛化差不可靠。
- **主要指标**：- TTS 合成 WER：2.1；CER：0.3；说话人 SECS：79.8 - 合成 MOS（SCOREQ）：4.27（参考真值 4.31） - SQA 相关性 PLCC/SRCC：SCOREQ 0.6658/0.6271，较最强基线 DNSMOS（0.5590/0.5182）提升约 0.107 
- **代码**：https://huggingface.co/datasets/saeedzou/persianvox | **Demo**：https://saeedzou.github.io/persianvox-demo

---
## [Model-Agnostic and Language-Agnostic Voice Pipeline Improvement for the Agriculture Domain](https://arxiv.org/abs/2609.20504)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对小农户田间录音（廉价手机、农机噪声、旁帮说话人、密集成语农业词）下通用 ASR 转写差、且错误集中在改变语义的核心词的问题，提出包裹零改动 ASR 的五模块流水线：信号特征门控的 DeepFilterNet3 增强、说话人分离与目标人选择、可替换 ASR、加权农词词典规则修复、质量门控。在 Hindi/Telugu/Odia 人工标注语料上，完整流水线对三个云端 ASR 降低相对 WER 16
- **关键技术点**：通用 ASR 在低信噪比、多说话人、语言混合的田间音频上严重劣化，且 WER 对内容词与功能词一视同仁，无法暴露作物/农药/剂量类词错误改变提问的危险；微调 ASR 与端到端多模态路线分别受限于标注不可靠、成本与可测性。
- **主要指标**：- 全语料相对 WER 降幅：Gemini −22.8%（0.439→0.339）、Sarvam −19.3%、Azure −16%、端侧 IndicConformer −4.9% - 多说话人相对降幅：云端 −32%～−42%、端侧约 −16% - 分离 DER：微调 segmenter 0.21
- **代码**：https://github.com/aakashdg/agri-voice-pipeline | **Demo**：https://huggingface.co/spaces/DigiGreen/farmerchat-voice-pipeline-demo

---
## [A Deep Neural Network for Predicting Continuous Human EEG Across the Auditory Pathway in Response to Sound](https://arxiv.org/abs/2609.20595)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：人类听觉计算模型通常只针对单一通路阶段或范式，难以跨神经时间尺度整合发现。本文提出人脑听觉电生理"基础模型"：完全因果的编码器—解码器网络，将双耳原始声波形端到端映射为高采样率连续 EEG，在 92 名被试、约 250 小时数据（纯音、语音、音乐）上训练。固定权重、零微调下，模型重现了 pABR 的刺激率/频率效应、自然语音皮层下与皮层 TRF 以及双耳交互成分（BIC 潜伏期 6.40 ms）；
- **关键技术点**：传统手工听觉模型只覆盖单阶段单时间尺度，难以扩展至多神经发生器；已有数据驱动模型要么只瞄准单一通路环节、依赖动物侵入式记录，要么建模行为而非脑响应。
- **主要指标**：- pABR 模型—人类总均值 Pearson 相关：0.604–0.944（500 Hz–8 kHz） - 皮层下/皮层语音 TRF 相关：0.39–0.93；率—幅曲线相关 ≥0.961 - 预测 BIC 潜伏期 6.40 ms（文献规范 5.58–6.90 ms 内）；幅值超规范但 Crawf
- **代码**：暂无 | **Demo**：暂无

---
## [Online Algorithms for Independent Low-Rank Matrix Analysis and Rank-Constrained Spatial Covariance Matrix Estimation Based on Maximum Weighted Likelihood Estimation](https://arxiv.org/abs/2609.21180)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：扩散噪声下的实时多通道目标语音提取问题：此前块批式B-RCSCME假设批内空间特性平稳，说话人移动时性能骤降。本文将最大加权似然估计（MWLE）引入NSR-ILRMA与RCSCME，推导逐帧在线更新算法，并配套稳定化与加速技巧。仿真实验（JVS语音+DEMAND噪声+镜像法混响，T60约346毫秒）与东京大学实测录音中，所提O-RCSCME在全部六种噪声条件下SDR/SIR改善均优于O-IVA、O
- **关键技术点**：离线最先进的RCSCME类方法（ILRMA/NSR-ILRMA前端加秩约束空间协方差估计后端）在扩散噪声下提取精度最高，但整流程难以在STFT移位长度内完成；已有块批实现B-RCSCME依赖批内空间平稳假设，且RCSCME初始化含 Moore-Penrose 伪逆等高开销矩阵运算，无法跟踪目标说话人移动。
- **主要指标**：- 平稳仿真：O-RCSCME六种噪声下SDR/SIR全面领先四个基线；与潜在离线上界Potential差距小于1分贝SDR - 在线NSR-ILRMA单评：比块批B-NSR-ILRMA后期SDR改善高约2分贝 - 消融：Online-Online组合最优；在线RCSCME比块批版每帧最大处理时间少
- **代码**：暂无 | **Demo**：暂无

---
## [All I Hear is Noise: Investigating Clever Hans Effects in Clinical Speech Datasets](https://arxiv.org/abs/2609.21080)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：既有发现在 Pitt 语料上仅用静默段即达到 Alzheimer 检测近 100% 准确率，引发对临床语音数据集捷径学习的担忧。本文对五个主流健康语音语料（DAIC-WoZ 抑郁、TORGO 构音障碍、Neurovoz 与 MDVR-KCL 帕金森、UCLASS 口吃）系统审计：对比仅首秒音频、VAD 非语音静默段、全音频在 eGeMAPS、Compare16、wav2vec 2.0 三种表征及原
- **关键技术点**：临床语音语料采集条件异质（麦克风、环境、预处理流程不一），诊断标签可能与非临床因素产生虚假相关，模型借此捷径即可获得高分；除 Pitt 外该现象是否跨语料普遍存在尚不清楚。
- **主要指标**：- TORGO：全音频 F1 0.72-0.87，静默段 0.82-0.90，去噪首秒 0.91（文献基线 0.98） - UCLASS：全音频 0.76-0.85，静默段最高 0.89，场地推断 F1 0.89 - DAIC-WoZ：首秒/全音频/静默三种条件几乎无差（0.66-0.75） - 仅
- **代码**：暂无 | **Demo**：暂无

---
## [I'll Keep an Ear Out: Teaching AudioLLMs Proactive Audio Assistance](https://arxiv.org/abs/2609.21183)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：现有AudioLLM只能被动应答查询，无法持续监听并在恰当时机主动提醒。本文提出"主动音频辅助"新任务，面向听障用户可穿戴场景，设计模型无关的ISM范式：在LLM解码词表中嵌入特殊token实现四状态主动决策。基于Qwen2-Audio-7B训练后，ESC-50上打断F1达99.6%、去重召回100%；零样本迁移Epic-Sounds取得最高打断F1 67.5，流式平均延迟3.5秒。
- **关键技术点**：传统声音感知系统按固定类别持续报警，不含用户意图与交互历史，导致同一持续事件反复提示造成"通知疲劳"。主动辅助要求模型仅凭一条watch-out意图，对流式音频逐步因果判断何时打断、何时静默，且须满足实时延迟约束。
- **主要指标**：- ESC-50：打断F1 99.6%、打断精确率99.4%、S2去重召回100%、R_I1 99.8%；reactive分类准确率94.7%，与PANN持平、逼近AST 95.7%；零样本基线S2召回仅0.2%（肯定偏置）、reactive SFT的S2仅10.1% - Epic-Sounds零样
- **代码**：暂无 | **Demo**：暂无

---
## [Reusing Latent Speech Representations for Query-Conditioned Topic Localization in Transcripts](https://arxiv.org/abs/2609.21844)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：针对语音长转录输入下游 NLP 系统低效且含大量无关上下文的问题，本文研究"查询条件化主题定位"：给定主题标题作查询，预测转录中最佳对应句子跨度。方法将冻结的 Whisper large-v3 顶层编码器状态按句子对齐区间池化为句级声学表示，与文本句嵌入门控融合后输入 VSLNet 与 QMSum-Pointer 两类定位头。Euronews 上 VSLNet 的 EM 从 45.26 升至 69
- **关键技术点**：长转录直接输入检索、问答与摘要管线时注意力开销随长度二次增长且易"丢失中间信息"，而固定窗口切分与查询无关的主题分段均无法对齐用户信息需求。现有跨度定位以文本/视觉为主，弃用了停顿、韵律、说话人与场景切换等可标示主题边界的声学线索，而这些线索天然存在于语音链路必经的 ASR 编码器内部状态中。
- **主要指标**：- EM 与 R@1（IoU≥0.7/0.5/0.3）：VSLNet 在 Euronews 上 T+A 达 EM 69.11、R@1@0.5 79.66，YTSeg 达 EM 20.56、R@1@0.5 48.63，双数据集双定位头均最优。 - 与文本-only 基线差值：Euronews EM +
- **代码**：https://github.com/steffrs/speech-topic-localization | **Demo**：暂无

---
## [Per-Aetiology Contrastive Severity Embeddings with Phonological Pseudo-Labelling for Multilingual Dysarthric Speech](https://arxiv.org/abs/2609.21789)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：多病因构音障碍严重度系统常把所有病因混入单一标签空间，本文首次在架构、配方、评测全对齐条件下检验该"混合假设"：同一 HuBERT-base 骨干与三阶段对比训练，分别训练 CP、PD、ALS 病因专属模型与混合基线，并用免训练音系 d-prime 伪标签扩充少数严重度类。说话人不相交、泄漏过滤的留出测试上，分病因模型全面胜出：CP macro F1 0.829 对 0.676（相对 +22.6%
- **关键技术点**：CP、PD、ALS 的临床量表数值语义不可互换，音系退化模式亦不同：PD 少动型晚期才丢辅音对比，CP 痉挛型早期即崩解 stridency 与发音方式对比。SpICE 等大模型隐含假设严重度是跨病因单一可学习构念，从未受控验证。
- **主要指标**：- CP：macro F1 0.829（准确率 88.5%）对混合 0.676，差 +0.153（+22.6%） - PD：0.715 对 0.511（+40.0%）；ALS：0.788 对 0.596（+32.3%），mild/moderate/severe 逐类同升 - 伪标签消融：CP 纯临床
- **代码**：暂无（录用后开源） | **Demo**：暂无

---
## [Partial Accent-Control Editing in Frozen Speech Representations for Accent Conversion](https://arxiv.org/abs/2609.22031)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：口音转换系统多依赖训练生成器，转换强度在推理时不可控。本文提出 PACE：一种免生成器训练的口音转换框架，在冻结 WavLM 第6层1024维表征上做局部编辑——先用非平衡最优传输估计目标口音参考并沿口音预测子空间加性更新源特征，再在目标口音参考库上 top-k 检索并按权重 γ 受控融合。在 L2-ARCTIC 5000 对跨口音协议下，默认工作点口音分类器准确率 39.0%（DART 28.2
- **关键技术点**：口音转换需在保留语言内容与说话人属性的同时使语音贴近目标口音。现有方法以训练好的生成模型为主，口音修改强度由模型或条件输入固化，推理时无法调节，难以量化"口音强度—源保持"的折中。
- **主要指标**：- 默认 PACE：WER 16.0%、CER 8.3%、STOI 0.802、SECS 0.583、准确率 39.0% - γ 从 0.3 到 0.7：准确率 10.6%→39.0%，WER 12.9%→16.0%，SECS 0.770→0.583 - 关键对比：较最强基线 DART 准确率 +1
- **代码**：暂无 | **Demo**：暂无

---
## [Qwen-Audio-Agent Technical Report](https://arxiv.org/abs/2609.25195)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：全双工语音Agent需在任务执行期间保持对话连贯：用户常在搜索进行中修改请求、在交易过程中补充约束，打断语音不应隐式取消任务，任务完成也需等待合适时机交付结果。本文提出Qwen-Audio-Agent，一个前台-后台异步协调运行时（harness）：Frontend Agent维持全双工对话，经spawn_thinking委托Backend Agent在独立上下文执行多步任务，Orchestrat
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 任务成功率：91.04%（混合执行），较全委托80.60%高10.44pp、较直接调用72.39%高18.65pp，并超最强基线文本后端直连90.30%达0.74pp - 工具F1：0.962（音频方案最高，文本基线0.963） - 参数准确率：95.2%，全配置最高 - 回复质量：97.8（仅
- **代码**：https://github.com/QwenAudio/qwen-audio-agent | **Demo**：暂无

---
## [Spoken Language Models that Think Aloud](https://arxiv.org/abs/2609.26488)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：思维链推理显著提升了语言模型能力，但语音模型若沿用串行"先想后说"范式，复杂问题会产生十余秒无masked静默，破坏实时对话节奏。本文在Thinker-Talker架构下提出异步想-说双stream框架：主推理stream在后台进行文本演绎，轻量think-aloud stream根据用户输入与演化的推理状态生成短句进度反馈，运行时由动态平衡策略协调两stream，检测到静默则增补语音、答案就绪则
- **关键技术点**：现有推理型语音模型先生成完整文本推理链再合成语音，推理耗时完全暴露为用户可听静默（实测12.82秒），导致系统显得无响应、话轮断裂；而通用填充语只能掩盖开头一小段，且不提供任务相关信息，难以覆盖长推理区间。
- **主要指标**：- 无masked静默时长Lsil：串行CoT基线12.82s → 完整模型0.36s（40 tok/s），缩减约97% - 表达计算开销Loh：无动态平衡策略时19.92s → 完整模型4.34s - Spoken-MQA准确率：本模型91.6（单步）/83.6（多步），平均87.6 vs 串行C
- **代码**：暂无 ｜ Demo：暂无 | **Demo**：暂无

---
## [Beyond Short Segments : Expanding Speaker Embeddings with Vector Archives](https://arxiv.org/abs/2609.25007)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：针对 SOTA 说话人验证（SV）系统在短语音上性能急剧退化的问题，本文提出 VAM-ECAPA。其核心是 TVAMSP 模块：将信息稀缺的短语音帧级特征映射到一组可学习的"向量档案"（Vector Archive，长语音特征空间的规范化原型库），无需额外推理输入即可恢复缺失的说话人判别信息。在 VoxCeleb1 的 1 秒测试段上，EER 由基线 18.437% 降至 8.334%，相对错误率
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/slp-lab-research/vam_ecapa | **Demo**：暂无

---
## [Narrowband Voice Communication Using Streaming Neural Compression](https://arxiv.org/abs/2609.25379)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：TinyCall 是马里兰大学提出的面向边缘设备的轻量流式神经语音编解码器，码率低至 2.3 kbps，目标在 ESP32 级 MCU 与树莓派上实时运行，服务应急信标、穿戴设备等带宽受限场景。其以 RFSQ 残差有限标量量化替代 RVQ，消除码本最近邻搜索，把量化开销降到实时预算内；以伪前瞻解码与解码器输入缓存将因果训练的 iSTFT 声码器转换为严格流式推理，仅引入一帧 20 ms 算法延迟。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Perception-Inspired Bayesian Causal Fusion for Audiovisual Source Localization](https://arxiv.org/abs/2609.36441)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-09-30
- **一句话贡献**：多模态融合只有在模态共享同一因果来源时才有益；声源被遮挡或位于视野外时，视觉通道与目标条件独立，盲目融合只会污染估计。本文将"是否融合"的决策建模为贝叶斯因果推断，借鉴人类多感知最优观察者模型（Körding 等），在冻结的音频与视觉模型之上实现即插即用的因果门控层，用于声事件定位与检测（SELD）。模型先对可见候选物体推断共因后验，再按该后验对精度加权融合进行门控。实验显示无条件融合使方向误差翻
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：未开源（依赖公开的 DCASE2025 SELD 基线 checkpoints、DCASE2024 ngcc-seld 模型与 Grounding DINO） | **Demo**：无

---
## [Voice Anonymization Made Simple: Training-Free Anonymization with Projected Classifier-Free Guidance](https://arxiv.org/abs/2610.08276)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-07
- **一句话贡献**：针对语音匿名化普遍依赖专门训练的问题，本文提出基于预训练流匹配语音转换系统 Seed-VC v2 的两阶段免训练匿名化方法。第一阶段在条件构造时用随机说话人上下文重新生成源内容 token，削弱表征中残留的源说话人信息；第二阶段在语音生成时用源语音估计与原说话人对应的生成方向，通过投射式无分类器引导（Projected CFG）抑制 token 引导中与源音色对齐的分量，同时保留内容引导。全程仅修
- **关键技术点**：：语音匿名化需在隐藏说话人身份的同时保留语言内容与情感。现有方法（共振峰等信号处理、ASR+TTS 重合成、解耦表征合成、扩散/流匹配匿名化如 DiffAnon、F3-VA）大多需要匿名化专项训练或额外可学习模块，更换基座模型即需重训。核心问题：能否仅改变预训练流匹配 VC 模型的推理过程使其变成匿名化器？ **方法**：Stage 1（条件构造）：源窄带 token 提供语言序列，改以随机采样目标的窄带/宽带 token 作 AR 上下文与前缀，重新生成宽带 token 条件 mu_AR；为保持 prompt 对齐，token 提示 mu_prm、Mel 声学提示 p 与 CAM++ 风格嵌
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/xs125-stack/voice_anon_simple | **Demo**：暂无

---
## [PEDBench: Can Speech Models Detect Phonetic Errors?](https://arxiv.org/abs/2610.20830)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-14
- **一句话贡献**：语音错误检测（PED）是识字教育与临床言语病理评估的关键，但因高质量评测数据缺乏、标注不一致，SOTA语音模型能否可靠检测音素级错误一直不明。本文提出首个PED基准PEDBench，数据跨自然到受控连续谱：真实儿童朗读错误（N=334）、演员脚本化错误（N=1,188）、音素可控TTS合成的含错语音（N=1,083），全部由两名语音学训练标注者核验，并提出要求"检测对且诊断对"的诊断加权P/R/F
- **关键技术点**：现有PED/MDD研究碎片化：公开数据集人工音素标注不一致（作者标注员复标100句，与原标注F1仅42.25/66.22）；SOTA音素识别模型与语音-语言模型（SLM）从未被系统评测PED；常用PER/PFER与MDD的P/R/F1无法刻画检测+诊断的真实能力。
- **主要指标**：- L2-ARCTIC F1最高基线仅W2V2P-XLSR53的31.85；CMU-Kids最高ZIPA-CTC-NS 54.55（其PFER虽低至7.86但F1差，PFER不反映PED） - 新型集最佳基线：儿童59.51（BabAR）、acted 76.17（GPT-Audio-1.5）、syn
- **代码**：暂无（承诺录用后开源代码与acted/synthetic数据集） | **Demo**：暂无

---
## [ACR-Net: Mitigating Semantic Dominance via Contrastive Acoustic-Semantic Decoupling](https://arxiv.org/abs/2610.20114)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-15
- **一句话贡献**：针对语音情绪识别与语音LLM在语调与文本语义冲突时盲目信任文本的"语义主导"现象，本文用EmotiVoice对抗合成配对冲突语音构建ASPIRE基准，并提出SOP与LDD两指标量化文本过自信与潜层纠缠。ACR-Net以冻结Whisper双流加LoRA为骨干，经跨模态注意力定位冲突后，用对比解耦损失将矛盾表征投影至正交潜空间。结果显示现有模型在极性冲突下近乎失效（ACC低于45%、SOP高于0.5）
- **关键技术点**：多模态SER与Audio LLM在音义一致语料反复训练后形成僵化语义先验，文本token的低方差语义捷径压制细微声学线索，标准情感集筛除不一致样本更甚。已有缓解手段仅做融合层重加权、移动决策边界，无法恢复已塌缩的声学表征。
- **主要指标**：- ASPIRE总体ACC：76.5%，较MCR（48.5%）绝对提升28.0个百分点，高于Tensor Fusion（43.8%）与朴素拼接（41.2%） - SOP：0.128（MCR为0.628、朴素拼接0.824） - LDD：0.864（MCR为0.242），四类冲突下均超0.812 - 
- **代码**：https://github.com/zmkshakespar/ACR-Net | **Demo**：暂无

---
## [High-Order Sinusoidal Modeling for Precise Parameter Refinement](https://arxiv.org/abs/2610.21643)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-15
- **一句话贡献**：针对正弦建模中初始频率失配导致准谐波模型（QHM/aQHM/eaQHM）幅度、频率、相位估计精度受限的问题，本文揭示QHM复斜率幅度模型仅是失配项e^{i2πηt}的一阶泰勒逼近，阶数不足是其误差根源。据此提出高阶正弦模型（High-Order SM），将失配项展开为N阶泰勒级数并以两个复系数(a_k,b_k)强制保持指数结构，用Levenberg–Marquardt算法做非线性最小二乘估计。仿真
- **关键技术点**：信号参数提取精度受限于频率估计误差，谱图类方法受不确定性原理约束；QHM家族虽可在帧内用复幅度斜率修正频率失配，但其线性模型结构只能捕捉一阶失配，初始频率误差大时估计振荡甚至放大误差，且迭代式修正计算量大、对加性噪声敏感。
- **主要指标**：- 仿真Case1（μ=50Hz）：4th-SM幅度RMSE 0.5–10.5（对比QHM 11.6–26.7），频率RMSE 0.2–3.9×10⁻³（对比QHM最高99.3×10⁻³），重建SRER 38.8dB为最高；噪声场景SNR15dB下4th-SM SRER 24.5dB，eaQHM因噪
- **代码**：暂无 | **Demo**：暂无

---
## [Flash RNN-T: Memory-Efficient Joint Network and Transducer Loss Computation](https://arxiv.org/abs/2610.23409)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-19
- **一句话贡献**：RNN-T仍是流式ASR的主流模型，但其非线性联合网络需在T(U+1)个对齐位置计算隐状态与全词表logits，这些中间张量随batch累积导致训练内存爆炸，长语音尤为突出。本文提出Flash RNN-T：专用GPU融合内核加可选分块检查点重计算，在保留全对齐空间与全词表（精确损失不变）的前提下，将联合中间内存从O(N(H+V))压至O(min(N,R)(H+V))。H100实测非分块版比最快基线
- **关键技术点**：传统批式训练将整个batch的联合隐状态与logits全部保留供反传，内存随T×U×V×B增长。Li等的有效位打包与Braun等的逐句计算只消除填充位或缩短句间共存窗口，均未对单句内部的大中间张量设上界。
- **主要指标**：（H100 80GB，吞吐samples/s/峰值内存）： - medium：非分块Flash比Apex吞吐高24-25%、内存省49-56%；分块Flash 2839/1.84GiB，较Apex retain内存降9倍、吞吐低16.3% - long：分块Flash 163.6/4.26GiB，全
- **代码**：https://github.com/MahmoudAshraf97/flash-rnnt-paper | **Demo**：暂无

---
## [PhonoBridge: Error-Aware Phoneme-Mediated EMG-to-Text Reconstruction](https://arxiv.org/abs/2610.27678)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-21
- **一句话贡献**：针对表面肌电（EMG）静默语音转文本中配对 EMG–文本数据稀缺、解码器难以纠正前端识别错误的痛点，作者提出 PhonoBridge 两阶段框架：先用通道感知前端把 8 通道 EMG 解码为音素序列，再用 Qwen3-8B 后端把音素还原为文本。为保证后端见过真实前端噪声，作者提出错误画像引导增广（EPGA），从留出集的前端预测中统计替换/删除/插入模式并注入 LibriSpeech 转写音素序列
- **关键技术点**：现有 EMG-to-text 多采用 CTC 前端加外挂语言模型/WFST 的模块化结构（Gaddy & Klein、Gowda & Miller），重建阶段的语言能力受限于 n-gram 或小模型。直接端到端 EMG-to-text 或直接用 LLM 处理 EMG 特征（EMG-LLM）则受制于配对数据规模与跨模态对齐难度，泛化到开放词表时 WER 甚至超过 100%。
- **主要指标**：- 端到端 WER：24.77% - 端到端 CER：14.58% - 前端 PER：13.65%（cWER 35.53%） - 相对最强基线：较 Gaddy & Klein 的 28.27% 下降 3.50 个百分点（约 12.4% 相对降低），较 EMG2Vec 的 29.45% 下降 4.68
- **代码**：暂无 | **Demo**：暂无

---
## [ShlokaDhara: A Multi-Speaker Sanskrit Speech Corpus for Learning Meter-Aware Prosody in Text-to-Recitation](https://arxiv.org/abs/2610.26929)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-21
- **一句话贡献**：梵语诗歌朗诵受 Chandas（诗律）约束，音节按 Laghu（轻）与 Guru（重）构成严格时长模板，但现有语料多面向 ASR 或对话合成，缺乏格律保真度。作者构建 ShlokaDhara：43.24 小时、19 位说话人、覆盖 20 余种 Chandas 的多说话人朗诵语料，并提出 Text-to-Recite 任务与音节级评测。微调 7 类 TTS 后，XTTS-v2 取得最高 UTMOS 
- **关键技术点**：现有梵语语料如 Vāksañcayaḥ、IndicVoices 以识别或对话为目标，韵律被当作随机声学特征；面向格律的 Vāgdhenu 仅 5.3 小时单说话人，难支撑零样本多音色朗诵。相同 Chanda 可由不同旋律演唱，亟需解耦“不变格律结构”与“可变旋律实现”的数据。
- **主要指标**：- XTTS-v2 seen UTMOS：4.01（次优 EnGenTTS 3.87） - XTTS-v2 unseen UTMOS：3.24（次优 Voxtral 3.12） - XTTS-v2 seen CMOS：-0.0386；unseen CMOS：-0.0502 - 16 位专家 5 级评
- **代码**：暂无（作者称将公开数据集与源码） | **Demo**：https://shlokadhara.vercel.app/

---
## [MuseFlow-TSE: Music-Aware Target Speech Extraction via Cross-Source Band-Splitting and Data-to-Data Flow Matching](https://arxiv.org/abs/2610.29119)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：现有目标语音抽取（TSE）几乎只在无音乐混合上验证，面对宽带、强谐波、与语音高度重叠的背景音乐时判别式方法受掩码上限约束、生成式方法又易幻觉身份漂移且步数多。本文提出 MuseFlow-TSE，按"判别式删除+生成式插入"分两阶段：Stage-1 音乐感知的跨源分频抽取器联合估计目标/干扰人/音乐/噪声，Stage-2 以判别估计为锚点、对干扰轨做负条件、按难度自适应跑 1–4 步数据到数据流匹配
- **关键技术点**：真实场景含背景音乐、歌唱、噪声与混响，而 TSE 研究几乎全在无音乐混合上评测，zero-shot 含音乐评测明显退化；纯判别只能删干扰无法补目标细节，纯生成从噪声采样慢且易把被删的伴奏或歌唱幻听回来造成身份漂移。
- **主要指标**：- Config-D SI-SDRi 13.2→13.0 dB / PESQ 2.71 / SIM 0.89 / WER 12.0% / MusicLeak 2.9% - Config-DG SI-SDRi 13.2 dB / PESQ 2.88 / SIM 0.90 / NFE 1.6 - 关键对
- **代码**：暂无 | **Demo**：暂无

---
## [Where Does Timbre Hide? Localizing Speaker Information in Speech Signals](https://arxiv.org/abs/2610.29150)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：音色相似性是 VC、克隆 TTS 与零样本语音模型的核心评测目标，但生成语音"不像目标说话人"往往源于说话人信息分离不彻底。本文以说话人身份为可测代理，在中英日三路/歌唱数据上系统探测频带、相位/幅度、WORLD 源/滤波、清浊音、SSL 层与 EnCodec/HuBERT token，并配 45 人听音测试。结果：感知音色集中于 1–8 kHz 幅度谱与声道包络（Same <8kHz 评分 4.
- **关键技术点**：音色难以直接规模化测量；经典子频带研究早于高采样率语料、神经 codec 与 SSL 探针，机器可分辨性与人类感知相似度长期混为一谈，导致 VC/TTS 不清楚该在何处注入说话人条件。
- **主要指标**：- 听音（45 人，1–5 分）：Same <8 kHz 4.45±0.35 vs 仅 >8 kHz 1.24±0.29，低/中频配对差 +2.57（p=1.7e-38） - mel-MLP 说话人分类：VCTK 1–4 kHz 92.1%、4–8 kHz 89.3%、20–24 kHz 50.1%
- **代码**：暂无 | **Demo**：暂无

---
## [XingChen-UniFE: A Unified Generative Speech Front-End via Complementary Acoustic-Semantic Modeling](https://arxiv.org/abs/2610.29164)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：针对噪声、混响、削波、丢包、带限与干扰说话人等复杂退化下GSR与TSE各用独立模型、架构割裂且部署成本高的问题，本文提出统一LALM模型XingChen-UniFE，将两类任务建模为条件式离散token生成：冻结WavLM语义分支与复谱可学习声学分支经双向交叉注意力显式融合，连同任务token与注册语音条件化从零训练的自回归主干，生成交错延迟排列的codec token。Libri2Mix去噪PE
- **关键技术点**：判别式GSR依赖任务专属架构、难统一异构恢复任务，严重退化需同时建模声学、语言与说话人特征；LALM所用SSL特征未针对波形重建优化，PASE/L3-SE等声学表征仍源自SSL、缺频相建模，融合仅加法/拼接。
- **主要指标**：- Denoise：PESQ 2.137、STOI 90.56、SBS .916、LPS .930，全指标最佳（超次优UniTok 2.100） - TSE：PESQ 2.093、SBS .888；TSE&Denoise：PESQ 1.703、SBS .852、LPS .714 - GSR平均LPS
- **代码**：暂无 | **Demo**：暂无

---
## [DIAL-S2ST: Learning Latency Control for Simultaneous Speech-to-Speech Translation](https://arxiv.org/abs/2610.32214)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-26
- **一句话贡献**：Hibiki等多流式同传语音到语音翻译（SimulS2ST）模型把"何时说"与"说什么"耦合进并行token流，推理时无可独立调节的读写策略，直接偏置logits会显著损伤质量。本文提出DIAL-S2ST后训练方法：以冻结预训练模型加源音频超前（lookahead）作教师，对LoRA学生做在线自蒸馏学得更早释出，并将LoRA缩放系数与lookahead绑定，实现单适配器推理时连续延迟控制。仅用约1
- **关键技术点**：SimulS2ST需持续权衡"多听源语音"与"早出译文"，质量-延迟平衡应在推理时可调。StreamSpeech的chunk大小与Seamless的发射阈值是显式控制机制，但Hibiki等多流模型把发射时机由训练期学到的token流行为决定，训练后无独立读写策略；仅偏置PAD/BOS logits会致质量骤降。
- **主要指标**：- ASR-BLEU：34.4（α=0.5操作点），LAAL 2.16s、End Offset 1.73s - 音色/自然度：Speaker Sim 0.391、UTMOS 3.41 - 关键对比（LAAL 1.8/2.3/2.8s对齐延迟的ASR-BLEU）：Ours 32.5/34.8/35.6
- **代码**：暂无 | **Demo**：暂无

---
## [A Robust, Explainable, and Efficient Deep Metric for Speech and General Audio Quality](https://arxiv.org/abs/2610.35810)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：针对现有客观音频质量指标的两难困境：传统 PEAQ 类模型可解释但泛化差，基于音频基础模型的深度指标泛化好却是黑箱且算力昂贵。本文提出 SAQM，将 ITU-R BS.1387 PEAQ 的 1199 维感知前驱特征与 ConvNeXt 一维卷积网络结合，用对比回归学习质量流形。为绕开人工标注稀缺，设计两条伪标签预训练路线，共约 5000 小时数据训练。模型仅 0.039 GMACs、20M 参数
- **关键技术点**：PEAQ/PESQ 等规则型指标依赖手工感知特征，对加性噪声、混响、带宽扩展等现代失真可靠性下降；SCOREQ、DeePAQ 等深度指标虽在特定数据集领先，但依赖昂贵的音频基础模型，在语音或音乐单一域外泛化受限，且无法说明哪里坏了、坏在何种失真。
- **主要指标**：- NISQA-VAL 皮尔逊/斯皮尔曼：0.84 / 0.81（强基线 0.92 仍领先） - SiSEC08：0.90 / 0.84，SASSEC 0.87 / 0.80，SAOC 0.88 / 0.73 - ODAQ：0.77 / 0.82；IGORC96：0.89 / 0.78；USAC3：
- **代码**：暂无 | **Demo**：暂无

---
## [AudioRSI: Recursively Self-Improving Audio Reasoners](https://arxiv.org/abs/2610.36578)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-28
- **一句话贡献**：现有音频大模型RL的奖励全部来自模型外部：只看最终答案的结果校验、需人工调权的过程分、或训练全程冻结的LLM裁判，导致"学生进步、监督者不变"。本文提出AudioRSI：单一模型同时充当Actor（以`<think>…<answer>…`格式生成推理路径）与Critic（对组内候选路径两两比较输出胜/平/负，折算过程级奖励），并每200步将Critic同步替换为当前Actor，形成递归自我改进；C
- **关键技术点**：结果导向奖励让"蒙对"与"严谨声学分析"得分相同，二元信号无法区分到达答案的路径；人工过程奖励需多项调权；外部LLM裁判标准固定，OOD精度在训练后半程停滞。核心问题是：监督者能否也学习，且随策略一起变强。
- **主要指标**：- MMAU test-mini：76.10%（Sound 82.58/Music 69.16/Speech 76.58），较同协议Ke-Omni-R 74.60%高1.5pp，超Audio Flamingo 3（73.30）与Gemini 2.5 Pro（71.60） - MMSU：Overall
- **代码**：暂无 | **Demo**：暂无

---
## [The Content Leash: Mitigating Degenerate Solutions in Invertible Speaker Anonymization](https://arxiv.org/abs/2610.36768)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-28
- **一句话贡献**：针对基于条件可逆网络（cINN）的可恢复说话人匿名化方法Rano做论文指导式复现，发现退化解：发表目标不约束匿名化输出内容，优化器可借严重语音降质降低triplet损失、制造"高EER+完全不可懂"（41.6% EER但WER 117.6%）的假隐私。作者提出三项修改：anchor与range损失约束输出谱、ECAPA蒸馏mel域验证器泛化到未见验证模型、含测量底限与seeds的评测协议。最终在3
- **关键技术点**：在Rano类cINN匿名化中，consistency损失只作用于以真实说话人嵌入为条件的另一前向，triplet损失只看匿名化谱Xa的说话人嵌入，没有任何项惩罚Xa内容改变，目标可被语音降质"作弊"；且对轻量验证器训练的匿名化器骗不过独立强验证模型。
- **主要指标**：- ECAPA-TDNN EER 26.31±0.25%（干净底限2.83%）；held-out ResNet 27.86%（底限2.08%） - WER 11.75%（底限2.48%，Whisper large-v3），McAdams基线8.44% EER/WER 3.61% - 匹配消融：加两损
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond Answer Changes: Matched Same-Class Controls for Local Audio Evidence](https://arxiv.org/abs/2610.37605)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-28
- **一句话贡献**：音频-语言模型（ALM）在被查询声事件发生局部编辑后改变答案，可能源于对事件类别的响应、对波形被改写的敏感，或两者混合，现有干预评测无法区分。本文提出匹配的同类别替换控制协议：异类替换与同类替换共享同一时间区间、电平估计、供体拟合与交叉淡入淡出，仅前者改变查询类别而后者保持正确答案不变。在600个合成声景、3个模型（Qwen2.5-Omni-7B/3B、Fun-Audio-Chat-8B）上，异类
- **关键技术点**：ALM答案是否真正由局部声学证据支撑是可信度评测核心。现有噪声/区域掩蔽、注意力引导掩蔽、反事实声音植入等方法把"改变目标类别"与"局部重写波形"混为同一复合处理，答案变化无法归因。
- **主要指标**：- 异类替换答案变化率：73.17%/70.25%/65.33%（Qwen2.5-Omni-7B/3B、Fun-Audio-Chat-8B） - 同类重写答案变化率：12.25%/12.50%/15.67%；配对差距Δ=60.92[57.25,64.58]/57.75/49.67[45.33,53.
- **代码**：暂无 | **Demo**：暂无

---
## [Partially Edited Audio: Generation, Defense, and Open Problems](https://arxiv.org/abs/2610.37640)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-28
- **一句话贡献**：本文为ICASSP 2027特殊session撰写的部分编辑音频（partially edited audio）综述，首次从生成与防御双视角统一梳理该范式。文章沿"部分/完整"与"编辑/生成"两维下定义，归纳共存性、局部性、双重意图三特征，论证"fake/有害"是取决于披露、同意与信任假设的应用性判断而非编辑操作固有属性。综述按编辑目标-方法-评估组织生成侧，按检测-定位-deepfake分离-可
- **关键技术点**：生成式音频模型已从整段合成走向对真实录音的局部选择性编辑（词/短语替换、插入、删除，及情绪、韵律、背景音修改），但生成与安全社区研究彼此割裂：无统一框架连接编辑效用与取证责任，且"何为fake"的判定标准长期含糊。
- **主要指标**：- 转录正确性：WER（口径不足——转写达标仍可能引入说话人/韵律/声学不一致） - 自然度：UTMOS等自动MOS预测 - 说话人一致性：WavLM等SV嵌入相似度，比较编辑区与未编辑区 - 关键对比（定性）：检测器主要依赖拼接边界伪影，context-aware神经编辑消除边界后此类性能显著退化
- **代码**：暂无 | **Demo**：暂无

---
## [SpeakerTurn: Target-Speaker Semantic Turn Detection in Multi-Speaker Environments](https://arxiv.org/abs/2610.39828)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-30
- **一句话贡献**：多说话人环境下仅凭语义完整性无法判断助手何时应答：完整话语可能属于干扰说话人，而注册用户可能仍在说话、附和或请求等待。本文提出SpeakerTurn，在CocktailASR-1之上以LoRA联合生成目标转写与语义轮次状态，区分complete/incomplete/backchannel/wait/target-absent五态并单列interrupt/ignore打断任务。合成双语测试上五态m
- **关键技术点**：现有轮次检测（Easy Turn、Smart Turn）只看混合音频判完整，不注册、不分归属；个人VAD只给声学线索，不表达backchannel/wait等语义状态，全双工系统易被他人完整句误触发应答。
- **主要指标**：- 五态轮次检测：macro F1 0.811、准确率83.33%（n=390）；四态F1 0.779、二态F1 0.804 - 目标转写：CER 4.20%（中1.01%、英WER 6.48%），CoT变体降至2.56% - 打断任务：10/10参考换扰对全部判对（turn-only基线8/10）
- **代码**：https://github.com/linan2/SpeakerTurn | **Demo**：暂无

---
## [The Importance of Speech Genre for End-of-Turn Detector Training](https://arxiv.org/abs/2610.39742)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-30
- **一句话贡献**：该研究聚焦语音对话系统轮次结束（EoT）检测中被最少关注的维度——训练数据语音体裁，首次将其作为唯一受控变量：用同一标注管线构建人类多轮对话（Conv-10K）与人机单轮（ST-10K）两个配对语料，分别训练同一1.8M参数流式ConvLSTM检测器并在四个测试集评测。对话训练模型F1达0.760–0.959，最高领先单轮训练+0.45，增益主要来自中途停顿的误报下降（CASPER上FA% 6.6
- **关键技术点**：EoT研究长期沿特征、建模、模态三轴改进，训练数据构成这一轴最少被研究：多数工作只用单一语料，对话与单轮训练几乎无配对比较，增益无法归因于数据本身；判决粒度（帧级vs语句级）的影响也未被系统检验。
- **主要指标**：- 帧级F1（对话vs单轮训练）：Int-5K .894/.444、CASPER .959/.694、ST-Complete .911/.738、SLURP .760/.558；差+0.17~+0.45（p<1e-70，共享τ=.7仍成立）；CASPER上FA% 6.6% vs 44.7% - 语句
- **代码**：暂无 | **Demo**：暂无

---
## [Towards Multilingual End-of-Turn Detection using Frozen Speech Encoders](https://arxiv.org/abs/2610.39755)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-10-30
- **一句话贡献**：语音对话系统的轮次结束（EoT）检测器通常需按语言重新训练标注并逐语调整判决阈值，扩展成本高。本文提出"冻结多语种编码器+单一小头"方案：固定Whisper-small编码器（768维/50Hz，读取第6层），仅训练一个L2逻辑回归探针，在CALLHOME五语种（英/西/德/中/日，74,646个样本）上研究零样本迁移、少样本适应与阈值复用。结果显示因果读取迁移缺口仅0.017 AUC，几小时目标
- **关键技术点**：现有EoT/endpointing检测器逐语言构建：带标注轮次边界昂贵，生产系统还须按语言搜索重设阈值以满足虚警预算；此前跨语言研究均经ASR文本间接进行，声学信号本身的轮次转移能力从未被直接度量。
- **主要指标**：- 零样本迁移缺口Δ：因果0.017 AUC（95%CI [0.016,0.019]），oracle 0.011；同语言因果对角均值0.888 - 少样本适应：中位数对15分钟恢复缺口25%、1小时一半，数小时后所有目标语言距自身上限<0.004 AUC（含最难的日语） - 阈值复用：虚警率3.5-
- **代码**：暂无 | **Demo**：暂无

---
## [CAST-Bench: Tracing Every Sound to Its Source in Multi-Shot Audio-Video Generation](https://arxiv.org/abs/2611.05422)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-05
- **一句话贡献**：现成T2AV基准未按发声源类别均衡采样、且将单镜头与多镜头结果混在同一榜单，无法定位某个声音是缺失、绑定到错误声源还是跨镜头丢失。本文提出CAST-Bench：将T2AV正确性形式化为"视听契约"（每个声音须由指定声源发出、与视觉动作同步、语义正确），以900条双语提示（439单镜头+461多镜头，共2499个shot、9类声源各100条）配合18项指标三维评测套件，对12个生成器基准测试。结果显
- **关键技术点**：联合音视频生成进入多镜头叙事阶段，声音需在正确镜头、由正确实体发出并保持跨切镜身份一致。VBench等围绕视觉属性组织提示，AVGen/MSAV等按应用或宽泛音频类型分类，聚合音频分数无法区分"事件未生成/声源错配/时序错位/说话人错配"四类失败，单镜头高分还会稀释多镜头绑定失败。
- **主要指标**：- 单镜头总分：Seedance-2.5 78.11、Seedance-2.0 78.03、MiniMax-H3 77.97，Ovi垫底62.34 - 九模型单/多镜头均分：74.30 vs 63.59（差10.71，全部模型多镜头更低）；Seedance-2.5多镜头73.28居首 - 语音子集：
- **代码**：https://github.com/yucong-liu/CAST-Bench-public | **Demo**：暂无

---
## [Which One Is Sounding? Binaural Sounding Instance Disambiguation for Audio-Visual Segmentation](https://arxiv.org/abs/2611.06074)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-05
- **一句话贡献**：现有多模态视听分割（AVS）仅输出类别级"发声区域"掩码，当画面中存在多个同类物体时无法判定真正发声实例；已有视听实例分割（AVIS）依赖运动与跨帧关联，在单帧或弱运动场景失效。本文提出BiSID-AVS，利用双耳音频的耳间时间/电平差提供空间约束，经"音频提示候选定位—双耳空间响应图—特征级调制+解码器级空间提示的双级精炼"三步逐步锁定发声实例。在自建Binaural AVS-Synthetic
- **关键技术点**：AVS方法预测声音相关区域或类别掩码，缺乏实例身份；AVIS靠连续视频时序线索维持实例一致性，稀疏观测下不可靠。简单"先定位再选proposal"的决策级融合无法让空间证据参与掩码形成，相邻同类物体时易错选。
- **主要指标**：- 多候选mIoU_M：0.7001（AVS-Synthetic）、0.8952（Habitat-AVS）；单候选mIoU_S：0.8386、0.9321 - 多候选mSILA_M：0.6099、0.8564；F_same,M：0.1165、0.0356 - 关键对比：mIoU_M较最强基线（VCT
- **代码**：暂无 | **Demo**：暂无

---
## [The Hearpiece Database of Binaural Room Impulse Responses and Driver Responses on KEMAR](https://arxiv.org/abs/2611.06345)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-05
- **一句话贡献**：本文公开基于KEMAR人工头与Hearpiece多麦克风多驱动器入耳研究设备的房间声学响应数据库的测量装置、信号处理与数据格式，服务双耳与助听设备算法的可复现研究。数据库覆盖2种佩戴配置（封闭/通气）、3种混响房间条件、每配置3次独立佩戴、24个水平声源方向与10个录音通道，含4320条BRIR和240条驱动器响应，另附中心麦克风参考RIR与环路校准响应。全部数据48 kHz采样、MAT格式，以C
- **关键技术点**：已有Hearpiece数据库仅含消声室HRIR；入耳环境噪声传函库不含驱动器响应，PANDAR面向ANC耳机、BRUDEX侧重外部麦克风阵列、indHARTF为半消声室个体化传函，均缺少"多通道原位麦克风+驱动器响应+受控混响+佩戴变异性"一体的标准化数据。
- **主要指标**：- 混响表征：1 kHz倍频程能量衰减曲线外推至60 dB，三房间跨24方向RT60中位数约0.32 s、0.62 s、0.89 s - 数据规格：BRIR长1 s（48000点）、中心麦RIR 1.5 s、驱动器响应1536点，48 kHz - 关键对比：相对BRUDEX、Kayser 2009、
- **代码**：https://doi.org/10.5281/zenodo.23667308（数据库+MATLAB脚本） | **Demo**：暂无

---
## [Gabor Gabor: E-Gaborformer, a Strictly Causal Speech Recognizer with Gabor-Dictionary Convolutions and Delta-Rule Memory](https://arxiv.org/abs/2611.08092)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-06
- **一句话贡献**：实时语音智能体要求ASR编码器严格因果（不等未来音频）且每路推理状态不随通话时长增长。本文提出E-Gaborformer：保留E-Branchformer块，将全局分支改为Gated DeltaNet-2循环层与滑动窗口注意力3:1混合，所有深度卷积由固定因果Gabor原子字典参数化，并用sigmoid输出门消除循环分支训练停摆。LibriSpeech-100受控实验中27.6M模型dev-cle
- **关键技术点**：Conformer、E-Branchformer等强ASR编码器均为双向，因果掩码后注意力仍需缓存全部历史K/V——18层d=1024、80ms帧的fp32缓存约每分钟110MB，十分钟即超1GB，服务成本随通话时长线性增长。分块Transformer靠截断限成本，纯线性注意力又丢失近期精确召回；严格因果加恒定内存下达到注意力级精度是核心矛盾。
- **主要指标**：- 受控实验10 epoch：E-Gaborformer dev-clean/dev-other WER 20.5/39.2 vs 因果E-Branchformer 20.8/39.2；3 epoch均值25.2/43.0 vs 26.3/43.7，达同一精度快5-18% - 生产规模英语通用集：9
- **代码**：暂无 | **Demo**：暂无

---
## [REAL: Reward Modeling through Evidence-Linked Analysis of Lifelikeness in Generated Speech](https://arxiv.org/abs/2611.12406)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-09
- **一句话贡献**：现有语音奖励模型的"解释文本"由单一理解模型生成、只按整句偏好一致性过滤，局部声学论断未必有音频依据。REAL 把"证据链"作为显式监督目标：REAL-Jury 用协调模型编排 Qwen3.5-Omni 与 Step-Audio-R1.1 交叉质证、强制对齐锚定时间戳、争议驱动的闭环审议合成证据关联报告；REAL-Judge 以 MiMo-Audio 为骨干 LoRA 蒸馏出带时间标记输入的单一奖
- **关键技术点**：MOS 协议贵且慢；已有生成式评价模型（WavReward、SpeechJudge-GRM 等）的监督定义在话语/配对级，推理与音频证据之间的忠实性未经验证，CoT 忠实性研究表明解释可能只是事后合理化。
- **主要指标**：- REAL-Judge：Standard 84.43%、Fine 65.36%（骨干 MiMo-Audio 68.42%/53.95%，相对提升 +16.01/+11.41pt） - 对比开源奖励模型：SpeechJudge 83.00%/58.45%、UniSRM 80.75%/63.29%；两
- **代码**：暂无 | **Demo**：暂无

---
## [Towards Trustworthy Mobile Speech Interaction: Ensuring Voice Authenticity and Transmission Integrity](https://arxiv.org/abs/2611.11777)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-09
- **一句话贡献**：语音克隆让"声纹=身份"的移动端认证体系失效，现有音频水印多为离线、只管内容不管"是否真人当场说的"。MoBiMark 是首个把超声声道生物特征与语音水印结合的在线实时系统：手机听筒发射不可闻多频超声探针，录音麦克风接收声道路径回波，回波动态特征与语音内容嵌入融合生成双层动态水印（系统持久 UID+逐句 SID），联合训练的嵌入器/检测器在完成采集时嵌入水印。50 用户×4 机型、25 h 正样本
- **关键技术点**：内容水印可被私有模型去除/重打；静态水印缺活体绑定；离线防护赶不上"边说边的伪造"；防御需在无专用硬件、端侧算力受限条件下闭环"信源真实性+传播完整性"。
- **主要指标**：- 源级攻击（重放/克隆/联合攻击）平均防御 99.59%；传播级（片段编辑/删除/拼接/水印挪用/伪造）平均 99.91%；最难 P1/P2 编辑下水印相似度降至 76.59%/81.02%（真人 99.73%） - 感知与可懂度：SI-SNR/PESQ/ViSQOL/STOI 按 AudioSe
- **代码**：暂无 | **Demo**：暂无

---
## [On the information rate of phones, syllables and words](https://arxiv.org/abs/2611.13990)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-10
- **一句话贡献**：编码同样语音内容时，phone、音节、词、词组哪个语言学单元信息率最低？文献报告的 phone 约 50 bps、音节约 39 bps 口径不一、不可直接比较。作者在 LibriSpeech 960h 英语有声书的强制对齐音素序列上，先用概率链式法则证明完美模型下所有切分单位的信息率严格相等，进而在"有限建模预算"下用 n-gram 与 20M 参数 transformer 统一以留出集交叉熵率计
- **关键技术点**：信息率是语音单元选择、人类语言效率理论与零资源单元发现的核心度量，但既有研究定义与估计数据各异无法横比。作者指出该问题在理想信源编码下平凡（单位等价），只有模型容量受限时切分粒度才影响比特开销，现有文献缺少同数据、同预算的系统对比。
- **主要指标**：（bps，音素层）： - transformer 词单元：28.07（全场最优） - 音素：29.56；word-BPE 5000 合并：29.27；phone 子词 BPE（2k 词表）：28.98±0.28 - n-gram：word-BPE 200 最优，词与 word-BPE 1000 并列
- **代码**：https://github.com/kamperh/inforate/ | **Demo**：暂无

---
## [ZONOS3-Mini Technical Report](https://arxiv.org/abs/2611.16525)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：Zyphra 发布超轻量端侧零样本克隆 TTS 模型 ZONOS3-Mini，直指现有移动端 TTS 需在克隆质量、可控性与多语言性能之间妥协的痛点。方案由三部分组成：15 Hz、1.80 kbit/s 的双编码音频 codec ZAC-1；采用 GDN 线性注意力+少量全局注意力与 latent MoE 的 886M 参数（激活 100M）backbone；以及 DPO+GRPO 两阶段后训练。
- **关键技术点**：当前 SOTA 端侧 TTS 为换取实时性与小体积，普遍牺牲克隆保真度、可控性与多语言覆盖；同时高帧率 codec 使序列过长、backbone 过大，难以在弱硬件上低延迟推理。Zyphra 希望在质量-速度 Pareto 前沿上找到新点。
- **主要指标**：- 宏平均 WER（post-train，embedding）：6.71%，相似度 81.2 - in-the-wild WER 从 7.52 降至 4.81（后训练贡献） - 对比无参考转写组：仅次于 Fish Audio Drama 3 35B（4.74），优于 ZONOS2 8B/0.9B（6
- **代码**：https://github.com/Zyphra/ZONOS3-Mini | **Demo**：暂无

---
## [# 2026-11-13 语音论文速递 · 单篇精读](https://arxiv.org/abs/2611.14908)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：腾讯混元团队发布 Hy ASR 3.0，一个基于 Hy3 预训练大模型的 LLM-ASR 系统，针对工业界在中文方言语种覆盖、外部与句内上下文利用、复杂声学鲁棒性三方面的落地短板。系统由音频编码器、适配器与 LLM 解码器组成，原生支持普通话、英语及粤语等 13 个汉语方言组，并支持热词检索、对话 QA、摘要等多形态上下文条件。训练采用编码器自监督预训练、伪标注大规模预训练与"专家RL+多教师在线
- **关键技术点**：现有 Whisper/Qwen3 ASR 等大模型 ASR 在实际业务中仍有三大痛点：方言与多语种精度不足；热词、对话历史等外部信息难以有效接入，同音/近音词也缺乏句内自消歧能力；长音频、儿童与老人、低音量及噪声语音鲁棒性差。三者难以在单一模型内同时解决。
- **主要指标**：- 公开聚合错误率：中文 4.64%（相对最强竞品 FunASR Flash 降 2.7%）、英文 5.22%（降 3.0%）、粤语 5.06%（降 11.0%）、方言组 4.80%；KeSpeech 3.77% vs FunASR 4.33% - 内部基准：普通话 3.18%、英文 5.50%、粤
- **代码**：暂无 | **Demo**：暂无

---
## [# 2026-11-13 语音论文速递](https://arxiv.org/abs/2611.16919)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：听写（dictation）场景下音频实时流式输入、文本原样进入用户消息，单一 WER 掩盖了"用户到底要改哪些错"。本文提出四层失败分类法（识别、输出格式、语言处理、模型前音频链路），对 11 个流式 ASR 系统（Qwen3-ASR、Whisper 自托管 + Zoom、GPT-Live、Gemini、Deepgram、AssemblyAI、ElevenLabs、Meta、RT Whisper 
- **关键技术点**：公开榜单在完整音频文件上以归一化文本报 WER，抹掉大小写、标点、数字格式差异；而真实听写是流式、按原样出字，且用户混说多语言、用气声。单一均值无法区分"每 11 句错 1 词"与"整句丢失"，也掩盖方言与说话人分组差异。
- **主要指标**：- 安静英文 WER：Zoom 7.4% vs GPT-Live 7.3%；气声英文 Zoom 34.7% vs GPT-Live 8.8%（配对差 25.8 点） - 气声丢词率：Zoom/AAI 3.6/AAI 3.5/Qwen 丢 26–32%（放松端点检测后仍 21–26%），其余≤3%；E
- **代码**：https://github.com/heylemon-ai/streaming-dictation-asr | **Demo**：暂无

---
## [# 2026-11-13 语音论文速递](https://arxiv.org/abs/2611.15691)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：孟加拉语书写顺序特殊（前置元音写在辅音左侧）且口语大量嵌套英语借词，严格因果流式ASR的固定前瞻窗无法"回头看"后缀去校正词根，在语码切换边界形态被截断。本文首次系统研究低资源黏着语句内 Bangla-English CS 流式ASR，提出 Dynamic Block-Online 框架：以 VAD 自然停顿对齐宏观块推理，块内使用离线训练的全局双向注意力，兼顾延迟与形态完整。配合 750 借词的
- **关键技术点**：低资源印度语系流的在线ASR主要靠单语 transducer/CTC，句内切换几乎无人处理。黏着语中"前置元音+英语词根+巴语后缀"等语言单元常超出模型窗口，严格因果注意力缺乏后见上下文，无法用未来帧校正已提交的历史帧，在切换点产生不可逆对齐漂移。
- **主要指标**：- WER 38.73%（CER 15.62%），Dynamic Block Paraformer (750h+aug, 3s)，对比 750h 因果流式 3s 为 37.20%（2.4s 为 39.45%） - 细粒度 CS-WER (.53/.29/.35) 对比 同预算因果流式 (.58/.3
- **代码**：https://github.com/King-Rafat/Dynamic_Streaming_ASR | **Demo**：暂无

---
## [MESH: Multi-receiver Evaluation of Spatial Hearing across Egocentric and Allocentric Views](https://arxiv.org/abs/2611.16787)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：多接收机空间听觉不仅要求模型"听到方位"，更要求语音信号在跨接收机、跨运动过程中始终与其物理声源保持绑定，而现有基准将定位、转录、跟踪割裂评测，无法检验这种关联。上交大团队提出 MESH 基准，从自我中心（本地录音 + 同伴元数据）与他心/全局中心（多接收机在统一 3D 世界坐标系下同步录音）两种视角，构建 13 个静态与动态声源定位及空间转录任务、近 4 万道题目。评测 11 种音频模型配置与一
- **关键技术点**：声源定位跟踪基准（如 LOCATA）与空间音频问答/音频 LLM 基准（MMAU、AIR-bench、STAR-Bench 等）多在单接收机、静态场景下评"猜得准不准"；分布式会议 ASR（CHiME-7 DASR、LibriWASN）关注跨设备转录但缺乏空间落地。二者都没有回答：多接收机场景中，转写的语音是否仍对应正确的物理声源、声源运动时关联是否保持。
- **主要指标**：- 静态距离估计准确率：21.90%（全部配置中的最优值） - 动态方向跟踪准确率：41.54%（最优值） - 四类空间转录任务最低 WER：59.15%–73.10% - 关键对比：消融显示注入同伴元数据后 egocentric 任务性能几乎没有实质提升；多说话人与动态场景性能显著劣于单说话人静态
- **代码**：https://github.com/Wenanzhi/MESH-Benchmark | **Demo**：https://huggingface.co/datasets/Heiheihaha17/MESH-Benchmark

---
## [FEND: Far-End Detection in Outbound Voice AI Calls](https://arxiv.org/abs/2611.18050)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-16
- **一句话贡献**：语音 AI 外呼时，对端可能是真人、语音信箱、IVR，或越来越多的"替机主接听的 AI"（手机通话筛查助手），而传统 AMD 只输出人/机器一个比特，指导不了留言、留线、对话三种不同动作。本文提出 FEND：对流式音频与 ASR 转写并行运行 beep 音、关键词、语音信箱/IVR 两个 LLM 工具调用、语音节奏共五个检测器，按证据确定性优先级在 20 秒窗口仲裁，默认 human。公开基准上语
- **关键技术点**：云厂商 AMD（Twilio、Asterisk 等）沿用人力呼叫中心"别浪费坐席"的二分类设计，一个比特无法区分该留言、该留线还是该对话的自动端；且筛查助手使部署流量中 6.9% 由 AI 代接，AMD 根本没有该类别。
- **主要指标**：- 语音信箱组合（公共 eval 半）：准确率 100.0%、召回 1.000、零真人误触发；Asterisk 默认误判 65.8% 真人、调优后仍 29.8% - IVR：精确率 100%、召回 93.8%，纳入排队播报使召回 60.7%→96.4% - AI callee：节奏 ROC-AUC 
- **代码**：暂无（论文承诺提供类别定义、语料切分、检测 prompt 及 Asterisk app_amd 离线移植，未给公开仓库链接） | **Demo**：暂无

---
## [Validating Acoustic-to-Articulatory Inversion with Real-Time MRI: From Vocal-Tract Fidelity to Phonetic Consequences](https://arxiv.org/abs/2611.20432)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-16
- **一句话贡献**：声学→发音反演可从语音估计声道运动，但其输出能否当作真实发音测量一直未经独立物理验证。本文用rtMRI观测的中矢状声道轮廓导出8个声道变量（TV），训练WavLM反演模型直接比对（留出说话人平均相关0.643），发现反演轨迹系统性压缩动态范围（标准差比均值0.775）。进而以发音→声学合成做功能探针：同一合成器在冻结源特征下分别由反演TV与rtMRI-TV驱动，总体差异小，但擦音/塞擦音的临界收缩
- **关键技术点**：反演任务欠约束：相似声学可来自不同声道配置，模型可能重建音频良好却输出平滑、压缩或错位的轨迹。以往工作（如ARTI-6）只验证反演标签的可用性与重建质量，未用独立物理测量检验其保真度，而语音病理评估恰需可信的发音量化。
- **主要指标**：- 反演保真：留出说话人均相关0.643；标准差比均值0.775、最低0.595（TBCL） - 功能探针：反演TV驱动35.8% WER/23.1% CER/3.77dB MCD，rtMRI-TV驱动39.6%/26.2%/3.86dB（Whisper评测） - 谱隙按收缩度：元音0.71dB、近
- **代码**：暂无 | **Demo**：暂无

---
## [ProSing: Zero-Shot Fine-Grained Singing Technique Conversion](https://arxiv.org/abs/2611.19223)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-17
- **一句话贡献**：本文研究零样本细粒度歌唱技巧转换（STC）：在不改变歌词、旋律、节奏与歌手音色的前提下，把指定技巧（气声、假声、混声、咽音、颤音、滑音）施加到现有录音的选定片段。现有方法难以兼顾源信号保留与显式技巧控制，且技巧标注数据稀缺。作者提出 ProSing，在预训练 Vevo1.5 流匹配声学模型上注入帧级技巧条件，设计带音素引导对齐的成对训练以抑制条件捷径，并用连续音高轨迹显式建模颤音/滑音。主观评测 
- **关键技术点**：歌唱风格转换（SSC）通过参考音频隐式指定风格，改一个技巧会连带影响节奏与情感；可控技巧 SVS 虽能显式控制，但要从歌词乐谱合成、无法保留原始表演特征。已有音频到音频的技巧操纵受限于技巧标注稀缺（GTSinger 仅 80 余小时且需专家标注），且只支持全局或单一技巧、或仅限训练内歌手，零样本+局部+多技巧联合控制仍是空白。
- **主要指标**：- N-MOS：3.36（Vevo1.5 2.41，TCSinger 1.48） - S-MOS：3.13（Vevo1.5 2.68） - 单/多技巧 TQ-MOS：3.06/2.91；TA-MOS：3.27/3.31 - CER：27.6%（Vevo1.5 39.5%，TCSinger 64.1%
- **代码**：暂无 | **Demo**：https://howardguan24.github.io/prosing-demo/

---
## [Great Listeners, Poor Decision-Makers: Rethinking Agentic Audio AI](https://arxiv.org/abs/2611.23847)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-19
- **一句话贡献**：本文立场鲜明地论证：agentic 音频 AI 的瓶颈已从"听清"转移到"决策"——语音识别、声学理解和工具调用都已相当强，但智能体仍会执行说给别人的指令、基于听错的内容行动、或在用户话未说完时抢先提交。作者提出将决策层显式独立于感知与推理的参考架构，依据受话指向、说话人身份、内容置信度、工具可靠性、话语完整性与行动风险六类证据选择行动、等待、澄清或沉默，并以模糊推理、进化多目标优化与序贯决策实现
- **关键技术点**：证据表明失败集中于决策而非感知：端到端语音智能体任务成功率仅 31-51%（干净声学）、26-38%（真实噪声），79-90% 的失败归因于智能体行为；音频 LM 在对照场景 96-97% 选对工具，但当同一指令换人说出时只有 1% 保持沉默；LALM 在词汇线索与声学线索冲突时盲从文字。现有"何时弃权"研究面向文本智能体，其不确定性来自指令本身，而音频智能体的不确定性来自信号及其来源，且大多数进入麦克风的声音本就不是对它说的。
- **主要指标**：- 旁话误执行率：无门控 41% → 显式决策门控 7-10%，同时有效请求服务率保持 83-85%，优于最佳提示策略 - 证据归因：仅内容阈值策略仍误执行 34.6% 非受话指令；加入指向与说话人证据后错误行动从 14.0% 降至 1.4% - 工具可靠性加权融合使融合内容准确率从 83.5% 升
- **代码**：暂无 | **Demo**：暂无

---
## [Constructing Dynamic Conversations with Neural Back-channel Generation and Voice-line Scheduling](https://arxiv.org/abs/2611.24086)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-19
- **一句话贡献**：游戏与虚拟人配音中约 95% 的对白是演员独自在录音棚孤立录制的，直接拼接的"对话"缺少停顿、重叠与听者回衬语（mmm-hmm、wow 等 back-channel），听感机械。本文提出首个端到端可控神经管线，把两条独立语音轨合成为富有自然轮换动态的双人对话：Back-channel Predictor 以语音片段为单位判断是否需要回衬及其类型，Neural Scheduler 把原句片段与合成回
- **关键技术点**：现有方案各有盲区：TTS/语音合成只产单轨语音；人工把回衬语库逐条剪进对话繁琐且无法扩展到数万句的游戏体量；全双工语音 LM（Moshi、PersonaPlex）虽能双通道同时出声且回衬可信度尚可，但因缺少双通道训练数据导致语音不连贯或稀疏回衬；Voice Activity Projection 类统计模型擅长预测轮换是否延续，却不擅长决定回衬插入位置，且不给动画师留下控制接口。
- **主要指标**：- 片段级分类二元指标：F1/precision/recall/AUC/EER 全面超过两个基线分类器及四种消融（三分类中 No-back-channel 最高、Reactive 最低） - 调度器：几乎所有轮换统计量（gap、overlap 时长分布）最接近真人录音 - 端到端：回衬频率最高且时间
- **代码**：暂无 | **Demo**：暂无

---
## [Label-Free Role-Aware Segmentation of Classroom Recordings: Recovering the Teacher from Transferable Structure](https://arxiv.org/abs/2611.23609)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-19
- **一句话贡献**：针对课堂录音角色划分既要无注册在线推理、又受 GDPR 与未成年人保护约束（原始音频不得离机）的双重难题，本文提出纯结构线索的教师识别流水线：Silero VAD、WeSpeaker 紧凑说话人嵌入、凝聚聚类与小型逻辑回归，用会话相对结构特征（核心是"中心度"）判定教师角色而非音色身份。在英德两语料 292 段录音、63 名教师上做留一教师交叉验证，教师 F1 达 0.81（英语近讲）与 0.87
- **关键技术点**：说话人分离只解决"谁在何时说"，而课堂部署每节课遇到的都是陌生教师，必须在无注册音频、无逐会话标定的情况下识别教师；常用云端 GPU 大模型分离管线依赖注册且需外传原始音频，同时违反隐私约束，故需要 CPU 端、无标签推理的系统。
- **主要指标**：- 教师 F1：英语 0.81、德语 0.87，均超伪注册、30 秒监督注册基线，且方差最小 - 对比 pyannote-3.1（8M 参数 CPU 参考）：德语胜出、英语略逊，整体持平 - 端侧部署：Samsung Galaxy S24+ 实时率 0.18，比匹配的 pyannote 快 4.8 
- **代码**：暂无 | **Demo**：暂无

---
## [S2SCORE: A Textless Unified Evaluation Metric for Speech-to-Speech Translation Systems](https://arxiv.org/abs/2611.29557)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-24
- **一句话贡献**：S2ST评测长期依赖ASR转写文本指标，只覆盖语义充分度，说话人相似度与自然度需另用工具拼成分裂流水线。本文提出无文本统一评测框架S2SCORE：SONAR、WavLM-SV与log-Mel三路特征经共享MLP送入三个任务头，以xCOMET-XXL、UTMOSv2等教师分数弱监督，再用人工总评校准聚合权重合成单一总分。在5个X-en语对上，无参考变体语义分与人工一致性ρ=0.631超BLASER 
- **关键技术点**：端到端S2ST去掉中间文本，BLEU/COMET类指标须先ASR转写，引入转录误差且丢弃声学信息；已有语音域指标仍只针对语义单一维度，无法给出整体质量分。
- **主要指标**：- 语义 vs 人工：S2SCORE-T-QE ρ=0.631 vs BLASER 2.0-QE 0.606（p<0.05） - 说话人相似度 vs 人工ρ=0.862；自然度 vs 人工ρ=0.879 - 统一总分 vs 人工总评：QE ρ=0.714；聚合权重α_T=0.47/α_S=0.28/
- **代码**：暂无 | **Demo**：暂无

---
## [CANDOR: A Multilingual Provenance-Documented Corpus for Dysarthric Speech Research](https://arxiv.org/abs/2611.28930)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-24
- **一句话贡献**：构音障碍ASR研究受制于语料小、几乎全英语、单病因与许可碎片化。CANDOR汇编61个语料库、17种语言、五类病因，注册2,057名构音障碍说话人与19,538名健康对照，共4,469.7小时（含1,178.8小时障碍语音；732名障碍说话人分布14种非英语，194人说Qwen3-ASR完全不支持的6种语言）。以"可审计注册表"公开构成、许可与来源链，给出七语言ASR基线：held-out合成CE
- **关键技术点**：领域标杆TORGO仅8名障碍说话人，综述发现每个非英语语言恰由唯一语料库支撑；跨语言结论建立在两三种语言上，病因效应与语料库效应相互混淆。
- **主要指标**：- 开放许可占比仅语料库29.0%、小时8.2%，量化了再分发瓶颈 - 中文真实CER 33.73%（7人，CI[16.83,59.61]）vs同checkpoint合成4.72%——约7倍差 - 合成增强不迁移：真实+0.11（p=0.884）而匈牙利合成面-15.8点 - severity嵌入h
- **代码**：暂无 | **Demo**：暂无

---
## [ToneMamba: Learning Contextualized Tonal Contours with Boundary-Reset State Space Models](https://arxiv.org/abs/2611.31267)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-25
- **一句话贡献**：针对普通话连读语音中协同发音与时长变异重塑F0轮廓、而Transformer系ToneNet静态边界嵌入无法约束注意力不越语言边界的问题，本文提出边界感知SSM ToneMamba：在Mamba-2中以音节/词/IPU三级边界触发显式状态重置，结合共享权重双向扫描的通道级融合、Gumbel-Softmax动态音节池化与节奏条件门控。在朗读库FCU-VOICE-360与对话库MCDC-8上分别取得9
- **关键技术点**：连读语音中音节F0轨迹受邻近声调上下文与时长变异共同塑造；ToneNet虽用静态边界嵌入标记音节/词结构，但注意力本质上无法阻止token跨语言边界聚合，对时长变异大的自发对话建模不足。
- **主要指标**：- 朗读准确率97.9%，对话准确率74.8% - 关键对比：较ToneNet（97.0%/58.9%）提升+0.9/+15.9个百分点，参数更少（5.4M vs 6.9M） - 消融：仅CE单层重置词级最优（96.2%/63.3%）；节奏修饰器对对话增益最大（72.9%→74.8%） - 表征分析
- **代码**：https://github.com/fcu-slp/ToneMamba | **Demo**：暂无

---
## [Lexical Tone and Word Order Matter in Translation: Prosodic Correspondence Across Languages](https://arxiv.org/abs/2611.31276)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-25
- **一句话贡献**：既有翻译语音韵律对应研究仅限欧洲非声调语言（词级音高相关约0.23-0.25）。本文首次系统开展英语与中、泰、越、日、韩五语言的词级基频与能量对应分析，并提出交叉拟合的词调调节与重排覆盖度分析。结果显示亚洲语言对音高相关（0.082-0.151）全部低于同管线法语参照（0.221）；声调调节提升+0.013~+0.027但差距仍在；日韩时间序配对显著高于语义配对（+0.090/+0.116），表明
- **关键技术点**：先前工作在欧洲配音对上报告词对齐后的正音高/能量相关，但声调语言中F0兼具词义区别功能，可能压低语义对应词的韵律相似度；且原工作假定词序相近，无法区分局部韵律对应与话语级趋势。
- **主要指标**：- 英-中音高ρ 0.129→调节后0.143（+0.015）；英-越0.113→0.140（+0.027）；英-泰0.151→0.164（+0.013），均仍低于英-法参照0.221 - 英-日0.082、英-韩0.124，证实低对应非声调特有 - 重排：平均Kendall距离日0.241、韩0.
- **代码**：暂无 | **Demo**：暂无

---
## [Lightweight Adaptation of Self-Supervised Features using Discovered Spoken-Term Pairs](https://arxiv.org/abs/2611.35657)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-11-30
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：：SSL表征跨语言/跨域会退化，已有适配方法（如SpidR-Adapt）需全模型微调且依赖标注，在真实低资源场景不现实。核心问题是如何仅用少量无标注目标域语音、以极小训练代价完成表征适配。
- **主要指标**：- 英语跨说话人三音素ABX：cAE 5.87% vs 基线6.91%（降1.04点），同说话人4.32% vs 5.35% - 英语同异词整体AP：93.1% vs 基线86.0%；跨说话人SWDP AP提升8.4至21.9点，是主要增益来源 - Xitsonga：cAE WS/AS ABX 2.
- **代码**：https://github.com/camrynx/correspondence/ | **Demo**：暂无

---
## [Auto-BiRQ: Automatic Self-Label Selection Bilevel Random Quantization for Speech SSL](https://arxiv.org/abs/2612.00731)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-02
- **一句话贡献**：针对标注语音稀缺、BEST-RQ的随机码本标签固定无法随模型精化的问题，提出双层自监督框架BiRQ：复用编码器前k层作为标签编码器，对掩码位置生成伪标签，将基于增强标签的上级交叉熵与基于随机投影锚定标签的下级损失联合为双层优化。Auto-BiRQ进一步把标签层选择学成softmax加权，并证明ε-最优性。LibriSpeech 960h上137M Conformer达test-clean/test
- **关键技术点**：HuBERT式迭代重标注能提升表征质量，但需额外的标签编码器与多阶段流水线，显存开销大；BEST-RQ用单次随机码本出标签却永不改进标签。且中间标签层位置依赖人工调参，最优层随深度与语料漂移。
- **主要指标**：- 137M：BiRQ(300轮) WER 5.9%/17.2%（clean/other），BEST-RQ(100轮)为7.1%/20.5%，绝对降1.2/3.3点 - 155M：BiRQ(k=7) 5.0%/12.6%，BEST-RQ为6.8%/19.6%，test-other绝对降7.0点 - 
- **代码**：暂无 | **Demo**：暂无

---
## [Do Better Syllable Boundaries Improve Pure Spoken Language Models?](https://arxiv.org/abs/2612.01115)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-02
- **一句话贡献**：纯语音LM需先以音节边界切分连续语音再池化量化为离散token，而无监督切分质量（ZeroSyl边界F1仅74%）长期被疑为瓶颈。本文将固定速率、无监督、监督线性相位（Spool，F1达93%）与MFA oracle四类边界纳入统一的WavLM特征+球面K-means码本+OPT-125M管线，系统检验边界质量与下游探针的因果关系。结果颠覆直觉：边界精度并非瓶颈，ZeroSyl的74%边界已逼近o
- **关键技术点**：纯语音LM的tokenization管线依赖音节切分，但"边界不准究竟损失多少下游性能"缺乏直接证据。若边界是关键，应投入更好检测器；若不是，整条边界检测模块可被固定速率池化替代。
- **主要指标**：- 边界F1（50ms容差）：ZeroSyl 74%，Spool 93%，MFA 100% - 聚类AMI：三系统分别为60/63/65，码率仅51-53 bit/s - sWUGGY：ZeroSyl 66.6% 优于 Spool 64.8%与MFA 63.9%；固定10Hz达74.2%但码率约翻倍
- **代码**：https://github.com/nicolvisser/spool | **Demo**：暂无

---
## [Can a Voice Change Its Medium? A 0.1%-Parameter Bridge Between Frozen Speech Giants](https://arxiv.org/abs/2612.01594)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-02
- **一句话贡献**：语音生成器与解码器通常靠联合训练紧耦合，难以自由组合独立冻结模型的长处。本文探究一个约0.1%参级的可学习界面能否让冻结TTS生成器直接驱动另一冻结神经编解码解码器：一个纯前馈因果时序桥（标准1.48M参数，最小65K）把生成器自由运行的潜轨迹逐帧翻译到目标解码器的潜流形。实验显示Qwen3-TTS接LiquidCodec后英文WER达0.88%（原生为1.06%），且无需训练任一末端即可继承外部
- **关键技术点**：现有语音系统中生成器与解码器联合训练，更换解码器需重训整栈；此前BridgeCodec类工作只翻译来自录音的确定性潜变量，冻结生成器自回归自由运行、跨异构帧率（6.25–93.75Hz）与编码流形的轨迹能否经极窄接口迁移此前未知。
- **主要指标**：- Qwen→LiquidCodec（1.48M桥）：EN WER 0.88%，SIM-nat 0.673，ViSQOL 2.29；Qwen→Mimi（1.71M）SIM-nat 0.545 - 全调度流式桥R² 87.5%（MR-STFT SC 0.262）；65K桥保留67.5% R²，CPU延
- **代码**：https://www.modelscope.cn/models/OrientLuna/OrTTS-Qwen3-LFM-0.6B | **Demo**：暂无

---
## [Targeted Data Augmentation and Class-Aware Training for Bilingual Nonverbal Vocalization Recognition](https://arxiv.org/abs/2612.03742)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-03
- **一句话贡献**：针对ISCSLP 2026 NVVSpeech Challenge Track 1的中英双语非语言发声识别任务（16类NVV标签、词内容与标签位置需同时输出），本文以Qwen3-ASR-1.7B为底座，从数据、训练、推理三个层面缓解资源碎片化、类别长尾与语言依赖的错误模式。数据层结合带标签语音生成、音色转换与强制对齐的孤立事件插入；训练层在LoRA微调中采用类感知采样与语言-类别相关标签加权；推理
- **关键技术点**：传统ASR普遍丢弃携带副语言信息的非语言发声。本任务需联合完成lexical转录、NVV分类与标签定位，而公开语料覆盖极不均衡：笑、咳嗽、叹气常见，打哈欠、嗳气、鼾声、哼鸣稀缺；同一事件类在中英文中错误模式差异显著，单一全局策略无法兼顾各类的精确率-召回率平衡。
- **主要指标**：- 官方得分：中文66.76（第1）、英文63.56（第2）、双语65.16（第2），超官方基线33.32达31.84分 - 整体micro F1：中文0.636、英文0.619；最佳类中文burp 0.970、snore 0.951，英文throat clearing 0.856；最差为breat
- **代码**：暂无 | **Demo**：暂无

---
## [Personalized and Efficient Speech Intelligence via Near-Sensor Hyperdimensional Computing](https://arxiv.org/abs/2612.03244)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-03
- **一句话贡献**：针对常开式关键词唤醒（KWS）在端侧的算力、能耗与个性化三重约束，本文提出近传感超维计算（HDC）框架：log-Mel特征经免训练固定随机投影编码为双极超向量，个性化通过无梯度的类别超向量在线更新实现，并以ASIC与ReRAM PIM两种近传感架构映射从Mel特征提取到分类的完整流水线。在FSDD/QKSD/GSC v2上，较轻量HDC基线SoundHD精度至多提升11.4%，推理较CNN-HDC
- **关键技术点**：云端语音方案存在隐私与时延问题，而端侧NN模型（DS-CNN、BC-ResNet等）个性化依赖反向传播与训练算力，常开低功耗设备无法承受；现有语音HDC方法又面临特征层面的精度-效率权衡——MFCC丢失谱细节，CNN特征提取器引入每输入时延与参数。且以往工作只加速分类器，忽略了声学特征前端本身的计算与能耗开销。
- **主要指标**：- 精度-时延权衡：较SoundHD绝对精度至多+11.4%，较FFT-CNN-HDC快至多2.5倍、较DS-CNN-S快至多1.9倍，FSDD/QKSD上时延最低 - 个性化：QKSD说话人精度89.7%→95.7%（仅8条标注样本），更新额外开销约8ms（RPi 4B） - 端到端时延与加速（A
- **代码**：暂无 | **Demo**：暂无

---
## [Guided Speaker Embedding Based Multiparty VAP](https://arxiv.org/abs/2612.03513)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-03
- **一句话贡献**：多方轮流说话预测中，MuVAP仅以人脸嵌入作说话人身份线索，脸部被遮挡或移出画面后性能骤降。本文提出gMuVAP：在单声道混合音频上以语音活动标签为条件提取"引导式说话人嵌入"作为音频侧身份档案，与人脸嵌入拼接融合；训练引入identifier dropout模拟两类身份缺失，推理时用自带VAD头自引导迭代更新档案，无需外部日志系统。在AMI上，人脸全部移除时其当前说话人判别准确率52.0%（Mu
- **关键技术点**：MuVAP以人脸嵌入为唯一身份线索，遮挡、转头或出框即致信号断裂；外接日志/识别模块又引入计算开销与流式误差，需内生可流式的鲁棒方案。
- **主要指标**：- Drop 1.0（人脸全移除）：当前说话人判别准确率52.0% vs MuVAP 26.3%（+25.7pp），hold准确率51.9% vs 26.1%，F1 73.0% vs 71.7% - 自然遮挡Seen子集（76事件）：loop F1 70.0% vs 66.4%，判别准确率85.5%
- **代码**：https://github.com/OU-sigma-dis/gmuvap | **Demo**：暂无

---
## [Paxa PoopeyASR: A Syllable-Rate Speech Recognizer for Thai and English](https://arxiv.org/abs/2612.05198)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-04
- **一句话贡献**：泰语ASR目前被0.6B–1.7B多语言大模型主导，它们在公开泰语榜上精度不及百兆级FastConformer，且CPU推理慢一至两个数量级。本文提出50.5M参数的音节级识别器PoopeyASR：帧编码器以50Hz运行，大容量音节编码器只在约4.4Hz的音节率上计算，经无词表CTC解码输出泰文与拉丁文本。借助对Qwen3-ASR-1.7B的表示蒸馏、三阶段训练与GRPO强化，其泰语加权CER达1
- **关键技术点**：大模型微调路线在泰语上精度与效率双输；50Hz帧率计算对信息密度有限的语音音节冗余，论文追求最小计算量与向大教师学习两条路径。
- **主要指标**：- 泰语加权CER：13.33，优于337M OpenSpeech（13.48）、114M FastConformer（16.61）与1.7B Qwen-ASR微调（19.32），比最强LLM基线少34倍参数领先6.0点 - 效率：2.0 GFLOP/s，8线程CPU 161倍实时（22.3秒/小时
- **代码**：https://huggingface.co/paxalabs/paxa-poopeyasr-50m | **Demo**：暂无

---
## [Reveal Time Distribution Distillation: Accelerating Masked Diffusion Text to Speech](https://arxiv.org/abs/2612.05282)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-04
- **一句话贡献**：掩码离散扩散TTS少步推理存在不可逆承诺问题：每次call按置信度排序永久commit一批cell且不回头，砍步数使每组承诺更多、决策更早，质量崩塌（OmniVoice由32步WER 1.526%恶化到4步7.733%）。本文提出RTD：从教师32步轨迹提取每个cell的异步reveal时间与commit前软后验作为蒸馏目标，训练仅0.054%可训参数的LoRA学生。结果8步WER降至1.604%
- **关键技术点**：连续流匹配TTS加速靠剪solver步数即可，而掩码离散解码器还必须决定"哪些类别预测已成熟可定稿"。commit数量由固定schedule aN(k)（shift参数δ=0.1）决定，减少N会放大每组承诺规模并提前不可逆决策，这是少步退化的根源，单纯减步无法解决。
- **主要指标**：- LibriSpeech-PC WER：RTD-8为1.604%（OmniVoice-8为2.332%，改善0.73pp，逼近32步教师1.526%）；RTD-4为2.318%（OmniVoice-4为7.733%，改善5.42pp） - Seed-TTS-en：RTD-8 WER 1.421%，
- **代码**：暂无 | **Demo**：暂无

---
## [When the Output Goes Silent: Diagnosing Temporal Readout Mismatch in Streaming Sortformer](https://arxiv.org/abs/2612.05889)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-04
- **一句话贡献**：针对流式端到端说话人日志中"全槽抑制"失效模式——单人语音时四个说话人槽全部被判为不活跃、占基线漏检时间48.2%——本文对Streaming Sortformer读出机制作机理诊断，发现pre-head表征仍保留可区分"被抑制语音"与"真静音"的证据，可经有序时序上下文读出。据此提出HTR（隐证据Top-Slot恢复）：一个挂在冻结骨干上的轻量因果读出器，无需重训练。在0.32s/1.04s/1
- **关键技术点**：Streaming Sortformer的speaker head将每帧隐状态独立映射为四槽活跃分数，单人语音下会出现全零输出；漏检究竟源于表征丢失语音信息还是读出层未利用已保留信息并不清楚，现有补救手段（调阈值、重训练）未触及根因。
- **主要指标**：- 池化DER（0.32s/1.04s/10s）：23.41→19.33、23.50→18.86、21.91→17.28，降4.08–4.64点 - 关键对比：Global-Threshold重调落后HTR 2.89–3.36点，Temporal-Logits落后2.39–2.61点；抑制帧漏检削减
- **代码**：暂无 | **Demo**：暂无

---
## [The Corrupted Yardstick: Clean References Can Mislead Head Attribution under Audio-Pipeline Corruption](https://arxiv.org/abs/2612.07640)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-07
- **一句话贡献**：在冻结音频-文本对比模型上做注意力头归因与修复时，"干净参考嵌入"这一锚点本身也会被编解码、带限等真实音频管线污染，可能成为失真量尺。本文将文本原型打分的跨模态因果信号与参考嵌入相似度的单模态信号在105个条件下系统对比：文本锚点平均更优（GLAP脆弱骨干池化+0.80分，全体+0.38），且在Qwen2-Audio-7B上文本锚点修复使WER降6.9点而参考锚点反升2.7点。优势集中在脆弱骨干与
- **关键技术点**：既有的注意力头因果归因研究默认干净参考嵌入是无偏锚点，但真实交付管线（codec、重采样、削波）会把畸变同样施加到校准与参考路径上，导致"以畸变量尺度量畸变损伤"的隐患，此前无人量化该隐患对头排序与修复效果的误导。
- **主要指标**：- 文本−单模态配对差（K=20）：GLAP污染池+0.80[+0.34,+1.28]，105条件全体+0.38[+0.18,+0.60] - GLAP三种子九格电池：+2.93[+2.59,+3.24]；异质混合噪声下+3.13[+1.55,+5.16]，为单源匹配值的1.8倍 - 语音LLM（b
- **代码**：暂无 | **Demo**：暂无

---
## [Who Is AI Singing As? Singer-Timbre Misuse Detection in AI Music](https://arxiv.org/abs/2612.10455)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-08
- **一句话贡献**：AI翻唱歌曲（如"AI孙燕姿"）在平台上泛滥，DeepFake检测只能回答"是否AI生成"，无法回答"AI在模仿谁的声音"。本文提出真实-合成歌手身份核验任务，构建44歌手、111小时的歌声转换基准，发现预训练说话人核验模型在真实-合成对上EER从约12.6-16.4%恶化到22-25.8%，存在显著身份鸿沟。作者提出TimbreTrace：用真实+真实-合成混合三元组做软间隔对比后训练。留出测试
- **关键技术点**：音色仿冒攻击的核心是身份盗用而非生成真伪，现有SV/SV模型仅在真实语音上训练，跨真实-合成域的身份一致性未被建模；且缺少成对的歌手真实-合成基准来量化这一鸿沟。
- **主要指标**：- 留出集RS EER：ERes2Net 25.83%→13.88%，CAM++ 25.29%→13.50%（AUC 0.9330），ECAPA-TDNN 22.00%→14.00% - 15068次试验合并：ERes2Net+TimbreTrace EER 9.94%、AUC 0.9633，优于A
- **代码**：暂无 | **Demo**：暂无

---
## [AccentGrad: Diffusion-Based Accent Conversion with Density Ratio Guidance and Phonetic Embedding Conversion](https://arxiv.org/abs/2612.10594)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-08
- **一句话贡献**：本文面向非平行、无参考口音转换：在不配对、推理时不提供目标口音参考语音的条件下，把输入语音口音改向目标口音，同时保留语言内容与说话人身份。作者在此前VoiceGrad潜空间扩散框架上提出AccentGrad，引入密度比引导DRG（以全量/正类/负类三个独立打分网络外推目标分布）与音系嵌入转换PEC（ACVAE将BNF条件嵌入映射到目标口音）。在142说话人、74,187条语料上，非美→美音实验取得
- **关键技术点**：现有口音转换多依赖平行伪配对数据或推理期目标口音参考语音，且扩散模型的条件引导（如CFG）难以显式对比目标与非目标口音分布；而瓶颈特征BNF本身会混入源口音发音信息，直接作为条件会削弱转换效果。
- **主要指标**：（非美→美，PEC+DRG默认配置）： - 口音：CommonAccent目标类率74.42%、GenAID 50.47%、AECS 0.916；最强基线STG仅65.05%（+9.4pp） - 质量/身份：UTMOS 3.795、SECS 0.672、WavLM-SECS 0.789、CER 14
- **代码**：暂无 | **Demo**：暂无

---
## [UniGen: Towards Unified Multimodal Generative Modeling for Simultaneous Language-Guided Speech and Image Synthesis](https://arxiv.org/abs/2612.10625)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-08
- **一句话贡献**：针对统一多模态模型在扩展新模态时容易灾难性遗忘原有生成能力且全参数训练代价高昂的问题，本文提出UniGen：以预训练自回归图像生成器LlamaGen（约1B参数）为共享骨干，注入突触自适应层并外挂轻量语音分支，实现单次前向同步产出语音与图像。仅训练225M参数、单张H100训练两天，语音分支WER达10.64%、MOS自然度4.03（超CosyVoice2的3.92），图像IS 7.15基本保持原
- **关键技术点**：现有多模态统一生成依赖大规模混合模态重训或全参数微调，代价高且常导致骨干原有图像生成质量崩塌；同时社区缺乏度量文本、语音、图像跨模态语义一致性的评估手段。
- **主要指标**：- 语音：解码器深度8时WER 10.64%、CER 6.06%，同深度基线22.65%、15.26%，绝对下降逾12个百分点 - MOS自然度4.03±0.14，高于CosyVoice2（3.92）与VITS（3.88）；可懂度4.11略低于两基线 - 图像IS 7.15±1.27，较原始Llam
- **代码**：暂无 | **Demo**：暂无

---
## [OmniDeBERTa: Replacing Modality Towers with One Efficient Encoder that Embeds, Decides and Writes across Text, Images and Speech](https://arxiv.org/abs/2612.11176)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-08
- **一句话贡献**：针对多模态编码器中模态塔参数与延迟随模态数线性叠加的问题，本文提出OmniDeBERTa：用单一16层DeBERTa主干（d=768）统一嵌入文本、图像与语音，仅附加约1.4M参数的轻量stem和每层3个按模态路由的FFN专家，以EmbeddingGemma-2为唯一teacher蒸馏。115M激活参数的Embedder-300M在MTEB得66.3（teacher 67.5），MAEB语音距te
- **关键技术点**：主流全模态编码器采用"每模态一座独立塔+融合层"结构，参数与推理开销按模态叠加；本文尝试用单一完全共享主干取代全部模态塔。
- **主要指标**：- 文本：Embedder-300M MTEB 66.30（teacher 67.53），Embedder-100M仅30M激活得65.27，保留teacher 96.7% - 语音：MAEB 51.7 vs teacher 52.9；Base ASR LibriSpeech 3.59%/7.29%
- **代码**：暂无 | **Demo**：暂无

---
## [Which Mandarin Speakers Should Validate a Dialect Detector? Estimating Local False Alarms at a Fixed Recall](https://arxiv.org/abs/2612.12657)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-09
- **一句话贡献**：方言检索器部署前的本地误报代价无从预知：官话方言与标准普通话高度相似，跨地区普通话样本能否替代目标地区说话人做验证一直未被量化。本文在KeSpeech上提出说话人不相交、固定召回率的评测协议，用HuBERT九类检测器与Qwen3-ASR线性探针，分别以本地、跨地区、混合验证集估计误报率并与留出本地说话人的真实值对比。结果显示50%召回下八种方言的本地与跨地区误报率差距最高26.2个百分点，且差距方
- **关键技术点**：通用ASR对方言音频只给粗粒度语种标签，地理元数据又常与说话人实际方言不符；研究者需用声学方言检测器从档案中检索区域语音，而部署前必须估计目标召回下的误报率，跨地区普通话验证是否能迁移到目标地区双语双方言说话人此前无人验证。
- **主要指标**：- 50%召回下本地与跨地区误报率差距：东北+26.18pp、江淮+20.55pp、北京+13.82pp，八方言中跨地区一律低估本地误报 - 每折15名本地说话人：期望MAE为4.92至7.27pp，在91.3%至99.8%的试验中优于84至109名跨地区全量面板；K=30时降至3.97至5.89p
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond Intelligibility: Minute-Long Lip-to-Speech](https://arxiv.org/abs/2612.12748)

- **方向**：语音大模型（唇动到语音生成） | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-09
- **一句话贡献**：现有唇到语音（L2S）研究一律在短句上评估，分钟级长语音中出现的语义漂移与跨句矛盾被完全掩盖。本文构建AVOLA-360基准：360段恰好1分钟的视频，覆盖演讲、独白与对话三类场景，并定义语义保真度、语篇连贯性、语言流畅度三个内容指标；同时提出C3LS级联系统，以视觉语音识别、LLM段落级纠错、唇动/文本条件语音合成依次衔接。实验在LRS3上取得15.53%的VSR WER（仅用公开标注视频方法中
- **关键技术点**：短句WER评估系统性高估L2S真实能力：一分钟语音里模型可保持单词可懂却丢失论点、前后矛盾；现有基准与指标均无法刻画这种内容级退化，端到端模型也缺乏段落级语言上下文来纠正视觉识别错误。
- **主要指标**：- LRS3 VSR WER：15.53%，为仅用公开标注视频方法中最优（USR2.0为17.6%，DLLM-VSR为19.4%） - AVOLA-360离线：WER 13.44%（最优基线DiVISe 22.99%），Fi-loss 5.3 vs 16.1，C 0.97 vs 3.35 - 流式6
- **代码**：暂无 | **Demo**：https://yuasaiko.github.io/beyond-intelligibility/（项目页）

---
## [Cross-Lingual Voice-Preservation Evaluation in Speech-to-Speech Translation](https://arxiv.org/abs/2612.14337)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：语音到语音翻译（S2ST）的音色保持评估本质是跨语言比较：源参考与翻译输出语言不同，导致说话人编码器产生语言相关的分数偏移。论文首次系统刻画这种"排序不稳定性"——标准WavLM评估器在切换参考语言时会逆转22.09%的成对偏好。作者提出两阶段评估器适配框架：Stage 1做双语身份适配（监督对比+相似度保持+交替语言域混淆正则），Stage 2将目标语言参考下的教师排序蒸馏到仅用源参考打分的评估
- **关键技术点**：S2ST评估中说话人相似度必须在不同语言音频间比较，而ASV编码器对语言高度敏感，产生非均匀的跨语言分数偏移，使候选输出相对排序随参考语言切换而翻转；更可靠的做法（用目标语言参考打分）在实际中常不可得，因为新说话人往往没有目标语言录音。
- **主要指标**：- Human PairAcc：78.53%（WavLM基线71.75%，+6.78pt；优于TidyVoice GRL 69.49、SimAM-ResNet34 73.45） - Proxy PairAcc：75.26%（基线71.44%，+3.82pt） - 排序逆转率：17.73% vs 基线
- **代码**：https://github.com/QwenAudio/FunResearch/tree/main/S2ST-VoiceEval | **Demo**：暂无

---
## [TSA²: Trustworthy Speech AI for Traffic Stop Analysis](https://arxiv.org/abs/2612.14149)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：本文面向LAPD执法记录仪（BWC）交通拦停录音的大规模自动化分析，解决人工审查不可扩展、既有语音管线缺乏LLM事件识别验证的问题。作者标注1,005段真实拦停视频（约226小时），构建"前景/背景说话人分离→ASR→LLM事件识别"级联管线，识别Step Out、戴手铐、假释核查、武器询问、DUI询问五类程序事件。全自动管线宏F1达0.749，反超使用人工转写输入的0.745，证明自动语音处理输
- **关键技术点**：交通拦停是最常见的警民接触场景，BWC视频量庞大但受隐私访问限制、人工逐段审查成本高昂，难以系统性监督。先前工作虽搭建语音管线，但未引入LLM做事件识别、也未评估现代模型；本文是首个在真实BWC数据上验证"全自动语音管线+LLM事件识别"端到端可行性的研究。
- **主要指标**：- 全自动管线（FG/BG-ASR+Qwen3.8-27B）：宏F1 0.749；人工转写输入：0.745；oracle ASR：0.697；Always-Yes基线：0.634 - 视频级WER：oracle 23.87% vs 自动59.94%，插入率4.77%→35.41%（分离虚警为主要瓶颈
- **代码**：https://osf.io/py6md（仅标注手册与培训材料，数据未开源） | **Demo**：暂无

---
## [Gender-Aware Explainable AI for Parkinson's Disease Detection from Speech: A Speaker-Level Re-evaluation with Bias Mitigation](https://arxiv.org/abs/2612.16370)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：本文针对语音帕金森病（PD）检测中录音级划分导致的指标虚高与性别捷径学习问题，在UCI数据集470（252名说话人、756条录音、752维声学特征）上开展严格的说话人级重评测与性别偏差缓解研究。作者以10次重复的5折嵌套交叉验证对比10个模型家族，并用TreeSHAP做稳定性与性别分层归因分析。结果显示录音级XGBoost准确率0.885在说话人级降至0.829，所有模型AUC虚高0.059–0.
- **关键技术点**：既有PD语音检测研究多按录音随机划分训练/测试集，同一说话人语音同时出现在两侧造成信息泄漏——原文获奖管线中85.5%的测试录音来自训练集已见说话人。同时PD患病率存在显著性别差异（男性82.3% vs 女性66.4%），声学特征极易携带性别信息，模型可能借性别捷径分类，导致男女错误率不平等。
- **主要指标**：- 说话人级XGBoost/LightGBM：AUC 0.877（95%CI 0.833–0.916），平衡准确率0.784，敏感度0.80，特异度0.77 - 录音级vs说话人级准确率：0.885 vs 0.829，仅1%的说话人划分能达到0.885；全部10个家族AUC虚高+0.059~+0.1
- **代码**：https://github.com/ParisaRostaami/gender-aware-pd-speech | **Demo**：暂无

---
## [VoiceJudge: Human-Aligned Reward Models for Multidimensional Speech Evaluation and Post-Training](https://arxiv.org/abs/2612.18832)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-14
- **一句话贡献**：VoiceJudge 是面向中文合成语音九个感知维度（自然度、清晰度、表现力、标点停顿、句内停顿、强调、音节省略、音节弱化、中英切换自然度）的纯音频奖励模型族，基于 90667 对人声标注偏好数据构建。模型由冻结的中文 HuBERT 编码器加各维度独立打分头组成，对每条音频独立评分，以分数差预测听者偏好。自然度模型在内部测试上与听者一致率 67.35%（跨系统 76.40%），外部集 59.49%
- **关键技术点**：现有 TTS 评估过度依赖转写正确率与说话人相似度，无法捕捉停顿错位、重音落错音节等韵律层面差异；UTMOS 仅回归 MOS，SpeechJudge 需成对联合比较且对输入顺序敏感、依赖文本，缺少逐维度的标量奖励用于多种后训练算法。
- **主要指标**：- 自然度内部一致率：67.35%（跨系统 76.40%，系统内 55.80%） - 外部 158 对：正确 94 对（59.49%），较最强基线 SpeechJudge-GRM（91 对，57.59%）高 3 对，亦超 Gemini 3.1 Pro Preview（56.33%） - 受控探针：削
- **代码**：https://github.com/ASLP-lab/VoiceJudge | **Demo**：https://aslp-lab.github.io/VoiceJudge-demo-page/

---
## [OmniMemory: Towards Unified Omnimodal Memory for Long-Horizon Interactive Assistants](https://arxiv.org/abs/2612.17453)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-14
- **一句话贡献**：针对长时视听流中跨片段上下文碎片化、早期解读错误持续存在、文本化导致感知信息丢失三大问题，本文提出免训练的统一视听记忆框架 OmniMemory。其以全模态模型 Qwen3.5-Omni-Plus 为骨干，经渐进式构建、回顾性审计与查询感知路由三类机制维护情景、核心、原生三个互补记忆库，并在记忆中显式保留转写、说话人归属、情感语气与环境声/音乐。论文在三个长时基准上取得最高整体准确率，较最强基线 
- **关键技术点**：长时交互助手须对不断累积的视听经验反复推理，而上下文与算力有限。现有方法主要组织视觉观测与纯文本转录，独立 ASR 与说话人识别级联的错误无法自愈，副语言与环境声细节在文本化中丢失。
- **主要指标**：- M3-Bench-Robot 整体：56.7%（Video-RAG 54.2%） - M3-Bench-Web 整体：71.5%（Video-RAG 66.2%，+5.3 个百分点） - VideoOdyssey-AV：Sound 50.4%、Music 51.0%、Speech 64.9%，音
- **代码**：https://github.com/Donghua-Cai/OmniMemory | **Demo**：暂无

---
## [Certified Frame Pruning for CTC-Based Speech and Text Recognition](https://arxiv.org/abs/2612.18572)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-14
- **一句话贡献**：在基于CTC的语音与场景文字识别中，解码器常需对同一帧后验反复检索多个关键词或为词表打分，而现有帧剪枝方法仅保证贪心转写不变，无法保证下游查询决策不变。本文提出可认证的帧剪枝：证明删帧的编辑Wasserstein-1距离恰等于期望转写长度的减少量，据此导出失真预算下的动态规划最优算法与后向贪心算法，并给出关键词决策、词表胜者的认证充分条件及帧恢复机制。在六个语音/OCR基准上，贪心剪枝删除51.1
- **关键技术点**：录音与词图的帧数远超输出字符数，Blank Collapse、尖峰窗口（SWD）、KOO等局部规则只保证贪心转写不变，但删除一个高空白概率中间帧会改变其他转写的概率分布，阈值附近的关键词判定或概率质量极小的词表胜者（IIIT5K示例中50词词表仅占全模型概率5.29e-5）因此被翻转，现有方法缺乏分布级失真度量与决策一致性保证。
- **主要指标**：- 删帧率（预算0.05）：贪心51.15%-69.42%，优于最优静态规则50.12%-69.14%、Blank Collapse 33.77%-62.09%、SWD 22.29%-59.94%、KOO 0.27%-44.14% - 关键对比：贪心与精确DP相差不超过0.02个百分点，五OCR分池
- **代码**：暂无 | **Demo**：暂无

---
## [Active Listening: Learning to Move for Embodied Target Speech Extraction](https://arxiv.org/abs/2612.18140)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-14
- **一句话贡献**：针对具身声场景中麦克风阵列固定位姿制约目标语音提取性能上限的问题，本文提出"主动聆听"任务与AL-PPO框架，将机器人运动本身建模为语音提取的可控变量：智能体基于纯音频因果观测（多通道谱、固定波束成形输出、SRP-PHAT特征与ECAPA-TDNN说话人嵌入）在7个离散动作上做序贯决策，经行为克隆加PPO微调的三阶段管线训练。在6×5×3米仿真房间与LibriSpeech混合语料上，AL-PPO达
- **关键技术点**：传统麦克风阵列处理仅在固定几何下优化波束成形系数，无法摆脱位姿先天声学不利导致的性能上限；音视频导航以抵达声源为目标，不直接优化提取质量且依赖视觉输入；现有主动听觉工作未将纯音频多通道观测与波束成形提取联合建模。
- **主要指标**：- ΔSI-SDR：12.754 dB（T60=200毫秒；Oracle为15.965 dB，DOA为2.905 dB） - ΔSIR：11.988 dB（MVDR为5.371 dB） - 成功率SR：90.0%（AV-Nav为58.5%，Oracle为98.9%） - 碰撞率：3.7%（Rando
- **代码**：暂无 | **Demo**：暂无

---
## [One Detector Can Catch Them All: Unified On-device AI Audio Detection](https://arxiv.org/abs/2612.19189)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-15
- **一句话贡献**：针对AI音频检测器类型割裂、对变换脆弱、资源开销大三大部署障碍，本文提出首个覆盖语音/音乐/音效的统一检测框架。作者聚合15个基准构建300万样本、230+生成器的统一数据集，测量发现现有架构AUROC虽达0.91，但0.5%FPR工作点下TPR仅约30%。为此提出模型无关、免数据的训练挂具Rubato，将采样率与codec元数据作为可学习输入并保留48kHz高频信号，使低FPR检测提升逾13%，
- **关键技术点**：现有检测器只针对语音deepfake或AI音乐单一类型，音效完全空白；真实音频到达用户前经历压缩、重采样、编辑等多轮变换，低误报约束下检测率骤降；而鲁棒的SSL基础模型需数GB显存，迫使数据上云，端侧部署不可行。
- **主要指标**：- 基线最优Wav2Vec2-BERT：平衡总体AUROC 0.94、EER 0.13，TPR@0.5%FPR仅0.39；语音子集TPR低至0.06 - LCNN+Rubato：总体TPR@0.5%FPR由0.26升至0.39（+13点），音乐0.45→0.58、音效0.46→0.61，AUROC/
- **代码**：暂无（承诺论文接收后开源复现脚本） | **Demo**：暂无

---
## [Audio-Compass: Reference-free Component-wise Evaluator for Audio-Text Semantic Alignment](https://arxiv.org/abs/2612.26688)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-17
- **一句话贡献**：针对现有音频-文本对齐指标只关注"出现了什么声音"、忽视"声音如何呈现及时间关系"、且分量级评估方法（如X-ACE）依赖昂贵人工参考文本的问题，本文提出Audio-Compass：基于Qwen3-Omni-30B-A3B构建的30B免参考分量级音频评委，对声音事件、声源、声学属性、时间关系四个语义分量及总体对齐打分，并输出结构化理由。团队先用"感知-推理"级联管线构建Compass-105k训练集
- **关键技术点**：BLEU/CIDEr等词面指标只度量文本重叠，CLAPScore难以捕捉细粒度语义；X-ACE虽能做分量级评估但需要人工参考caption，而生成音频通常无参考可用。现有指标系统性漏检"如何发声"（属性）与"何时发生"（时间关系）类错误。
- **主要指标**：- Compass-Hallucination成对准确率：声学属性81.25%、时间关系79.93%、宏平均87.27%，均为免参考方法最高 - 关键对比：宏平均较最强免参考基线Qwen3-Omni(FLEUR)的84.89%提升2.38个百分点；时间关系较MS-CLAP的45.60%提升34.33
- **代码**：暂无（计划ICLR 2027评审结束后开源模型、Compass-105k数据集与评测代码） | **Demo**：暂无

---
## [SyDH: An Audiovisual Speech Corpus of Audio-Driven Digital Humans](https://arxiv.org/abs/2612.26353)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-17
- **一句话贡献**：本文发布 SyDH——首个面向语音感知与识别研究的音频驱动数字人（audio-driven talking-head）视听语料库。语料以 GRID 句子语音为驱动源，通过工业级流水线（Character Creator 4 建模 + NVIDIA Audio2Face 生成 52 维 ARKit blendshape + Unity 1080p/60fps 渲染）合成 27,200 段 3 秒视频
- **关键技术点**：音频驱动数字人已大量部署于视频通话、客服等场景，但现有说话人头像数据集（VOCA、MEAD、DDH-QA 等）多服务于美学生成，合成流程重观感轻功能性，缺乏可系统研究"合成视觉语音如何影响人类/机器语音理解"的公开视听语料；真实人脸数据又涉及肖像权与采集成本问题。
- **主要指标**：- 视频质量：CPBD 0.537、NIQE 10.77、VSFA 3.46/5、SimpleVQA 4.17/5、UVQ 4.22/5 - 唇音同步：LSE-C 4.20、LSE-D 8.96 - 表情消融平均 WER：k=0 时 7.92% → k=1.75 时 2.12%（最优区间 k≈1.2
- **代码**：https://github.com/mtec-TUB/SyDH | **Demo**：暂无

---
## [Structured Cross-Modal Bottleneck for Robust Active Speaker Detection](https://arxiv.org/abs/2612.26002)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-17
- **一句话贡献**：本文针对主动说话人检测（ASD）中现有模型过度依赖唇部运动形成"捷径偏置"、在遮挡与模糊等退化场景下性能骤降的问题，提出结构化跨模态信息瓶颈框架：将视觉特征经双 MLP 投影拆分为说话人相关与无关两个子空间，并以三个互信息目标（最大化与音频的对齐、最小化无关分量泄漏、最小子空间冗余）结合随机掩码训练加以正则。模型仅 1.07M 参数、0.62G FLOPs，在 Columbia/Talkies/W
- **关键技术点**：TalkNet、LoCoNet 等 ASD 方法虽精度较高，但主要依赖唇部区域这一强判别局部特征，形成捷径学习；一旦出现唇部遮挡、模糊或跨域分布偏移，性能大幅崩塌（如 TalkNet 在 Columbia 唇部 COCO 遮挡下跌 29.2 点）。轻量方法 Light-ASD/LR-ASD 改善了泛化但未从表征结构上消除对固定区域的依赖。
- **主要指标**：- AVA-ActiveSpeaker in-domain mAP：93.9%（Light-ASD 复现 93.6，基本持平） - 跨域（无微调）：Columbia F1 85.1、Talkies mAP 89.2、WASD mAP 85.6，较最强基线 LR-ASD/Light-ASD 分别 +2
- **代码**：暂无 | **Demo**：暂无

---
## [Gemjev-EG2: Extensible Single-Pass Audio Decisions with Typed Decision Tokens on EmbeddingGemma 2](https://arxiv.org/abs/2612.27526)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-18
- **一句话贡献**：手机端常需对同一段音频同时输出质量评分、说话人验证、噪声类型与SNR等多种决策，传统方案要么每个任务一个专家模型，要么用自回归音频大模型逐token解码，成本高且新增任务会扰动已有输出。本文提出Gemjev-EG2：在开放端侧多模态嵌入模型EmbeddingGemma 2（EG2）上，以冻结的Gemma 4 E2B Conformer为音频编码器、EG2文本主干为双向决策trunk，为每个决策附加
- **关键技术点**：共享编码器+独立head的方案每个head只能看到池化统计量，无法定位时间上的证据（如词间噪声、间歇卡车声）；音频LLM以文本作答需多步串行解码、MOS/SNR等连续目标须离散化，且微调新任务会改变所有已有答案。DETR/Q-Former式学习型query因互相注意而不满足"加任务不动旧输出"。
- **主要指标**：- 空间质量：平均PCC 0.770；单声道质量：0.864（外部集0.738） - 说话人验证：VoxCeleb1-O EER 1.85%（AS-Norm后1.74%），495人全对评估TPR@FAR=1e-4为70.6% - 噪声：检测准确率99.28%、6类类型准确率87.5%、盲SNR MA
- **代码**：暂无 | **Demo**：暂无

---
## [From Zero-Shot to Fine-Tuned: Speech-in-Noise Intelligibility Benefits Across Open-Source Voice-Cloning Systems](https://arxiv.org/abs/2612.40385)

- **方向**：语音大模型 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-24
- **一句话贡献**：本文解决克隆语音噪声可懂度收益此前仅来自单一商业系统（ElevenLabs）、且从未对比零样本与说话人微调策略的问题。作者在ARU语料10名英音说话人、80句IEEE句子上，对XTTS-v2、F5-TTS、Fun-CosyVoice3、Fish Audio S2 Pro四个开源系统各生成零样本与微调克隆，混入 speech-shaped 噪声（SNR −6/−3/0/+3 dB）共32,000条刺
- **关键技术点**：已有克隆可懂度研究几乎全部依赖闭源 ElevenLabs 或单一说话人对比，架构与版本不可复现；且全部只做零样本合成，说话人参数自适应（微调）对噪声可懂度的影响未知，此前仅验证过干净语音 WER/CER 层面。
- **主要指标**：- 人声对比：−6 dB 时五条件显著占优（+3.6%~+16.2%），−3 dB 八条件占优（+4.3%~+16.0%），0/+3 dB 九条件全部占优但收窄至+1.3%~+6.3%与+1.3%~+2.2% - 微调效应：XTTS-v2 −6 dB +8.3%；Fun-CosyVoice3 −4.
- **代码**：https://github.com/YangCHAO-src/tts-voice-cloning-intelligibility | **Demo**：https://huggingface.co/datasets/yang-chao/voice-cloning-tts-intelligibility-stimuli

---
## [Pretraining Objective, Not Input Representation, Shapes Item-Level Severity Classification of Korean Articulation Disorders](https://arxiv.org/abs/2612.40546)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-24
- **一句话贡献**：本文研究小规模韩语构音障碍语料中"词条级"错误严重度分类（PCC≤50 判为高错误项）究竟由输入表征还是预训练目标决定。作者在固定分类器、数据划分与标签的前提下，系统对比 Log-mel CNN-BiLSTM、AST、XLS-R、HuBERT、WavLM、韩语 ASR 微调 wav2vec2、Whisper 系列及手工组合特征共十种表征，并用匹配 checkpoint 对分离预训练目标与模型规模的
- **关键技术点**：临床语音严重度分类可用谱特征、自监督编码器或 ASR 编码器等多种前端，但既有文献混用模型、分类器与数据划分，无法判断性能差异来自预训练目标还是表征本身；且韩语儿童构音障碍数据极少，缺乏词条级（而非说话人级）证据。
- **主要指标**：（item 级 AUC）： - 最佳表征：Whisper-large-v3 CV 0.955 / 留出 0.960；Whisper-medium 0.953；韩语 wav2vec2 0.941；WavLM 0.888；HuBERT 0.896；Log-mel CNN-BiLSTM 0.794；AST
- **代码**：暂无（分析代码可向通讯作者索取，临床数据因儿童隐私不公开） | **Demo**：暂无

---
## [Learning Progressive Frame Compression in Speech Encoders](https://arxiv.org/abs/2612.43485)

- **方向**：语音前端 | **子方向**：Other | **评分**：7/10 | **日期**：2026-12-27
- **一句话贡献**：预训练语音编码器需处理长帧序列（Whisper 用 1500 帧表示 30 秒音频），自注意力开销随长度二次增长，而相邻帧信息高度冗余。本文提出在编码器层间学习渐进式帧压缩：每层由可微门控决定"剪枝"单帧或"合并"相邻帧，与下游任务联合训练并施加稀疏惩罚。在 CoVoST 2 四语 ASR 与语音翻译上，Whisper-small 在 50% 稀疏度下 WER 从 16.68 降至 15.10、T
- **关键技术点**：现有加速方法多靠层相似度合并（如 A-ToMe）或减少深度，但一帧是否冗余并不取决于其与邻居的相似度——其信息可能已散布在其他帧中；同时随机跳层（LayerDrop）会严重损害性能，需要在压缩帧序列上学习端到端最优的策略。
- **主要指标**：- Whisper-small（50% 稀疏）：合并 WER 15.10 / BLEU 29.91 / TTFT 69.7ms / RTFx 788，剪枝 WER 15.82 / TTFT 60.2ms / RTFx 902 - Qwen3-ASR（40% 稀疏）：剪枝 WER 13.74 / TT
- **代码**：暂无（论文声明"代码将公开"，未给链接） | **Demo**：暂无

---
