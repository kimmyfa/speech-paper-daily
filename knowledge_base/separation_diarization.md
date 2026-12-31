# SEPARATION DIARIZATION（按评分降序）

共 56 篇

## [Position-Aware Target Speaker Extraction for Long-Form Multi-Party Conversations](https://arxiv.org/abs/2606.29497)

- **方向**：语音大模型 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-06-28
- **一句话贡献**：本文提出位置感知的目标说话人提取方法PATSE，解决多方会议语音识别中的说话人分离问题。通过引入位置先验信息（DOA），方法能够更准确地从未分离的多人语音中提取目标说话人的语音，提升多方会议场景下的ASR准确率。
- **关键技术点**：基于注意力机制的说话人提取网络，融合音频特征和空间位置信息。
- **主要指标**：目标说话人WER相对降低25%，干扰抑制比提升8dB。
- **代码**：暂无 | **Demo**：暂无

---
## [TF-MoE: Time-Frequency Mixture-of-Experts for Efficient Speech Separation](https://arxiv.org/abs/2606.29575)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-06-28
- **一句话贡献**：本文提出时频域混合专家模型（TF-MoE），专为语音分离任务设计。方法通过在时频维度上引入稀疏激活的专家网络，实现参数高效且表达能力强的语音分离。在WSJ0-2mix等基准数据集上取得显著提升。
- **关键技术点**：时频混合专家网络：不同时频区域由不同的专家网络处理，通过门控机制动态选择专家。共享底层参数捕获通用特征。
- **主要指标**：SDRi提升2dB以上，计算量相比同等性能的全专家模型降低50%。
- **代码**：暂无 | **Demo**：暂无

---
## [Flow Matching-Based Speech Source Separation with Best-of-N Biometric Sampling](https://arxiv.org/abs/2607.06088)

- **方向**：语音大模型 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-07-07
- **一句话贡献**：本文提出基于条件流匹配的单通道语音分离方法，通过生物特征最佳-N采样解决排列歧义和长录音分块推理难题。核心创新是使用冻结的说话人编码器定义训练时的源顺序，推理时复用于生物特征最佳-N候选选择和分块级通道对齐。模型在Libri2Mix基准上评估，使用SI-SDR、PESQ、ESTOI等指标衡量分离质量，并使用cpWER和EER衡量下游ASR和说话人验证影响。Transformer U-Net变体在分
- **关键技术点**：基于条件流匹配的语音分离方法，输出为排列无关的两个源。冻结的说话人编码器定义训练时的源顺序，推理时用于生物特征最佳-N候选选择和分块级通道对齐。
- **主要指标**：SI-SDR、PESQ、ESTOI等分离指标具有竞争力，cpWER（ASR）和EER（说话人验证）错误率在所有评估设置中最低。
- **代码**：暂无 | **Demo**：暂无

---
## [PS4: Proxy-Supervised Joint Training for Real Target Speaker Extraction](https://arxiv.org/abs/2607.08111)

- **方向**：语音大模型 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-07-09
- **一句话贡献**：目标说话人提取（TSE）在真实对话混合语音上的训练面临挑战：缺乏大规模训练语料和干净的目标语音监督数据。本文提出PS4代理监督训练框架，包含两个主要贡献：构建大规模语料库（71,771训练样本，涵盖中英文，来自四个公开数据集，每个样本包含重叠语音混合、说话人注册音频、真实转录本和帧级语音活动标签）；提出代理监督联合训练策略，使用四个互补的可微目标微调BSRNN-based TSE模型：ASR交叉熵
- **关键技术点**：BSRNN-based TSE模型作为基础，只更新BSRNN separator。
- **主要指标**：REAL-T排名第2，所有提交系统中最佳说话人相似度和时序F1。
- **代码**：暂无 | **Demo**：暂无

---
## [Breaking the Quality--Intelligibility Trade-off in Streaming Target Speaker Extraction via Deep-Feature-Anchored Preference Optimization](https://arxiv.org/abs/2607.10191)

