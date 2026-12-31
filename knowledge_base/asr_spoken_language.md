# ASR SPOKEN LANGUAGE（按评分降序）

共 139 篇

## [VIB-AVSR: Variational Information Bottleneck for Audio-Visual Speech Recognition](https://arxiv.org/abs/2606.29632)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-06-28
- **一句话贡献**：VIB-AVSR提出将变分信息瓶颈方法应用于音视频语音识别，通过优化模态融合过程中的信息流动，减少冗余信息的同时保留任务相关特征。方法在多个AVSR基准数据集上验证，有效提升跨模态表示的鲁棒性，特别在噪声环境下表现优异。
- **关键技术点**：基于信息瓶颈理论的自适应模态融合框架，通过变分推断学习最优的跨模态表示。
- **主要指标**：在噪声条件下WER相对降低15%，跨模态一致性提升12%。可视化分析证实信息瓶颈有效过滤了无关噪声信息。
- **代码**：https://github.com/PiyushArora1010/VIB-AVSR | **Demo**：暂无

---
## [REDDIT: Correcting Model-Generated Timestamp Drift in ASR without Forgetting via Replay-Based Distribution Editing](https://arxiv.org/abs/2607.05364)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-07-06
- **一句话贡献**：现代自回归ASR系统可将时间戳作为解码token输出，实现无需帧级对齐器或推理时后处理的时间戳转写。但本文发现生成的时间戳在长非语音跨度上会发生漂移：转写文本可能看起来合理，但解码的时间轴已偏离音频。针对这一问题，作者研究了15个带时间戳的ASR和音频语言系统在间隙和长间隙基准上的表现。发现朴素的时间戳修正微调虽能改善对齐，但会严重损害非目标ASR行为，暴露遗忘问题。提出REDDIT(REplay
- **关键技术点**：基于Whisper-tiny等自回归ASR系统，时间戳作为解码token序列的一部分输出。REDDIT框架包含两阶段：(1)重放分布编辑阶段：在模型自身的重放解码器上下文上编辑时间戳目标分布；(2)编辑前缀精炼阶段：应用短编辑前缀进行精炼。
- **主要指标**：在Whisper-tiny上：长间隙mIoU从38.7%→95.0%，混合间隙域外AAS从2752ms→223ms，CV-en MER保持41.3%(vs 普通SFT微调524.2%)。仅用34.9小时目标修正音频，更新1.6%参数。 **基线对比** 普通SFT decoder tuning会导致
- **代码**：暂无 | **Demo**：暂无

---
## [The Trade-off Was in the Labels: Causal Supervision for Turn-Aware Streaming ASR](https://arxiv.org/abs/2609.04225)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-07-12
- **一句话贡献**：语音智能体的核心难题是判断用户何时说完话：VAD 加静音超时（业界默认方案）无法区分话内停顿与话间停顿，任何单一超时阈值都无法同时应对"读电话号码""one-word 命令""长问题"三类话轮。本文提出首个开源的 turn-aware 流式 ASR 完整训练配方：在 Qwen3-ASR-0.6B 上接一个 LoRA 适配器，用约两万条合成样本、单卡数小时训练，使一个 checkpoint 同时具备
- **关键技术点**：现有端点检测路线（VAD+静音超时、下游分类器、或与识别器联合训练）都只间接获取"语义完整度"这一本应收音机副产品，且各开源/商用系统均未披露训练方法与标注规程。核心发现在于：用离线语料训练流式决策会系统性违反因果性——离线 clip 被强制对齐切成"说话即结束"，标签依赖决策点之后的音频（未来信息），作者称之为 clairvoyant 标签，会造成训练振荡和虚假的"召回-精度 Pareto 前沿"。
- **主要指标**：- 端点（25 段 dev）：0.969 边界召回、P50 0.39 秒、P95 0.70 秒、0.3 次 false fire/分钟；fresh 50 段 0.924/0.42 秒/0.2 次 - 统一模型（100 段 held-out）：0.982 边界召回、1.30 次 false fire/
- **代码**：https://github.com/19PINE-AI/turn-aware-asr | **Demo**：https://01.me/research/turn-aware-asr

---
## [Unified Gradient Projection: Language-Balanced Continual Learning for Multilingual Low-Resource ASR](https://arxiv.org/abs/2607.11163)

- **方向**：语音前端（ASR） | **子方向**：ASR | **评分**：9/10 | **日期**：2026-07-13
- **一句话贡献**：Whisper等大规模预训练ASR模型表现出强大的多语言能力，但在低资源语言上微调时常导致灾难性遗忘。现有方法难以调节多语言设置中的跨任务干扰，优势语言会 bias 优化。本文提出Unified Gradient Projection (UGP)，在统一投影空间中使用语言平衡回放的参考梯度约束参数更新，通过均衡每种语言的贡献减少主导语言偏差。在Whisper-large-v3上实现接近零的平均遗忘
- **关键技术点**：基于Whisper-large-v3的持续学习框架，通过统一梯度投影空间实现语言平衡的参数更新。
- **主要指标**：在Whisper-large-v3上实现接近零的平均遗忘。与现有方法相比，在保持新语言学习能力的同时显著减少遗忘。跨语言稳定性得到改善。
- **代码**：暂无 | **Demo**：暂无

---
## [VAD to the Bone: Ultra-Tiny Speech Activity Detection for Edge Deployment](https://arxiv.org/abs/2607.25870)

- **方向**：VAD | **子方向**：ASR | **评分**：9/10 | **日期**：2026-07-28
- **一句话贡献**：kiloVAD是一个面向边缘部署的超小型VAD模型，仅2.1k参数。使用标准Mel特征和CNN架构，无GRU或可学习滤波器。通过per-layer结构化剪枝与自蒸馏、Angle-based QAT训练，在200ms上下文下达到0.850 AUC，是首个满足所有部署要求的模型。
- **关键技术点**：CNN-only架构，使用标准Mel频谱图特征。包含适配器层、深度可分离卷积块、残差块、膨胀块、全局平均池化和二分类器。
- **主要指标**：2.1k参数pruned模型：AVA-Speech AUC 0.850，F1 0.783。INT8量化后保持0.851 AUC（无损失）。200ms输入延迟。已被INTERSPEECH 2026接收。
- **代码**：https://huggingface.co/spaces/kiloVAD-demo/kiloVAD | **Demo**：https://huggingface.co/spaces/kiloVAD-demo/kiloVAD

---
## [Voice Memory for Agentic Speech Recognition](https://arxiv.org/abs/2607.26410)

- **方向**：语音识别 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-07-29
- **一句话贡献**：Voice Memory提出一种推理时仅需语音识别的智能语音识别方案：冻结的corrector读取每个领域的memory.md文件，每帧决定是修改假设还是保持1-best。异步地，score-gated优化器通过有限编辑修订memory。核心发现是约束发现"克制"是关键技能：无约束生成误差校正（GER）过度修正（金融新闻上64%的编辑破坏了正确token），Voice Memory将此降至35%。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- HyPoradise加权WER：8.36%→7.52%（使用memory），7.47%（加3个in-context样本） - 航空指令：8.40%→3.40% - CHiME-4远场：12.69%→10.46% - 无领域回归任何数据集到1-best基线以下 - memory可跨correcto
- **代码**：https://huggingface.co/huckiyang/voice-memory | **Demo**：https://huckiyang.github.io/voice-memory/

---
## [Cocktail-Talker: Multi-Speaker Dialog Modeling in Noisy Social Environments with Turn Action GRPO](https://arxiv.org/abs/2607.27756)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-07-30
- **一句话贡献**：现实社交环境中语音助手需在多人对话和背景噪音中决定是否响应、继续倾听还是忽略。本文提出Cocktail-Talker，基于Qwen2.5-Omni-7B的语音LLM框架，通过三种行动token（respond/listen/ignore）建模助手的对话行为。使用Cocktail-DialogGen数据管道模拟14,400个独特对话、72,000个带噪音频混合物（约1,280小时），涵盖18种see
- **关键技术点**：现有语音对话系统假设干净的双人交互环境，用户话语直接面向助手。但真实社交场景中多人同时说话、背景噪音存在，每个话语可能面向助手、其他说话人或完全无关。助手需要决定是否回应、继续倾听还是忽略。这是一个多说话人-单助手的口语对话建模问题，目前缺乏系统性解决方案。
- **主要指标**：- Seen环境决策准确率：SFT+GRPO宏F1 0.928（respond recall 87%，F1-R 0.914，F1-S 0.942） - Unseen环境决策准确率：宏F1 0.930（F1-R 0.917，F1-S 0.943） - 对比基线：Moshi宏F1 0.298，Kimi-
- **代码**：https://github.com/xi-j/Cocktail-Talker | **Demo**：暂无

---
## [ParaASR: Multi-Token Prediction for Fast and Long-Context LLM-Based ASR](https://arxiv.org/abs/2607.29279)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-07-31
- **一句话贡献**：LLM-based ASR面临解码器规模与推理延迟的根本矛盾——更大的解码器提供更好的语言建模但每个token都需要计算。ParaASR利用语音转录的确定性结构（与开放文本生成不同，ASR输出紧密锚定输入音频信号），引入多Token预测（MTP）技术让4B参数LLM解码器每步并行输出6个token（平均接受5.0个）。系统原生支持32K上下文窗口，单次可转录最长30分钟音频。在中文benchmar
- **关键技术点**：音频编码器-LLM解码器架构已成为现代ASR主流范式，但自回归解码的计算成本随解码器规模线性增长。语音转录与开放文本生成不同——给定音频信号和之前转录，局部未来主要是忠实延续而非开放选择，这为高并行度解码提供了天然归纳偏置。
- **主要指标**：- 中文平均CER：2.97%（AISHELL-1 0.71%，FLEURS zh 2.63%） - 英文平均WER：3.68%（LibriSpeech clean 1.38%，VoxPopuli 2.76%） - 长音频平均WER：3.70%（LibriSpeech clean long 1.27
- **代码**：暂无 | **Demo**：暂无

---
## [Whisper-Aware LLM: Self-Supervised Uncertainty Learning for Robust Whispered Speech Recognition](https://arxiv.org/abs/2608.10836)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-08-11
- **一句话贡献**：耳语语音（whispered speech）的信号模糊性驱动 ASR 系统走向两个相反失败模式：无法捕获耳语语音或对噪声产生幻觉。Whisper-Aware LLM 框架教导 Audio-LLM 通过自监督任务学习感知和应对这种不确定性。该不确定性通过新颖的置信度融合解码（Confidence-Fused Decoding）机制操作化，为 LLM 解码器提供高级指令和帧级注意力调制。在 AISHE
- **关键技术点**：耳语语音缺乏声带振动，信号能量低、信噪比差，导致 ASR 在两个极端间摇摆——要么错过语音内容，要么将噪声误识别为语音（幻觉）。
- **主要指标**：- CER 相对降低 17%（与基线相比） - 幻觉率从 >25% 降至 4.5%
- **代码**：暂无 | **Demo**：暂无

---
## [The Null Token Knows: Reducing Message-Free Hallucination in ASR and NMT](https://arxiv.org/abs/2608.15940)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-08-18
- **一句话贡献**：针对编码器-解码器系统在静音/房间底噪等无消息输入下流畅编造文本的幻觉问题，提出通过模型保留的 null token（ASR 的 EOT、翻译的 EOS、CTC/RNN-T 的 blank）分数实现弃权信号审计。系统比较标量 null-token bias、解析型 row graft 与训练型 EOT row 三类干预，发现提升 null token 分数可显著压制幻觉（Whisper-small
- **关键技术点**：AED 模型即使输入无任何可恢复消息也会输出流畅文本，且该失败不随规模消失（六个 Whisper 检查点上 LOR 非单调）。现有手段包括原生 no-speech 分数、VAD/端检、重训注意力头、SAE 特征操控等，但均未系统检验保留输出坐标（EOT/EOS/blank）是否本身携带可用弃权信号；WER 无法区分幻觉与误识别词，也缺对删除成本的量化。
- **主要指标**：- 锁定集 LOR：91.7%→3.3%（训练 row）；删除 1.58→33.05 词/分；误静默 8.0%（干净）/42.7%（低SNR）/38.7%（带口音） - Cκ 网格：bias b=5 在 κ=0.5,1 最优，stock 在 κ≥2 最优，训练 row 从不最优 - Canary L
- **代码**：暂无（计划发表后随构件清单开源） | **Demo**：暂无

---
## [Towards Quantifying Benchmark Optimization in ASR Models](https://arxiv.org/abs/2608.19936)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-08-20
- **一句话贡献**：公开评测基准（如 VoxPopuli、LibriSpeech）是衡量 ASR 模型能力的重要标准，但由于其公开性，模型可能针对基准进行"benchmark optimization"（benchmaxxing）——依赖基准特有的声学线索提升报告指标，而非真实通用转录能力。论文提出一套可复用的量化方法论，聚焦于"音频欠决定参考转写"的情形，设计了参考不一致（reference disagreemen
- **关键技术点**：：公开基准上的低 WER 常被误读为通用泛化能力，但以往研究主要把"基准与现实差距"当作覆盖率问题（缺什么就补什么基准）。作者指出还存在测量问题：当基准参考转写本身有错、音频被掩码、或存在语音与语义等价的两种拼写时，忠实于音频的转写器应降低错误参考的低概率，而"刷榜"模型会基于基准声学捷径匹配参考，导致基准分数虚高。语音 LLM 还能全局注意力整个音频编码，拥有更多自由度去学习基准特有策略，使该问题成为高维模态特有的风险。
- **主要指标**：参考不一致探针中，VoxPopuli WER 最优的 6 个模型（5.4–5.8%）恰是 accept-ref 最高者（0.18–0.30），而 WER ≥6.5% 的模型全部 ≤0.10，指标与"刷榜"行为高度正相关。掩码数字恢复上，公开基准的 masked accept-ref 高于 held-
- **代码**：https://github.com/HumeAI/asr-benchmark-optimization | **Demo**：暂无

---
## [TurboBias 2.0: Streaming Context-Biasing for Production-Efficient ASR Systems](https://arxiv.org/abs/2608.21343)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-08-24
- **一句话贡献**：生产级ASR中用户提供的个性化短语常因训练数据稀疏而识别失败，现有上下文偏置方法多需重训练、无法流式推理、不支持批量内多用户独立上下文。本文提出TurboBias 2.0，一种基于Transducer的生产级词语提升框架，在GPU加速TurboBias之上引入大小写不敏感提升图、逐流（per-stream）批处理解码与流式束搜索。实验表明，在Contextual Earnings-22上Unifi
- **关键技术点**：现有方法难以同时满足生产级三要素：一是格式化输出（带标点与大写的转录）要求用户短语与模型输出间的大小写鲁棒匹配，逐短语扩写大小写变体会增大图规模、内存与编译开销；二是批量ASR中各流对应不同用户/会议/科室，共享提升树会引入跨流干扰词与误接受；三是流式场景对延迟与过载开销要求严苛，而CTC-WS需额外CTC推理路径与事后纠错，深融合则需修改模型并重训。
- **主要指标**：- CTC-WS复现基线（TDT-v2+CTC模型）：F-score 82.0、WER 13.7%（较无上下文64.9 F/14.7% WER提升）；论文公布的Argmax CTC-WS参考点88.2 F/12.7% - TDT-v2离线per-stream global+束搜索：83.0 F-sc
- **代码**：https://github.com/NVIDIA-NeMo/Speech （NeMo PR #15800、#15125、#15753） | **Demo**：暂无

---
## [VibeVoice-ASR-Streaming Technical Report](https://arxiv.org/abs/2609.02812)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-09-02
- **一句话贡献**：现有端到端说话人标注ASR（如VibeVoice-ASR）已统一ASR与说话人日志，但仅支持离线识别，难以满足实时语音助手的低延迟需求。本文提出 VibeVoice-ASR-Streaming，首批基于LLM的流式说话人标注ASR方案：将固定音频块、0.5秒前瞻与历史文本交错生成"谁说了什么"。7B模型在五个评测集上取得最低平均WER/CER（24.66），在13项说话人标注设置中12项取得最优或
- **关键技术点**：现有流式LLM-ASR仅支持单说话人转录，而流式多人识别需额外声纹/聚类等说话人组件；历史上下文对保持说话人身份一致至关重要，两个方向均未同时满足"流式+说话人标注"。
- **主要指标**：- 五集平均WER/CER：24.66（Gemini 3.5 Transcribe Live为25.23、GPT Realtime Whisper为39.31） - 说话人标注13项中12项最优/并列最优cpWER/cpCER；MLC平均cpWER 22.75（Azure CT为27.06） - 预
- **代码**：https://github.com/microsoft/VibeVoice | **Demo**：https://huggingface.co/spaces/microsoft/VibeVoice-ASR-Streaming

---
## [GhostWord: A Fine-Grained Backdoor Attack on Automatic Speech Recognition](https://arxiv.org/abs/2609.04260)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-09-02
- **一句话贡献**：现有 ASR 后门攻击普遍采用短语级投毒范式：固定声学触发加固定恶意目标句、整句转录被替换，导致数据集中出现大量完全相同转录、触发常挂在非语音区，可被 VAD 裁剪、转录去重等简单预处理轻易清除。本文提出 GhostWord，一种词级、时间定位的 ASR 后门攻击：以码本将约 400 ms 声学触发与目标单词绑定，投毒时用强制对齐定位所选源词的时间区间，仅将该词替换为目标词，实现精确语义翻转与可组
- **关键技术点**：现有 ASR 后门均为短语级投毒，产生两类结构性伪迹：大量重复的固定转录（可被频率统计或转录过滤识别）、触发附于非语音区（可被 Silero 等 VAD 直接裁剪）。作者指出 ASR 词表远超 1 万类且输出为变长序列，后门抑制（梯度上升式 unlearning）会把概率质量按 softmax 梯度重新分配给与目标 token 高对齐的"runner-up"簇，结构性地损害干净识别，且词表越大、几何拥挤越严重。
- **主要指标**：- 无防御下 GhostWord 平均攻击成功率：89.3%（跨 2 语言 4 模型） - BadNet/Blended 无防御 97.4%，经转录去重后降为 0.0% - GhostWord 对转录去重/VAD 免疫：攻击率仍约 83–93.5% - 最优防御 ANP/i-BAU/SAU 下降至 
- **代码**：https://github.com/rohban-lab/GhostWord | **Demo**：暂无

---
## [Candor-LR: A Dyadic Conversational Dataset for Audio-Visual Speech Recognition](https://arxiv.org/abs/2609.10394)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：9/10 | **日期**：2026-09-11
- **一句话贡献**：本文构建了 Candor-LR，一个基于 1656 场自然双人视频会议的 AVSR 对话基准，提供 713.5/10.1/60.1 小时训练/验证/测试数据。作者设计定制清洗流水线，用 Speechmatics 词级时间戳驱动分割、人脸对齐与质量过滤。实验表明脚本式数据训练模型在真实对话上性能骤降，视觉信息与域内数据显著提升鲁棒性，并开源处理流水线。
- **关键技术点**：现有 AVSR 基准（LRS2/LRS3）基于脚本化、排练式广播语音，无重叠语音、无打断、声学环境单一，高分不保证真实对话鲁棒性；低 WER 常来自数据集模式与语言建模而非真实视觉表征。WildVSR、LRS-VoxMM 等虽趋于真实，但缺乏对话规模。
- **主要指标**：- 零样本：AV-HuBERT 在 LRS3 AO 1.95/AV 1.47，Candor-LR AO 24.32/AV 22.76；Llama-AVSR Candor-LR AO 16.92、AV 16.92；Auto-AVSR-L Candor-LR AV 16.69 - 干净域内：LRS3 训
- **代码**：https://github.com/rishabhjain16/lipreading-data-guide/tree/main/Candor | **Demo**：暂无

---
## [Differentiable and Severity-invariant Discrete Tokens for Dysarthric Speech Recognition](https://arxiv.org/abs/2609.16855)

- **方向**：语音大模型（ASR） | **子方向**：ASR | **评分**：9/10 | **日期**：2026-09-16
- **一句话贡献**：针对构音障碍语音识别中离散 token 存在训练目标失衡与说话人严重度异质性问题，本文提出可微且严重度不变（DSI）的离散 token 方案，集成迭代伪标签更新、与 Conformer 后端联合的可微端到端优化以及严重度不变正则化。在 UASpeech 与 TORGO 上相较 HuBERT 离散/连续基线分别取得 2.22%/0.78%（相对 9.14%/3.41%）与 1.78%/1.06%（相
- **关键技术点**：现有离散 token 用于构音障碍识别面临两大局限：一是 token 提取与 ASR 后端训练目标错位导致任务相关信息损失，虽已有端到端优化的可微 K-means 缓解，在健康语音上仍有明显性能差距；二是病理导致的说话人异质性巨大，口音、性别等常规变异叠加言语病理严重度后，说话人间差异远超常规语音域，为面向典型语音设计的端到端 K-means 所难以处理。
- **主要指标**：- UASpeech：DSI token 平均 WER 22.07%，较 K-means 离散基线 24.29% 降 2.22%，较连续 HuBERT SSL 基线 22.85% 降 0.78%；VL 最严重子组 WER 由 63.01%/59.73% 降至 55.90% - TORGO：平均 WE
- **代码**：暂无 | **Demo**：暂无

---
## [Phoenix-VAD: Streaming Semantic Endpoint Detection for Full-Duplex Speech Interaction](https://arxiv.org/abs/2509.20410)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2025-09-24
- **一句话贡献**：全双工语音交互缺乏即插即用的语义端点检测模块，现有方案要么依赖ASR（引入延迟与信息损失）、要么需随对话模型重训。本文提出Phoenix-VAD，基于LLM的语义端点检测模型：Zipformer编码器（150M）+线性Adapter+Qwen2.5-0.5B-Instruct主干，配合滑窗训练策略实现流式推断。在语义完整与不完整两类测试集上总体准确率达0.985/0.986，支持单卡A6000上约
- **关键技术点**：早期全双工系统仅用声学VAD区分语音/静默，缺乏对用户意图与语义完成度的理解；Semantic VAD需外挂ASR产生延迟，RTTL-DG与Moshi等一体化对话模型无法解耦。Phoenix-VAD将任务建模为用户状态检测（Continue/Stop Speaking），无需ASR、可直接插拔到任意对话模型。
- **主要指标**：- 语义不完整集Accuracy 0.985；语义完整集0.986 - Stop F1：0.918/0.905；Continue F1：0.992/0.993 - 消融：chunk降160ms→Stop F1跌至0.819 - 推理延迟：A6000上每块约50ms
- **代码**：暂无 | **Demo**：暂无

---
## [Improving Large-Scale Weakly Supervised ASR by Filtering and Selection](https://arxiv.org/abs/2606.28728)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-06-27
- **一句话贡献**：本文探索大规模弱标注数据在自动语音识别训练中的应用。针对海量弱监督ASR数据中存在的噪声标签问题，提出置信度加权学习和自训练策略。方法在多种语言和场景下验证了弱监督学习的有效性，能够有效利用大规模弱标注数据提升ASR性能。
- **关键技术点**：基于CTC的端到端ASR模型，结合置信度估计模块进行噪声标签学习。
- **主要指标**：过滤方法CER相对降低6.4%，选择方法CER相对降低4.0%。
- **代码**：暂无 | **Demo**：暂无

---
## [CTC-Seeded Token Edit Refinement for Non-Autoregressive Speech Recognition](https://arxiv.org/abs/2606.28732)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-06-27
- **一句话贡献**：本文提出CTC初始化的Token编辑精炼方法，用于加速非自回归ASR的解码过程。方法利用CTC提供的对齐信息指导编辑过程，在保持NAR速度优势的同时接近自回归模型的精度。实验证明该方法在多个ASR基准上有效。
- **关键技术点**：CTC解码器生成初始假设，Token编辑网络进行迭代精炼。编辑网络预测插入、删除和替换操作。
- **主要指标**：在保持NAR解码速度（10x加速）的同时，WER接近AR模型水平，相对降低15%。
- **代码**：暂无 | **Demo**：暂无

---
## [NPUsper: Eliminating Redundant Computation for Real-Time Whisper on Mobile NPUs](https://arxiv.org/abs/2607.01108)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-07-01
- **一句话贡献**：本文提出NPUsper，一个在移动NPU上实现Whisper高效实时转录的系统。为避免先前流式系统使用的大量padding，NPUsper通过decoder cross-attention的时序模式在线检测幻觉token，使每轮推理只需处理短音频输入和最小carryover。为高效执行移动NPU推理，提出controlled unrolling技术，将自回归解码执行为K-step chunk gr
- **关键技术点**：基于Whisper的实时转录系统，针对移动NPU优化。核心为幻觉token在线检测器。
- **主要指标**：相比基线实现4.84x更低 per-word latency，33.2x更低 TTFT，88.64%更低平均功耗，同时保持相当转录精度。
- **代码**：https://github.com/npusper/NPUsper | **Demo**：暂无

---
## [Dual-Form ASR: Semantics-Aware Inverse Text Normalization for Chinese Speech Recognition](https://arxiv.org/abs/2609.02901)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-07-06
- **一句话贡献**：针对级联式ASR-ITN将语音识别与逆文本正则化解耦、使数字表达式的语义敏感归一化易受识别错误影响的问题，提出Dual-Form ASR（DF-ASR），以配对的口语/书面形式监督扩展口语ASR能力，通过prompt在两种转录形式间切换。双形式监督由LLM驱动的generate-and-judge流程构建，配ITN-MWER序列级目标。在SpeechIO人工集上Require-ITN取得4.64%
- **关键技术点**：现有开源中文ASR-ITN普遍采用"口语ASR后接文本级ITN"级联，存在三点局限：级联缺乏联合优化、错误传播；书面形式依赖上下文的语义判断而非局部格式化；评测只测必需归一化、忽略过度归一化对习语专名的破坏。
- **主要指标**：- Require-ITN：I-CER 4.64%（级联8.19%）、NI-CER 1.86%、关键字F1 94.85% - Forbid-ITN：FSPR 95.18%（级联25.60%）、CER 3.67% - 与Whisper-large-v3比：NI-CER从5.07%降至1.86%
- **代码**：暂无 | **Demo**：暂无

---
## [Casting Everything to Online API Services? A Survey of Integrating Localized Speech Recognition Models in Robotic Systems](https://arxiv.org/abs/2607.11792)

- **方向**：语音前端（ASR） | **子方向**：ASR | **评分**：8/10 | **日期**：2026-07-13
- **一句话贡献**：自动语音识别已成为现代机器人系统中人类与机器人交互的关键组件。常用方法是直接使用在线API服务，但本文提供了一份全面综述，介绍ASR技术如何集成到各种智能机器人和系统中。讨论了从传统方法到Whisper等深度学习模型的语音识别演进，列出业界和学术界广泛使用的大规模数据集和开源工具包，并围绕ASR模型族、机器人部署策略和现实机器人平台进行结构化阐述。
- **关键技术点**：综述性质，涵盖传统GMM-HMM、深度学习端到端模型以及Whisper等大规模预训练模型在机器人系统中的应用。
- **主要指标**：作为综述论文，重点提供系统性的方法梳理和未来方向，而非具体性能指标。
- **代码**：暂无 | **Demo**：暂无

---
## [Audio-Native Speech Recognition with a Frozen Discrete-Diffusion Language Model](https://arxiv.org/abs/2607.13013)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-07-14
- **一句话贡献**：自动语音识别（ASR）主要由自回归解码器主导，每次生成一个token。本研究探索使用离散扩散语言模型进行语音转录，通过少量去噪步骤并行细化整个转录稿。模型使用冻结的Whisper编码器提供声学特征，轻量级投影器映射到模型嵌入空间，低秩适配器让冻结的主干网络关注新模态。
- **关键技术点**：基于DiffusionGemma 26B专家混合模型，使用随机token离散扩散而非吸收掩码方案。训练约42M参数，仅占主干网络的0.16%。
- **主要指标**：LibriSpeech test-clean上WER 6.6%，约8步并行转录，多语言适配器在6种语言上训练并评估了3种。
- **代码**：暂无 | **Demo**：暂无

---
## [DoubleHelix: Structured Cross-Modal Fusion for Audio-Visual Speech Recognition with LLMs](https://arxiv.org/abs/2607.29112)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-07-31
- **一句话贡献**：视听语音识别（AVSR）依赖音频和视觉模态的有效融合，但现有方法将跨模态交互视为单步操作，缺乏结构化的迭代细化。本文提出DoubleHelix，将融合重新表述为具有自适应退化感知增强的迭代跨模态交互过程，包含三个核心组件：ReverseParallelHelix实现多轮结构化交互与学习对齐约束，QualitySensor学习退化感知门控信号，HelixReplication实现一致性引导的条件特征
- **关键技术点**：AVSR融合音频和视觉模态提升噪声鲁棒性，但现有方法将跨模态交互视为单步操作，缺乏迭代细化。此外，音频质量动态变化（从clean到高噪声），固定融合策略无法适应。需要一种结构化迭代融合机制，能够根据音频质量动态调整跨模态交互强度。
- **主要指标**：- Clean音频：0.68% WER（相对改善5.6%，相同backbone设置） - Babble噪声 SNR -5dB：11.6% WER
- **代码**：暂无 | **Demo**：暂无

---
## [Leveraging Beam Search Information for Confidence Estimation in E2E ASR](https://arxiv.org/abs/2607.29299)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-07-31
- **一句话贡献**：端到端ASR系统的置信度估计对可靠应用至关重要，但现有方法大多依赖ASR模型内部特征（隐藏状态、注意力权重等），与特定架构绑定。本文提出SR-CEM（Score-Rank Confidence Estimation Module），一个仅依赖beam search信息的轻量级置信度估计模块（0.6K参数），利用token分数和排名生成token级和word级置信度分数。在LibriSpeech t
- **关键技术点**：E2E ASR系统输出的softmax概率存在系统性偏差——模型通常过度自信。现有置信度估计方法（CEM）依赖ASR模型内部特征（隐藏状态、注意力权重、编码器输出），这些特征在不同架构间差异大，需要特定适配。此外，beam search中局部概率与全局累积分数之间存在不匹配，导致非rank-1 token系统性不自信。
- **主要指标**：- LibriSpeech test-clean token级：MCE 4.50%, ECE 0.30%（vs softmax 20.04%, 1.75%） - LibriSpeech test-clean word级：MCE 8.17%, ECE 0.35%（vs softmax 17.91%, 
- **代码**：https://github.com/windskylionheart1023/Score_Rank_Confidence_Estimation_Module | **Demo**：暂无

---
## [Normal-Anchored MAML for Whisper Fine-Tuning for Cleft Lip and Palate Speech](https://arxiv.org/abs/2608.00186)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-04
- **一句话贡献**：唇腭裂（CLP）患者的语音在声学和发音上存在显著变异性，导致标准ASR系统识别性能严重下降。本文提出Normal-Anchored FOMAML（一阶模型无关元学习）框架，对Whisper进行CLP语音微调，旨在提升不同严重程度CLP语音的识别公平性。内层使用正常语音作为锚定支持集，外层使用不同严重程度的CLP语音。在NMCPC和AIISH数据集上，正常语音WER 4.40%，轻度CLP 5.53
- **关键技术点**：CLP语音因腭裂导致发音器官结构异常，在声学和发音上与典型语音差异显著，且不同个体的严重程度和发音模式差异大。标准微调方法训练的模型在CLP语音上表现差，且难以泛化到不同CLP群体。公平性问题：ASR设备对病理语音的识别能力显著下降，影响医疗和辅助通信应用。
- **主要指标**：- NMCPC配置WER：正常4.40%，轻度5.53%，中度16.14%，重度52.07% - 相比标准微调：重度CLP语音WER显著降低，公平性提升 - 音素级错误分析：严重CLP语音在摩擦音（如/s, z, sh/）、破擦音、鼻音上错误率最高 - 跨数据集泛化：在AIISH上验证了方法的泛化能
- **代码**：暂无 | **Demo**：暂无

---
## [Latent Softmax for Data-Efficient Phoneme-Based Multilingual ASR](https://arxiv.org/abs/2608.01281)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-04
- **一句话贡献**：基于音素的多语言ASR在联合训练声调语言（如中文）和非声调语言（如英语）时，面临监督粒度不匹配的问题：声调语言标注带调元音，非声调语言只提供基元音标签。标准softmax要么将两者视为不相关类别（削弱跨语言共享），要么合并声调（丢失声调区分）。本文提出Latent Softmax，一种CTC兼容的输出层，将带调元音建模为子类、基元音为母类，当仅观测到母类标签时边缘化子类。在AISHELL-1和Li
- **关键技术点**：多语言ASR中，声调语言（如中文普通话）的标注包含声调信息（如ma1, ma2, ma3, ma4），而非声调语言（如英语）只标注基元音（如AE, IY等）。标准softmax输出层将两者视为独立类别会导致：(1) 带调元音类别数膨胀（约4倍），稀释了跨语言共享；(2) 非声调语言无法利用带调语言的精细标注。如果合并声调，则声调语言失去必要的区分度。
- **主要指标**：- S2P音素错误率相对降低： - AISHELL-1: 8.4% - LibriSpeech test-clean: 17.5% - LibriSpeech test-other: 12.6% - 代码切换场景：Latent Softmax也取得一致改进 - 声调表示分析：Latent Softm
- **代码**：暂无 | **Demo**：暂无

---
## [TurnFSM for Full-Duplex Dialogue System: Internalizing State-Machine Logic for Streaming Semantic Voice Activity Detection and Utterance-Level Rejection](https://arxiv.org/abs/2609.04240)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-05
- **一句话贡献**：全双工语音助手需在持续播放语音的同时监听用户输入，实时处理打断、流式分工和无效输入拒绝。现有端到端方案会让模型在下游推理能力上退化，级联流水线则引入额外推理开销和手工状态机控制逻辑。本文提出 TurnFSM，一种基于 LLM 的流式控制状态预测框架，将级联管线的外部决策逻辑内化为显式有限状态转移（Start、Silence、Listen、Submit、Accept、Reject 六态），并设计一阶
- **关键技术点**：现有全双工系统分两类：端到端统一建模（如 Moshi、GLM-4-Voice）接口简洁、天然处理重叠，但语音域适配会损害预训练文本推理与工具调用能力；工业级联管线（声学 VAD、语义 VAD、话语级拒绝逐级串联）稳健但引入额外开销、级间误差传播和手工状态机。折中方案是在共享流式骨干上加双预测头，但两任务决策准则异构，平行标签会在共享表征上产生梯度冲突。TurnFSM 的出发点即消除这种多任务耦合。
- **主要指标**：- 流式语义 VAD 成功率：TurnFSM 82.41%，优于双头基线（80.29%），显著高于 TEN（58.75%）、Smart Turn（68%）、Easy Turn（69.5%） - 拒绝误报率（FAR）：3.35%，与 Rejection-only 3.31% 相当；误拒率（FRR）16
- **代码**：暂无 | **Demo**：暂无

---
## [Audio-to-Score Transcription using Pre-trained Features, Data Augmentation, and SheetSage-A2S Dataset](https://arxiv.org/abs/2608.06165)

- **方向**：音乐transcription | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-06
- **一句话贡献**：现有音频到乐谱（A2S）系统主要聚焦古典音乐，流行音乐应用严重缺乏数据集和方法探索。本文提出SheetSage-A2S数据集（61小时音频，9468个**kern乐谱片段，来自6066首流行歌曲，为首个真实录音的流行音乐A2S数据集），并引入MuQ预训练特征提取模型和数据增强（音高偏移±3半音+时间伸缩0.9-1.1×）改进A2S方法。在古典Quartets上SER从15.3%降至4.98%（相对
- **关键技术点**：现有A2S数据集全部依赖合成音频（MIDI+虚拟乐器渲染），无法泛化到真实录音。流行音乐A2S完全未被探索。此外，缺乏预训练模型和数据增强等常规ML技术的应用，限制了A2S性能天花板。
- **主要指标**：- Quartets: SER 4.98%（对比SOTA 15.3%，相对降低67.5%） - SheetSage-A2S: SER 20.92%（Melody SER 38.62%, Chord SER 22.28%） - 消融：Baseline 66.85% → +1024-PreNorm 53
- **代码**：https://github.com/Multimodal-Music-Research-Lab/SheetSage2Kern_model | **Demo**：暂无

---
## [X2-Turn: Frame-Synchronous Dual-Head Modeling for Joint Streaming ASR and Turn State Prediction](https://arxiv.org/abs/2608.10878)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-11
- **一句话贡献**：准确且响应及时的对话轮次切换（turn-taking）对口语对话系统至关重要，系统需实时区分用户打断、应忽略的反馈信号和话语完成。现有模块化方法在话语或固定块级别优化轮次状态预测，与连续轮次状态估计不匹配，且依赖辅助 ASR 模型限制响应性。X2-Turn 提出帧同步轮次状态预测方法，在预训练 Voxtral Realtime 模型上引入帧同步轮次状态头，与 ASR 头并行运行，在帧级别联合预测 
- **关键技术点**：口语对话系统中，轮次状态预测需在 ASR 解码过程中同时进行，传统方法使用 utterance-level 或 chunk-level 预测，与连续帧级 ASR 存在粒度不匹配，导致响应延迟和精度损失。
- **主要指标**：- 实现准确的轮次检测，同时保持低延迟 - 具体数值暂未在摘要中提供
- **代码**：暂无 | **Demo**：暂无

---
## [On-Policy Self-Distillation for Multi-Dialect ASR](https://arxiv.org/abs/2608.11898)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-12
- **一句话贡献**：针对多方言ASR系统在提升方言识别能力时容易导致普通话识别能力下降（灾难性遗忘）的问题，提出三阶段适配框架：持续预训练（CPT）→监督微调（SFT）→On-Policy自蒸馏（OPSD）。基于Qwen3-ASR-1.7B，在100K小时CPT数据后，方言CER从15.37%降至12.79%，普通话CER从3.46%降至3.27%，内部方言从21.01%降至12.42%。OPSD阶段通过冻结教师+学
- **关键技术点**：多方言ASR面临方言识别与普通话保持之间的矛盾：增加方言数据提升方言识别能力时，通常会破坏模型对标准普通话的识别能力（灾难性遗忘）。现有微调方法难以在提升方言性能的同时保持普通话性能。
- **主要指标**：- 普通话CER: 3.46% → 3.27%（提升） - 方言CER: 15.37% → 12.79%（相对降低16.8%） - 内部方言CER: 21.01% → 12.42%（相对降低40.9%）
- **代码**：https://github.com/ASLP-lab/CN-MultiDialect-ASR | **Demo**：暂无

---
## [Alignment Drift in Single-Model Speculative Decoding for ASR: Mechanism, Correction, and Cost](https://arxiv.org/abs/2608.12703)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-13
- **一句话贡献**：ASR 推理加速中，单模型推测解码（single-model speculative decoding）的 draft 模块在 target 验证之间运行时，其音频注意力位置会逐渐漂移，导致后续 token 接受率下降。本文系统分析了这一对齐漂移（alignment drift）现象的机制——draft 每步都能读取全部音频编码，但无法准确追踪当前解码位置，在 hardest 条件下晚期 draf
- **关键技术点**：推测解码中，draft 虽然每步都能访问完整的音频编码，但需要同时追踪文本位置（由已接受前缀显式记录）和音频位置（每帧时长可变，无显式记录）。draft 在 target 验证之间独立运行时，音频注意力中心逐渐偏离真实位置，导致后续 proposal 被 target 拒绝。现有方法未区分 restart（验证后首步）和 continuation（后续步）的接受率差异，也未分离音频位置漂移与其他因素（token 特征、置信度、draft 容量）的影响。
- **主要指标**：- 有音频条件的 draft：Qwen 1.7B 加速 1.41-1.55x，Voxtral 3B 加速 1.42-1.69x - 无音频条件的 draft：Qwen 1.7B 加速 1.14-1.30x，Voxtral 3B 加速 0.95-1.08x - Late-draft 位置误差中位数：2
- **代码**：暂无 | **Demo**：暂无

---
## [StreamHear: Domain-Adapted Pseudo-Labeling for Semi-Supervised Streaming Speech Recognition](https://arxiv.org/abs/2608.13717)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-17
- **一句话贡献**：流式ASR模型在域迁移场景下性能显著下降，而标注域内数据成本高昂，未标注数据却大量可得。本文提出StreamHear，一种半监督流水线方法：先在全量标注集上微调离线RNN-T教师模型，再用其生成未标注数据的伪标签，最后混合标注和伪标签数据微调流式学生模型。为修正训练数据中词级chunk边界对齐误差，引入基于先验正则化的动态规划重新对齐算法（Needleman-Wunsch），利用Whisper假设
- **关键技术点**：预训练流式ASR模型（如cache-aware FastConformer-RNN-T）在域外数据（金融电话会议、带口音英语、窄带客服对话）上性能退化严重。域内微调需要chunk粒度的标注数据，成本高昂。现有半监督伪标签方法依赖迭代自训练、EMA教师动量更新或辅助LLM纠错等复杂机制，增加了训练开销和工程复杂度。针对cache-aware流式架构的简单高效域适应方案尚未被探索。
- **主要指标**：- Earnings-21测试WER：StreamHear 6.63% vs FT Student 7.19%（降0.56pp），未标注7.77% vs 9.62%（降1.85pp） - Earnings-22测试WER：StreamHear 11.76% vs FT Student 12.46%（
- **代码**：暂无 | **Demo**：暂无

---
## [Cached LLM Probability Retrieval for Speech Recognition](https://arxiv.org/abs/2608.16023)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：提出无需训练的"缓存 LLM 概率检索"ASR 重打分方法：离线用本地 teacher LLM（Qwen2.5-0.5B/Qwen3-8B）对背景文本打分并缓存上下文-目标 token 概率，识别时通过查表、短上下文回退与选择性直接打分获得语言先验。在 6 类 ASR 模型、39 项全数据配置中 28 项优于 1-pass 解码（Whisper-large-v3 与 SpeechBrain 上收益
- **关键技术点**：直接让 LLM 逐句自回归重打分 N-best 列表代价高昂（延迟、内存与部署复杂度）；GER/KD 虽能降低运行时成本但需配对监督数据、参数训练及额外适配流程。现有检索/缓存 LM 仅存储计数或最近邻嵌入，语言先验弱。论文旨在识别前将 LLM 转化为可复用、本地的打分资源，无需改动声学模型。
- **主要指标**：- 28/39 配置优于 1-pass，25/39 为最低非 oracle 错误（K=32） - Whisper-small：全 9 项提升，平均降低 8.13% 绝对 WER/CER - 最大增益：AMI IHM 降低 13.01% WER，中文 FLEURS 降低 9.22% CER，噪声 Li
- **代码**：暂无 | **Demo**：暂无

---
## [A Multiplication-Free Feature Extractor for Signal Classification: Keyword Spotting Case Study](https://arxiv.org/abs/2608.17108)

- **方向**：语音前端 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-19
- **一句话贡献**：关键词唤醒（KWS）需要极低复杂度的信号分类链，而MFCC含FFT、DCT与对数等乘法运算、CNN特征提取器计算量大，难以部署于超低功耗TinyML平台。本文提出完全无乘法的next iRDT特征提取器，仅依赖加减、比较等能量高效算术运算。在Google KWS 12类数据集上，配合baseline分类器其准确率与MFCC/CNN特征提取器相当，换用另一分类器达到94.7%验证准确率；CPU处理时
- **关键技术点**：KWS是TinyML的典型应用，要求信号分类链复杂度极低。主流特征提取器（MFCC的FFT/DCT/对数/滤波组、CNN方案的乘加密集算子）依赖大量乘法运算，在无硬件乘法器、内存受限的MCU上代价高昂，是超低功率部署的主要瓶颈。
- **主要指标**：- 验证准确率：94.7%（采用某更优分类器时） - CPU处理时间：比MFCC特征提取至少快一个数量级 - 精度对比：经调参的iRDT在baseline分类器下准确率与MFCC/CNN提取器相当 - 硬件开销：所需算子与存储极低，适合超低功耗边缘设备
- **代码**：暂无 | **Demo**：暂无

---
## [A Speech Corpus for Mizo Automatic Speech Recognition: Whisper and SraVaani 1.0 Fine-Tuning with Morphology-Aware Evaluation](https://arxiv.org/abs/2608.19361)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-20
- **一句话贡献**：本文构建了首个大规模公开发布的 Mizo 语（印缅语系、印度东北部低资源语言）语音语料库，共 17.62 小时、8274 句来自 200 位说话人的朗读语音，内容涵盖报纸新闻与法院判决书翻译文本。作者将三个 Whisper 多语言模型（small/medium/large-v3）与 SraVaani 1.0 印度多语言模型在该语料上进行了说话人独立（speaker-independent）的微调与
- **关键技术点**：：Mizo 是印度米佐拉姆邦及缅甸、孟加拉部分地区的低资源印缅语系语言，长期缺乏公开语音数据与连续语音识别系统。此前工作仅覆盖孤立词/数字识别，或基于 Wav2vec 2.0 与 XLS-R 微调（WER 约 11–17%）；而 Whisper 的 99 语言集不含 Mizo，SraVaani 1.0 虽原生支持 Mizo 但零样本性能未知，因此需要探索大规模多语言预训练对未见语言的适配能力。
- **主要指标**：留出测试集上 Whisper-small/medium/large-v3 微调模型的 CER 分别为 4.83%/4.02%/3.26%，WER 为 24.00%/21.69%/18.08%，MA-WER 为 11.49%/8.87%/7.22%；SraVaani 1.0 零样本 CER/WER/M
- **代码**：暂无 | **Demo**：https://clst.iitg.ac.in/tts/mizo-as/

---
## [DiaScriber: A Speech LLM for Joint Diarization and Transcription in Multi-Speaker Scenarios](https://arxiv.org/abs/2608.22796)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：多说话人场景下"谁在何时说了什么"（MSASR）仍受快速话轮切换、重叠语音与场景多样性的困扰。本文提出 DiaScriber，基于预训练 Qwen3.5-Omni 的端到端多说话人分离与转写模型，通过验证精修、仿真与多模态标注三条数据流水线构建大规模训练语料，并采用持续预训练（CPT）、有监督微调（SFT）与强化学习（RL）三阶段训练策略。在 AliMeeting、AISHELL-4、AMI 等公
- **关键技术点**：传统级联式 MSASR 将说话人分离、切分与 ASR 各自独立优化，无法建模说话人身份、时间戳与内容的相互依赖，且上游错误逐级传播，在重叠语音与频繁说话人切换时误差累积严重，还需复杂后处理与启发式规则合并各模块输出。半级联方法（如 DM-ASR）仍依赖前置模块结果，无法克服误差传播。现有端到端方法中，SoulX-Transcriber 仅支持不超过10分钟的输入，VibeVoice-ASR 与 MOSS-Transcribe-Diarize 可处理超一小时语音但在复杂多样场景下稳定性不足。
- **主要指标**：- AliMeeting：DER 3.6%，cpWER 12.0%，tcpWER 12.4%（MOSS 为 4.1/16.2/16.3） - AMI：DER 5.5%，cpWER 10.3%，tcpWER 10.8%（MOSS 24.0/17.7/20.4） - 全部测试集平均：DER 5.4%，c
- **代码**：暂无 | **Demo**：暂无

---
## [Unsupervised Speech Recognition at the Syllable Level](https://arxiv.org/abs/2608.22907)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：本文提出 SylCipher，首个基于掩码语言建模的音节级无监督语音识别（UASR）系统，无需G2P与对抗训练。在 LibriSpeech 干净子集上，SylCipher 较无G2P基线 wav2vec-U（35.6%/43.3%）实现最高 40% 的字符错误率（CER）相对下降（达成 21.8%/35.9%，自训练后 17.5%/33.3%）；在 Mandarin AISHELL-3 上取得 1
- **关键技术点**：现有主流 UASR 均在音素级建模，依赖 G2P 将文本转音素，而许多语言书写系统缺失关键音信息或缺乏发音词典；在强协同发音语言（如 Mandarin）中音素边界难以检测。GAN 式对抗训练（wav2vec-U）存在训练不稳定、容易发散问题。词级方案虽免 G2P，但稀有词词汇量近乎无限，且长程上下文使分词机制不稳定。音节数量有限、与语音文本天然对齐，是更优的对齐单位。
- **主要指标**：- LibriSpeech CER：SylCipher 21.8%/35.9%，自训练后 17.5%/33.3%，较 wav2vec-U 相对降低 40%/17% - AISHELL-3 PER：12.2%（GAN 基线 wav2vec-U 为 74.9 且不稳定） - MLS CER：德 32.3
- **代码**：https://github.com/cactuswiththoughts/SylCipher | **Demo**：暂无

---
## [Choosing a PEFT Variant for Per-Patient Dysarthric ASR: A Single-Speaker Case Study on Two ASR Bases](https://arxiv.org/abs/2609.02735)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-09-02
- **一句话贡献**：面向重症卒中后构音障碍（dysarthria）患者的单人ASR生产场景，本工作首次系统对比7种LoRA家族PEFT变体（LoRA、QLoRA、AdaLoRA、DoRA、LoHA、VeRA、VB-LoRA）在Whisper-large-v3+匈牙利微调与Qwen3-ASR-1.7B两个生产基座上的效果。注意力投影适配显著降低CER，三种子配对bootstrap证明LoRA与DoRA统计无差异（13.
- **关键技术点**：per-patient adapter是临床构音障碍ASR的生产架构（单个患者独立训练小适配器、基座不动），但说话人相关小数据端PEFT变体选型从未被系统研究；既有工作（Wagner等AdaLoRA、Ankita等LoHA）均为说话人无关条件，speaker重叠正是per-patient场景的定义属性。
- **主要指标**：- Whisper-large-v3+HUFT零样本 CER 29.46%，LoRA r=16 三种子平均 13.86±0.07%（相对降低52.8%） - DoRA r=16 13.90±0.07%，配对bootstrap无显著差异（Δ+0.03pp，CI[-0.17,+0.25]，p=0.79）
- **代码**：暂无 | **Demo**：暂无

---
## [X2Streaming-ASR: wait when uncertain, emit when ready for streaming ASR](https://arxiv.org/abs/2609.08672)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-09-08
- **一句话贡献**：针对实时语音代理与全双工对话场景，流式 ASR 需提供低 commit 延迟的准确 partial 结果。现有系统多采用固定 chunk、固定 look-ahead 或目标延迟，未显式优化"在单遍硬 commit 约束下每个输出位置该等多少额外上下文"。本文提出 X2Streaming-ASR，将流式识别解耦为"何时 commit"与"commit 什么"，三阶段训练首先建立流式识别能力，再用自动
- **关键技术点**：流式 ASR 的核心矛盾是准确率与延迟的权衡：等待更多上下文可降低歧义但增加延迟，过早输出则需回改。主流方案（固定 chunk 的 Transformer/Conformer streaming、可配置 chunk size、固定帧数 look-ahead、MRT/min-ALG 等最小延迟训练）均为全局统一的延迟-准确率折中，无法逐输出位置自适应决策，尤其在"硬 commit 单遍输出"约束下（一旦发出不可修正）如何按位置动态决定等待时长仍是开放问题。
- **主要指标**：- 平均字符级 commit 延迟：27-84ms（vs 基线 409-585ms，约一个数量级降低） - AISHELL-1/3 上取得最佳流式 CER，且延迟显著更低
- **代码**：暂无 | **Demo**：暂无

---
## [Orukeet: Multilingual ASR with Frozen Gabor Kernels](https://arxiv.org/abs/2609.10054)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-09-09
- **一句话贡献**：Orukeet 以 NVIDIA Parakeet TDT 0.6B v3 为基座，用全局拟合的最优 12,288 个 Gabor 函数替换其编码器中一半的时间深度卷积核并冻结，其余参数在多语种/多口音数据上继续训练。在 25 语言 20,146 条 FLEURS 上 pooled WER 由 11.01% 降至 9.85%（相对降幅 10.6%），25 种语言中 23 种更优，且在 LibriS
- **关键技术点**：端到端 ASR 模型中蕴含大量冗余参数，能否在不改变架构、不加任何推理开销的前提下提升多语种识别？现有可学习前端（LEAF、SincNet）把解析滤波器放在模型最前端，本文思考将确定性信号处理结构嵌入编码器内部，替代已学习的时间滤波器，验证"冻结的解析结构"是否能在适配后带来增益。
- **主要指标**：- FLEURS pooled WER（20,146 条）：11.01% → 9.85%（相对 -10.6%）；language macro WER 11.07% → 9.96% - LibriSpeech test-clean WER 1.53% → 1.46%；test-other 3.14% 
- **代码**：https://github.com/Oruk-AI/orukeet | **Demo**：https://huggingface.co/oruk/orukeet

---
## [Source-Adaptive Data Curation for Bilingual NVV-Aware ASR](https://arxiv.org/abs/2609.09929)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：本文提出中英双语 NVV-aware ASR 系统，参赛 ISCSLP 2026 NVVSpeech Challenge Track 1（16 类非语言发声事件在线内标注与转写）。基于 Whisper-medium（769M）通过 checkpoint 兼容词表重映射实现词元与 NVV 标签统一自回归解码，并用"源自适应数据治理"策略（公开语料增广+多模态大模型过滤+影视媒体 NVV 挖掘）构建训
- **关键技术点**：笑声、叹息、呼吸、咳嗽等非语言发声（NVV）携带情感与交互信息，传统 ASR 常丢弃或归为通用符号；NVV-aware ASR 需在单一转录中同时给出词元内容、NVV 类别及转录相对位置，中英双语下难度进一步加大。现有公开语料声学多样性有限、标注质量不一。
- **主要指标**：- FinalScore：33.32 → 53.61（+20.29）；中文 34.05 → 55.45；英文 32.59 → 51.76 - 中文 F1_micro 0.3325 → 0.5666；mNTD 0.6602 → 0.4443 - 单类：英/中分别提升 14/16、15/16 类；EN 
- **代码**：暂无 | **Demo**：暂无

---
## [Grounded in Sound: Reinforcement Learning with a Frozen Acoustic Judge to Curb ASR Insertion Hallucinations](https://arxiv.org/abs/2609.14455)

- **方向**：语音大模型（ASR幻觉抑制 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-09-13
- **一句话贡献**：针对ASR的RL后训练中奖励几乎全部位于文本空间、模型可借助LLM强语言先验在弱声学证据下"猜测"而非"听"，导致插入型幻觉激增（插入率由干净语音0.37%单调升至AMI-SDM 5.75%）的问题，本文提出声学保真度奖励：将GRPO奖励与一个独立预训练且永久冻结的字符级wav2vec2-CTC声学裁判（约0.3B）结合，裁判仅训练时提供奖励、推理时移除。以Qwen2-Audio-7B（LoRA）
- **关键技术点**：现行语音LLM的后训练RL（GRPO等多采用-WER或文本规则奖励）只比较假设与参考文本，从不核对转录是否被音频支撑。干净语音下依赖先验解析成本极低，于是-WER奖励默许该捷径；一旦声学退化，模型持续凭先验补全，产生流畅但无依据的词语。
- **主要指标**：- 插入相对降低：AMI-IHM 28.3%（1598→1145）；AMI-SDM 22.3%（4502→3498） - 净WER：AMI-SDM 35.89%→34.71%（显著）；AMI-IHM 16.70%→16.28%（n.s.） - 三种子复现：插入降低+28.6±0.7%（IHM）、+2
- **代码**：暂无 | **Demo**：暂无

---
## [Audio-Visual Turn-taking Prediction in Cocktail Party Scenarios](https://arxiv.org/abs/2609.17056)

- **方向**：语音大模型（口语对话） | **子方向**：ASR | **评分**：8/10 | **日期**：2026-09-16
- **一句话贡献**：在鸡尾酒会等高重叠、强噪声场景下，现有预测式话轮转接模型（PTTM）的跨域泛化能力尚属空白。本文基于 AVCocktail 数据集，提出从句子级转写自动推导 shift/hold 话轮标签的流程，并系统评测 Audio-VAP、Video-VAP、MM-VAP 三种模型。结果显示干净域训练的模型加权 F1 最多相对下降 38%，微调后 MM-VAP 相对提升约 30%（加权 F1 达 73.65%
- **关键技术点**：PTTM 在 Switchboard、NoXi、Candor 等安静受控环境评测中表现优异，但真实鸡尾酒会充满重叠语音、背景噪声、频繁打断与竞争性视觉线索，其泛化性未被研究。鸡尾酒会带来声学（SNR 中位数约 15dB，而 Candor 近 90-100dB）与生理层面的双重域偏移：噪声引发 Lombard 效应（增大响度与基频），并改变面部表情与唇动分布，音频与视觉模态均面临显著分布差异。
- **主要指标**：- MM-VAP（Candor 训练）：Candor 加权 F1 82.57%，AVCocktail 上降至 56.61%（总体相对降幅 2%-38%） - Audio-VAP（Candor 训练）：81.05% → AVCocktail 49.83%，仅略高于随机基线 45.08% - Video
- **代码**：https://github.com/lggvu/mm-turn-taking | **Demo**：暂无

---
## [Lossless Inference Acceleration for ASR via EAGLE-Style Speculative Decoding](https://arxiv.org/abs/2610.13506)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-10-12
- **一句话贡献**：针对自回归 ASR 逐 token 解码延迟高，而现有推测解码要么草稿质量差、要么依赖外部分布对齐草稿模型的问题，本文提出 EAGLE-ASR 框架。核心是轻量自回归 Speech-Draft 模块（仅 1 层 Transformer decoder 块，复用目标模型 embedding 与 LM head），联合编码器的声学特征与解码器低/中/高层级表示生成草稿，并配合自蒸馏训练数据和多步生成训
- **关键技术点**：自回归 Transformer/Conformer ASR 顺序生成 token 形成解码瓶颈；模型压缩与非AR解码会牺牲精度；已有 ASR 推测解码要么需与目标同族的外部草稿模型（跨架构时接受率骤降），要么如 Whisper-Medusa 独立多头预测忽略时序依赖且需微调目标层导致 WER 退化，无法同时做到高质量草稿、通用性与无损。
- **主要指标**：- Whisper-large-v3 加速比：1.91×（clean）/1.79×（other），τ=3.79/3.55，ΔWER=0.00 - Conformer AED 加速比：2.43×/2.30×，τ=4.98/4.50，ΔWER=0.00 - 多语种 ASR 平均加速 2.09×（τ≈4.
- **代码**：https://github.com/ssss-sen/eagle-asr | **Demo**：暂无

---
## [Reference-Guided Turn-Taking Style Transfer for Full-Duplex Spoken Language Models](https://arxiv.org/abs/2610.20763)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-10-14
- **一句话贡献**：全双工语音模型的轮换风格（话轮主动性）被冻结在权重里，现有外部控制方法或需重训、或指令遵循不可靠。本文发现并提取"initiative vector"：从模型自身对话中、无需训练与标注，用类别均值差得到 L30 残差流单一方向；该方向可读（提前 800 ms 预测话语起始，AUC 0.82–0.90，超双说话人计时基线 +0.115~0.185）亦可写（沿方向按剂量叠加，语占比从 21–30% 单
- **关键技术点**：全双工模型逐帧决定是否接管话轮，形成"会话人格"，但一套权重只编码一种风格；训练类方法把单一风格写死且易奖励劫持，指令控制遵循率仅 64.4%，已有激活转向只设二值听/说状态、单一剂量，无法按人校准。
- **主要指标**：- 读取 AUC（800 ms 起始）：0.818/0.830/0.898，超计时基线 +0.115/+0.185/+0.172，500 对话中 449/497/462 领先；无近文本时仍达 0.806/0.823/0.893 - 转向效应：语占比 −2a 时 6–12%、+2a 时 42–61%（
- **代码**：暂无 | **Demo**：https://elpsykongloo.github.io/initiative-vector/

---
## [VoxTurn: Answering Several Turn-Taking Questions in One Pass with One Model](https://arxiv.org/abs/2610.21150)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-10-15
- **一句话贡献**：级联语音智能体须在用户每次静音中判断是否接话，开源检测器每多回答一个决策就要多一个模型或多次调用，且在 14 语言 eot-bench 上误切用户超四分之一。本文提出 VoxTurn：一个 0.8B 语音大模型，将轮次转换决策写成选择题、用线性头对选项隐状态打分，并以块隔离注意力掩码在一次前向传播中同时回答全部问题。模型在真实会话静音（决策时间随静音时长采样）上训练，英文 300ms 延迟预算下误
- **关键技术点**：现有开源轮次检测器多在切分好的朗读语料上训练、仅在句尾打标，与部署时在真实静音内任意时刻被查询的设定失配，是其最大单一误差源；且每个额外决策需独立模型或调用，框架只在 VAD 报静音时查询一次、靠超时兜底，浪费了模型随静音增长而提升的置信度。
- **主要指标**：- eot-bench 英文误切断率：11.5%@300ms 延迟预算（6.0%@600ms；5% 误切断时需 669ms） - 14 语言均值：19.9%，开源最低，较次佳开源 LiveKit v1-mini（28.4%）低 8.5 个百分点 - 关键对比：优于商用 Baton（12.3%）与 D
- **代码**：https://huggingface.co/AustinXiao/voxturn | **Demo**：https://swagshaw.github.io/voxturn/

---
## [Qwen-Audio-3.1-ASR Technical Report](https://arxiv.org/abs/2610.28711)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-10-22
- **一句话贡献**：Qwen-Audio-3.1-ASR是针对"转录无法表达谁在何时说话及非词语声学信息"问题的语音基音频-语言模型家族。它在音频编码器+适配器+MoE LLM解码器框架上，经预训练、冷却、SFT、GRPO强化学习与多教师on-policy蒸馏等多阶段训练，将输出扩展为说话人分离转录（[SPK|start-end]text）与通用音频理解，保留30语种16方言及上下文/热词/润色控制。GigaSpee
- **关键技术点**：纯文本转录只回答"说了什么"：多人会议需说话人归属与时间戳，声学事件无法由转录承载；生产上还需兼顾精度、输出结构与流式/离线部署，分离级联难以统一解决。
- **主要指标**：- 中英文：LibriSpeech other/clean WER 2.19%/1.23%、AISHELL-1 CER 1.08%，7集中4项最低 - 多语种：GigaSpeechBench宏平均15.09%（上代22.50%）、CV15 3.74%、FLEURS 3.85% - 方言：公开宏CER
- **代码**：暂无 | **Demo**：暂无

---
## [Pseudo-Labels as Rewards, Not Targets: Group-Relative Policy Optimization for Semi-Supervised ASR](https://arxiv.org/abs/2610.32572)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-10-26
- **一句话贡献**：ASR在仅有未转录音频的域上适配时，传统伪标签自训练把教师转录当作SFT目标，学生几乎原样复刻教师错误。本文将同一伪标签改用为GRPO的WER奖励参考而非最大似然目标，借on-policy采样天然过滤标签噪声。银行域中GRPO相对SFT取得29.3%–56.2%的WER相对下降：Tiny标签下14.06% vs 32.11%，甚至优于Large-V3标签SFT的17.21%；GRPO仅复制27%的
- **关键技术点**：跨域ASR严重退化而目标域音频常无转录，自训练伪标签的交叉熵对每个token无条件最大化似然，教师错误变成监督目标并被深度网络记忆放大；已有工作（迭代伪标签、slimIPL、Kaizen、数据筛选）均只改标签不改目标函数，学生仍被迫复现教师输出。
- **主要指标**：- 银行域WER：Large-V3标签下GRPO 12.17% vs SFT 17.21%；Tiny标签下14.06% vs 32.11% - Tiny标签GRPO比Large-V3标签SFT优3.15点，换目标收益大于换教师 - 敏感度：伪标签WER每升1点，SFT学生WER平均升1.31点，GR
- **代码**：暂无 | **Demo**：暂无

---
## [Streaming Speech Recognition on a Microcontroller: a 65.7M-Parameter Transducer in 2 and 4 Bits on the ESP32-P4](https://arxiv.org/abs/2610.38739)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-10-30
- **一句话贡献**：本文在无神经加速器的 ESP32-P4 微控制器（双 400MHz RISC-V 核、PIE SIMD、32MB PSRAM）上流式实时运行 65.7M 参数 Zipformer2 transducer（Kroko）。全程零训练：按逐矩阵敏感度将 290 个编码器矩阵存入 Hadamard 旋转分组的 2/4bit 格式，依次输出校正、GPTQ 舍入与组范数搜索，71MB int8 权重压至 26
- **关键技术点**：现有 MCU 语音识别要么是 ESP-SR 式固定命令词表，要么超不过实时（Oído 13M Conformer-CTC 需 1.97 倍音频时长）；开放词汇流式转写所需数千万参数模型超出多数 MCU 内存与算力。
- **主要指标**：- WER 4.34%/10.26%：LibriSpeech clean/other（beam 4，芯片管线；greedy 4.52%/10.89%） - 落后 int8 发布模型 +0.40/+1.09/+2.26/+1.09 点（clean/other/FLEURS/CV）；模拟器证差距全在权重
- **代码**：https://github.com/BoumedineBillal/esp32-pie-asr | **Demo**：https://huggingface.co/BoumedineBillal/esp32-pie-asr-kroko-en

---
## [How Much Prosody Does Your ASR Encoder Already Know](https://arxiv.org/abs/2611.02602)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-11-03
- **一句话贡献**：传统轮次结束（EoT）检测长期假设手工韵律特征（音高、能量、语速、停顿）能补充神经ASR编码器的表征。本文直接追问：流经流式Zipformer编码器后，韵律还剩多少价值？作者在编码器输入的log-mel特征、第一/第三/最终stack共四个深度上运行三项测试：韵律增量、逐特征可重建性、结合时间移位对照的逐特征检验。三项结论一致：韵律在原始音频上增益很大，但仅过一个编码器stack即基本坍塌；残值多
- **关键技术点**：对话系统需在数百毫秒内连续判定说话人是否说完；固定静音阈值会误触轮内停顿或响应迟缓，故二十年来检测器普遍将手工韵律与ASR编码器特征作为两路独立输入拼接。但编码器读的是韵律所计算的同一信号，可能早已内含这些信息，业界为此付出特征抽取、延迟与逐说话人调优的成本。
- **主要指标**：- 编码器单用AUC（logistic/neural）：fbank 0.685/0.686 → zip-early 0.874/0.884 → zip-mid 0.908/0.912 → zip-final 0.893/0.901，韵律增量ΔCE过首个stack后即坍塌 - 90%召回工作点误报率：
- **代码**：暂无 | **Demo**：暂无

---
## [Confucius4-R2T2: A Stable-Prefix Streaming ASR Model for Real Real-Time Transcription](https://arxiv.org/abs/2611.06043)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-11-05
- **一句话贡献**：流式ASR的中间token常被后续音频修订（flicker），而下游翻译器、语音agent把每个已发出token当作动作处理，修订意味着重算甚至错误副作用。本文提出稳定前缀流式模型Confucius4-R2T2：引入"最长稳定前缀"（LSP）概念并证明其前缀单调性、与全音频输出一致性与最大可采纳性，用LSP标注加Wait token对Qwen3-ASR-1.7B做两阶段后训练（SFT+GRPO），
- **关键技术点**：现有稳定性方案要么靠推理期提交规则（local agreement、hold-n、mask-k）——模型本身仍在学习修订，无硬保证；要么因果化编码器或加注意力掩码——破坏预训练双向表征且不保证输出不回退。核心难题是"上下文界定"：何时收到的音频足以确定下一个token。
- **主要指标**：- 总宏平均错误率（13集合）：R2T2 160ms U=1为5.76%，U=0为6.40%；基座Qwen3-ASR-1.7B全上下文5.15%、160ms未适配21.01% - 关键对比：R2T2 5.76% vs 开源流式基线X-ASR 8.97%、Voxtral Realtime 8.27%、
- **代码**：https://github.com/netease-youdao/Confucius4-R2T2 | **Demo**：暂无

---
## [Pandemonium: Longform Target-Speaker Speech Recognition with Cross-Speaker Interactions](https://arxiv.org/abs/2611.10659)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-11-07
- **一句话贡献**：针对 DiCoW 类目标说话人 ASR"各说话人独立解码、30 秒短窗"两个结构性缺陷，本文把 diarization 条件（STNO 掩码+FDDT 变换）集成进长form Parakeet FastConformer（DiCoP），并新增沿说话人轴的 cross-speaker attention（CSA）与 STNO 掩码精化器，让同一会话的多路解码在编码器内交互、互相消歧重叠段；用 DiC
- **关键技术点**：TS-ASR 逐说话人独立前传，丢失跨说话人线索（重叠、轮次、backchannel）；Whisper 骨干 30 s 窗口限制长程上下文；SOT 类联合解码虽共享信息但对未知说话人数与重叠加噪泛化差。
- **主要指标**：- Oracle 分离 6 集平均 cpWER：Pandemonium 14.7% vs DiCoW v3.3 16.3%、DiCoP 无 CSA 16.7%（CSA+精化器贡献约 2 个点） - +MOVER 全麦克风解码融合后均值 13.0%（NSF 10.8%）；预测分离 19.2%、+MOV
- **代码**：https://hf.co/BUT-FIT | **Demo**：暂无

---
## [Structured Speaker Conditioning for Diarization-Guided Target-Speaker ASR](https://arxiv.org/abs/2611.16371)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-11-13
- **一句话贡献**：本文面向会议转写中的目标说话人语音识别（TS-ASR），针对 DiCoW 等四状态 STNO 活动条件会压缩干扰人数与交接历史、且在局部活动相似时无法区分说话人的问题，提出结构化说话人条件（SSC）：用 TCRE 编码逐说话人活动轨迹history并构造 target-centric 二阶/三阶关系，用 RSC 从整段 session 音频+diarization 中选取独占参考片段提取声学身份，
- **关键技术点**：现有 diarization 引导的 TS-ASR（DiCoW/Dixtral 的 FDDT）把非目标轨迹聚合为静音/仅目标/仅干扰/重叠四态，不同干扰人数、不同交接历史会映射到相同条件；且两个局部活动完全相同的说话人无法靠活动信息区分，目标语音被完全遮盖或轨迹交换时条件失效。
- **主要指标**：- Qwen3-ASR oracle 完整 SSC cpER：16.47 / 12.86 / 17.19 / 19.67%（四集），相对 STNO-FDDT 平均 RER 6.23% - FireRedAudio+SSC+GSPO vs DiCoW / MOSS-TD：四集平均相对降低 17.9% 
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond Mimicry: Constrained Exploration with GRPO for Joint Multi-Talker ASR and Diarization under Unknown Speaker Counts](https://arxiv.org/abs/2611.22627)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-11-18
- **一句话贡献**：针对说话人数未知的多talker重叠语音，SpeechLLM纯SFT对齐在密集重叠下易出现爆发式幻觉与畸形说话人/时间戳标签。本文提出两阶段生成式框架：先以CoT增强的SFT让模型在转写前显式推断全局说话人数，再用GRPO结合多维约束感知奖励MCAR做受约束在线探索，直接优化置换不变准确率并施加分辨计数、时序与结构约束。在Libri3Mix与自建Dynamic-Mix（2+3人混合）上分别取得cp
- **关键技术点**：传统级联管线（分离+ASR+聚类diarization）误差传播严重；SOT/PIT专用模型虽强但缺乏SpeechLLM的推理与泛化能力；直接把SOT类模型接进LLM的混合方案仍需外挂前端。纯SFT因teacher forcing从不针对自身畸形输出训练，且cpWER等目标是序列级不可导的，在说话人数变化的场景下产生连续幻觉、时间边界退化与CoT计数-实际生成段数不一致。
- **主要指标**：- Libri3Mix：cpWER 14.52%、WDER 1.95%、TE 0.10s（SFT+CoT为22.45%/4.03%/0.18s） - Dynamic-Mix：cpWER 9.24%、WDER 1.12%、CoT-Acc 99.72%（零样本仅69.3%/18.52%/32.25%） 
- **代码**：https://github.com/caiyunrui/MT-GRPO | **Demo**：暂无

---
## [Accelerating Token-and-Duration Transducer ASR Inference: A Production Case Study of Parakeet TDT 0.6B](https://arxiv.org/abs/2611.36848)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-11-30
- **一句话贡献**：针对Parakeet TDT 0.6B在生产部署中推理吞吐与延迟不足的问题，本文在单块H100上构建了分阶段优化推理引擎：编码器采用行打包FP8与形状特化融合GEMM，贪心TDT解码用持久化megakernel消除逐步launch与主机同步，再叠加前端重叠、精度门控帧合并与选择性剪枝。批量1024下达50,058 RTFx，为TensorRT基线14倍；批量128的p95延迟由664ms降至55m
- **关键技术点**：官方NIM基线中编码器占墙钟时间约80%，TDT解码需每步kernel launch与主机同步，且16秒分块处理损害精度，难以同时满足离线转写的峰值吞吐与级联S2S管线的延迟约束。
- **主要指标**：- 吞吐：批量1024时50,058 RTFx，三个集合上分别达基线（3,511 RTFx等）的14倍、17倍、15倍 - WER：7.86%降至6.56%（v3多语言）、6.06%降至5.12%（Open ASR）、3.35%降至1.99%（v2），增益主要来自消除16秒分块，帧合并与剪枝仅令WE
- **代码**：暂无 | **Demo**：暂无

---
## [VISAI OpenSpeech: An Encoder-Decoder ASR Model with Adjustable Inference Cost](https://arxiv.org/abs/2611.41102)

- **方向**：语音大模型（ASR） | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-01
- **一句话贡献**：本文提出337M参数多语言ASR模型OpenSpeech，主打泰语并覆盖英中，解决开放泰语识别自回归解码慢、长音频与噪声下易陷入重复环路的痛点。模型为FastConformer编码器+CTC头+注意力解码器联合结构，单一权重支持Flash（贪心CTC）、Normal（贪心解码）、Performance（beam search）三档推理，按成本换精度并另训流式变体。在71.5k小时数据上训练后，泰语
- **关键技术点**：泰语无词边界需按字符评测、频繁泰英码文切换、数字日期口语与书面差异大；现有开放泰语模型多为Whisper微调，自回归解码吞吐低且在会议等噪声长音频上出现重复环路，商业服务效果好但全部闭源。
- **主要指标**：- 泰语加权CER：13.48%（Performance），较同权重CTC档再降1.75，超过所有开放模型，仅次商业MAI-Transcribe-2（13.00%） - 英语平均WER：7.47%，较Whisper large-v3低0.48且参数量不足其1/4；AMI会议集低5.71 - 中文CE
- **代码**：https://github.com/visai-ai/visai-openspeech-inference-server | **Demo**：https://huggingface.co/collections/VISAI-AI/visai-open-speech

---
## [TranscribePsy-250M: Pareto-Optimal Multilingual Speech Recognition for On-Device Use](https://arxiv.org/abs/2612.01891)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-02
- **一句话贡献**：针对端侧ASR的隐私、离线与低延迟需求与大模型难上手机的矛盾，提出TranscribePsy-250M系列：对Parakeet-TDT-0.6B-v3结构化剪枝得254M参数的FastConformer-TDT学生模型，在56万小时25语种数据上蒸馏。EU-sub/EU版在Open ASR Leaderboard平均WER为7.50/8.02，MLS-8达5.87并超越3-6倍体积的对手；GGUF
- **关键技术点**：Whisper、Parakeet等模型面向GPU设计，现有开源小模型减参后精度大幅退化，缺乏同时覆盖多语种、手机CPU高效推理与Apple Neural Engine部署的完整方案。
- **主要指标**：- OAL平均WER：EU-sub 7.50、EU 8.02（627M教师为5.99） - MLS-8平均WER：EU-sub 5.87，优于Whisper-medium（7.76）、omniASR-LLM-300M（7.79）、Qwen3-ASR-0.6B（12.60） - 手机CPU：RTF 0
- **代码**：https://github.com/tether-ai-research/qvac-transcribepsy | **Demo**：暂无

---
## [TurnBench (v1) Can Be Solved Without Predicting Turn-Taking: Lessons for Turn-Taking Benchmarking](https://arxiv.org/abs/2612.05869)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-04
- **一句话贡献**：本文质疑语音对话轮次基准 TurnBench v1 的有效性：作者证明不用任何轮次预测模型，仅凭因果语音活动（VAD）规则即可在该基准上拿到接近满分的分数——在 FPR≤0.15 的约束下，纯规则在开发集留出评估中 eot 召回达 0.979、int 召回达 0.987，而真正的预测模型 VAP 仅分别为 0.838/0.965。论文剖析了 v1 计分的五个漏洞（反应式窗口、重复预测不罚、假阳上限
- **关键技术点**：TurnBench v1 以"限定误报上限内的召回率"排名轮次结束（eot）与打断（int）检测系统，但其窗口允许在对方开口后最长 3 秒内继续判分，且一个窗口内仅最早预测计分、负面区间内多次预测只算一次误报，等于接受"看到结果再补预测"。开发集 68% 的 eot 正例在说话人停止时对方已发声，反应式规则天然占优。
- **主要指标**：- v1 计分（FPR≤0.15，留出规则）：eot 召回 0.979 / int 召回 0.987，逼近榜首 0.983/0.991；VAP 单独仅 0.838/0.965 - 规则加 VAP 后召回不变，但 eot 中位延迟从 633ms 降至 375ms，说明 VAP 的增益在时序而非命中 -
- **代码**：https://github.com/gabriel-skantze/turnbench-shortcuts | **Demo**：暂无

---
## [Roger? Probabilistic Certificates for Safety-Critical ATC Speech Recognition](https://arxiv.org/abs/2612.10157)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-08
- **一句话贡献**：ATC陆空通话经VHF信道噪声后转写内容可能悄然改变，而WER等聚合指标无法给出单条消息的风险判断。本文将STT模型视为黑盒，对每条消息独立注入1000次匹配VHF语带宽的带限高斯噪声，用精确二项分布的Clopper-Pearson上界生成置信度1-10⁻⁶的逐消息违规概率证书，对四个模型、两个数据集共产出452,544张证书，并设计全文、呼号、语义三类等价规格。实验显示微调的Whisper-AT
- **关键技术点**：呼号或指令错听是空管严重事故源（EUROCONTROL统计2018-2022年呼号混淆报告超4000起），而聚合WER掩盖了尾部危险样本；形式化验证对四类神经解码器均空洞无效，运营方缺乏免参考、逐消息的可信风险界。
- **主要指标**：- ATCOSIM全文规格20dB认证率：Whisper-ATC 0.733 vs Whisper 0.050、QuartzNet 0.007、DeepSpeech2 0.000；对应WER 0.200/0.452/0.573/0.867 - 呼号规格40dB认证率：Whisper-ATC 0.96
- **代码**：https://zenodo.org/doi/10.5281/zenodo.24513539 | **Demo**：暂无

---
## [fihrIA-ASR: State-of-the-Art Speech Recognition and Semantic Evaluation for Moroccan Darija](https://arxiv.org/abs/2612.11785)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-09
- **一句话贡献**：针对摩洛哥Darija（逾3500万使用者、阿法英混用、无标准正字法）的建模与评测困境：通用分词器切碎方言词致解码低效，WER把正字法变体与识别错误混为一谈。本文协同设计两端：在1.51M清洗片段（约10000小时）上微调fihrIA-ASR（0.6B/1.7B），配套89K方言分词器使子词fertility降42%、推理提速1.65倍；提出母语者验证的span级LLM-SER指标，与人工判断ρ=
- **关键技术点**：高资源标准语言的ASR已趋成熟，无标准正字法的混用方言却很脆弱：Qwen3-ASR基础152K词表把Darija词平均切碎为2.29个子词，解码延迟随输出token数线性膨胀；WER/CER又把附缀拆分、借词跨脚本转写、数字展开等合法变体与真实误识同等惩罚，评测失真。
- **主要指标**：- 四评审均值SER（held-out）：1.7B 6.09%、0.6B 7.11%、Voxtral 4B 8.35%、MoulSot 11.15%；闭源Gemini 3.8 Flash居首4.95% - DarijaCS CER：1.7B在Prism/Probe上6.24%/8.71%，优于Vox
- **代码**：暂无 | **Demo**：暂无

---
## [Multimodal Keyword Spotting: The UZH-CL Submission to the MISP 2026 Challenge](https://arxiv.org/abs/2612.12641)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-09
- **一句话贡献**：本文面向MISP 2026挑战赛的开放式词表三模态（文本/音频/视觉）query-by-example关键词 spotting，解决官方基线Whisper-Tiny前端在强噪与未知关键词条件下表征能力不足的问题。系统以冻结的Qwen3-Omni-30B作为统一前端，引入门控WavLM双流融合补足时间分辨率，配合TVA匹配器与四阶段噪声课程训练。盲测集上最佳单模型inset AUC 0.8994（E
- **关键技术点**：官方基线（XEQ-Matcher+Whisper-Tiny）在低信噪比与开放词表下泛化差，labeled split上unseen EER高达21.49%；核心挑战是如何在4×RTX 3090的有限算力下，把大规模多模态基础模型有效适配到唇动+音频+文本的关键词验证任务。
- **主要指标**：- 盲测最佳Stage D：inset AUC 0.8994/EER 19.49%，outset AUC 0.9365/EER 15.10%，挑战赛第一 - labeled eval_unseen：AUC 0.9978/EER 2.22%（基线0.8544） - 消融：WavLM融合较Stage A
- **代码**：https://github.com/NeoCitran-oss/UZH-CL-MISP-QEKS | **Demo**：暂无

---
## [How to Train a Frontier LLM-based ASR Model](https://arxiv.org/abs/2612.15931)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：本文针对前沿ASR模型训练细节极少公开、社区难以复现的问题，系统披露了Apple约1B参数LLM-based ASR的完整三阶段训练管线与逐级消融：375M参数CTC编码器在48M小时伪标签数据上预训练，经24M适配器接入约600M参数语言模型并用1M小时数据微调，再以GRPO在6k小时人工标注数据上用负WER奖励做强化学习。最终模型在9个英文基准上平均WER达7.67%，超越Parakeet-T
- **关键技术点**：前沿ASR的进展几乎只以省略训练与消融细节的技术报告形式发布，导致各训练阶段、数据来源与组件设计的实际贡献无法被外界评估与复现。现有开源模型也未同时给出大规模伪标签、编码器设计与LLM后训练的可验证配方，本文旨在以端到端管线加逐级消融的方式填补这一空白。
- **主要指标**：（test-avg WER，%）： - Ours（RL+Custom LM）：7.67；Ours（SFT）：8.10；仅CTC基线：9.76 - Qwen3-ASR-1.7B：6.81；Qwen3-ASR-0.6B：7.89；Parakeet-TDT v2/v3：8.22/8.39；Canary-1
- **代码**：暂无 | **Demo**：暂无

---
## [Adapting Speech Foundation Models for Target-Speaker ASR via Prefix-Based Enrollment-Mixture Attention](https://arxiv.org/abs/2612.17066)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：针对现有TS-ASR研究只顾设计复杂条件注入模块而忽视骨干模型本身选择的问题，提出FAME框架：其核心PEMA把注册语音帧前缀拼接到混合语音帧，零新增参数地复用SFM预训练自注意力实现双向跨序列交互，产出目标说话人条件表征供冻结的Qwen3-ASR-1.7B解码器转写。系统对比HuBERT/WavLM/Whisper/AuT四种SFM并提出文本级说话人错误率SER。最优FAME-WavLM在Lib
- **关键技术点**：现有基于SFM的TS-ASR把精力投入cross-attention、Q-Former、prompt等条件注入模块设计，忽略"哪个预训练SFM天生适合TS-ASR"这一基础问题；级联TSE-ASR存在误差传播与目标失配，且WER无法区分说话人混淆与识别错误。
- **主要指标**：- 整体WER/SER（六合成条件）：FAME-WavLM(PEMA) 4.64%/0.45%，六个子集WER全部最低 - 对比最强基线Xiaomi-CocktailASR-1（8.17%/1.35%）：WER降3.53个百分点（约43%相对），SER降0.90个百分点 - 骨干消融：HuBERT 
- **代码**：https://github.com/wangyushi2025/FAME | **Demo**：暂无

---
## [Algorithm-Architecture-Front-End Co-Design for Streaming Keyword Spotting and Barge-In on Non-Cacheable-Memory IoT Microcontrollers](https://arxiv.org/abs/2612.18764)

- **方向**：语音前端 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-14
- **一句话贡献**：针对流式关键词唤醒与全双工打断在Beken BK7258这类外部PSRAM不可缓存的Cortex-M33F单片机上触发的跨层级联失效问题，本文提出算法-架构-声学前端三层协同设计：算法层用12.5Hz教师经可证明无未来泄漏的8:1分块最大值蒸馏训练100Hz因果MDTC学生ARCH127（39,847参数，3.83 MMAC/s）；架构层以位掩码环形缓冲与INT8 SIMD实现KWS状态零PSRA
- **关键技术点**：既有工作各层独立优化：KWS模型默认内存驻留cache、TinyML编译器无视不可缓存PSRAM流量、串行声学链迫使待机KWS与播放共用同一前端。在BK7258（480MHz、8MB QSPI PSRAM按MAIR=0x44配置为不可缓存）上，孤立调参引发级联失效：每帧PSRAM流量150,528B、RTF超1.0达138次溢出、封闭腔100-1000Hz增益摆动48.5倍。
- **主要指标**：- 识别准确率：GSC-12 94.72%±0.09、官方11K 94.27%±0.69（INT8-QAT），计算量仅为DS-CNN-Causal-40K的1/21（3.83 vs 80.43 MMAC/s） - 流式假拒绝率FRR@1.0：41.10%（对比仅硬标签基线46.99%，降5.89个百
- **代码**：暂无 | **Demo**：暂无

---
## [cohere-transcribe-2.0: Robust speech recognition with timestamps](https://arxiv.org/abs/2612.19230)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-15
- **一句话贡献**：开源ASR长期需要在转写、词级时间戳与强制对齐三者间拼凑不同模型，且时间戳在噪声/混响下急剧退化。本文提出cohere-transcribe-2.0家族（2B与0.5B参数，支持14语言，Apache 2.0），基于FastConformer编码器+轻量AED解码器重设计，在同一次encoder前向中以80ms CTC粗对齐+10ms边界头细化输出词级时间戳，编码器还可独立充当强制对齐器。2B模型
- **关键技术点**：此前开源ASR、时间戳、强制对齐三个任务的SOTA分属不同模型；WhisperX、Qwen3-ASR等需外挂独立对齐器，Nemotron-3.5的CTC头无精化机制。80ms encoder帧限制时间戳分辨率，且现有对齐器在强噪声/混响下词边界误差可达0.3-2.7秒，同时精度-吞吐难以兼顾。
- **主要指标**：- 短-form英文WER：9集平均4.97%，开源第一、总榜第三（nano 5.77%仅0.5B） - 时间戳：FA-Bench ASR+TS词级F1@20ms平均68.5%（TIMIT clean 73.8%），开源第一且强于多数商用API；最难噪声/混响下仍达46.8-68.6%，远超竞品（<
- **代码**：https://huggingface.co/CohereLabs/cohere-transcribe-2.0 （权重，Apache 2.0；另见 -nano） | **Demo**：暂无

---
## [Note to Self: Grounded Entity Memory for Conversational ASR](https://arxiv.org/abs/2612.23471)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-12-15
- **一句话贡献**：对话场景实体无法预先枚举，而把系统自身历史假设作文本上下文回填不仅无增益、跨域时甚至有害。本文提出假设写入记忆HWM：在冻结speech-LLM的共享文本-音频嵌入空间中，从模型自身ASR假设在线提取实体写入实体存储，轻量检索头用投影音频帧查询存储，将匹配条目作为软token注入解码。无需预知词表或ground-truth前轮，batch与流式统一支持。仅新增4.5M可训练参数，Fisher干净条
- **关键技术点**：对话ASR是开放世界的，有用实体只在通话中出现。现有偏置与上下文方法依赖有限预设词表；论文量化发现相同音频下ground-truth前轮文本仅带来约1%相对WER降低，用系统自身转录替代从未显著帮助且跨类型时有害。多话语音频拼接还受训练上下文长度限制，长前缀引发删除错误。
- **主要指标**：- Fisher batch：HWM 9.04/12.07（clean/10dB），无上下文基线10.40/14.14，降1.36/2.07点，相对WERR 13.1% - AgentCalls：11.28/21.94，基线12.00/22.93，降0.72/0.99点 - Canary跨骨干：Fi
- **代码**：暂无 | **Demo**：暂无

---
## [Soft Posterior Speaker Injection for Multi-Talker Speech Recognition](https://arxiv.org/abs/2609.01287)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：多说话人语音识别（MT-ASR）在重叠语音下仍具挑战。本文提出软后验说话人注入（SPSI）：轻量头预测帧级说话人后验，通过多层FiLM和decoder说话人记忆提示注入Whisper。在LibriSpeech双人重叠测试中，SPSI将cpWER从SOT的50.7%降至49.6%（p≈0.006），高重叠段从60.4%降至58.8%；冻结后验自适应在LibriCSS上达32.4%（SOT为37.5%
- **关键技术点**：重叠语音下经典diarization硬截断铸成不可逆误差；SOT虽避免显式分割，但预训练编码器未被显式条件化于说话人活动。
- **主要指标**：- LibriSpeech平均cpWER：50.7%→49.6% - 高重叠段cpWER：60.4%→58.8% - LibriCSS会话8-9 cpWER：37.5%→32.4%
- **代码**：暂无 | **Demo**：暂无

---
## [Age-Aware Adapter Tuning for Children's Speech Recognition](https://arxiv.org/abs/2606.05440)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-06-02
- **一句话贡献**：儿童自动语音识别(ASR)具有挑战性，因为儿童语音与成人不同且在不同发育阶段差异显著。适配器调优是适应大预训练ASR模型的有前景方法，但单一共享儿童适配器可能无法完全捕捉年龄依赖性变异。提出年龄感知适配器调优的系统研究，比较按年龄分组训练的专用适配器与统一FiLM适配器。真实年龄路由下，专用适配器将整体WER从12.6%降至12.3%，宏WER从18.4%降至17.6%。
- **关键技术点**：年龄专用适配器：不同年龄组分别训练独立适配器。统一FiLM适配器：年龄条件FiLM调制。
- **主要指标**：整体WER 12.3% (vs 基线12.6%)，宏WER 17.6% (vs 基线18.4%)，所有年龄组一致改善。预测年龄路由接近真实年龄路由。
- **代码**：暂无 | **Demo**：暂无

---
## [M2S-AVSR: Modality-aware Multi-view Self-supervised Representation for Robust Audio-Visual Speech Recognition](https://arxiv.org/abs/2606.05763)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-06-03
- **一句话贡献**：音视频语音识别(AVSR)通过利用视觉线索增强语音识别鲁棒性，但现实场景因视角变化、音频失真和视觉遮挡而具有挑战性。M2S-AVSR提出多视图表示学习编码器学习视角不变的视觉语音表示，使用模态感知模块显式建模模态质量和跨模态同步进行细粒度模态感知融合。引入AISHELL8-RealScene真实场景音视频数据集。在LRS3上实现视角扰动和视觉降级设置下29.4%相对提升，在MISP2021-AVS
- **关键技术点**：多视图表示学习编码器 + 模态感知模块。多视图学习视角不变表示，模态感知模块建模质量和同步。
- **主要指标**：LRS3上29.4%相对提升(视角扰动和视觉降级)，MISP2021-AVSR新SOTA，AISHELL8-RealScene户外场景最佳。
- **代码**：暂无 | **Demo**：暂无

---
## [FiLM-Based Speaker Conditioning of a SpeechLLM for Pathological Speech Recognition](https://arxiv.org/abs/2606.06211)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-06-04
- **一句话贡献**：自动语音识别(ASR)在标准语音上取得显著进展，但病理性语音仍面临重大挑战。本文研究通过Feature-wise Linear Modulation (FiLM)进行说话人条件化，将x-vector衍生信息注入冻结ASR编码器的每个Transformer层，以适应个体病理性说话者而不修改基模型权重。在西班牙语和英语病理性语音上进行基准测试，并评估适配模型是否保留回答语音相关问题的能力。
- **关键技术点**：使用FiLM进行说话人条件化：x-vector通过FiLM调制注入每个Transformer层，调节归一化层的scale和shift参数。冻结ASR编码器权重，只训练FiLM调制模块。
- **主要指标**：说话人条件化ASR与 established adaptation strategies 相当，同时保留非条件语音的性能。
- **代码**：暂无 | **Demo**：暂无

---
## [Revisiting the Relation Between Language Model Perplexity and ASR Word Error Rate for Modern End-to-End Speech Recognition](https://arxiv.org/abs/2607.05612)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-07-06
- **一句话贡献**：本文重新审视语言模型困惑度（PPL）与ASR词错误率（WER）之间的关系。传统观点认为PPL与WER在对数-对数空间呈近似线性关系，但现代端到端ASR系统挑战了这一假设：它们已内置语言建模能力，通常在没有外部LM的情况下评估，可通过不同识别策略与神经LM或LLM结合。本文研究外部LM是否仍能改进当前端到端ASR系统、PPL-WER关系是否仍保持线性、编码器上下文长度如何影响该关系、LLM困惑度是否
- **关键技术点**：现代端到端ASR系统（具体架构未详述），可结合外部神经LM或LLM，使用不同识别策略。
- **主要指标**：ILM减法改变PPL-WER关系，表明解码器内部LM需纳入考量。外部LM在某些场景仍有贡献。
- **代码**：暂无 | **Demo**：暂无

---
## [From Sinhala to Dhivehi: Cross-Lingual Transfer Learning for Low-Resource Speech Recognition](https://arxiv.org/abs/2607.06289)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：马尔代夫语（Dhivehi）在ASR和其他NLP任务上资源匮乏。研究从语言相关的僧伽罗语（Sinhala）进行跨语言迁移学习是否能改善Dhivehi ASR。进行了17组实验，覆盖五种迁移学习范式：Dhivehi单独基线、顺序微调、多语言微调、持续预训练和对照组（土耳其语作为无关语言）。最强系统在Sinhala持续预训练后用KenLM微调Dhivehi，达到12.89% WER和2.70% CER
- **关键技术点**：ASR系统基于端到端Transformer，进行多种迁移学习范式对比。
- **主要指标**：最强系统：12.89% WER，2.70% CER，相对基线提升13.50% WER和3.02% CER。
- **代码**：暂无 | **Demo**：暂无

---
## [Gradient-Based Speech-to-Text Alignment for Any ASR Model: From CTC to Speech LLMs](https://arxiv.org/abs/2607.06831)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-07-07
- **一句话贡献**：语音到文本对齐是寻找音频中每个词的时间边界。CTC和transducer模型有内置对齐，而注意力编码器-解码器（AED）和Speech LLM没有，其词时间通常从注意力权重读取。所有这些信号都生活在编码器帧网格上，限制了时间精度。本文提出基于梯度的方法，对任何ASR模型（从CTC到Speech LLM）进行词级对齐。核心思想是通过损失函数相对于输入的梯度来定位词边界，利用梯度信号精确定位时间边界。
- **关键技术点**：通用语音-文本对齐框架，基于梯度定位词边界，适用于任何ASR架构。
- **主要指标**：对任何ASR模型实现精确词级对齐，优于注意力权重读取方法。
- **代码**：暂无 | **Demo**：暂无

---
## [UBG-Net: An Uncertainty-aware Bayesian Gating Network for Robust Audio-Visual Speech Recognition](https://arxiv.org/abs/2607.06892)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-07-08
- **一句话贡献**：音视频语音识别（AVSR）在现实场景中常因信号腐蚀和分布偏移而性能下降。本文提出UBG-Net，一种统一的不确定性建模框架。核心是Modality Uncertainty-aware Bayesian Fusion（MUBF）机制，将信号级 aleatoric 不确定性注入贝叶斯网络以建模 epistemic 不确定性，确保预训练 backbone 特征的鲁棒融合。推理阶段提出Distributi
- **关键技术点**：UBG-Net包含MUBF机制（将aleatoric不确定性注入贝叶斯网络建模epistemic不确定性）和DUHV（分层投票机制）。
- **主要指标**：整体性能优于SOTA基线。消融实验证明MUBF和DUHV有效过滤噪声，增强融合和解码鲁棒性。
- **代码**：暂无 | **Demo**：暂无

---
## [Scalable Keyword Spotting via Modular Network Expansion](https://arxiv.org/abs/2607.19918)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-07-22
- **一句话贡献**：嵌入式设备上的关键词检测（KWS）模型常需在部署后添加新关键词，但原始训练数据不可用且需避免现有触发器退化。本文方法在固定操作点下相比参数匹配的独立模型基线将平均新关键词误拒率从6.46降至4.37，优于参数高效调优基线（adapters, LoRA），同时在相同添加参数预算（≤10k）下使用更少MAC：16.34M vs 18.45M/20.52M。
- **关键技术点**：参数封顶模块化扩展架构，冻结主干网络包括batch-normalization统计和核心分类器。
- **主要指标**：新关键词FRR从6.46降至4.37，MAC 16.34M vs 18.45M。
- **代码**：暂无 | **Demo**：暂无

---
## [Cumsum-Composable Phase Transport for Low-Cost Streaming Keyword Spotting](https://arxiv.org/abs/2607.20086)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-07-22
- **一句话贡献**：状态空间序列模型因保持紧凑递归状态而吸引用于流式语音，但扫描式训练内核对短音频任务常数不利。本文研究cumsum可组合相位传输，一种用于KWS的流式原生时间层。每层将声学帧投影到复数通道，通过学习酉旋转传输，用前缀差分累积有限窗口，然后应用门控残差更新。相同前缀表示使普通cumsum精确批量训练和逐帧精确在线推理。
- **关键技术点**：状态空间+ cumsum组合的流式KWS架构
- **主要指标**：最佳单种子97.3%测试准确率，51.6K参数绑定模型同样97.3%，24.8K模型96.8%。
- **代码**：暂无 | **Demo**：暂无

---
## [Enhancing Law-Enforcement Audio Transcription: A LoRA-Based Adaptation of Whisper for BWC Footage](https://arxiv.org/abs/2607.27245)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-07-27
- **一句话贡献**：执法机构随身摄像头（BWC）的音频转录面临极端环境噪声和专业执法词汇（如"10-52"、"Mirandize"）的挑战。本文使用Low-Rank Adaptation（LoRA）对OpenAI Whisper-base模型进行参数高效微调，仅训练0.3%的参数（294,912个可训练参数），在53个BWC视频数据集上实现了39.7%的WER相对降低（从0.6194降至0.3733）。消融实验表明低
- **关键技术点**：执法机构管理PB级BWC录像，人工转录成本高昂。标准ASR模型（如Whisper）在执法环境中失败率高，原因有二：(1) 极端环境噪声（交通、人群、风噪）；(2) 专业词汇（如"10-52"、"Mirandize"、"Signal 13"）不在训练语料中，导致零样本下严重语义漂移。
- **主要指标**：- Zero-shot Whisper-base：WER 0.6194 - 全参数微调：WER 0.5874 - LoRA r=8：WER 0.3733（39.7%相对降低，最优） - LoRA r=16：WER 0.3793 - LoRA r=32：WER 0.3848 - 场景敏感性：简单交通拦
- **代码**：暂无 | **Demo**：暂无

---
## [SLT SmartGlasses Challenge: Multi-Speaker ASR for Smart Glasses](https://arxiv.org/abs/2608.12034)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-08-12
- **一句话贡献**：SLT SmartGlasses Challenge提出面向智能眼镜场景的多说话人语音识别与理解基准，聚焦于真实世界中的复杂声学环境（多说话人重叠、远场、噪声）。该基准包含专门设计的评估协议和数据集，旨在推动智能眼镜设备上的语音交互技术发展。
- **关键技术点**：智能眼镜场景中的语音识别面临独特的挑战：多说话人同时说话、设备远场采集、环境噪声干扰、以及有限的算力资源。现有ASR基准主要针对近场单说话人场景，难以反映智能眼镜实际使用条件。
- **主要指标**：待挑战赛结果
- **代码**：暂无 | **Demo**：暂无

---
## [Mitigating Speaker Leakage in Cascaded Multi-talker ASR with Diarization-based Transcript Correction](https://arxiv.org/abs/2608.22196)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-08-25
- **一句话贡献**：级联多说话人ASR（MT-ASR）性能受限于分离阶段的说话人泄漏问题，现有修正方法以词法重标注为主，在高泄漏场景下存在内在歧义。本文提出基于剪枝的全新修正范式：利用预训练说话人分离（Diarization）模型作为多模态验证器，对满足时间包含、词法交叉验证与时间对齐三段一致共识的转录词进行剪枝。在 Libri2Mix、LibriSpeechMix 与 AMI 语料上，该算法在所有测试条件下一致降低
- **关键技术点**：级联MT-ASR采取"先分离、后识别"的模块化管线，依赖基础模型但性能上限由分离质量决定。分离不完美必然在分离流中残留干扰说话人语音，即"泄漏"，导致最终说话人归属错误。现有后处理主导范式是词法重标注：早期LSEC依赖文本、易过度修正；LLM方案引入延迟与幻觉风险；混合方案融合词法与声学信号但仍属重标注。作者指出高泄漏场景下重标注本身具有歧义，转而在信号层验证并删除泄漏。
- **主要指标**：- Mossformer+修正（整体）：3.53→3.44，9.31→9.17，5.13→4.64，35.50→32.67，23.96→22.26 - 高泄漏子集（相对降幅）：Mossformer 在 LSM 上 48.58→34.51（-28.96%）、AMI-IHM 上 65.58→46.39（
- **代码**：暂无 | **Demo**：暂无

---
## [Attention-Guided Reliability Scaling for Contrastive Decoding in Robust Audio-Visual Speech Recognition](https://arxiv.org/abs/2608.26213)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-08-26
- **一句话贡献**：LLM驱动的音视频语音识别（AVSR）在噪声场景下具有鲁棒性，但固定强度的对比解码（CD）面临"鲁棒性-干净语音"权衡：强干预利于恶劣噪声却会在干净条件下过度纠正可靠预测。本文提出基于可靠性感知的CD自适应缩放：在同一LLM内分别以"纯音频"与"音频+视觉"条件化作为弱/强对比分支，并按token依据注意力动态与跨分支预测分歧度动态调制对比强度，三者经乘法融合得到权重因子。在LRS3上，该方法使L
- **关键技术点**：近年LLM式AVSR（如Llama-AVSR）借助大模型的语音先验在噪声下表现优异，但模型对音频模态存在过度依赖：声学输入严重退化时仍倾向沿用音频线索，而视觉信息本可纠正这些错误。对比解码原本是让弱模型与强模型在推理时互相对比以稳定LLM生成。本文将CD引入AVSR：以同一模型的音频条件化为Amateur、音频+视觉条件化为Expert。任何固定对比权重都无法同时适配干净与强噪声环境（robustness-clean speech trade-off），这是本文要解决的核心问题。
- **主要指标**：- Llama-AVSR（8B）在LRS3上从干净到-15 dB SNR全段WER平均相对改善9.95%（相对固定lambda的CD基线）。 - 干净条件下Llama-AVSR的WER相对降低13.68%，同时-15 dB极端噪声下仍获增益，消除了固定CD的"鲁棒性-干净语音"权衡。 - Omni-
- **代码**：暂无 | **Demo**：暂无

---
## [Anchoring Speech with Semantics: A Multimodal Adapter Mechanism for Automatic Speech Recognition in Low-Resource Languages](https://arxiv.org/abs/2608.29239)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-08-29
- **一句话贡献**：低资源语音识别因稀缺转录样本为解码端生成提供很少监督证据而长期困难。本文提出 SAMA-ASR，一种轻量多模态适配器机制：解码时用辅助翻译派生的语义锚和来自语音的声学锚共同调节解码器隐状态，在词符预测前融合语句级语义与语音双模态证据。在两个各 30 小时的台湾闽南语与客家语语料上，SAMA-ASR 超越纯声学、先前提示式及纯语义翻译引导三类基线。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 相对纯声学基线：全面获得提升 - 相对先前提示式基线：取得更优性能 - 相对纯语义翻译引导基线：融合声学锚后进一步提升 - 自动语义锚设定：保持有效
- **代码**：暂无 | **Demo**：暂无

---
## [Stride-k Subsampling: Train-Free Audio Token Reduction for Whisper](https://arxiv.org/abs/2608.30927)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-08-31
- **一句话贡献**：Whisper编码器将语音映射为固定1500个音频token，该接口已成为ASR解码器与Whisper类语音语言模型（SpeechLM）的默认表示，但其冗余性鲜被研究。本文提出stride-k下采样：一种无需训练的确定性索引操作，在卷积stem或编码器Transformer之后仅保留每第k个token。五种Whisper规模下k=2在stem与编码器输出两处均保持基线WER，CKA归因该稳定性源于
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 音频token：stride-2两处应用削减75% - 计算量：总GFLOPs降低52-58% - ASR WER：k=2在stem与编码器输出两处均持平基线 - 端到端延迟：三种SpeechLM降低19.6-27.4%
- **代码**：暂无 | **Demo**：暂无

---
## [Likelihood-Constrained Acoustic Reranking for Training-Free Hallucination Mitigation in LLM-Based ASR](https://arxiv.org/abs/2608.30776)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-08-31
- **一句话贡献**：LLM-based ASR 在复杂声学条件下，语言先验会覆盖声学证据导致幻觉（非预期翻译、指令执行、重复、灾难性删除）。本文提出 Likelihood-Constrained Acoustic Reranking (LCAR)，一种无需训练的解码方法：每步先保留基座模型似然在贪心令牌 δ 邻域内的令牌，再用注意力池化声学嵌入与 LM head 计算的声学兼容性分数重排序。在 4 个 LLM-bas
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 幻觉消除率（δ=0.60）：38.8%-57.1%（跨4个LLM-based ASR系统） - WER/CER：在标准开源测试集上基本保持
- **代码**：暂无 | **Demo**：暂无

---
## [Conjoint Audio-to-Spikes Encoding and Processing for Efficient Neuromorphic Speech Recognition](https://arxiv.org/abs/2608.30792)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-08-31
- **一句话贡献**：本文提出一种面向FPGA硬件实现、不可学习的可编程音频-脉冲编码器，并与简单前馈SNN分类器联合设计，以基于定量脉冲活动的硬件无关指标评估全管线能效。在脉冲编码的Heidelberg Digits上，该前馈网络以99.77%的分类准确率刷新该基准的神经形态Sota，并首次实现TIMIT数据集的端到端脉冲编码与评估。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- HD分类准确率：99.77%（刷新该基准神经形态Sota） - TIMIT：首次端到端神经形态脉冲编码与评估
- **代码**：暂无 | **Demo**：暂无

---
## [Parallel Time-Band Mixing with Learned Observation-Adding for Robust ASR Front-Ends](https://arxiv.org/abs/2608.30326)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-08-31
- **一句话贡献**：面向鲁棒ASR的语音增强前端通常依赖循环时序与跨频带模块，串行依赖限制了并行效率。本文提出基于并行时-频带混合器（PTBM）块的序列并行频带分离增强前端：PTBM将频带内时序混合与逐帧跨频带注意力统一于单一并行架构，消除块内循环展开，并引入学习型观测叠加（LOA）抑制ASR敏感伪影。以冻结Whisper为后端在DNS Challenge与CHiME-4上验证，前端网络仅需0.96M参数、0.58 
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 参数量：0.96M - 计算量：0.58 GMAC/s - 词错误率（WER）：相对递归频带分离基线一致下降
- **代码**：暂无 | **Demo**：暂无

---
## [Look Less, Hear Better: Jointly Rewarded GRPO for Streaming ASR](https://arxiv.org/abs/2609.18333)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：流式ASR需同时考核"转写什么"与"何时提交"，但主流延迟流建模（DSM）用名义结构延迟τ代替真实延迟，且对齐监督把发射时刻钉死在固定schedule上，浪费了可提前的余量。本文提出词级发射延迟指标AWED（以每词声学终点为锚点），并在τ=6单一工作点用联合"准确率+实测延迟"奖励的GRPO对Voxtral-Mini-4B-Realtime做后训练。结果在8个基准上全面支配SFT初始化与原始bac
- **关键技术点**：DSM中τ仅是lookahead上界而非用户等待时间（τ=1时实测中位延迟0.77s，与名义80ms相差近一个量级）；SFT强制每词在其强制对齐结束后恰好τ帧发射，大τ下模型握有冗余声学证据却不许提交，且发射时刻离散不可微，超出监督学习可优化范围。
- **主要指标**：- τ=1（80ms）：WER 8.76% vs backbone 12.67%（相对−30.8%），AWED p50 0.74s，p95长尾1.32→0.95s大幅收敛 - τ=6（480ms）：WER 7.84% vs 8.31%（相对−5.7%），AWED p50 1.04 vs 1.17s 
- **代码**：暂无 | **Demo**：暂无

---
## [HearInContext: A Benchmark for Implicit Context in Speech Recognition](https://arxiv.org/abs/2609.18680)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：针对上下文语音识别无法区分模型是靠语义推理还是"直接看见答案词"的问题，本文提出中英双语隐式上下文消歧基准 HearInContext。它以同音词组为核心，将同一合成音频配对隐式（不含候选词）、显式（点名目标）、无上下文与无关上下文四种对话历史做受控对比。结果显示上下文模型均受益于隐式线索，但显著落后于显式提示；全参微调 Qwen3-ASR-1.7B 使中英隐式目标召回率提升 11.0 与 11.
- **关键技术点**：上下文 ASR 的增益可能来自目标词显式注入而非语义联想，既有基准（文档域、实体列表、领域提示）无法解耦两者；不同分支用不同录音时，音质差异还会污染对比结论。
- **主要指标**：- Qwen3-ASR-1.7B 隐式目标召回：中文 46.20%→69.92%，英文 43.95%→73.56% - 80/10/10 微调后隐式召回：中文 80.91%、英文 85.02%（较基线 +11.0/+11.5 个百分点） - 无关上下文稳健性：召回仅降 0.13/0.09 点，而 8
- **代码**：https://github.com/OPPO-Mente-Lab/HearInContext | **Demo**：暂无

---
## [Alignment-Path Distillation from Non-streaming ASR-LLMs for Streaming Speech Recognition](https://arxiv.org/abs/2609.20121)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对交错式流式 ASR-LLM 中外部 CTC 强制对齐（FA）构造的语音-文本训练序列与 LLM 自身学到的对齐分布不一致的问题，本文提出"对齐路径蒸馏"框架：从冻结的非流式 ASR-LLM 教师提取文本-语音注意力，低置信行回退为 FA 分布，再经全局单调搜索得到对齐锚点以重构学生交错训练序列，并叠加 logit 与隐状态蒸馏。中英文 6 个测试集上，仅用教师对齐路径即取得 5.2% 相对错误
- **关键技术点**：交错式流式 ASR-LLM 中文本 token 分配到哪个音频块决定其可获得的声学上下文，传统做法依赖外部 CTC 模型 FA 时间戳切分转写，但该对齐与 LLM 内部注意力学到的对齐不一致，限制了流式识别精度。
- **主要指标**：- 汇总错误率：非流式教师 3.99%，FA 基线（MMS）9.35%，教师对齐 TA 8.86%（相对降 5.2%） - 完整框架 TA+COMBO 7.80%，较最强基线 MMS+COMBO（8.12%）相对降 3.9%，较无蒸馏 MMS 相对降 16.6% - 流式行为：TA+COMBO fl
- **代码**：暂无 | **Demo**：暂无

---
## [Multimodal Conversational Context for LLM-Based ASR: Data Construction, Training, and Benchmark](https://arxiv.org/abs/2609.19765)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对上下文 ASR 仅依赖历史文本转录、易传播识别错误且丢弃发音/说话人信息的问题，提出面向 LLM-ASR 的多模态对话上下文框架：以实体池为起点构造近音混淆对并生成五类受控场景对话，将历史用户语音与助手文本响应交织后做 SFT，使模型在当前轮转录中同时利用语义与声学线索；并发布 MM-ContextASR Bench。在 Qwen3-Omni 与 Step-Audio-2-mini 上，Spe
- **关键技术点**：上下文 ASR 传统上依赖热点词或历史转录文本，历史 ASR 错误会经助手响应复用而在上下文中传播，且文本化丢弃发音、口音、说话人特征；现有工作缺乏对多模态对话历史的系统性受控评估与训练方案。
- **主要指标**：- 整体实体召回：Qwen3-Omni Speech+Text 87.84%，Step-Audio-2-mini 85.20% - Repeated Error 场景：Speech-only 82.80% 显著高于 Text-only 77.20%；训练后 Speech+Text 比无上下文基线高 
- **代码**：https://github.com/llh666521/MM-ContextASR | **Demo**：暂无

---
## [CircleMatch: Prototype Matching with Circular Temporal Statistics for Tiny Keyword Spotting](https://arxiv.org/abs/2609.20070)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对边缘设备关键词唤醒（KWS）在极小参数预算下精度难保证的问题，提出超轻量匹配框架 CircleMatch：编码器按子带独立压缩并融合为帧特征，与每类 5 个可学习原型的匹配产生时序响应曲线；再将时间位置绕到复数单位圆上，用无参数圆统计聚合响应分布与相对时序，配合动态规划有序路径分数与线性读出分类。1k～7k 参数四个变体在 GSC v1/v2 与 MSWC 英/西子集上取得有竞争力的精度—参数
- **关键技术点**：资源受限设备 KWS 需在极小参数量下保持高精度；现有 tiny 模型依赖高效卷积或学习型紧凑表示，而均值池化等时序聚合丢失响应的时间分布与相对顺序信息，在 1k～10k 参数区间判别力不足。
- **主要指标**：- GSC v2：96.23%±0.08（Circle-D32，6694 参数）；GSC v1：95.44%±0.30 - MSWC EN31：92.87%±0.27；ES20：93.66%±0.36 - 关键对比：Circle-D4 比 SparkNet-C4 少 30.6% 参数且高 3.44 
- **代码**：https://github.com/ora942878/CircleMatch | **Demo**：暂无

---
## [Foreground Voice Activity Detection: Learning Speaker Selectivity from Supervision](https://arxiv.org/abs/2609.19856)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：本文形式化定义"前景 VAD（FVAD）"：无注册、帧级二分类，仅将"持续存在"的主动说话人标为正，单说话人时退化为传统 VAD。作者发现说话人选择性主要来自训练监督而非架构：用全自动化数据配方（前景标签+竞争说话人远场混叠）训练，即可让普通流式 VAD 获得选择能力。提出 BG-FAR 指标与 Mix-Interference 基准。Mamba-FVAD（约 0.6M 参数）前景 F1 达 0.
- **关键技术点**：商用 VAD 把所有语音（含背景他人声）判为有效活动，在嘈杂场景引发 ASR 污染、轮次切换失效、虚假打断三类故障。既有补救（能量门控、增强前端、说话人注册）要么不可靠要么依赖外部先验，无法在单一轻量流式检测器内解决。
- **主要指标**：- Mix-Interference 前景 F1：0.88–0.92，BG-FAR 0.05(17dB)–0.40(9dB) - VOiCES：tele 场景 BG-FAR 0.07 与 music 基线持平，babble 0.12 - 关键对比：同架构换 LibriVAD 普通配方后 BG-FAR
- **代码**：暂无（承诺发布 Mix-Interference 基准） | **Demo**：暂无

---
## [CGaLore: Curvature-Guided GaLore for Memory-Efficient Continual Adaptation of ASR Foundation Models](https://arxiv.org/abs/2609.21336)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：ASR 基座模型适配新领域或口音时会灾难性遗忘预训练能力，全参微调又代价高；GaLore 以低秩梯度投影降低优化器显存，但投影基仅由当前梯度决定，无抗遗忘机制。本文提出 CGaLore：先用旧任务上估计的 KFAC 逆曲率（Kronecker 近似曲率）对当前任务梯度做预条件过滤，再对其做 SVD 选投影基，使低秩优化器子空间偏向利于新任务且不伤旧任务的方向。在 OWSM v3.2 small 口
- **关键技术点**：语音基座模型在数十万小时多语种数据上预训练，适配新任务既要显存高效又不能覆盖旧能力。现有 ASR 持续学习方法或按任务存适配器、推理依赖任务身份，或依赖预训练期优化器状态与梯度，在仅有少量旧任务语音的公开模型适配场景均不可行，亟需务实设定下的高效抗遗忘方案。
- **主要指标**：- 实验一：平均 WER 8.72、BWT -0.3，对比 GaLore 11.98、-4.7（消除 93.6% 遗忘），对比最强 PECL 基线 CSSVD 9.51（相对提升 8.3%，Wilcoxon 检验显著） - 实验二：平均 WER 17.68、BWT -2.7，对比 GaLore 28
- **代码**：https://github.com/StevenVdEeckt/cgalore | **Demo**：暂无

---
## [Beyond Encoder Fusion: Multi-View Discrete Token Augmentation for LLM-Based ASR](https://arxiv.org/abs/2609.23525)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：基于离散语音 token 的大模型 ASR 对编码器选择高度敏感，而已有多编码器方法在输入层融合编码器输出，既不稳定又需多编码器推理。本文提出多视角离散 token 增强：把冻结的 HuBERT、WavLM、MMS-300M 视为同一语音的替代分词器，生成多种 token 视角联合训练一个共享 LLM 解码器，推理仅用单编码器即可。LibriSpeech 上全部视角超越独立基线，WavLM 视角达
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- test-clean WER：3.30%（多视角 WavLM 视角，相对基线降 0.78 点） - test-other WER：8.13%（相对基线降 1.42 点） - ROVER 三假设融合：3.03% / 7.38%（全文最优） - Oracle：2.39% / 5.96%；Loq. d
- **代码**：暂无 | **Demo**：暂无

---
## [TS-OPD: Reconciling ASR and QA in Speech Language Models via Task-Specific On-Policy Distillation](https://arxiv.org/abs/2609.29464)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：语音大模型（SLM）继承自预训练LLM的指令跟随能力，但ASR专用微调往往导致其大幅退化：本文实测QA准确率从42.57%崩塌至2.86%。为此提出任务级在线蒸馏TS-OPD，将ASR特化前后的模型分别作为QA与ASR两个互补教师，学生在两种任务提示下独立生成on-policy轨迹，各轨迹仅由对应教师监督，从而缓解双监督信号冲突。实验表明该方法显著提升基础与上下文ASR性能的同时完整保留甚至略增Q
- **关键技术点**：SLM在ASR特化微调中出现灾难性能力遗忘，现有模型合并、权重平均、离线蒸馏等多靠参数约束或数据设计保留能力，未在轨迹层面化解ASR与QA两种监督分布的直接竞争。
- **主要指标**：（仅标题，未精读）
- **代码**：与Demo：暂无 | **Demo**：暂无

---
## [STAM-ASR: Speaker-Temporal Anchoring with Memory for Multi-Speaker ASR](https://arxiv.org/abs/2609.29805)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：多说话人会议转写需同时回答"说了什么、谁说、何时说"。本文提出STAM-ASR，一个在预训练AudioLLM（Qwen2.5-Omni-7B，编码器冻结）之上的轻量扩展框架：不依赖外部日志系统、不做显式语音分离，直接从AudioLLM中间层特征学习说话人活动与说话人表征，以残差FiLM方式把"谁、何时"线索注入语义表征；并用共享Q-Former维护固定长度的说话人记忆与会话记忆，跨轮次携带互补上下
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Training-Free Contextual ASR via SpeechLLM-Based Error-Aware Selective Retrieval](https://arxiv.org/abs/2609.30694)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-28
- **一句话贡献**：本文提出一种免训练（training-free）的领域上下文ASR框架：让预训练语音大模型（Qwen3-Omni-30B）在解码第一遍识别假说的同时，定位“疑似含领域词识别错误”的短片段，以这些片段为硬门控触发对外部术语词典的音似检索（ANE），再由同一模型以一遍假说加检索术语为条件做第二遍上下文重识别。整条流水线无任何任务专用训练，在医疗、空管、金融三域将词典查询量削减92.6%并提升检索R@1
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 定位（MedSyn）：Error Precision 51.9%、Error Recall 76.1%、Domain Recall 86.0%，0.99片段/句，对比全1-gram（13.37片段、精度8.1%）与NE抽取（29.5%、Domain 81.7%）、置信片段（召回50.6%、Dom
- **代码**：暂无 | **Demo**：暂无

---
## [CLEAR: Online Speech Content Leakage Estimation through Cross-ASR Disagreement](https://arxiv.org/abs/2609.30415)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-28
- **一句话贡献**：信号级语音隐私机制（如Kirigami语音抑制、低通滤波）在抑制语言内容的同时保留可用于活动识别的声学信息，但其实际泄露程度随话语与讲话者剧烈波动，如固定阈值0.5下敌方PER在0.45至1.0间变化。WER/PER等指标依赖真值转写，无法在部署时在线计算。CLEAR提出无参考的运行时泄露估计：当内容仍可恢复时，多个独立训练的异构ASR输出高度一致，内容被破坏则分歧增大，故用ASR两两分歧的均值作
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Training-Free Pronunciation Transcription via Text-Constrained Acoustic Rescoring](https://arxiv.org/abs/2609.30924)

- **方向**：语音大模型；作者：Hikaru Asano、Yotaro Kubo、So Kuroki；机构：东京大学、Sakana AI；发布日期：2026-09-28 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-28
- **一句话贡献**：发音转写（由语音与文本恢复实际读音）是规模化构建TTS训练数据的关键环节。纯G2P只用文本、纯S2P只用音频，信息均有缺失，而联合语音-文本的ST2P模型又依赖昂贵的发音标注。本文提出免训练ST2P流水线：文本侧用词典、形态分析与G2P生成受限候选读音，音频侧用冻结预训练S2P模型对整句NLL重打分，经从左到右贪心搜索、双评分器级联与带裕度检查选出最优读音组合。日语三语料CER降至0.04–0.1
- **关键技术点**：日语同形异读现象突出（如"明日"有asu/ashita/myōnichi），TTS数据标注需低成本低错，ST2P训练却要求（音频、文本、发音）三元组，标注成本远高于普通转写。 **方法：** 将转录w经形态分析切成N个span，每个span由词典/G2P/规则给出候选读音集，并取文本最可能的默认读音；完整读音序列送入冻结S2P模型算整句负对数似然S(y,x)=−log p(z(y)|x)，最小化J=S+P。为避免候选空间指数增长，采用从左到右贪心搜索：每个span只访问一次，已定span固定、后续span取默认。主评分器为320M参数wav2vec2.0假名CTC模型，二级为810M自回归ka
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [I-Parakeet: Integer-Only Conformer ASR on Mobile NPU](https://arxiv.org/abs/2609.30846)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-28
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [FD-VAD: Semantic Endpoint Detection for Streaming Full-Duplex Speech](https://arxiv.org/abs/2609.35791)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-09-30
- **一句话贡献**：全双工流式语音交互需要从partial语音判断暂停是犹豫还是语义完整，传统声学VAD只能检测静音、无法感知语义完整性，而ASR级联方案又引入转录错误与额外延迟。本文将语义端点检测重构为因果音频-语言推理任务，提出FD-VAD：一个免ASR的流式endpointer，把有界因果音频窗口直接映射为Continue/Stop决策，以语义端点检测取代声学VAD。模型由冻结语音编码器、轻量模态适配器与参数高
- **关键技术点**：全双工语音代理中端点误差是非对称的：过早Stop会打断用户，保守决策只增加延迟。声学VAD如Silero误判犹豫停顿，chunk级false-stop率高达22.5%；Whisper+TEN级联整体语句准确仅0.800且无法流式。端点判断本质是语义问题，且必须在因果partial音频下持续更新。
- **主要指标**：（仅标题，未精读）
- **代码**：/Demo：https://fd-vad.github.io/ | **Demo**：https://fd-vad.github.io/

---
## [MS-Bench: A Condition-Stratified Multi-Speaker ASR Benchmark](https://arxiv.org/abs/2610.25824)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-10-20
- **一句话贡献**：现有多说话人语音识别（MSASR）基准场景与条件覆盖有限，聚合指标掩盖了系统真实失效模式。本文提出 MS-Bench：一个总时长 32.72 小时的条件分层多说话人转写评测基准，聚合公开与内部语料，沿说话人数量、重叠率、说话人相似度、说话人转换间隔、声学质量五个维度刻画并分层筛选，覆盖 2-14 人、时长加权平均重叠率 21.87%、中英为主的多语言与多种录音设备。评测商用、开源与级联共七个系统显
- **关键技术点**：现有评测集中于 AISHELL-4、AliMeeting 等单一语料，条件分布极窄；聚合 WER/DER 偏高时无法区分错误源于词汇识别、说话人归因还是时间预测，难以回答音频大模型在鸡尾酒会式条件下是否可靠。
- **主要指标**：- 最优系统 MOSS-Transcribe-Diarize-Pro：DER 10.96%、cpWER 21.95%、tcpWER 22.81%、WER 22.49% - 最差 Doubao-ASR 2.0：cpWER 55.37%、DER 39.52%，与最优差距 33.42 pp（cpWER） 
- **代码**：暂无 | **Demo**：https://aslp-lab.github.io/MS-Bench/

---
## [Probing and Mitigating Hallucinations in Speech-augmented Language Models for Automatic Speech Recognition via Small Language Models](https://arxiv.org/abs/2610.25351)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-10-20
- **一句话贡献**：语音增强语言模型（SLM）做 ASR 时会"编造"音频中不存在的词，本文将其定义为插入错误的特殊子类并提出现代幻觉率 HER（幻觉词数/参考词数）。作者用因果中介分析定位根因：MHA 模块对幻觉贡献大于 MLP，且幻觉 token 的注意力过度偏向文本模态。据此提出基于 135M 小语言模型的轻量框架 AudioSLM，以 CTC 对齐特征门控与跨注意力层强化声学时序线索与跨模态交互。在 Libr
- **关键技术点**：幻觉缓解研究在纯文本与视觉语言模型中已有后处理修正、专用解码、数据增强与偏好优化等路线，但 SLM-ASR 场景下缺乏对模型内部组件的系统因果定量归因，幻觉产生的机制不明，难以下手抑制。
- **主要指标**：- HER（dev-clean）：AudioSLM 8.69% 对 Vanilla-SLM 52.01%，降低 43.32 个百分点；插入率 INS 由 3.69% 降至 0.74% - 消融：去 CA 后 HER 升至 11.96%，去 CTC-Gate 升至 14.67%，两模块互补（CTC-G
- **代码**：https://github.com/bicheng1225/AudioSLM | **Demo**：暂无

---
## [How Far Can the Gemma 4 Speech Encoder Go Without Changing Its Weights? Saudi and Gulf Arabic Speech Recognition with a Frozen and an Adapter-Augmented Encoder](https://arxiv.org/abs/2610.28673)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：针对沙特/海湾方言电话语音识别难（开放系统SADA WER超40%）且域适应需全量微调代价高的问题，本文研究Gemma 4与EmbeddingGemma 2共享的305M音频编码器在权重完全不变前提下的可迁移性，提出冻结系统（仅训练22.6M的CTC reader）与适配系统（再加3.1M LoRA、41.5M混合CTC/注意力reader与联合解码）。结果显示：冻结系统在5/6人工标注条件上CE
- **关键技术点**：沙特/海湾方言呼叫中心语音混有语码转换、口播数字串并经8 kHz窄带传输，公开最强系统WER仍达40–50%；常规做法需全量微调大模型或海量标注。作者验证该编码器在两个发布权重中除最终投影外751/752张量逐位相同，但其能否直接复用于阿拉伯语识别尚无研究。
- **主要指标**：- SADA干净 WER/CER（%）：冻结48.55/24.16，适配40.38/21.31（全系统最低WER），Nemotron-0.6B微调46.50/21.21，Cohere-2B 46.85/27.59 - 客服呼叫（联合解码）：WER 19.20 vs Cohere 19.27（Δ-0.
- **代码**：https://github.com/AmrKhalil9/frozen-embeddinggemma2-arabic-asr | **Demo**：暂无

---
## [Bio-Inspired Auditory Processing: Coupling Parallel Resonate-and-Fire Dynamics with Ternary Recurrent Networks for Speech Recognition](https://arxiv.org/abs/2610.29720)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：脉冲神经网络（SNN）在连续上下文相关的ASR任务上长期受限：LIF神经元膜衰减在停顿与音素边界处抹除信息，且现有系统需配稠密ANN解码器而丧失能效优势。本文提出stGRU：三值权重MLGRU负责时序滤波，下游并行共振放电（PRF）神经元生成驱动下一模块的二值脉冲流，把激活离散化移入训练阶段而非部署时量化，学习投影全程无稠密矩阵MAC。Small/Medium/Large在LibriSpeech 
- **关键技术点**：现有事件驱动ASR多为混合架构（如GSU、IML-Spikeformer配6层ANN解码器），连续解码器重新引入浮点瓶颈与串行执行；纯三值MLGRU虽去掉权重矩阵乘法但保留连续激活，部署仍需独立激活量化环节；而LIF硬重置迫使串行BPTT，训练代价高。
- **主要指标**：- LibriSpeech test-clean WER：8.09% / 7.04% / 6.14%（Small/Medium/Large，seed 3407，无LM；Large六种子均值6.44%） - test-other WER：20.79% / 18.74% / 17.28% - Aishe
- **代码**：暂无 | **Demo**：暂无

---
## [RoleHear: Pseudo-Labeling for Semi-Supervised Role-Attributed Streaming Speech Recognition](https://arxiv.org/abs/2610.33765)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：流式 ASR 延迟低但只输出无归属的词流，而客服实时分析需要每个词绑定说话人角色；角色标注训练数据稀缺。RoleHear 用词表内轻量角色 token 让单个 cache-aware 流式 transducer 在线输出角色：先发快速轮次边界标记，再延后若干词发出具体角色 token。离线 transducer 教师被微调为角色识别器后对无标注语音单遍重标注，多模态大模型为纯转写语料生成银标角色。
- **关键技术点**：角色归属传统上是独立阶段，依赖离线或流式说话人日志模型与词对齐，或用文本 LLM 做事后处理，难以与 cache-aware 流式推理统一。面向重叠语音的说话人属性识别方法需说话人清单、串行化解码或独立日志器，工程复杂度高；而角色标注成本远高于可获得的同域无标注音频。
- **主要指标**：- Earnings-21 角色词错误率：27.55，微调学生 31.78（降 4.2 个百分点） - Earnings-21 角色 F1：72.95，微调学生 64.06（+8.9） - Earnings-22 角色词错误率：35.80，微调学生 42.29（降 6.5） - Earnings-2
- **代码**：暂无 | **Demo**：暂无

---
## [ASR-Protected Fusion and Reference-Anchored Policy Optimization for Joint ASR and Word-Level Speech Anti-Spoofing](https://arxiv.org/abs/2610.34156)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：现有反欺骗系统通常只输出整句真伪分数或帧级篡改区间，前者无法定位被替换的词，后者需与转写文本做时间对齐，对齐误差会污染词级标签。论文将部分伪造检测建模为"带标签 ASR"：模型在转写的同时用起止标记标出伪造词，使真伪信息直接附着于输出词。方法上用 ASR 保护子空间门控融合注入伪造线索而不破坏识别表征，再用参考锚定策略优化以冻结 SFT 模型的奖励为锚进行序列级微调。五数据集上平均 WER 降至 
- **关键技术点**：部分伪造语音只替换少量关键词即可改变语义，整句检测器只能报警而不能指出不可信词；帧级定位又依赖词时间戳与转写结果做后对齐，转写或边界估计错误会直接产生错误词级标签。已有带标签 ASR 联合生成方法虽避免后对齐，但存在识别性能下降和对数据集特定编辑模式敏感的问题。
- **主要指标**：- 平均 WER：0.054 - 平均词级 F1：0.901（四集平均） - 句级欺骗范围准确率：0.952（五集平均） - 域外测试：WER 0.086、词级 F1 0.759、句级准确率 0.805 - 关键对比：平均 WER 较基线 0.373 与 0.099 显著下降，词级 F1 由 0.7
- **代码**：https://anonymous.4open.science/r/asr_word_antispoofing_anon-38C6/ | **Demo**：暂无

---
## [From Transcription to Reformulation: Defining and Benchmarking Grounded Generative Speech Recognition](https://arxiv.org/abs/2610.41292)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-02
- **一句话贡献**：本文提出GSR（Grounded Generative Speech Recognition）范式，将语音识别从恢复唯一字面转写重新定义为生成受声学证据支撑、按指令组织的文本，形式化接地改写空间G(Y,S)≥γ并建立四级改写层阶（字面转写/规范改写/语义改写/语音接地结构化）。据此构建首个评测基准GSR-Bench，覆盖精细会议转写、跨方言翻译、上下文化听写、语音摘要及静音/噪声声学幻觉五类赛道，
- **关键技术点**：传统ASR以WER/CER在单一参考转写下评估，但Speech-LLM已能做去冗余、标点恢复、ITN、结构化摘要等合法改写：精确匹配会错误惩罚这类 desirable 输出，也无法度量生成内容是否真正被语音接地。
- **主要指标**：- GSR-Refine：UniGSR-Post以CER 54.44%代价换得最高LLM均分4.52，TeleASR仅CER 3.46%但均分4.16，直观呈现"指标悖论" - GSR-PACE：热词上下文使UniGSR CER从8.52%降至4.79%，而用户画像上下文反升至17.00% - GS
- **代码**：暂无 | **Demo**：暂无

---
## [Multilingual TASU: Extending Text-Only Alignment to Multilingual Speech Recognition via Simulated CTC Posteriors](https://arxiv.org/abs/2611.00692)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-03
- **一句话贡献**：多语言Speech LLM性能受限于成对语音-文本数据稀缺与语种分布失衡，已有TASU文本对齐只在英语验证。本文提出多语言TASU：以冻结OWSM-CTC的原生50,002路CTC后验空间作为八语种共享对齐接口接入Qwen2.5-1.5B-Instruct，在MLS八语种上系统比较真实音频后验、启发式CPS与学习式多语种模拟器三种监督源。结果显示：真实后验+LoRA将池化WER从10.08%降至8
- **关键技术点**：主流Speech LLM对齐依赖连续特征投影与大规模成对语音，多语言数据严重不均衡，低资源语种难以训练专用对齐模块；TASU/TASU2虽证明文本对齐可行但仅限英语，跨语种音系干扰与稀疏性下的共享后验接口能否成立尚属未知。
- **主要指标**：- TASU-Real-LoRA：池化WER 8.21%（vs 独立OWSM-CTC 10.08%，相对降18.6%） - Projector-only：真实后验9.93% / 学习模拟器11.50% / 启发式CPS 20.55% - 低配对语音：CPS init+1/9语音一epoch 9.19
- **代码**：暂无 | **Demo**：暂无

---
## [Earlybird: Predictive Streaming Speech Recognition in 29M Parameters](https://arxiv.org/abs/2611.14421)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-10
- **一句话贡献**：流式 ASR 通常在说话人发音结束后 90–400ms 才输出词，拖慢语音智能体响应。本文提出 Earlybird——29M 参数（4-bit 仅 16.8MB）的预测式流式识别器：不改架构、不用未来音频，把音频按 80ms 粒度随机截断，以"已到期词全文+2 个预测下一词"为目标训练。在 LibriSpeech clean 上中位词在发音结束前 90ms 被正确预测，六大测试集均为最早；69% 
- **关键技术点**：流式识别器"词说完才出词"的延迟直接侵占语音智能体的检索/规划时间。FastEmit、LocalAgreement 等只是逼近"词结束时刻"，无法提前；已有 predictive ASR 仅在句尾掩码音频上离线预测，不适用于逐帧流式场景。
- **主要指标**：- 中位词延迟：LibriSpeech clean −90ms（发音结束前），对比 Moonshine Tiny runtime +270ms、Whistle +400ms、Whisper base +90ms，六集全为最早 - 结束前正确预测词占比：68.8%（clean）vs 基线 3.4–25
- **代码**：https://huggingface.co/sahilmahendrakar/Earlybird-29M | **Demo**：暂无

---
## [Swanada: Split-Encoder Capability-Routed Conformer CTC and Sub-30 MB On-Device Speech Recognition Across Twelve Scripts](https://arxiv.org/abs/2611.13814)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-10
- **一句话贡献**：针对 12 种印度/古典文字（梵语、印地英语及 10 种印度语言）端侧 ASR 中单语言 Conformer 体积过大（12 语言超 2.1 GiB）、ONNX 导出常数膨胀、CTC 流式前缀抖动及移动 WebAudio 不稳四大瓶颈，提出 Swanada 开源系统：共享 INT8 Conformer 编码器按能力路由到 17 层 177 MiB Studio 与蒸馏 14 层 25.35 MiB
- **关键技术点**：逐语言部署量化 Conformer-Large 需 12×177 MiB，超出浏览器缓存与手机内存预算；联合大词表 softmax 又带来 12 倍投影算力开销与跨文字漏字。静态相对位置编码表（10–20 MB FP32）与 1×1 Conv1d 触发的 ConvInteger 缺 WASM SIMD 快速内核，进一步阻碍子 30 MB 导出。
- **主要指标**：- Held-out CER：Studio 5.43%（WER 25.88%）；Mobile 18.56% - Open 12-lang CER：Studio 8.87%，全部 16 集 12.06%；Mobile 19.23%/21.85% - 关键对比：与 12 个单体 Conformer-L（
- **代码**：https://github.com/hemanth/swanada | **Demo**：暂无

---
## [AVCC: Audio-Visual Conversation Corpus for Turn-Taking Prediction with a Human Benchmark](https://arxiv.org/abs/2611.13957)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-10
- **一句话贡献**：多人下一说话人预测（NSP）领域缺乏匹配真实机器人"单摄像头+单麦克风"条件的公开基准，也没有人类在同一切点的表现参照。本文将 31 小时双人/三人在线对话语料 AVCC 扩展为公开基准：新增说话人不重叠的 7 视频测试集（865 hold+865 shift 互静默间隙事件）、全语料词级强制对齐转写，并采集 154 名受试者在相同预测点的人类基线。评测 RoleVAP 与 MuVAP：MuVAP
- **关键技术点**：现有 NSP 研究多用逐人传感器（眼动仪、近讲麦、每人一摄像头）且各自定义事件，VAP 路线则依赖 Switchboard 等每说话人干净通道的电话语料；无任何公开基准覆盖机器人实际的单摄单麦多人场景，也无人类参照，导致"65% 准确率离信号上限多远"无从判断。
- **主要指标**：- NSP 平衡准确率：MuVAP 63.3%（2-speaker 67.5%、3-speaker 59.4%）；Human-Ind 59.5%，Human-Maj 67.7% - Hold/shift 平衡准确率：MuVAP 67.9%、RoleVAP 66.5%；Human-Ind 64.0%，
- **代码**：https://github.com/Haotian-Qi/AVCC | **Demo**：暂无

---
## [Scaffolding Self-Transduction with Alignment Attention Mask for Aligner-Encoder ASR](https://arxiv.org/abs/2611.15087)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：针对 Aligner-Encoder ASR 中"自转导"（self-transduction）的对齐须由编码器自注意力隐式学习、易在上层突兀涌现且在长语音上累积删除错误的问题，本文提出对齐注意力掩码（alignment attention mask）。其用预训练 RNN-T 的强制对齐生成帧-词路径，构造掩码把选定编码器注意力头限制在对齐路径窄带内取值，并在训练中以门控方式渐隐（faded）或以
- **关键技术点**：Aligner-Encoder 把帧到词的转导放进编码器自注意力，省去 transducer lattice 与 decoder cross-attention，解码快无格点，但对齐完全靠序列级监督，优化脆弱；掩码能奏效恰因执行对齐的模块本身可被 mask 直接干预。
- **主要指标**：- LibriSpeech test-clean/other WER：faded path band 3.5/5.9，对比 Aligner baseline 3.9/6.4 降约 0.4–0.5 - oracle path band 达 1.2/2.9，远超 RNN-T teacher 2.2/5.
- **代码**：暂无 | **Demo**：暂无

---
## [Learning from Distribution: Rethinking One-Hot Supervision for ASR and QA in Speech Language Models](https://arxiv.org/abs/2611.20436)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-16
- **一句话贡献**：语音大模型常出现"ASR微调后口语问答崩塌"的冲突，既往归因于灾难性遗忘与跨模态错位。本文从任务输入输出映射与one-hot监督的交互角度重审：ASR近似一对一映射叠加重参考监督会把对齐行为拉向纯转录，而QA一对多映射保留生成多样性，呈现显著任务不对称——仅ASR训练的CE模型QA准确率仅2.44%，仅QA训练仍保有8.23% WER。据此提出LFD：以冻结文本LLM为教师，沿同一回答轨迹做前向K
- **关键技术点**：SLM做ASR专精化训练会牺牲通用语音理解，现有缓解（经验回放、参数高效适配、模型合并、跨模态蒸馏）都从"忘没忘"出发，未解释同为生成式建模、共享同套CE监督的两个任务为何相互影响不对称，监督目标本身的角色被忽视。
- **主要指标**：- 不对称证据：CE-ASR QA仅2.44%而CE-QA WER保有8.23% - ASR-only下LFD：QA 2.44%升至40.20%，LibriSpeech WER 6.89%降至6.57% - QA-only下LFD：QA 43.35%升至43.93%，WER由8.23%降至7.20%
- **代码**：暂无 | **Demo**：暂无

---
## [Winning the Leaderboard, Losing the Distribution: Diagnosing and Mitigating Acoustic Narrowing in Low-Resource ASR](https://arxiv.org/abs/2611.18653)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-17
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：土耳其缺乏大型开放语料，公开评测集中于少数干净朗读/广播集，面向榜单的微调收缩了模型良好服务的声学范围，而同源选型代理无法探测该退化，导致"刷榜赢、部署输"。
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/RsGoksel/acoustic-narrowing | **Demo**：https://huggingface.co/spaces/RsGoksel/turkish-asr-benchmark-stt

---
## [Latency, Speech Recognition and Turn-Taking in Voice Agents for Spanish Phone Negotiation: An Externally Measured Comparison of Pipecat, LiveKit and GPT-Live](https://arxiv.org/abs/2611.19118)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-17
- **一句话贡献**：语音谈判代理既要答得快，也要听对钱数、在被插话或"嗯""ok"附和下不丢失话轮控制，而现有比较多依赖框架自测延迟，掩盖了传输开销。本研究搭建经已知延迟校验的听者侧测量harness，用47条录音西语货主台词（μ-law 8 kHz电话格式）在5个场景×每架构77通话下，统一对比Pipecat与LiveKit级联（Deepgram nova-3+gpt-4.1-mini+ElevenLabs）和端到
- **关键技术点**：框架自测延迟起于其VAD判定的用户说完（晚于实际语音结束）、止于本地释放首帧音频（早于对方听到），Pipecat/LiveKit分别低估9%/22%；OpenAI公布的GPT-Live 0.8 s turn-taking指标亦不含音频在网络与服务中的往返，且WER对谈判中"值钱的词"（金额）错误不敏感，形成系统性评测空白。
- **主要指标**：- 内容响应中位延迟：2,616.0 / 3,090.0 / 2,444.8 ms（Pipecat/LiveKit/GPT-Live） - 首声延迟：2,597.2 / 3,070.9 / 2,125.8 ms（GPT-Live比Pipecat快471.4 ms，CI不含零） - 工具调用代价：1,
- **代码**：https://github.com/AILabFr8tech/voice-negotiation-agents | **Demo**：暂无

---
## [Low-Latency LLM-Based Streaming Multi-Talker ASR with Verifiable Rewards](https://arxiv.org/abs/2611.19136)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-17
- **一句话贡献**：面向可穿戴设备双声道实时对话转写场景：近场佩戴者与远场对话者的声音需以串行输出训练（SOT）格式流式解码并路由到对话 UI 两侧，角色标签必须固定且前置。SFT 的 token 级交叉熵无法优化序列级指标、对稀疏说话人标签监督不足，且为确认说话人而拖延整段文本。本文提出 RLVR 后训练框架，用固定角色 SA-WER 评分器加轮次级 onset-delay 有界乘性奖励做联合优化，将 SA-WER
- **关键技术点**：已有的流式多说话人 ASR 依赖专用多通道或解混架构（如多通道 RNN-T），而语音 LLM 结合神经波束成形加 SOT 的方案并非原生流式。产品约束还要求角色不可在打分时置换（cpWER 允许置换故不适用），且每轮必须以角色标签开头以便 UI 即时分流，这两个耦合约束无法被 SFT 充分优化。
- **主要指标**：- SA-WER：SFT 20.51% → SA-WER RL 13.14% → 加延迟奖励 12.70% - 佩戴者/对话者 SAE：3.2%/5.0% → 0.5%/0.3%；删除率 12.2%/14.4% → 9.5%/8.1% - onset p50：0.918s → 0.320s（降 65
- **代码**：暂无 | **Demo**：暂无

---
## [Pixel-KWS: Rendered-Glyph Representations for Orthographically Robust Open-Vocabulary Keyword Spotting](https://arxiv.org/abs/2611.19389)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-17
- **一句话贡献**：开放词表关键词唤醒（KWS）允许用户在推理期以文本注册任意关键词，但其字符或音素文本编码器依赖训练期学到的固定 embedding 词表，遇到同形（homoglyph）、l33tspeak、重音等未见或视觉相似符号时失效。作者提出 PIXEL-KWS，将关键词字符渲染为 16×16 灰度字形图像，用轻量 CNN 取代 embedding 查表，使文本侧从视觉形态而非固定词表泛化。在 LibriPh
- **关键技术点**：现有开放词表 KWS 的文本编码器无论采用字符、G2P 还是 BPE/音素 tokenizer，都以可学习查表 embedding 表示符号，词表封闭。当用户复制粘贴或输入混入不同 Unicode 编码但字形近似的同形字符、数字替换时，符号落到词表外或被映射成不同子序列，匹配关系被破坏。NLP 已有视觉文本表示（Salesky、PIXEL）尚未引入开放词表 KWS。
- **主要指标**：- LPH EER：9.57%（PIXEL-KWS-M）、LPE EER：0.41% - LPH-T AUROC：94.65%、LPE-T AUROC：99.97% - 同形字符 p=1 退化：LPH +11.2%、LPE +2.2%（基线 +31.3%、+25.2%） - l33tspeak p=
- **代码**：暂无 | **Demo**：暂无

---
## [Sada-ASR: A Production Multidialectal Arabic Speech Recognition System](https://arxiv.org/abs/2611.19512)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-17
- **一句话贡献**：针对阿拉伯语客服语音中"识别器按MSA构建评测、用户实际说各方言"的根本错配，EchoNova公开其生产语音助手Sada的识别器Sada-ASR：由双流数据管线（自有标注平台+网络弱标注）训练的注意力编码器-解码器模型。在120小时、含MSA与8种方言的私有测试集上，其WER 11.69%、CER 4.76%，低于微软MAI-Transcribe-2等11个商用与开源系统中最强者；六个公开集平均W
- **关键技术点**：阿拉伯语双层语言现象使方言在词汇、发音、形态上偏离MSA且无标准正字法，用户还常英阿混说；在级联语音智能体中，ASR是错误最先发生且用户无法目视纠正的环节，而现有基准（MGB、QASR、Whisper评测）以MSA或广播语音为主，对生产客服多方言场景覆盖不足。
- **主要指标**：- 私有集WER：11.69%，比最强外部系统MAI-Transcribe-2（13.51%）低1.83点（95% CI 1.72–1.93，相对下降13.5%），受控子集仍领先0.74点 - 私有集CER：4.76%，九变体全部为十二系统最低 - 九变体宏平均WER：15.52% 对比 MAI-2
- **代码**：https://github.com/echonova-ai-solutions/arabic-asr-benchmark | **Demo**：暂无

---
## [Efficient Conversational Multi-Talker ASR with Predicted Speaker-Agnostic Activity Streams](https://arxiv.org/abs/2611.26796)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-19
- **一句话贡献**：针对多说话人 ASR 中"逐说话人一遍识别 + 完整说话人日志前端"使开销随人数增长的问题，本文将 HEAT 启发式错误分配用于活动条件化 SAC-ASR 全链路：把任意人数合并为两条说话人无关流，识别固定两遍；并用冻结 WavLM+Conformer 的模型从音频单遍直接预测两流 powerset 掩码，彻底去掉滑窗日志与聚类，再以到达序+置换不变联合损失防坍缩。AMI/ICSI 上双流条件化较
- **关键技术点**：目标说话人 ASR（如 DiCoW）需先做完整日志（滑窗+聚类）获得条件掩码，且每人跑一遍识别，前后端成本均随说话人数线性增长；已有 HEAT 双流方案若沿用标准"先占流"启发式会因流不均衡导致条件失效、两遍输出近乎相同。
- **主要指标**：- AMI tcORC-WER：D-Casc 17.40%（RTFx 8.7）→ H-Casc 17.69%（RTFx 12.5，快 1.4×，相对代价 1.7%）→ H-Dir 19.11%（RTFx 15.6，总耗时为 D-Casc 的 56%，快 79%，相对代价 8.0–10%） - ICS
- **代码**：暂无 | **Demo**：暂无

---
## [From Spatial Perception to Speech Recovery: Binaural Semantic Adaptation for Spatially Grounded Multi-Talker Transcription](https://arxiv.org/abs/2611.29012)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-24
- **一句话贡献**：现有双耳音频大模型能定位声源却难完整转写重叠语音并正确方位归因。本文构建BiCP-Bench基准（1152条同步onset+384条错时onset、16kHz双耳混合），发现基座MiDashengLM-Spatial的空间感知与语音恢复断层：四选一识别69.27%而自由转录成功率仅26.91%，联合转写归因成功为0；切换参考耳使转录偏向翻转，证明单耳语义编码丢失双耳互补信息。据此提出BiSA：冻结
- **关键技术点**：空间音频LLM在声源定位与空间问答表现良好，但无法在重叠语音中恢复每位说话人的完整话语并正确空间归因；现有方法把空间感知等同于语义恢复能力，忽视语义通路对双耳互补信息利用不足的根本瓶颈。
- **主要指标**：- 联合转写正确归因成功率（同步）：57.81% vs 原始0% - 后说话人WER（错时）：29.58% vs 109.47%；错选早期说话人响应170/384→14/384 - 位置条件转录WER：18.12% vs 65.96%；CEC1目标说话人WER 39.60% vs 59.33% - 
- **代码**：暂无（声明将发布） | **Demo**：暂无

---
## [ClusterVAD: Threshold-Free Unsupervised Voice Activity Detection with Pre-Trained Neural Representations](https://arxiv.org/abs/2611.33059)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-25
- **一句话贡献**：VAD是语音管线首步：监督检测器需标注且继承训练域限制，无监督方法依赖手工特征、远场噪声易退化。本文提出ClusterVAD：基于冻结语音基础模型表示，在1.8小时未转写语音上PCA白化+k-means聚类、用响度（sonority）标簇，推理时软分配算帧级语音概率、每条录音拟合双状态HMM做无阈值判决。在12个跨域基准上，7个停顿级参考取得最低DetER（如AMI 8.1%），无需训练即媲美监督
- **关键技术点**：监督VAD域外不可靠且受标注约定束缚；rVAD、WebRTC等知识驱动方法无法从数据规模获益，在远场、噪声或构音障碍语音上明显退化。核心矛盾是监督可受益于数据、无监督可跨域泛化，二者难以兼得。
- **主要指标**：- DetER（AMI停顿级）：OLIVE-J调阈值8.1%±0.8，优于Silero 10.8%、INA SSL-VAD 10.6%、rVAD 16.8% - DetER（AMI话轮级）：HuBERT-L无阈值8.4%±2.3（域内pyannote 6.2%仍最低） - LibriVAD：6.5%
- **代码**：暂无（承诺录用后开源） | **Demo**：https://karlhajal.github.io/ClusterVAD

---
## [UMAI: UM Aware Inference with a Frozen Qwen3-ASR](https://arxiv.org/abs/2611.34256)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-26
- **一句话贡献**：逐字转写需保留语气词，但Qwen3-ASR-1.7B在AMI eval上语气词F1仅12.2，微调恢复又会改变其余输出。本文提出UMAI：仅用冻结模型一次贪心解码记录的内部状态（28层解码器输出、注意力对齐、帧级后验），经两级带OAS收缩的五类LDA与保序回归校准，在词间隙插入[uh]/[um]，全程无梯度训练。AMI eval语气词F1升至82.6，Nyra从37.2升至96.5，额外耗时仅14
- **关键技术点**：临床言语评估、不流利分析与TTS数据管线依赖逐字转写，主流识别器大量丢弃语气词；微调/提示/偏置解码会连带改变措辞、标点与数字格式，且已有不流利检测器基于文本或外部特征，无法定位音频中的语气词区间。
- **主要指标**：- AMI eval语气词F1：12.2→82.6（τ=0.75），召回6.6%→74.0%、精确率保持93.3% - Nyra F1：37.2→96.5（阈值在此选定，作者自注偏乐观） - Exact F1（含uh/um形式正确）：AMI 80.0、Nyra 94.9 - 开销：RTF 0.139
- **代码**：https://github.com/kdrkdrkdr/umai | **Demo**：暂无

---
## [Preserving Pretrained Expert Routing for Paralinguistic-Aware ASR: A System Description for Track 1 of the NVVSpeech Challenge 2026](https://arxiv.org/abs/2611.35670)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-11-30
- **一句话贡献**：本文面向NVVSpeech 2026挑战赛Track 1任务——中英双语转录并内联定位16类非语言发声（呼吸、笑、哭、咳嗽等），提出一套保持预训练MoE路由结构不变的副语言感知ASR微调方案。以Qwen3-Omni-30B-A3B为骨干，关闭MoE负载均衡辅助损失并引入先验干预路由PIR，避免微调侵蚀预训练专家分工，同时构建融合7个公开语料、约32万条合成音频与网络伪标签数据的中双语料。在20,5
- **关键技术点**：副语言感知ASR的瓶颈在非语言事件召回与分类而非转录：Whisper-medium距中文满分的29.95分差距中21.97分来自标签F1项，把CER压到零最多挽回1.63分。此外直接微调MoE语音大模型时，负载均衡辅助损失会把路由推向均匀分布，瓦解预训练阶段形成的专家专门化。
- **主要指标**：- Track1Score：留出集78.48 vs 基线36.41；官方49.82 vs 33.32 - 标签F1：总体0.903 vs 基线0.632（+0.27）；中文CER 4.43% vs 18.1%，英文WER 8.21% vs 28.0% - 稀有类消融：关负载均衡使F1由0.652升至
- **代码**：暂无 | **Demo**：暂无

---
## [When Does Fine-Tuning Hurt? Cross-Domain Generalization in Low-Resource Cantonese ASR](https://arxiv.org/abs/2611.41510)

- **方向**：语音大模型（低资源 ASR） | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-01
- **一句话贡献**：本文用6.3小时脚本化粤语对零样本能力迥异的模型做对照微调，回答"预训练模型已很强时微调是否会伤害跨域泛化"。作者建立域内脚本测试、自发对话（MagicData-Conv）与公开基准（WSYue、AISHELL-1）三级评估，并以繁简对称计分排除书写干扰。结果显示弱先验Whisper-small全面受益（域内CER 40.02%→8.09%）；强先验Qwen3-ASR-1.7B域内CER从9.69
- **关键技术点**：低资源ASR默认"微调总有增益"，但当预训练模型零样本已能识别目标方言时，在小规模、风格单一（脚本朗读）且书写体系（简体）与测试域不一致的数据上继续训练，可能过拟合训练域而牺牲自发对话与跨域能力。该权衡此前缺乏受控量化证据。
- **主要指标**：- Qwen3-ASR-1.7B：零样本域内/对话/OOD CER 9.69%/9.09%/5.74%；LoRA lr=1e-4 3.31%/14.12%/7.74%；lr=1e-5 3.16%/11.77%/5.95% - Qwen3-ASR-0.6B：对话CER 11.38%→14.58%（lr
- **代码**：https://github.com/Vanxun-Hank/cantonese-asr | **Demo**：https://huggingface.co/cantonese-asr-lab/whisper-small-cantonese-w500-adaptive

---
## [Xing-Audio4.0-ASR Technical Report](https://arxiv.org/abs/2612.01575)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-02
- **一句话贡献**：本文针对通用语音大模型在中文方言、窄带电话信道与上下文可控转写上不及工业 API、且自回归解码延迟高的问题，提出四级递进的生成式语音识别（GSR）范式。系统由语音编码器、MoE adapter、CTC 辅助分支与 Qwen3-4B 主干 LLM 组成，经"预训练—结构化后训练—可验证奖励强化学习"三阶段训练，覆盖 13 个语种/方言大类与 60 种区域口音，并用 Domino 投机解码草稿模型加速
- **关键技术点**：传统 ASR 是纯转写管线，难以融合上下文偏置、去口癖与结构化输出；现有语音大模型在电话窄带与方言场景落后头部工业 API，且大模型自回归解码时延高，难满足全双工实时交互。
- **主要指标**：- 通用识别：LibriSpeech WER 2.30%，BABEL 24.54%，HKUST 13.39%，GigaSpeechBench 整体 25.48%，WenetSpeech 方言 11.95% - 方言鲁棒性：方言测试集 WER 10.19% 对 Qwen-Audio-3.1 的 20.
- **代码**：暂无 | **Demo**：暂无

---
## [Continual Multilingual Automatic Speech Recognition Expansion via Identity-Guided Acoustic Modulation](https://arxiv.org/abs/2612.10498)

- **方向**：语音大模型（多语ASR持续学习） | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-08
- **一句话贡献**：本文研究将预训练多语ASR模型按序扩展到新语言时如何不遗忘旧语言，指出两个被忽视的症结：语言无关推理下解码器把新语言误判给声学相似的已见语言，以及增量数据引起声学漂移导致编码器-解码器失配。提出的IGA框架将语言识别与解码解耦：双尺度注意力路由做LID，相似度防御加权抑制易混语言，语言特定声学残差调制在LoRA解码前校正表征。在CL-MASR基准上，Whisper-small与large-v2的平
- **关键技术点**：多语ASR持续增量既要新语言可学又要旧语言不遗忘。现有方法（ER、A-GEM、LoRA等）在参数或数据层面操作，未显式建模语言身份信号；在语言无关推理下，解码器LID偏向相似已见语言，增量训练进一步造成冻结编码器与解码器表征错位。
- **主要指标**：- AWER：IGA在Whisper-small/large-v2平均46.92%/37.22%，Two-Stage LoRA为51.38%/39.79%（差4.46/2.57）；FT崩溃（100.90%/99.69%），ER为63.34%/53.58%。 - AACC：DSA路由平均93.76%（
- **代码**：暂无 | **Demo**：暂无

---
## [cbias: A Unified Toolkit for Benchmarking Contextual Biasing in ASR](https://arxiv.org/abs/2612.12661)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-09
- **一句话贡献**：现有上下文偏置（CB）研究因基座、数据、指标不一致难以公平比较。本文提出开源统一评测工具包 cbias，以统一 API 封装浅融合、深度偏置、提示、后校正四大类七种 CB 方法，在冻结的 Whisper-large-v3 与 Parakeet-CTC-0.6B 上于 LibriSpeech 与真实电话会议的 Contextual Earnings-22 上交叉基准测试。结果：LM 浅融合是唯一全设
- **关键技术点**：各 CB 方法基座/数据/指标（keyword F-score 与 B-WER 混用）不一，限于朗读域，"最优方法"结论不可比不可复现，自发语音迁移未知。
- **主要指标**：- LibriSpeech clean（N=1000）：Whisper B-WER 8.02→3.61（Dynamic vocabulary）/3.86（Rank）；Parakeet 8.82→1.92；other 上 Rank 8.17 最优 - Earnings-22：CTC-WS 将 Para
- **代码**：暂无（承诺 Apache-2.0） | **Demo**：暂无

---
## [VoxNexus-ASR-v1: Compact On-Device Streaming Speech Recognition](https://arxiv.org/abs/2612.14803)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：本文针对紧凑端侧流式 ASR 在噪声、远场、口音、语码转换及儿童/老年语音等真实场景下精度严重退化的问题，发布 28M 中文与 24M 英文两个 Zipformer-RNNT 模型，单套权重经动态 chunk/context masking 统一支持 0.96s 因果流式与全上下文离线解码。同时提出 47 组件、约 1246 小时的 Open VN 基准。英文模型离线 WER 11.81%，超越 
- **关键技术点**：既有小模型多在干净朗读语料上训练与评测，模型排名在真实场景（噪声、口音、语码转换、儿童/老年语音）并不迁移；同时流式与离线 ASR 通常需双模型部署，挤占低端设备的存储与算力预算。
- **主要指标**：- 中文流式 CER：12.76%（vs 154M X-ASR 14.44%，↓1.68 点；vs 2B Confucius4 10.85%） - 英文离线 WER：11.81%（vs 980M Canary-1B-v2 12.55%，↓0.74 点；vs Whisper large-v3-turb
- **代码**：https://github.com/VoxNexusAI/voxnexus-asr-bench | **Demo**：https://huggingface.co/spaces/voxnexusai/voxnexus-asr-demo

---
## [A Systematic Study of Dysarthric Speech Recognition across Etiologies and Severity Levels](https://arxiv.org/abs/2612.13859)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：针对 ASR 在构音障碍（dysarthria）语音上性能剧烈退化且预训练模型难以泛化的问题，本文基于 Speech Accessibility Project（SAP）约 1500 小时、999 名说话人、五种病因（ALS、脑瘫、唐氏、帕金森、中风）数据，开展首个跨病因、跨严重等级的系统性适配研究。以 Nvidia Parakeet 两个 0.6B FastConformer（TDT/RNNT）
- **关键技术点**：主流 ASR 在典型语音上错误率已极低，但基于典型语音预训练的模型在病理语音上灾难性失效；现有研究局限于单一语料与单一病因，缺乏统一协议刻画"病因×严重度"两个维度上的变异，且参数高效微调与全量微调对不同病理声学表型的差异化收益未知。
- **主要指标**：- 预训练基线 SAP 测试 WER：TDT 22.78%、RNNT 24.05%（含不流畅参考约 32.6%） - 最佳系统：TDT+FFT+MTL-S 达 15.54%，较基线降 7.24 个百分点（相对 31.8%） - FFT 对 LoRA（验证集）：CP 19.3% vs 25.8%（相对
- **代码**：暂无（仅复用开源资源：NVIDIA Parakeet 模型与 NeMo 工具包） | **Demo**：暂无

---
## [On-Device Adaptation of Whisper to East African Accented English for an Offline Personal Assistant](https://arxiv.org/abs/2612.17480)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-14
- **一句话贡献**：本文针对商用ASR在东非口音英语上错误率高、而离线手机助手又无法换用更大模型的两难，提出在Whisper tiny/base/small上做"口音适配+个人适配"的两步LoRA方案。在AfriSpeech-200东非子集（728条测试、83位未见说话人、8种口音）上，whisper-small.en LoRA将WER从0.279降至0.169，超过769M的whisper-medium全量微调；再
- **关键技术点**：非洲口音英语在商业识别器上错误率显著偏高，而离线个人助手受手机算力与内存限制无法部署大模型；现有口音适配研究多用云端大模型全量微调，缺少"小模型+端上持续学习"的完整可部署链路，且微调常以牺牲通用英语为代价。
- **主要指标**：- small.en+LoRA s=0.5 东非WER：0.153（stock为0.279，绝对降0.126） - 关键对比：244M适配后超过809M的large-v3-turbo清理口径（0.153 vs 0.163），且优于769M medium全量微调（0.178） - LibriSpeec
- **代码**：https://github.com/JosephWalusimbi-eng/AURA-app/releases/tag/v0.1.1 | **Demo**：https://josephwalusimbi-eng.github.io/AURA-app/

---
## [RepMAP: Representation-Space MAP Training for ASR-Oriented Speech Enhancement](https://arxiv.org/abs/2612.20486)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-15
- **一句话贡献**：针对语音增强处理伪影反而恶化ASR的问题，提出RepMAP：在冻结编码器表示空间中的最大后验训练目标，把常规表示MSE重释为ML估计，再以"部分含噪参考"表示为中心的条件先验与之组合，仅两个MSE项、推理零开销。TF-GridNet+DNS3下Whisper WER从4.43%降至3.69%（相对16.7%），未见后端收益更明显；机理上约94%-98.7%语句以轻微残余噪声换取伪影能量下降。
- **关键技术点**：传统增强目标侧重降噪与信号重建，与下游识别错位：非线性增强引入伪影、破坏识别线索，增强指标提升未必降低WER。联合训练与mimic loss又把增强耦合到训练期识别器；SSL表示MSE本质是干净参考的极大似然匹配，无先验约束，易为"绝对干净"引入新失真。
- **主要指标**：- WER（TF-GridNet+DNS3，[-5,15]dB）：HuBERT 3.28%、Parakeet 3.19%、Whisper 3.69% - WER（WHAM!失配）：HuBERT 6.97%、Whisper 5.90%；CoFi-Lite低SNR段Whisper由18.78%降至16.
- **代码**：暂无（承诺录用后开源） | **Demo**：暂无

---
## [Better Selection, Worse Recognition? Joint Relative and Absolute Supervision for N-Best ASR Distillation](https://arxiv.org/abs/2612.26096)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-17
- **一句话贡献**：论文发现N-best知识蒸馏存在"选择-识别背离"现象：listwise KL蒸馏使transducer在15候选中把正确转译排到第一，但自由解码时反而大量漏读（诊断集CER从6.16%升至8.60%，44个严重案例目标句对数似然从-4.63崩到-51.58 nats）。作者提出联合相对与绝对监督：在KL排序损失外加入融合目标的Top-1 NLL项，恢复绝对似然锚定。在72M Zipformer 
- **关键技术点**：N-best蒸馏只在候选列表内部做相对排序，学生模型可生成从未进入列表的输出，导致分布位移：列表内选择变好而自由解码崩溃。现有listwise KD忽视了目标序列的绝对概率下界，学生甚至偏好自身产生的错误短输出，且该失效模式在不同种子间可复现。
- **主要指标**：- Core-5 CER：No KD 7.02%，纯KL 8.13%，联合KL+Top-1 NLL 6.68% - All-8 CER：联合6.68%方案达8.10%（No KD 8.49%，纯KL 9.49%）；AISHELL-4 14.82% - 严重漏读事件：纯KL 1,995次，仅Top-1
- **代码**：暂无 | **Demo**：暂无

---
## [Chao Phraya ASR: Open Thai and Isan Speech Recognition from Public Data](https://arxiv.org/abs/2612.28904)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-18
- **一句话贡献**：针对泰语及Isan方言识别中公开语音大多缺人工转写、训练配方不透明的问题，本文提出Chao Phraya ASR（618M参数）：在15,074小时公开语音上微调开放泰语Transducer模型Pathumma ASR RNNT 0.6B，机器标签经双教师一致性过滤并统一口语拼写，微调权重再与初始权重插值得到发布模型。贪婪解码下六个公开泰语测试集加权CER达12.80%，优于起点模型14.55%与
- **关键技术点**：现有强泰语系统部分使用私有数据训练，单项训练决策的贡献很少被量化，难以复现归因。泰语无词间空格、大量同音的标准与口语拼写并存、句中混用英文，CER评分易受拼写变体惩罚；且可下载的泰语语音几乎没有人工转写，大规模训练集必须依赖质量参差的机器标签。
- **主要指标**：- 加权CER（六集、贪婪解码）：12.80%，较起点Pathumma 14.55%降低1.76点（95% CI 1.59–1.93） - 对比VISAI OpenSpeech（beam search）13.47%：优0.67点，且本模型不用语言模型 - Isan方言CER：7.44%→4.83%（
- **代码**：https://huggingface.co/Mahasamut-Lab/chaophraya-asr-th-large 与 https://huggingface.co/Mahasamut-Lab/chaophraya-asr-th-edge（权重发布，无独立代码库） | **Demo**：暂无

---
## [Detecting Alzheimer's Disease from Speech with Whisper: Dual Acoustic-Linguistic Analysis and Contextual Coherence via Full-Transcript Prompting](https://arxiv.org/abs/2612.40611)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-24
- **一句话贡献**：针对阿尔茨海默病（AD）临床筛查手段昂贵、语音检测方法割裂声学-语言信息且分段转写丢失全局语境的问题，本文基于 Whisper（39M–1.55B）提出双模态分析与全转写提示（FTP）框架：FTP 将整段录音的完整转写作为上下文注入解码器，实现端到端 P(ŷᵢ|𝒯,𝒳ᵢ) 条件分类。ADReSSo 上达 85.92% 准确率、86.11% F1（较 FTP 前提升 8.46 个百分点），低资源希腊
- **关键技术点**：现有语音 AD 检测要么依赖手工声学特征（eGeMAPS）或独立 ASR+文本分类管线，误差逐级累积；要么把长录音切成 30 秒片段独立分类，片段间语境割裂，难以捕捉贯穿整段话语的连贯性衰退（如具体名词减少、功能词增多），且缺乏无需结构改造的统一迁移方案。
- **主要指标**：- ADReSSo 最佳：85.92% acc / 86.11% F1（Whisper-TL-FTP Medium，vote） - 关键对比：超过 eGeMAPS+SVM（64.79%）21.13 个百分点，超过 wav2vec2+BERT+pauses（83.10%）2.82 个百分点；FTP 使
- **代码**：暂无（仅引用公开数据集 NCMMSC-AD @ https://github.com/THUsatlab/AD2021 与 Ivanova 语料） | **Demo**：暂无

---
## [RoboHEARD: An Audio-Visual Dataset for Multi-Speaker Speech Recognition in Real-World Human–Robot Interaction](https://arxiv.org/abs/2612.40614)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-24
- **一句话贡献**：现有远场/第一人称语料无法刻画服务机器人"感知平台+对话参与者+干扰源"三重身份下的多说话人识别难题。RoboHEARD 由实体机器人板载传感器采集，含 62.75 小时普通话、91 名说话人、314 场会话、82,662 条 utterance，配 6 麦阵列（16kHz，含 2 路回声参考）与 6 路同步视频，覆盖家庭陪伴与导航购物两场景，人-人重叠占语音时长 34.3%。论文建立离线（WPE
- **关键技术点**：人机交互中机器人与人相对位置持续变化、语音频繁重叠、机器人自身回声与运动噪声干扰、视觉遮挡并存，现有语料库很少同时捕捉这些因素的联合效应，机器人作为声学干扰源的角色在传统远场识别与 egocentric 数据集中均缺位。
- **主要指标**：- 离线 Qwen3-ASR-1.7B 零样本：Dev tcpCER 67.19% - 离线+微调：Dev tcpCER 63.36%（相对降 5.70%），Test tcpCER 64.40% - 流式 Paraformer：Test tcpCER 82.25%，ED 0.538s，TTFST 4
- **代码**：https://github.com/robohead-smiip/robohead_baseline | **Demo**：https://roboheard.github.io/

---
## [Is Explicit Phonetic Knowledge Worth It for Whisper? Cue Weighting and Knowledge Injection for the Korean Lenis-Aspirated-Fortis Contrast](https://arxiv.org/abs/2612.41034)

- **方向**：语音前端 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-24
- **一句话贡献**：针对首尔韩语松开音对立正从VOT向F0迁移、Whisper对韩语三套塞音（松/送气/紧）混淆罕见的现象，本文提出"线索加权测量+语音学知识注入"双重检验：用合成语音的强制选择打分测得Whisper三个规模的F0线索权重达0.61–0.66，显著偏向F0；再以后验头（+3,076参数）和F0适配器（+2,304参数）向whisper-small注入显式知识。结果显示系列混淆率仅0.58–1.01%，
- **关键技术点**：韩语松-送气-紧对立是ASR的已知难点，但Whisper经68万小时训练后此类错误已极少。现有研究缺少"识别器究竟依赖哪种声学线索"的可测量化手段，也未系统检验显式音系知识注入能否带来增益。
- **主要指标**：- 系列混淆率：large-v3 干净0.58%、babble 0.81%；turbo 0.78%/1.01%，理论CER上限仅0.04–0.13 pp - 线索权重：w_F0 small/large-v3/turbo = 0.61/0.61/0.66，Holm p=0.0015 - 文本纠错（ge
- **代码**：https://doi.org/10.5281/zenodo.25226881 | **Demo**：暂无

---
## [Diversity-aware Sequential Speaker Enumeration for Efficient Hypothesis Clustering and Merging in Multi-talker ASR](https://arxiv.org/abs/2612.41905)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-29
- **一句话贡献**：针对多说话人 ASR 中假设聚类合并（HCM）方法需大量解码通道（通常 20-32 条）导致开销过高的问题，本文提出免训练的 HCM-SSE：将独立 top-k 采样替换为"顺序说话人枚举"，利用解码器说话人后验与基于离线 k-means 质心的多样性惩罚项进行贪心重排序（GDR），使少量假设覆盖不同说话人。在 LibriMix + Whisper-medium 上，仅 4 次解码即将 noisy
- **关键技术点**：HCM 通过过完备说话人条件假设集解码再聚类合并，规避 PIT 的阶乘复杂度与 SOT 的解码串增长/说话人计数退化问题，但盲目减少假设数会因独立采样无法促进说话人多样性而显著掉点，效率与精度难以兼得。
- **主要指标**：- noisy 3-mix，N_hyp=4：WER 30.8% vs HCM 34.9%（降 4.1 个百分点）；clean 3-mix：19.2% vs 23.8%（降 4.6） - N_hyp=20 时与 HCM 完全持平（noisy 3-mix 均 30.2%），RTF 0.18 vs 0.8
- **代码**：暂无（沿用 ESPnet LibriMix SOT 配方） | **Demo**：暂无

---
## [Long-Context Adaptation and Test-Time Self-Training for ASR on Dysarthric Speech](https://arxiv.org/abs/2612.46818)

- **方向**：语音大模型 | **子方向**：ASR | **评分**：7/10 | **日期**：2026-12-30
- **一句话贡献**：针对构音障碍（dysarthric）语音数据稀缺、说话人变异极大导致的ASR识别困难，本文基于Conformer-CTC架构提出两种免标注适配机制：长上下文内上下文适应（ICA）与测试时自训练（TTST）。模型先在约6万小时播客数据上预训练，再于SAP数据集（424名说话人、334小时）微调。实验表明两种机制互补：TTST在零样本设定下相对降低WER最高18.8%，ICA在微调后相对降低WER最高
- **关键技术点**：构音障碍语音说话人间与说话人内变异极大，公开语料很小（UAS与TORGO合计仅23人）；现有适配方法要么依赖标注数据做有监督微调，要么将说话人信息压缩为i-vector/x-vector等固定低维向量，无法利用自然可得的无标注长录音。
- **主要指标**：- 零样本基线WER：28.8%，叠加TTST降至23.4%（相对降低18.8%） - 微调基线WER：14.8%（2.7分钟上下文），ICA扩展至21.8分钟后降至14.2% - 关键对比：有监督微调以247小时标注数据取得48.6%相对WER降低，TTST仅用无标注当前录音即恢复其中38.6% 
- **代码**：https://github.com/robflynnyh/long-context-adaptation-for-dysarthric-asr | **Demo**：暂无

---