- **方向**：语音前端（语音分离） | **子方向**：Separation | **评分**：8/10 | **日期**：2026-07-11
- **一句话贡献**：流式目标说话人提取(TSE)模型常表现出质量-可懂度 trade-off，naive优化感知音频质量会降低语音可懂度，反之亦然。本文揭示这一 trade-off 源于优化锚点的选择不当，而非流式架构约束。提出扩大Conformer卷积核以增强局部频谱-时间建模，以及WavLM锚定的直接偏好优化(DPO)微调策略。在560ms流式 chunk size下，实现相对可懂度提升10.9% (WER: 0
- **关键技术点**：扩大Conformer卷积核的流式TSE模型，WavLM锚定的DPO微调框架。
- **主要指标**：相对可懂度提升10.9% (WER: 0.138至0.123)。音频质量和说话人相似度同时略有提升。流式 chunk size仅560ms，兼顾实时性。
- **代码**：暂无 | **Demo**：暂无

---
## [WeSep: A Modular and Cue-Composable Framework for Target Speaker Extraction](https://arxiv.org/abs/2607.27436)

- **方向**：语音大模型 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-07-29
- **一句话贡献**：目标说话人提取（TSE）在给定辅助线索（如说话人注册、空间方向、视频信号或文本描述）的情况下从混合语音中分离目标说话人。现有系统通常针对单一线索类型设计，当线索可用性随场景动态变化时缺乏灵活性。本文提出WeSep统一框架，将TSE重新表述为异构线索条件学习问题，通过标准化接口解耦线索模块与分离器骨干网，支持可配置的线索注入和灵活的多模态集成。在Libri2Mix上，文本关键词线索DAE-TSE达到
- **关键技术点**：目标说话人提取（TSE）依赖辅助线索指定目标说话人，但现有系统针对特定线索类型定制架构和训练流程，难以扩展到新线索或多线索组合。实际场景中线索可用性动态变化（注册语音可能不匹配当前状态、空间线索依赖稳定定位、视觉信号可能退化），但缺乏统一框架来系统研究异构图线索条件下的提取行为。
- **主要指标**：- 说话人注册（BSRNN，非因果）：USEF+Contextual达SI-SDRi 16.56 dB，准确率98.05% - 说话人注册（BSRNN，因果）：USEF+Contextual达SI-SDRi 14.15 dB，准确率95.93% - 空间线索（BSRNN）：手工特征（CDF+SDF+
- **代码**：https://github.com/wenet-e2e/WeSep | **Demo**：暂无

---
## [FlowSep 2: Self-Supervised Flow Matching for Language-Queried Audio Source Separation](https://arxiv.org/abs/2608.22111)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：现有 LASS 方法多为判别式掩码估计模型，在声音高度重叠的复杂声学场景下会过抑制目标源或分离不完整。本文提出 FlowSep2，将整流流匹配（Rectified Flow Matching）与扩散 Transformer（DiT）结合，在 Stable-Audio VAE 潜在空间中从高斯噪声直接生成目标源表征，条件为混合音频潜在表示与 FLAN-T5 文本嵌入，并引入 Self-Flow 自监
- **关键技术点**：判别式 LASS（LASS-Net、AudioSep）从混合频谱估计时频掩码，重叠事件下掩码易产生过抑制或选择性不足，造成谱空洞与不完整分离；PIT/MixIT 等通用分离依赖类别选择模块、扩展性差；SAM-Audio 用生成式框架但依赖大规模私有数据，无法复现与系统分析。
- **主要指标**：- FAD（越小越好）：FlowSep2-L 在 AudioCaps 0.84、VGGSound 1.28、DCASE-Synth 0.71（FlowSep AC 2.86→0.88） - CLAP Score：AudioCaps 44.9、DCASE-Real 51.0、VGGSound 42.0
- **代码**：暂无 | **Demo**：https://audio-agi.github.io/Flowsep2-demo/

---
## [Separating Voice from Age in COPD Screening](https://arxiv.org/abs/2608.21599)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：本文针对 COPD 语音筛查结果可被"年龄混淆"琐碎解释的问题，重新评估公开的 COPDVD 持续元音语料（1246条录音、68名参与者），首次在严格的参与者级年龄匹配队列上验证语音是否携带超越年龄的疾病信息。作者发现常规合并评估在年龄严重失衡（SMD=0.726）下无法区分语音病理与年龄信号，遂提出以"混淆变量自身的判别力"（原始年龄 AUC 0.510、性别0.479，均为随机水平）为已核验对
- **关键技术点**：COPD 强年龄相关且发声随年龄衰老变化，病例组普遍比对照组年老时，模型可能学到的是年龄或其声学代理而非疾病。仅"剔除年龄变量"的训练并不充分：特征与年龄相关时，灵活学习器可从相关声学特征中重构年龄驱动决策边界。作者审计数据发现：按参与者计对照组比 COPD 组年轻7.7岁、SMD=0.726，而按录音加权则方向反转——源论文声称的年龄匹配基于录音而非参与者统计。
- **主要指标**：- 匹配队列 ROC-AUC：AC（不含年龄）0.717 [0.552,0.859]；含年龄配置 0.531-0.679 - 匹配队列 AP：AC 0.747 [0.581,0.892]；PTRB 0.755 为最高下界 - 对照判别力：原始年龄 0.510、性别 0.479，均在机会水平；SMD 
- **代码**：暂无 | **Demo**：暂无

---
## [Ontology-based Target Sound Extraction](https://arxiv.org/abs/2609.00752)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：目标声音提取（TSE）旨在给定语义查询从混合声中分离目标音源。现有TSE系统锚定于逐一声类标签的固定类表示，无法利用层级组织关系。本文提出ontology-based TSE新任务：单一模型可提取声音本体中任意层级的声音（从cat、dog到animal）。作者提出覆盖AudioSet派生本体全部节点的可学习类别嵌入表，并用Cophenetic相关系数（CPCC）损失约束嵌入距离与本体最短路径距离一
- **关键技术点**：现有TSE使用one-hot类标签，各类别嵌入彼此独立，无法编码类间上下位关系，模型只能在训练见过的类别上工作。
- **主要指标**：- 各查询层级上目标提取性能：优于不利用本体结构的基线 - 高层级（如animal）查询：支持（传统方法无法实现）
- **代码**：暂无 | **Demo**：暂无

---
## [Geometric Ceilings on Time-Frequency Masking for Single-Channel Separation](https://arxiv.org/abs/2609.03481)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：论文给出时频掩码分离这一主流格式的精确"天花板"：任意实增益估计器的最优解是源到混合谱线的正交投影，残差由源-混合夹角θ决定且不可被训练消除。构造四层嵌套算子类与先验三大假设建立对应，证明MMSE估计的缺口恰为预言增益的后验方差。在MUSDB18上，非循环高斯混合先验的后验均值距逐帧上限仍差11.44 dB。
- **关键技术点**：主流单通道分离（Wiener滤波、IRM、IBM、Open-Unmix等）都在每个t-f bin对混合乘一个实数增益，估计只能落在ℝ线上；现有oracle掩码本身只是该类的普通成员，离类最优值仍差数dB，无法作为类上界。作者从算子而非估计器出发判断类归属。 **理论方法：** 构建四层嵌套实线性算子链ℳ₁⊂ℳ₂⊂ℳ₃⊂ℳ₄（实掩码→复掩码→逐bin线性映射→跨频耦合全矩阵），分别对应放弃零均值、循环性、频间独立三项先验假设。天花板最优实增益m⋆=Re(sx̄)/|x|²，残差为能量加权sin²θ平均。关键定理：相位后验对称时MMSE=预言增益均值的实掩码，缺口=|x|²Var(m⋆|x)。
- **主要指标**：- 后验均值估计器距逐帧天花板：-11.44 dB - 增加4倍GMM分量、7.5倍数据、全协方差：各自仅改善<1 dB - 最宽固定类（ℳ₄）距天花板：-6.70 dB - 子类限制代价：约1.25 dB@L=1024
- **代码**：暂无 | **Demo**：暂无

---
## [Lead Vocal Separation from Vocal Ensemble Mixtures Using Phoneme Alignment](https://arxiv.org/abs/2609.06488)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-09-06
- **一句话贡献**：现代阿卡贝拉演唱常呈现主唱+伴唱织体，主唱声部（Vo）承载主旋律，其余人声提供伴奏。由于目标与干扰源均为歌声、声学特性相似且常时间重叠，声学线索十分有限。本文提出以 Vo 部分音素对齐作为辅助信息的分离模型：基于 band-split RoPE Transformer（BS-RoFormer），通过 feature-wise linear modulation（FiLM）将帧级音素标签引入中间表示
- **关键技术点**：与乐器伴奏分离不同，纯人声合奏中主唱与伴唱同为歌声，基频范围、发声机制和音色高度接近且常同时发声，传统低层声学线索难以区分二者，属于"同源对抗"型分离难题。仅有的可用线索是主唱在旋律中承担歌词语义而与伴唱在衬词、和声上定位不同，这为音素级条件信息提供了理论支撑。
- **主要指标**：- 音素对齐条件在各指标上优于 audio-only 基线 - 优于仅以 Vo singing/silence 活动条件的变体 - 剩余伴唱声部越少，音素标签带来的相对优势越大
- **代码**：暂无 | **Demo**：暂无

---
## [Over-Tightening-Aware Pseudo-Labeling for Tight-Boundary Speaker Diarization](https://arxiv.org/abs/2609.09965)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-09-09
- **一句话贡献**：针对 ASR 语料松标注导致 EEND 说话人分离模型输出边界过松、而基于因果–反因果一致性的伪标签收紧会过度收紧并引发漏检传播到下游任务的问题，论文细致分析过度收紧成因并提出三项改进：(i) 聚焦消除"停顿填充"、保留松标注起止边界的收紧；(ii) 为单向模型引入 1s burn-in 上下文缓解序列开端冷启动漏检；(iii) 将最终非因果模型纳入并行协同训练并以其实验集性能早停。DER 与理想
- **关键技术点**：EEND 模型混合不同语料训练时，ASR 语料的松标注会使模型学出松散边界。前人工作基于因果/反因果模型输出平均生成紧伪标签，但伪标签源于预测、协同训练中会被过度收紧导致漏检增加。论文量化：填充停顿平均 0.336s/0.267s，而起止边界偏移均 <0.1s，说明松度主要来自停顿填充而非边界 padding。
- **主要指标**：- DER（%）C2 紧基线：AMI-MHM 14.03 / AMI-SDM 17.05 / AliMeeting 19.79 - DER（%）C4 原方法：AMI-MHM 18.28 / AMI-SDM 21.56 / AliMeeting 22.90（漏检 11.20） - DER（%）P3 完
- **代码**：暂无 | **Demo**：暂无

---
## [12. SepGen: Multi-Stem Audio-Video Separation and Generation in a Single Model](https://arxiv.org/abs/2610.11361)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：现有联合音视频生成器只输出一条混合声轨，声源无法被单独编辑或在新视角下空间化重渲染。SepGen将预训练LTX-2.5 22B音视频生成器扩展为多stem模型，一次采样同时输出视频、混合轨与每个声源一条波形，同一套权重通过噪声水平切换生成/分离双模式。在Veo基准分离上Judge 4.36、J-swap 2.61、语音自台词WER 0.05（去除台词后仍0.50领先全部基线）；129个带参考ste
- **关键技术点**：现有联合音视频生成器（LTX-2、Ovi、Veo 3.1 Lite）只输出整场景一条audio-mix，声源不可移动、删除或单独重渲染，4D场景换视角重渲染时没有任何可交给空间音频渲染器的逐源波形。语言查询分离器（AudioSep、FlowSep、SAM Audio）逐条caption独立处理，同一类别两个说话人时可能两次返回同一个人。
- **主要指标**：- 语音分离（Veo）：SepGen自台词WER 0.05（含台词）/0.50（去台词）vs AudioSep 0.93/1.03、FlowSep 0.98/0.99；说话人余弦0.61/0.53 vs 基线0.89–0.96（越低越 distinct） - 音效分离（Veo）：Judge 4.36
- **代码**：https://sepgen.github.io/ | **Demo**：https://sepgen.github.io/

---
## [PromptSep-Speaker: Generative Target Speaker Extraction via Multimodal Prompting and Semantic Alignment](https://arxiv.org/abs/2610.23066)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-10-19
- **一句话贡献**：现有目标说话人抽取（TSE）普遍依赖单一线索与掩码预测模型，前者既不易得又不够可判别，后者易产生伪影、泛化差。本文提出PromptSep-Speaker，一个基于潜空间扩散的生成式TSE模型，统一说话人时序ID、转录文本、注册音频、自由描述caption四种可互换线索，并引入辅助对齐损失，用冻结WavLM表征监督线索-混合信号交叉注意，在零额外标注下迫使模型真正利用语音线索定位目标。在四个域外评测
- **关键技术点**：多数TSE系统只用单模态内的一种线索：注册音频在音色相近或片段过短时易混淆，文本线索通常匹配"类"而非"具体人"；且以掩码预测模型为主，分离质量与跨声学条件泛化逊于生成式方法，评测还偏向全重叠混合，脱离对话中部分重叠交错的真实场景。
- **主要指标**：- 转录线索SI-SDRi：8.73/11.41/12.47dB（CapSp./LTTS-R/Int），DAE-TSE仅2.13/2.41/1.21，域外提升6.6-11.3dB；Libri2Mix域内6.15对11.13dB败于DAE-TSE - 注册音频线索：SI-SDRi 11.79（LTTS
- **代码**：暂无 | **Demo**：https://yutongwen.github.io/PromptSep-Speaker/

---
## [Slots Are Not Speakers: Training-Free Speaker Linking for Frozen Streaming Diarizers](https://arxiv.org/abs/2610.28053)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-10-21
- **一句话贡献**：流式端到端日志模型输出固定槽位，槽位被复用后身份即丢失，人数超上限时 DER 急剧恶化。本文提出因果免训练的外挂链接器：只读冻结主机的槽位后验与音频，挑选单槽独活帧，在切换处切分轨迹，用现成编码器嵌入并与说话人库匹配重标注。在 8 语料 1418 会话上，4 槽主机超上限 DER 从 36.81% 降至 22.64%，上限内几乎不变；法庭 cpWER 从 82.7% 降至 24.4%。只重标注，漏
- **关键技术点**：端到端日志模型的输出通道数训练时固定，Streaming Sortformer v2.1 仅 4 槽，官方称其跟踪"四个最主要说话人"。槽位实为并发通道：占用者静音即释放、交给下一位，到达序缓存无法充当持久身份库。既有方案或重训加宽槽位、或联合训练链接器，均需训练且改动主机。
- **主要指标**：- 超上限 DER：36.81% → 22.64%（−14.17 点，全为混淆） - 上限内 DER：15.32% → 15.24%（−0.08，CI [−0.41,+0.24]） - 超上限说话人混淆：25.29% → 11.13% - 法庭 cpWER：82.7% → 24.4%（恢复 20/2
- **代码**：暂无 | **Demo**：暂无

---
## [NECTAR: Automatic Negative Clue Estimation via Centroid-Space Mapping for Target Speaker Extraction](https://arxiv.org/abs/2610.32133)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-10-26
- **一句话贡献**：目标说话人提取（TSE）通常仅以目标注册语音作正线索条件化提取器；已知干扰者注册语音可作负线索抑制干扰，但推理时无法获得该语音。本文发现说话人嵌入在质心空间中满足"混合质心近似位于两组说话人质心中点"（c_mix≈½(c_s1+c_s2)），据此提出NECTAR：用质心空间映射器（CSM）仅凭一条混合与一条注册语音还原质心表示，由2ĉ_mix−ĉ_s1自动推出干扰者质心作负线索，与目标嵌入拼接送入
- **关键技术点**：现有嵌入式TSE几乎只对目标说话人条件化，缺少"抑制谁"的显式负向信号；干扰者注册作负线索虽有效但推理时不可得。中点关系也不成立于单句嵌入（2e_mix−e_s1崩溃至2.36 dB），仅在质心级成立。
- **主要指标**：- Libri2Mix mix_clean：SI-SDRi 16.18 dB、Acc. 97.1%、PESQ 2.89、ESTOI 0.88 - 关键对比：较最强基线Multi-Level BSRNN（15.91 dB）高0.27 dB，较仅目标嵌入基线（14.81 dB）高1.37 dB，优于混合
- **代码**：https://github.com/Hyungjun-Yoo811/NECTAR | **Demo**：暂无

---
## [Efficient Streaming Audio-Visual Target Speaker Extraction for Real-World Acoustic Scenes](https://arxiv.org/abs/2610.32749)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-10-26
- **一句话贡献**：针对因果流式视听目标说话人提取（AVTSE）"基准失真+模型过重"的双重困境，论文发布RealSSA基准（RealSSA-Sim模拟套件+RealSSA-Real实拍评测集，支持1–5近场、10–15远场动态干扰，混响/环境/突发噪声联合变化），并提出轻量因果模型Falcon：单次编码-解码前向完成多尺度时频分离，配合编码器空间说话人对比损失抑制近场泄漏。Falcon在四个模拟基准上取得SOTA（
- **关键技术点**：现有AVTSE基准把说话人数固定在2、按控制SNR混合，忽略真实场景的近/远场几何、混响与突发噪声，且缺独立实拍评测集；因果高性能架构的参数量与每帧计算量超边缘实时预算，轻量方法则靠反复调用小分离器补容量；SI-SNR损失不显式把估计推离近场干扰者，泄漏随近场说话人数增加而恶化。
- **主要指标**：- RealSSA-Sim：SI-SNRi 7.7 dB / SDRi 8.2 dB，较AV-TFGridNet（7.6）高0.1 dB、较Swift-Net-12（7.3）高0.4 dB - LRS3-2Mix：SI-SNRi 16.4 / SDRi 16.7 dB（超AV-Mossformer2
- **代码**：https://cslikai.cn/Falcon/ | **Demo**：https://cslikai.cn/Falcon/

---
## [Nemotron 3 Diarization: Advancing the Accuracy–Efficiency Frontier in Streaming Speaker Diarization](https://arxiv.org/abs/2611.12246)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-11-09
- **一句话贡献**：把开源流式 Sortformer 从 4 说话人/80ms 输出升级到 8 说话人/10ms：骨干由 FastConformer+Transformer 117M 简化为纯 31 层 RoPE Transformer 99M，顶上加 subpixel 卷积把 80ms 帧映射到 10ms 分辨率，AOSC 缓存 188→264 帧并将静音 embedding 改为可学习。新增活动损失与"幽灵说话人
- **关键技术点**：Streaming Sortformer-v2.1 限 4 人、预测 80ms 步进，说话人容量↑→缓存与推理成本↑、空通道易误激活（phantom）、10ms 帧步会爆炸注意力序列——四者互相耦合。
- **主要指标**：- 离线（30.4s 缓冲）DER：DIHARD III 12.73 vs DiariZen 14.5、Sortformer-v2.1 19.09；CALLHOME 9.10 新 SOTA；NSF1-SC 11.00 vs v2.1 的 30.49 - 0.32s 超低延迟仍全面领先 v2.1 约 
- **代码**：https://huggingface.co/nvidia/Nemotron-3-Diarization | **Demo**：暂无

---
## [Listen, Then Resynthesize: Streaming Target Speaker Extraction with Target-Aware Semantic Conditioning](https://arxiv.org/abs/2612.05293)

- **方向**：语音前端（流式目标说话人提取） | **子方向**：Separation | **评分**：8/10 | **日期**：2026-12-04
- **一句话贡献**：流式生成式目标说话人提取（TSE）难兼顾低延迟与可懂度，且已有方法绑定固定块长。本文提出Thinker-Talker两阶段架构：Thinker由Qwen3-ASR-0.6B初始化，逐块完成目标说话人语音识别并输出目标感知语义特征；Talker由Qwen3-TTS-12Hz-0.6B初始化，在识别文本、语义特征与codec token联合条件下逐帧重合成目标语音。单一模型统一支持80ms至2s六种块
- **关键技术点**：判别式掩码法感知质量受限，生成式重合成上限更高，但现有流式方案绑定固定块长，且识别误差会沿管线传入生成分支。
- **主要指标**：- 560ms块：WER 9.1%，dWER 6.5%，DNSMOS OVL 3.327，NISQA 4.130，SpeechBERTScore 0.918，WeSpeaker SIM 0.875 - 对比流式基线StarTSE（560ms）：WER低4.7pp，SpeechBERT高0.071；缩
- **代码**：https://github.com/AmphionTeam/Listen-Then-Resynthesize | **Demo**：暂无

---
## [Low-Complexity Multi-Channel Target Speaker Extraction on Hearables with Seamless Speaker Enrollment](https://arxiv.org/abs/2612.18019)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-12-14
- **一句话贡献**：针对噪声混响多说话人环境中实时选择性聆听任意（含未注册）说话人的需求，本文提出无缝说话人注册（SSE）范式，并在8麦克风 hearable 上构建全因果超低复杂度多通道目标说话人提取系统 MC-TSE-SSE。系统由轻量因果注册网络、频率感知说话人嵌入与去除自注意力的因果 TFGridNet 三部分组成，以±30°前向空间先验在线增强并同步提取嵌入。模拟与8小时真实录音实验表明：V1 注册/提取网
- **关键技术点**：Look Once to Hear 范式依赖非因果 TFGridNet 处理完整注册语音生成全局嵌入，计算与内存开销大，难以在耳戴设备运行；全局向量抹除了频率相关的说话人特征；且离线注册与在线提取割裂，无法边听边注册。
- **主要指标**：- 模拟 TSE0 SI-SDR：9.52 dB vs LookOnceToHear-V1 5.22 dB（+4.3 dB），目标存在各集均提升超3 dB - 真实 TSE0/TSE1 SI-SDR：10.64/9.92 dB vs 7.91/6.14 dB；真实注册阶段 EE0 8.85 vs 6
- **代码**：暂无 | **Demo**：https://rickltt.github.io/seamless_tse/

---
## [StreamFlowTSE: Flow-Based Streaming Target Speaker Extraction with Role-Aware History Conditioning](https://arxiv.org/abs/2612.42954)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-12-26
- **一句话贡献**：流式目标说话人提取（TSE）要求因果、低延迟地从重叠语音中隔离注册说话人，但判别式方法缺少干净语音先验、扩散模型无法低延迟运行、codec 语言模型存在时序漂移，而已有的整流流方法仅限离线。本文提出 StreamFlowTSE：一个 403M 参数的块式流式整流流框架，在复数 STFT 域直接将混合谱精炼为目标谱，并以有界因果双历史（过去输出+混合残差）驱动角色感知身份自适应细化说话人条件，配合两
- **关键技术点**：流式 TSE 需在因果分块下利用生成式先验，但短块独立处理会丢失跨边界声学上下文并削弱目标说话人一致性；将过去输出回喂作为条件又引入训练-推理不匹配。扩散/codec-LM 方案分别受限于多步采样与离散 token 的时长漂移。
- **主要指标**：- Noisy Libri2Mix @512ms：PESQ 2.32 / SI-SDR 12.90dB / WER 8.61% / WeSpk SIM 0.892，对比最强流式基线 MeanFlowTSE 滑窗版（1.74/5.84dB/11.32%）分别提升 +0.58、+7.06dB、−2.71
- **代码**：暂无 | **Demo**：https://jinming00.github.io/StreamFlowTSE/

---
## [CoReSep: Input Composition for Unifying Speech Separation and Target Speaker Extraction with a Pretrained Speech Foundation Model](https://arxiv.org/abs/2612.43705)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：2026-12-27
- **一句话贡献**：语音分离（SS）与目标说话人提取（TSE）长期依赖声学驱动骨干或需级联多次推理的语言模型方案，易出现干扰泄漏、目标遗漏与说话人交换等归因错误。CoReSep提出直接由预训练语音基础模型WavLM执行分离，并以"输入组合"机制完全通过输入构造区分任务：SS将混合信号表征复制K份拼接，TSE将注册语音表征与混合表征拼接，单次前向即统一两种任务。在Libri2Mix上，SS的dWER达0.85%/3.6
- **关键技术点**：现有统一模型或在声学分离骨干上外挂说话人选择机制，易受源归因错误影响；或用单流LM逐说话人级联生成，多说话人SS需重复推理、错误累积。预训练语音基础模型（SFM）通常仅被当作特征提取器，其上下文先验未参与分离过程。
- **主要指标**：- Libri2Mix SS dWER：0.85%（Mix-Clean）/3.65%（Mix-Both），较最优基线TF-GridNet（1.10%/4.99%）降低0.25/1.34个百分点 - Libri2Mix TSE dWER：1.22%/3.93%，优于MeanFlow-TSE（1.78%
- **代码**：https://github.com/Toujours777/CoReSep | **Demo**：暂无

---
## [Music-Source-Separation-Training (MSST): A Unified Framework for Training and Evaluating Music Demixing Models](https://arxiv.org/abs/2607.23395)

- **方向**：语音前端 | **子方向**：Separation | **评分**：8/10 | **日期**：—
- **一句话贡献**：音乐源分离(MSS)是从复调混合中恢复单个声音成分的任务，应用广泛。本文提出MSST，一个用于MSS任务的通用开源框架，统一训练、验证和推理流程。框架支持各种模型架构、数据预处理和增强、多种损失函数和评估指标。框架还支持多项提升分离质量的实用技术，如滑动窗口推理+交叉fade、测试时增强、模型集成、LoRA微调。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Toward accurate speaker inventories for online speaker diarization](https://arxiv.org/abs/2610.11278)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Using the enrollment gallery as evidence: affine-invariant score calibration for target speaker tagging](https://arxiv.org/abs/2610.11272)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Investigating the Integration of Spatial Information in Foundation-Model-Based Speaker Diarization](https://arxiv.org/abs/2607.12647)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-07-14
- **一句话贡献**：来自多通道输入的空间信息已被证明可以改善会议处理任务如 diarization 和源分离。同时，基于大规模预训练单通道基础模型（如WavLM）的特征提取的diarization达到了最先进性能。本研究比较了三种将空间特征整合到基础模型diarization系统的方法。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：条件方法在空间信息整合中表现最佳，有效处理重叠语音。
- **代码**：暂无 | **Demo**：暂无

---
## [Dynamic Clustering for Cross-Segment Permutation Alignment in Long Speech Separation](https://arxiv.org/abs/2608.09451)

- **方向**：语音大模型（语音前端） | **子方向**：Separation | **评分**：7/10 | **日期**：2026-08-10
- **一句话贡献**：长语音分离通常采用分段-分离-拼接范式，其挑战在于预测跨段排列。该工作提出免训练的动态聚类方法，使用说话人 embedding 参考池进行跨段排列对齐。方法基于当前段 embedding 与参考池的余弦相似度预测排列，通过保留与现有参考整体余弦相似度最具代表性的说话人 embedding 来更新参考池。作为与现有分离模型兼容的即插即用后处理模块，在密集和稀疏长语音场景中优于现有方法，尤其在具有扩展
- **关键技术点**：长语音分离中，录音被分割为短段独立处理，然后拼接。跨段排列对齐（segment 1 的说话人 A 对应 segment 2 的哪个输出）是关键挑战，尤其在稀疏场景中说话人可能长时间不出现。
- **主要指标**：- 优于现有跨段排列对齐方法 - 在稀疏场景中优势更显著 - 对说话人数估计误差鲁棒
- **代码**：暂无 | **Demo**：暂无

---
## [Singer-Informed Vocal Source Separation for Multi-Singer Music Mixtures](https://arxiv.org/abs/2608.14516)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-08-17
- **一句话贡献**：现有音乐源分离系统通常提取单一歌声轨道，无法区分多歌手混合中的不同歌手。本文提出一种歌手感知的歌声源分离框架，利用目标歌手的短时长注册录音提取歌手嵌入向量，通过特征拼接或特征线性调制（FiLM）条件化分离模型，使其聚焦目标歌手并抑制干扰。基于DAMP-VSEP数据集构建了含质量过滤和非重叠注册段的二重唱数据集。实验表明：在二重唱场景下，基线方法的target-singer SI-SDR仅为0.33
- **关键技术点**：传统音乐源分离系统（如Open-Unmix、Demucs、Spleeter）将混合信号中的所有人声视为单一源，提取的是"所有歌声之和"而非特定歌手。在多歌手场景（如二重唱）中，歌声在时频域高度重叠，传统模型无法区分不同歌手。语音领域的说话人提取（如SpeakerBeam、VoiceFilter、SpEx+）已证明注册音频引导分离的有效性，但将其迁移到歌声面临两大挑战：一是缺乏含干净人声和多歌手混合的标注数据集；二是歌声在音高、音色和表达方式上的变化远大于语音，使条件化过程更加困难。
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/jocelynxu01/singer-separation-paper | **Demo**：暂无

---
## [Target Speaker Identification: A Low-Latency Streaming Pipeline](https://arxiv.org/abs/2608.17972)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-08-19
- **一句话贡献**：本文面向助听器中目标说话人识别的极低延迟需求（听者能感知低至 10 ms 的处理延迟），提出一套由开源预训练模型构建的实时流式识别流水线。系统采用两阶段方案：先由流式说话人分割（Diart）对音频按说话人切分，再用说话人验证模型（Pyannote）与预先注册的目标说话人段比对，判断其是否活跃。在 This American Life 博客数据集 17 个 episode 上，以 100 ms 二进
- **关键技术点**：助听器用户在多人说话与背景噪声场景下放大语音质量下降，近半数用户对噪声环境表现不满；便携麦克风方案需额外配件且成本高。现有在线说话人分割系统延迟达 500–1000 ms，低于助听器播放路径亚 10 ms 的延迟要求。作者因此提出"信号式"方案：把识别结果作为音频播放路径之外的控制信号，只决定放大算法在说话人切换时的自适应速度，而不增加听者感知延迟。
- **主要指标**：- 系统级（阈值 0.70）：accuracy 中位 0.93（均值 0.91）、precision 中位 0.91、recall 中位 0.56、F1 中位 0.68、specificity 中位 0.99 - 系统级（阈值 0.75）：accuracy 中位 0.91（均值 0.90）、prec
- **代码**：暂无 | **Demo**：暂无

---
## [Neural Multichannel Distant Speaker Diarization and Source Separation with Beta Speaker Activity Prior](https://arxiv.org/abs/2608.28661)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-08-21
- **一句话贡献**：远场说话人日志在混响、噪声、说话人数目动态变化与重叠语音等条件下仍是极具挑战的问题。本文面向模型驱动方法 neural FCASA，提出贝叶斯日志模型：为说话人活动引入 Beta 先验，推导出可视为"带正则的连续活动度得分"的变分下界目标函数，替代原始交叉熵损失训练日志模型。在 AMI 数据集上，该方法相较基线实现 DER 绝对下降至少 3%（相对 16%）、JER 绝对下降至少 4%（相对 20
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- DER：较基线绝对下降至少 3%，相对降低 16% - JER：较基线绝对下降至少 4%，相对降低 20%
- **代码**：暂无 | **Demo**：暂无

---
## [REDnet: Recursive Encoder and Decoder for Speech Separation under Unknown Number of Speakers and Variable Number of Microphones](https://arxiv.org/abs/2608.24659)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-08-26
- **一句话贡献**：实际麦克风阵列场景中说话人数量与麦克风数量往往事先未知。REDnet 采用递归编码器和解码器结构，摆脱了对固定说话人数与固定通道数的依赖，同时解决"说话人数量未知"与"麦克风数量可变"两大问题，在多个公开数据集上实现领先性能。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Neural Multichannel Distant Speaker Diarization With Heavy-tailed Source Separation Model](https://arxiv.org/abs/2609.12154)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-09-10
- **一句话贡献**：远场说话人日志因声学环境复杂、说话人数可变和语音重叠而颇具挑战。模型驱动方法利用多通道录音中的语音源特征来辅助日志。本文对联合学习盲源分离与说话人日志的神经模型（neural FCASA）进行了重尾化推广。原始源分离模型采用高斯分布建模方差，本文将其替换为两类重尾分布：峰度大于高斯的正态均值（Leptokurtic Generalized Gaussian，GG）分布和 Student's t 分
- **关键技术点**：远场说话人日志面临语音重叠、噪声混响、说话人数可变等挑战。数据驱动方向做大增强与EEND/LLM；模型驱动方向引入DOA、ITD和波束形成等多通道物理特征。neural FCASA将源分离模型与日志联合训练，但延续高斯方差建模。已知重尾分离模型对噪声、动态范围、混响等困难场景更鲁棒，且真实会议重叠率动态范围更大、重尾性更强，因此用重尾分布替换高斯分布有望提升日志性能。
- **主要指标**：- AMI评测集：Student's t ν=0.1最优，Forgiving DER 11.24%（JER 10.78%，基线14.48/13.50）、Fair 12.53%（基线15.73）、Full 16.01%（基线18.73）、Overlap 20.03%（基线24.11），相对改善10-1
- **代码**：https://github.com/alephpi/neural-fcasa（baseline代码，本文复现所用） | **Demo**：暂无

---
## [Real-Time Music Source Separation on a Low-Power Audio DSP](https://arxiv.org/abs/2609.12201)

- **方向**：语音前端（实时源分离） | **子方向**：Separation | **评分**：7/10 | **日期**：2026-09-10
- **一句话贡献**：针对实时音乐源分离虽在桌面 CPU/GPU 上验证却无法跑在目标嵌入式音频芯片上的问题，本文以 Analog Devices SHARC-FX 音频 DSP（1 GHz、512 kB L1、2 MB L2、实测 2.07 GMAC/s）为约束，证明现有系统无一满足内存与算力双约束，并构建首个真正可部署的实时分离器。核心发现：分块补零卷积训练会使流式逐帧推理约 2 秒内崩溃为静音，改为连续卷积上下文
- **关键技术点**：实时音乐源分离通常在桌面硬件上报告"3.9 ms on RTX 3080Ti"之类的耗时，这一指标无法迁移到助听器、耳内监听或现场音频处理器所用的低功耗 DSP——固定 MAC 速率、硬性逐帧时限、数 MB 片内 SRAM 构成了完全不同的约束。内存约束淘汰了 TasNet/X-UMX 一族（16–51M 参数，超 L2 预算 8.0–25.5 倍）；逐帧算力约束淘汰 RT-STT（需 11.39 GMAC/s，为器件实测容量的 5.5 倍）。权重利用率 ρ 跨两个半数量级（1x 到 345x），参数量完全无法预测每帧成本。
- **主要指标**：- 全频带部署模型：4.70 dB cSDR / 4.70 dB uSDR，21.9M MAC/帧 - 片上实测：10.43 ms/帧（11.6 ms 帧间隔的 90%），L2 占用 1963/2040 kB、L1 447/512 kB - F=192 裁剪变体：牺牲 0.36 dB 换 77% 算
- **代码**：暂无 | **Demo**：暂无

---
## [Location-based Training with Complementary Folded Linear Orderings for Multichannel Speech Separation](https://arxiv.org/abs/2609.12629)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-09-11
- **一句话贡献**：位置训练（LBT）通过对网络输出施加确定性的空间排序，有效解决了多通道语音分离中的输出排列（permutation）问题。对于平面麦克风阵列，LBT 通常采用覆盖全空间范围的圆形方位角排序，但这种环形拓扑在其连线点（0°/360°边界）处存在不连续性，增大了学习难度并限制了空间线索的有效利用。本文研究了该局限性，提出基于折叠线性排序的位置训练（LBT-FLOs），将圆形方位角折叠为受控的线性排序。
- **关键技术点**：多通道语音分离需要借助麦克风阵列的空间线索确定分离输出的排列顺序。基于位置训练（LBT）按声源方位角或距离确定输出排列，优于 PIT 方法。但对平面阵列采用覆盖全 360° 的圆形排序时，0°/360° 边界处的环绕不连续会造成排序突变，迫使网络将部分容量用于学习这一人为拓扑，限制了分离性能。
- **主要指标**：- 评价指标为 SI-SDR 与 ESTOI。在 PET-3 与 URA-4+ 阵列、T60=0.65s 混响条件下：CLBT-FLOs 在 oracle 方位角（Δφ=0°）引导下较 LBT-CO 与各单个 LBT-FLO 获得一致改进，增益虽小但稳定；配对 Wilcoxon 符号秩检验效应量 r
- **代码**：暂无 | **Demo**：https://aspire.ugent.be/demos/IWAENC2026KY/

---
## [Beyond the Stability–Plasticity Frontier in Streaming Target Speaker Extraction](https://arxiv.org/abs/2609.20463)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：流式目标说话人提取需在目标静默、被掩蔽或声学漂移时维持"提取谁"的状态，而手工 EMA/门控更新规则被困在稳定性–可塑性权衡前沿。本文冻结 2.9M 分离 Backbone 与 0.26M 说话人编码器，仅对 41k 参数的锚定快权重（AFW）记忆经闭环元训练，让更新器直面自身污染证据。AFW 在严重注册失配下达 10.9 dB SI-SNRi，较最佳启发式提升 3.0 dB，同时 30 秒静默后
- **关键技术点**：流式 TSE 的说话人状态需在目标缺席时保持身份、在注册–混听失配时适应，两者互斥。在 22 种自适应启发式配置（含 oracle VAD 门控）上的系统测量表明该权衡构成前沿：即使完美目标活动检测也无法同时解决两轴——活动不等于身份，失配时残差仍会写入干扰者证据。
- **主要指标**：- 严重失配 SI-SNRi：AFW 10.9 dB vs 最佳启发式 7.9 dB（+3.0 dB）、GRU 10.5 dB - 30s 缺席后恢复：AFW 6.2、GRU 7.3、静态 7.1 dB（差距 ≤0.9） - 说话人混淆率 4–5%（启发式 15–31%）；16s 缺席抑制 17.2
- **代码**：https://github.com/ym2976/anchor-fast-weight | **Demo**：暂无

---
## [Dialogue-Based Streaming Audio-Visual Target Speaker Extraction with Predictive Dialogue Information](https://arxiv.org/abs/2609.30774)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-09-28
- **一句话贡献**：面向面对面实时对话场景，系统需在自然停顿、轮换与 backchannel 中持续追踪目标说话人，同时抑制对话伙伴与无关第三方插话。本文构建了首个基于完整双人类对话并叠加独立第三方干扰的在线流式音视频目标说话人提取（AV-TSE）基准，保留真实轮换结构而非模拟拼接。并提出基于语音大模型的目标说话人语音活动预测模块 TS-VAP，从重叠混合的语义、声学与面部线索中预测目标与对话伙伴的未来活动，作为预测
- **关键技术点**：现有 AV-TSE 多在完全重叠或人工模拟稀疏重叠混合上评测，缺乏真实对话的轮换结构；流式模型不可见未来帧，目标在轮次边界沉默处歧义最大。传统语音活动投影（VAP）仅在干净单通道训练，靠停顿与韵律预测，未利用决定轮换的语言知识（提问预示回答、句满即交接）。
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：https://jjjjiaozi.github.io/TS-VAP/

---
## [Geometry-Conditioned Target Speaker Extraction based on spatial features incorporating acoustic propagation principles](https://arxiv.org/abs/2610.29778)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：针对几何条件化空间选择非线性滤波（GCSSF）目标说话人提取中位置编码（MPE）只给抽象正弦嵌入、不含声学传播物理的问题，提出用两类显式空间特征做阵列几何条件化：捕获麦克风间相位差的波束转向矢量（TSV），以及表征各时频bin目标存在性的GCC-PHAT空间掩码，经Conv1d编码器与FiLM层注入GCSSF分支。在随机阵列训练、随机与圆阵评测下，GCSSF-TSV取得SI-SDR 9.43 dB
- **关键技术点**：基于空间线索的目标说话人提取依赖训练时固定的阵列几何；GCSSF用MPE将目标DOA与麦克风坐标映射为抽象高维正弦嵌入，未显式编码声学传播关系，网络需隐式学习相位差、DOA与几何间的物理联系，限制了跨几何提取性能。
- **主要指标**：（随机阵列，GCSSF-TSV vs GCSSF-MPE vs SSF vs 未处理）： - SI-SDR：9.43 ± 3.96 dB vs 7.77 vs 6.78 vs 2.21 dB - PESQ：2.27 ± 0.55 vs 1.96 vs 1.79 vs 1.27；ESTOI：0.75 
- **代码**：暂无 | **Demo**：暂无

---
## [NeuroCodec: EEG-Guided Latent-Domain Generative Model for High-Fidelity Target Speaker Extraction](https://arxiv.org/abs/2610.29815)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：助听设备场景需用EEG解码听觉注意力以引导目标说话人提取（TSE），但现有方法均为时频掩码判别式模型，重叠区保真度低且带宽止步8-14.7kHz。本文提出NeuroCodec：首个冻结DAC神经音频编解码器潜空间内预测目标语音潜变量的生成式EEG引导TSE框架，以图卷积建模EEG空间依赖、注意力与Mamba实现跨模态融合。SI设置下在Cocktail Party与KUL均超SOTA（KUL STO
- **关键技术点**：现有BISS/NeuroHeed/M3ANet等神经引导TSE依赖混合域判别式掩码，掩码失准残留干扰致说话人泄漏，8/14.7kHz窄带输出音色发闷；生成式增强需大量数据与算力，与配对数据稀缺、助听低延迟需求冲突。
- **主要指标**：- Cocktail Party（SI、8kHz统一评）：STOI 0.8273、PESQ 2.31，较最强基线M3ANet分别+0.0153、+0.08，ESTOI 0.721略低于其0.725 - KUL（SI）：STOI 0.868/ESTOI 0.754/PESQ 2.562，较NeuroS
- **代码**：暂无 | **Demo**：暂无

---
## [MG-REPA: Multi-Granularity Representation Alignment for Generative Target Speaker Extraction](https://arxiv.org/abs/2610.32161)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-10-26
- **一句话贡献**：生成式目标说话人提取（TSE）感知质量高，但MeanFlow-TSE等一步模型仍需约2000 epochs才收敛；现有语音域REPA仅在帧级或话语级单一粒度对齐。本文提出MG-REPA：在DiT中间层并联双分支，帧级用时间归一化（TN）后的WavLM特征对齐、话语级用CAM++说话人嵌入对齐。Libri2Mix上用3.0×/2.1×更少的epoch达到基线OVRL/PESQ水平，750 epoch
- **关键技术点**：判别式TSE保真但易生伪影、泛化差；扩散/流式TSE将推理压至一步却训练收敛极慢。已有语音REPA（A-DMA、ImmersiveTTS、AG-REPA）即便多教师仍仅单一粒度对齐，另一粒度无监督。
- **主要指标**：- Clean 750e：PESQ 3.29、SI-SDR 18.88 dB、ESTOI 0.93，均超2000e的MeanFlow-TSE（3.26/18.80/0.93） - Noisy 750e：PESQ 2.22、OVRL 3.20、DNSMOS 3.60，OVRL/DNSMOS较基线+0.
- **代码**：https://github.com/rlaehghks5/MG-REPA | **Demo**：暂无

---
## [S2SND-v2: Unified Online and Offline Speaker Diarization with Speaker-Adapted w2v-BERT 2.0](https://arxiv.org/abs/2610.34707)

- **方向**：语音大模型 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：现有说话人日志系统多只面向离线或在线单一场景，S2SND 虽用检测解码器与表示解码器统一两种模式，但 ResNet 前端声学表征偏弱，且表示解码器的活动查询仍混入重叠帧，未知说话人训练也与在线滑窗条件不匹配。本文提出 S2SND-v2：引入经说话人验证任务适配的 w2v-BERT 2.0 前端，保留层适配器与多尺度特征聚合而去除句级池化，以维持帧级时间分辨率，并系统比较全量、剪枝前、剪枝后三条前端
- **关键技术点**：级联式与端到端日志系统长期割裂在线/离线设计，S2SND 以嵌入作查询、活动作引导实现互促，但其性能受限于前端表征质量与重叠、未知说话人条件下的嵌入提取。原方法仅在嵌入筛选阶段考虑非重叠时长，抽取阶段仍受重叠污染；随机掩码训练也无法模拟滑窗中说话人晚到的情况。
- **主要指标**：- 全量 w2v-BERT 前端：在线 14.74%、离线 12.15% - 剪枝前路线：在线 15.26%、离线 12.70%；剪枝后路线：15.30%、12.61% - 加重叠掩码：在线 14.75%、离线 12.23%；再加晚到说话人训练：在线 14.52%、离线 12.03% - 重训 S2
- **代码**：暂无 | **Demo**：暂无

---
## [Tap2Listen: Instant Target Switching for Streaming Audio-Visual Speaker Extraction](https://arxiv.org/abs/2610.36643)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-10-28
- **一句话贡献**：流式音视频目标说话人提取（AV-TSE）现有系统在整个片段内固定目标说话人，而对话场景需要频繁且即时地切换目标，点击不同人脸应立刻只输出对应说话人。本文提出Tap2Listen：目标无关的因果音频编码器仅处理混合音频并维护共享缓存，选定人脸的视觉线索只条件化解码器，一次切换仅需0.12 ms缓存重投影即立即生效。在LRS3-2mix上SI-SNRi由基线8.85提升至9.68 dB，切换至已知人脸
- **关键技术点**：现有流式AV-TSE系统中音频与视觉信息在全链路深度耦合，且递归、自回归或说话人跟踪状态会累积目标相关记忆，切换目标后旧说话人信息残留、需等待状态衰减，无法实现即时切换；交互式目标切换此前几乎未被研究和评测。
- **主要指标**：- SI-SNRi：9.68 dB，超AV-SkiM基线8.85 dB（+0.83 dB，参数量同为8.1 M） - SNRi / PESQi / STOIi：10.05 dB / 0.71 / 0.20，基线9.16 dB / 0.52 / 0.19 - 切换恢复：切至已知脸首个200 ms窗口即
- **代码**：暂无 | **Demo**：暂无

---
## [Sequence-to-Sequence Refinement for EEND-VC Diarization with a Shared Encoder](https://arxiv.org/abs/2611.02709)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-11-03
- **一句话贡献**：EEND-VC（如DiariZen）将局部分割与全局说话人聚类分离优化，导致局部活动检测准确但录音级说话人身份混淆（SC）依然存在。本文提出共享编码器S2S精修：不引入独立声学编码器，而是直接复用DiariZen的SSL（WavLM/剪枝w2v-BERT 2.0）表征，配合说话人条件化解码器与先验约束推理，对身份和重叠人数进行保守修正。在8个数据集（1209条录音）上，冻结特征精修将宏平均DER从
- **关键技术点**：EEND-VC中局部分割与全局说话人分配被分开优化，正确的局部活动和说话人数仍可能得到错误的录音级身份；已有后处理要么改动活动要么需另配独立声学编码器，造成重复编码开销。
- **主要指标**：- 宏DER：WavLM 12.95%→12.40%；w2v-BERT 2.0 12.35%→12.08%；联合系统11.90%（最优） - SC分量：冻结精修相对下降17.4%与14.6%；联合系统内2.99→2.57（相对13.9%） - 高重叠NSF：18.50%→16.54%；四套会议数据全
- **代码**：暂无（依赖NSD-MS2S开源库） | **Demo**：暂无

---
## [Spatially-Guided Speaker Extraction Based on Relative Position Cues](https://arxiv.org/abs/2611.01757)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-11-03
- **一句话贡献**：针对多通道目标说话人提取（TSE）依赖注册语音或显式DOA先验、在混响与动态场景下不稳健的问题，本文提出RPC（相对位置线索）：用说话人之间的离散相对空间关系（左/右、近/远）编码目标身份，无需DOA/RTF估计与注册音频。该框架与骨干无关，分别集成进U-Net提取模型与SpatialNet。实验显示4麦SpatialNet-RPC达14.2dB SI-SDR（超过盲分离基线SpatialNet的
- **关键技术点**：现有TSE的条件信号要么需要目标干净语音（可能缺失或与环境失配），要么依赖精确DOA/RTF估计（混响、噪声、动态下不可靠）；区域/扇区式线索仍以麦克风阵列为参照、需要绝对角度，且无法区分同处一个预定义区域的两个说话人。
- **主要指标**：- 4麦两说话人SI-SDR：SpatialNet RPC 14.20 dB、U-Net RPC 11.02 dB（STOI最高0.911） - 3说话人4麦：SpatialNet RPC 6.70 dB，超oracle MVDR（5.70 dB） - 关键对比：SpatialNet提取版比其分离版
- **代码**：暂无 | **Demo**：https://aviad3189.github.io/RPC-extraction/

---
## [GTCRN-SS: Lightweight Causal Speech Separation with Residual Allocation and Reconstruction Refinement](https://arxiv.org/abs/2611.09358)

- **方向**：语音前端（语音分离） | **子方向**：Separation | **评分**：7/10 | **日期**：2026-11-09
- **一句话贡献**：面向噪声环境下低算力因果语音分离的两难：既要在不访问未来帧的前提下保留说话人历史，又要把混杂的语音/噪声/不确定能量分配到固定输出集。作者把 GTCRN 单输出增强骨干改造为两阶段时频分离器 GTCRN-SS，引入带残余汇聚的复数掩码头(GCM-RS)、重建条件精修和帧对齐低秩跨执行桥(CE Bridge)。在带噪 8-kHz Libri2Mix 上以 0.9 M 参数、6.1 G MACs 取得
- **关键技术点**：主流分离网络(TF-GridNet、DPRNN)依赖双向或整句上下文；SkiM、TFACM 虽因果但用记忆 LSTM 缓存块间状态，参数与计算仍偏重。同时复数相位敏感重建要在语音、噪声与不确定混合能量之间做输出分配。
- **主要指标**：- SDRi：10.1 dB；SI-SNRi：9.5 dB - 复杂度：0.9 M 参数、1 s 输入 6.1 G MACs（对比表中最低） - 对比 TFACM-Small：SI-SNRi 高 0.2 dB 且 MACs 仅 6.1 G vs 19.4 G；8 s 输入 CPU 4888.4 vs
- **代码**：暂无 | **Demo**：暂无

---
## [AISHELL8-FISHEYE: A Fisheye Audio-Visual Dataset for Target Speaker Extraction with Distortion-Aware Baselines](https://arxiv.org/abs/2611.09368)

- **方向**：语音前端（视听目标说话人提取 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-11-09
- **一句话贡献**：鱼眼相机视场宽，是机器人与可穿戴设备的首选，但其径向畸变会破坏唇部几何，使视听目标说话人提取（AVTSE）的常规视觉表征难以迁移。本文发布 AISHELL8-FISHEYE：47.03 小时、94 名母语普通话说话人的自发独白语料，同步配对鱼眼与普通相机视频，采用无交叉划分说话人并以 −10~10 dB 信干比合成双说话人混合，支持可复现评测。基线将预训练唇读编码器与从鱼眼头姿估计迁移的失真感知（
- **关键技术点**：既有 AVTSE 几乎全部基于普通视角视频，缺少带干净参考且畸变可控的同步视听数据；鱼眼图像的径向畸变随位置变化，常规唇读特征的 ROI 对齐与时序一致性受破坏，现有研究既无评测协议也无法在相同声学输入下对比视觉采集条件。
- **主要指标**：- 鱼眼最优配置 SI-SDRi：11.84 dB（STOI 0.81、PESQ 2.96），同配置去 DA 为 10.47 dB，DA 增益 +1.37 dB - 普通相机基线 SI-SDRi：19.33 dB（STOI 0.90、PESQ 3.41），鱼眼最优仍落后 7.49 dB - 冻结唇编
- **代码**：https://huggingface.co/datasets/phot0nqqq/AISHELL8-FISHEYE | **Demo**：https://e181d4.github.io/AISHELL8-FISHEYE/

---
## [MOUSSE: Multilingual Overlapped Speech Separation with Predictive Uncertainty Estimation](https://arxiv.org/abs/2611.19706)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-11-15
- **一句话贡献**：本文针对多语言重叠语音分离被忽视且现有分离模型对帧级不确定性无感知的问题，首先构建英-韩双语分离基准 MuSSeD（37800 条混合、514 个说话人、2–4 人、0%–100% 重叠率），再提出 MOUSSE：一个基于 flow matching 的分离框架，引入边界感知训练加权与帧级预测不确定性（置换不变的 Gaussian NLL），并在采样时用预测尺度自适应调节 classifier-f
- **关键技术点**：现有分离系统几乎都在单语（英语）、固定说话人数下训练评测；跨语言的音系与语调差异使"语言身份解耦"与"个体说话人恢复"同时成立更困难。同时判别式模型一次前向只给出一组源估计，无法对不确定的时频区域迭代修正；标准 CFG 对整条序列用统一引导强度，忽视了不同帧上说话人活动与重叠程度的差异。
- **主要指标**：- SI-SDRi：13.18 dB（最强基线 SR-CorrNet 11.60 dB，提升 1.58 dB） - SDRi：13.20 dB；ESTOIi：0.175（基线范围 -0.072～0.092） - 消融：去边界加权 12.10 dB、去 NLL+固定引导 11.93 dB、仅 PIT 
- **代码**：https://github.com/SHIM-SUYEON/MouSSe | **Demo**：数据集 https://huggingface.co/datasets/syshim/MuSSeD-EnKo

---
## [eDIAR: Training-Free Open-Speaker Streaming Diarization for Long Meetings and Large Archives via e-means](https://arxiv.org/abs/2611.18529)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-11-16
- **一句话贡献**：固定槽位的神经日志模型（Streaming Sortformer、Nemotron-3）能流式运行且身份稳定，但说话人数上限被槽位数卡死；传统聚类管线无上限，却在线漂移、无法修复早期错误决策。本文提出 eDIAR：完全不重训，槽头负责活动与重叠判定，仅当所有槽位都被用满后才用官方 e-means 对槽内嵌入做容量感知拆分，配合 90 秒有界窗口重聚类与槽锚定 ID。该方法把 Nemotron-3 
- **关键技术点**：端到端固定槽位日志模型按到场顺序排列输出通道、经说话人缓存流式运行，四槽模型永远输不出第五个人；聚类管线只靠短而嘈杂的嵌入决定身份，在线版会锁死早期错误。两类弱点分别被"人多"和"会久"触发，而真实会议两者兼有，需要同时具备槽头的身份稳定性与聚类的无限说话人容量。
- **主要指标**：- 非流式 DER：VoxConverse 4.5%、LibriSpeech 8.6%，说话人计数准确率 SCA 达 88.9%，均为全场最优 - 流式 1.04s LibriSpeech DER 16.4% vs Streaming Sortformer 41.4%；20 人规模把 Nemotro
- **代码**：暂无 | **Demo**：https://kyudan1.github.io/eDIAR/

---
## [Clustering-Free End-to-End Spoof Diarization with Encoder-Decoder Attractors](https://arxiv.org/abs/2611.37187)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-11-30
- **一句话贡献**：针对部分伪造检测长期依赖帧级聚类与oracle类别数的问题，本文提出首个免聚类端到端伪造话语分割框架E2E-SD，将任务重构为可变基数时序集合预测。系统以WavLM特征加gMLP后端生成帧嵌入，由编码器-解码器吸引子头直接解出各伪造类吸引子与存在概率，经匈牙利匹配端到端训练。PartialSpoof上JER_spoof达16.01±0.95%，较此前最优24.38%相对提升34.3%，句级utt-
- **关键技术点**：主流spoof diarization沿用3C流水线（帧嵌入、聚类、类别对齐），需事后聚类且依赖oracle K，定位与检测目标难以联合优化；已有吸引子方案仍建立在AHC聚类与片段合并之上，类数估计与对齐不稳定。
- **主要指标**：- JER_spoof：16.01±0.95%（WavLM-L），较最强吸引子+AHC基线24.38%相对下降34.3%，也优于3C基线28.05% - JI_bona：7.77±0.68%；Unknown攻击JER：22.33±1.77%；K-accuracy：88.44±1.65% - utt-
- **代码**：暂无 | **Demo**：暂无

---
## [Hierarchical Permutation Consistency Learning for Self-Conditioned End-to-End Speaker Diarization](https://arxiv.org/abs/2611.37193)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-11-30
- **一句话贡献**：带自条件（SC）的端到端神经网络日志（EEND）逐层把中间预测回注下一层输入，但各层独立做 PIT 会解出互相冲突的说话人排列，形成层间排列不一致（HPI），排列噪声沿 SC 通路传播并破坏逐层精炼。本文提出分层排列一致性学习目标：GW-PIT 以单一全局排列约束所有层，CI-PIT 用高斯核加权邻层代价矩阵后由匈牙利算法解出目标层排列，在 LW-PIT 与 GW-PIT 之间连续插值。在 CAL
- **关键技术点**：SC-EEND 沿用逐层独立 PIT，相邻层对同一通话可能给出不同说话人编号，回注信号因此携带互相矛盾的排列信息，使自条件收益几乎消失；现有工作未把层间排列一致性作为显式优化目标。
- **主要指标**：- 2 说话人 DER：7.52%（CI-PIT, σ=1），基线 LW-PIT 8.30%，降 0.78 点，FA 由 3.65% 降至 2.59% - 3 说话人 DER：12.52% 对 13.04%，而 GW-PIT 恶化至 13.66% - 一致性诊断：LW-PIT 层 1 与层 8 的 
- **代码**：暂无 | **Demo**：暂无

---
## [Semantic Sound Separation with Latent Mixture Invariant Training](https://arxiv.org/abs/2611.37874)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-11-30
- **一句话贡献**：针对无监督声源分离中MixIT缺乏语义约束、易过分割的问题，本文提出latent MixIT：将MixIT目标从波形域扩展到冻结CLAP嵌入空间，仅用混合信号监督即可学到每个分离槽位的源级语义嵌入，推理时无需文本提示。方法以槽位编码器、Transformer潜解码器与TasNet/Locoformer分离器联合优化（SI-SDR加嵌入级l2损失）。在FUSS测试集上，联合训练使Locoformer
- **关键技术点**：波形域MixIT虽可用混合信号自监督训练分离器，但对"分离出的声音是什么"无语义感知，导致严重过分割；已有语义引导方案多依赖文本提示，且无法直接给出源级嵌入供检索使用。
- **主要指标**：- 分离SI-SDR（2-4源）：Locoformer联合训练16.0 dB、TasNet 12.9 dB，较纯Audio MixIT分别+0.7/+2.2 dB；单源场景+7.6/+3.1 dB - 过分割比例：Locoformer 0.53→0.34，TasNet 0.69→0.63；等分割比例
- **代码**：暂无 | **Demo**：暂无

---
## [When Metric Becomes Target: Real-World Target Speaker Extraction with Pseudo-Label Self-Training](https://arxiv.org/abs/2612.03370)

- **方向**：语音前端（目标说话人提取） | **子方向**：Separation | **评分**：7/10 | **日期**：2026-12-03
- **一句话贡献**：针对真实录音上目标说话人提取缺乏真配对数据、仿真训练泛化差的问题，CyberAgent为REAL-TSE Challenge提出在线与离线两套CARTSE系统。系统保持官方BSRNN基线架构几乎不变，全部投入训练配方：大规模仿真预训练、四个真实会议语料上的三轮迭代伪标签生成与过滤、以及把评测模型嵌入损失的多阶段微调。EVAL集上在线系统OVRL从基线1.67升至3.44、TER从0.805降至0.
- **关键技术点**：仿真数据训练的TSE模型在真实录音上性能急剧退化：真配对数据难获取，噪声、混响、注册语音与混合信号的设备差异均不匹配。在挑战赛条件下改架构收益有限，真正瓶颈在训练数据来源与优化目标的构造。
- **主要指标**：- 在线EVAL：OVRL 3.44、TER 0.699、SIM 0.504、VAD-F1 0.848、P808 3.07（TF-Map基线OVRL 1.67、TER 0.805） - 离线EVAL：OVRL 3.36、TER 0.651、SIM 0.544、F1 0.857、P808 3.14（基
- **代码**：暂无 | **Demo**：暂无

---
## [ChainSep: Iterative Sound Separation by Leveraging Aggregated Acoustic Information](https://arxiv.org/abs/2612.06959)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-12-07
- **一句话贡献**：ChainSep针对文本查询式通用声源分离中现有方法（AudioSep、CLAPSep等）对每个事件独立恢复、浪费已分离事件声学上下文的问题，受人类听觉"先易后难"解析方式启发，先用预训练CED检测器定出分离顺序，再逐条迭代分离，并把已分离波形聚合成audio pool嵌入作为后续步骤的第三查询条件。在AudioSet与VGGSound上，2声源混合达SDRi 10.32 dB/SI-SDRi 9
- **关键技术点**：现有文本查询分离框架每一步只看混合音频与文本查询，各目标独立恢复，此前已分离出的事件信息完全丢失；多事件重叠时缺乏相互约束，难以判定重叠成分归属，声源数增多时性能退化明显。
- **主要指标**：- AudioSet 2声源：SDRi 10.320 dB / SI-SDRi 9.359 dB，较最强基线CLAPSep（9.773/8.796）提升约0.55/0.56 dB - VGGSound 2声源：SDRi 9.187 dB / SI-SDRi 8.137 dB，较CLAPSep提升约0
- **代码**：https://github.com/asip-cslt/chainsep | **Demo**：暂无

---
## [VESPA: Voice-flexible Ensemble Separation via Pitch-informed Analysis](https://arxiv.org/abs/2612.13907)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-12-10
- **一句话贡献**：针对人声合唱分离中现有分离器对音高与歌手身份"无感知"、且音高条件系统依赖外部轮廓或固定声部数的局限，本文提出 VESPA——一个"先转录、后分离"框架：复用冻结的 voice-flexible 多基频估计器 M0TET 的身份一致 pitch slot，将其预测的 F0 轨迹转为谐波先验，仅用一个 3.6M 参数的时域掩码头引导波形重建，可同时输出每人的音高、活动、音色嵌入与波形。在 jaCap
- **关键技术点**：现有无伴奏合唱分离器对音高与歌手身份无感知，人数增多时性能崩坏；已知的音高条件化方案依赖外部参考音高轮廓与固定声部数，缺少能把歌手身份与分离输出绑定、同时输出音高/活动/音色/波形的统一接口。
- **主要指标**：- jaCappella 平均 SI-SDR：8.9 dB vs TF-GridNet 8.5 dB；分声部 V4/V5 为 4.9/1.9 dB vs 3.0/−0.4 dB - MUSHRA：61.1 vs TF-GridNet 52.6（p=0.007，+8.5 分） - 活跃 slot 人数
- **代码**：https://github.com/Junst/VESPA | **Demo**：https://junst.github.io/VESPA/

---
## [RAESep: Shaping Latent Representations for Language-Queried Target Sound Extraction](https://arxiv.org/abs/2612.30088)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-12-21
- **一句话贡献**：本文研究语言查询目标声抽取，指出现有工作重分隔器设计、轻音频表征选择。作者发现同等架构下，AudioMAE/BEATs/Dasheng等SSL特征虽重构误差更高，抽取效果却显著优于幅值谱，遂提出两阶段框架RAESep：以重构加三个辅助目标（特征蒸馏、描述对齐、辅助抽取）训练约束表征自编码器C-RAE，再冻结并用flow matching分隔器生成目标潜变量。C-RAE以12.5Hz低帧率编码32k
- **关键技术点**：语言查询抽取近年聚焦分隔器（TF掩码或潜空间生成），但表征本身对可抽取性的作用被忽视。幅值谱重构最优却抽取最差，说明重构保真度并非抽取的良好准则，需回答何种表征性质促进抽取及如何显式优化。
- **主要指标**：- AudioCaps SAJ总体：RAESep 3.213 / +CFG 3.359，纯声学AE基线（R0）3.050，FlowSep 2.641，SAM Audio 2.812 - DCASE SAJ总体：RAESep+CFG 3.667，AudioSep 3.456、SAM Audio 3.3
- **代码**：暂无 | **Demo**：https://aisaka0v0.github.io/RAESep_demo/

---
## [Flow-Based Target Speaker Extraction with Positive and Negative Enrollments](https://arxiv.org/abs/2612.45974)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-12-29
- **一句话贡献**：本文研究在正负双注册语音（PN Enrollments）条件下的目标说话人提取：正样本含目标与干扰、负样本不含目标，无需干净单人参考。作者提出首个基于流匹配的一步推理PN-TSE框架，以冻结的Siamese TFGridNet编码融合注册特征，由UDiT流解码器一步生成目标语音，并引入MR-Jitter、DualDSO与DSSS三项机制。在LibriSpeech 3/3混合条件下SI-SNRi达1
- **关键技术点**：现有TSE方法多为判别式，扩散/流匹配等生成式方案在正负注册设定下尚未被探索；PN注册只提供含干扰的噪声录音，注册表征易受污染，且生成式模型推理步数多、对混合比例估计误差敏感。
- **主要指标**：（3/3条件）： - SI-SNRi：10.61 dB（基线8.29 dB）；SNRi：11.37 dB；PESQ：1.78；STOI：0.772；DNSMOS：2.23 - 关键对比：较最强基线（Xu et al., NeurIPS 2025，官方checkpoint）SI-SNRi提升2.32 
- **代码**：暂无 | **Demo**：https://flow-pntse.github.io/

---
## [UniDiar: Joint Diarization of Speakers and Anonymous Sound Events](https://arxiv.org/abs/2612.46179)

- **方向**：语音前端 | **子方向**：Separation | **评分**：7/10 | **日期**：2026-12-29
- **一句话贡献**：本文研究无说话人注册、无预定义事件词表条件下，从单通道会议音频同时追踪说话人与重复性非语音声音事件的联合日志问题。作者提出UniDiar（101.96M参数），将任务形式化为两组可独立排列顺序的匿名活动轨迹，通过共享解码器加类型专属头实现联合预测。在AMI、AliMeeting、AISHELL-4三语料上宏平均说话人DER为13.30%，DESED音频DER为38.31%；合成混合数据上说话人DE
- **关键技术点**：说话人日志与声音事件检测长期割裂，前者忽略非语音声学内容，后者把全部语音归为单一标签；已有统一方案（如T-UAED）依赖预定义事件词表与说话人注册，无法回答"某声音发生时谁在说话"。
- **主要指标**：- 宏平均说话人DER：13.30%（优于DiariZen Large的14.13%与EEND-M2F的16.20%） - DESED音频DER：38.31%（优于SPEAR事件query基线43.25%、BEATs重实现82.80%） - 合成混合说话人DER：16.34%；事件DER：28.68
- **代码**：暂无 | **Demo**：暂无

---
