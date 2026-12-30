# ENHANCEMENT FRONTEND（按评分降序）

共 64 篇

## [faster-enhancer.c: A Dependency-Free int8 Runtime for Streaming Speech Enhancement on Commodity CPUs](https://arxiv.org/abs/2607.25350)

- **方向**：语音增强 | **子方向**：Enhancement | **评分**：9/10 | **日期**：2026-07-28
- **一句话贡献**：本文实现faster-enhancer.c，将FastEnhancer-Medium 48kHz模型移植到纯C int8 runtime，无需外部依赖库。通过per-frame激活范围重计算、Winograd卷积、GRU融合等技术，在Apple M2上实现0.069实时因子（3.3倍加速），Galaxy S23+达到0.096。量化损失仅-0.006 PESQ和-0.08dB SNR。
- **关键技术点**：FastEnhancer-Medium 48kHz，6层int8 GEMM tiers，Winograd F(2,3)卷积，fp16跨级状态。
- **主要指标**：Apple M2: RTF 0.069 vs fp32 ONNX 0.230 (3.3x加速)；Galaxy S23+: RTF 0.096。量化损失：PESQ -0.006，SNR -0.08dB。节拍pacing节省49%能量。
- **代码**：https://github.com/kdrkdrkdr/faster-enhancer.c | **Demo**：暂无

---
## [Prototype-Rectified Iterative Self-supervised Manifold Denoising under Severe Acoustic Shift](https://arxiv.org/abs/2608.15037)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：9/10 | **日期**：2026-08-18
- **一句话贡献**：音频-文本基础模型（ATM，如 CLAP）在严重声学噪声下性能骤降，现有 TTA 方法或依赖梯度而放大噪声，或需特权噪声标注。论文提出 PRISM（原型修正迭代自监督流形去噪），一个训练无关、源无关、噪声提示无关的 transductive TTA 框架：基于 Affine Noise Hypothesis 将严重噪声视为潜空间低秩仿射变形，以冻结文本原型为几何锚，用 OPCA、CCVD、逐类平移
- **关键技术点**：三类现有方法均不匹配恶劣声学环境：静态几何对齐（协方差白化、线性探测）将噪声视为刚性整体平移，无法应对每个环境独特的旋转/平移/低秩变形；梯度 TTA（TENT 等）在 <0dB 多音噪声下产生确认偏差，把高置信伪标签反馈回循环等于在噪声底上训练；提示优化（TPT、ContextDA）需推理时不可得的噪声类型特权标注且迭代反传与实时流不兼容。
- **主要指标**：- US8K 准确率：71.71%，较 zero-shot +12.94pp，超 PCA++ +3.83pp、超 oracle ContextDA +9.41pp - -6dB 严重区间：57.45% vs zero-shot 32.69%（+24.76pp） - ESC-50：93.39%，超 T
- **代码**：https://github.com/Ashish-1108/PRISM | **Demo**：暂无

---
## [Schrödinger Bridge Mamba for One-Step Speech Enhancement](https://arxiv.org/abs/2510.16834)

- **方向**：语音大模型 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2025-10-19
- **一句话贡献**：本文提出Schrödinger Bridge Mamba（SBM），一种新型高效语音增强模型，整合了Schrödinger Bridge（SB）训练范式和Mamba架构。实验证明SBM在联合去噪和去混响任务上仅用一步推理就优于强生成式和判别式方法，多项指标达到最优，同时具有竞争性的实时因子支持流式推理。消融实验表明SB范式在不同架构上一致提升性能，Mamba在SB范式下表现优于Multi-Head
- **关键技术点**：核心为Mamba状态空间模型结合Schrödinger Bridge训练范式。
- **主要指标**：联合去噪和去混响任务上多项指标达到最优，实时因子具有竞争力。
- **代码**：暂无 | **Demo**：https://sbmse.github.io

---
## [Absorbing Discrete Diffusion for Speech Enhancement](https://arxiv.org/abs/2602.22417)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-02-26
- **一句话贡献**：本文提出ADDSE，使用吸收离散扩散(ADD)进行语音增强，通过建模干净语音码给定噪声语音码的条件分布。方法利用神经音频 codec 的表达潜在空间和扩散模型的非自回归采样过程。为高效建模RVQ码的分层结构，提出RQDiT，结合RQ-Transformer和扩散Transformer技术。在两个数据集上的非侵入式客观指标表现具有竞争力，尤其在低信噪比和少采样步数条件下。
- **关键技术点**：使用神经音频 codec (NAC)将干净和噪声语音编码为离散码(RVQ，4个codebook，K=1024)，RQDiT进行非自回归建模。RQDiT包含沿帧维度的Frame-DiT和沿深度维度的Depth-DiT。
- **主要指标**：ADDSE在低SNR和少采样步数下表现竞争力。在Libri-TUT和Clarity-FSD50K上进行评估，对比Conv-TasNet、BSRNN、SGMSE+、EDM-SE等基线。
- **代码**：暂无 | **Demo**：暂无

---
## [AmbiDrop: Ambisonics-Based Array-Agnostic Neural Speech Enhancement](https://arxiv.org/abs/2607.00548)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-07-01
- **一句话贡献**：多通道深度神经网络(DNNs)显著提升了语音增强性能，但通常受限于固定麦克风阵列几何，导致在不可见或不规则配置上泛化差。现有阵列无关方法依赖高复杂度架构或大规模多样化数据集，仍难以泛化到分布外布局。本文深入分析AmbiDrop方法，通过球面谐波域处理实现任意麦克风阵列配置的泛化。
- **关键技术点**：基于Ambisonics的阵列无关神经语音增强，通过球面谐波域处理实现泛化。
- **主要指标**：在不可见阵列配置上表现鲁棒，实现真正的阵列无关语音增强。
- **代码**：暂无 | **Demo**：暂无

---
## [Where Speech Enhancement Hurts Recognition: An Inference Time Polar Projection Diagnosis](https://arxiv.org/abs/2607.11157)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-07-13
- **一句话贡献**：语音增强（SE）可以显著提高感知质量，但增强后的语音并不一定提高自动语音识别（ASR）。现有补救措施（如联合重新训练增强器和解码器或将增强语音与噪声输入插值）可以缓解这种不匹配，但常见解释（如伪影和过度抑制）仍然是定性的，无法定位哪个增强组件损害了识别。本研究提出推理时极坐标投影诊断方法。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：幅度强度是影响ASR的主要因素，最佳强度因识别器而异。wav2vec2.0偏好强校正，Whisper偏好弱校正。
- **代码**：暂无 | **Demo**：暂无

---
## [Towards Array-Invariant Speech Enhancement via Geometry-Aware Dynamic Convolution](https://arxiv.org/abs/2607.18658)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-07-21
- **一句话贡献**：提出Geometry-Aware Dynamic Convolution（Geo-DConv）框架，使固定阵列语音增强模型能够适应任意麦克风阵列几何结构。该方法显式利用麦克风坐标信息。
- **关键技术点**：Geo-DConv = Geometry-Aware Dynamic Kernel Generation + Topology-Aware Coordinate Transformer (TACT)。TACT使用Fourier位置编码和Transformer Encoder建模全局阵列拓扑。
- **主要指标**：- Geometry-Invariant设置：SpatialNet-Geo-DConv达到SI-SDR 4.22dB，OVRL 2.68 - 跨阵列泛化：1/2/5 mic配置均显著优于baseline - CHiME-4无微调：OVRL从1.42提升到2.64-2.73
- **代码**：暂无 | **Demo**：暂无

---
## [AnyBand: Unified Multi-Bandwidth Speech Extension](https://arxiv.org/abs/2608.00572)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-08-04
- **一句话贡献**：带宽扩展（BWE）旨在从窄带输入恢复缺失的高频信息。传统方法针对特定带宽设计，当输入带宽变化时需要重新训练。AnyBand将统一多带宽扩展重新表述为上下文频谱填充问题，使用频率感知Diffusion Transformer（DiT）将观测到的低频段作为频率域prompt，条件化生成高频段。在VCTK数据集上，2kHz输入：LSD 1.248, NISQA 3.125, STOI 0.8214；8k
- **关键技术点**：实际场景中语音信号的带宽可能因采集设备、传输条件等而变化（如2kHz、4kHz、8kHz），传统BWE方法需要为每个带宽训练专门的模型。理想方案应该用一个统一模型处理任意输入带宽，同时支持规则和不规则（如缺失中频段）的频谱填充。
- **主要指标**：- 2kHz输入：LSD 1.248, NISQA 3.125, STOI 0.8214 - 4kHz输入：LSD 1.150, NISQA 3.671, STOI 0.9480 - 8kHz输入：LSD 1.086, NISQA 4.014, STOI 0.9870 - 不规则带宽泛化：在不规则缺
- **代码**：暂无 | **Demo**：暂无

---
## [DroneAudioNet: Noise Suppression for Drone Audition-based Search and Rescue](https://arxiv.org/abs/2608.00875)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-08-04
- **一句话贡献**：无人机搜救中，螺旋桨噪声在混合信号中占主导地位，信噪比低至-10 dB以下，传统语音增强方法效果有限。本文提出DroneAudioNet，将源分离模型重新表述为无人机噪声估计器，引入可学习mask缩放（允许mask幅度>1）和加性复数残差校正项。在公开无人机听觉数据集上，人类语音分类F1分数最大提升10.6%（-20到-10 dB SNR），在域外DREGON数据集上验证了泛化能力。
- **关键技术点**：无人机麦克风在搜救任务中捕捉人类语音时，螺旋桨噪声通常比语音信号高10-20 dB，形成极低SNR的混合信号。传统语音增强方法（如频谱减法、Wiener滤波）和通用源分离模型（如Conv-TasNet）在接近平衡的混合信号上设计，在无人机噪声主导场景下性能严重退化。
- **主要指标**：- 人类语音分类F1分数最大提升10.6%（-20到-10 dB SNR区间） - 在极低SNR（-20 dB）下改善最显著 - 域外泛化：在DREGON数据集（不同无人机硬件和飞行模式）上有效 - 消融实验：可学习mask缩放和残差校正项均贡献显著
- **代码**：暂无 | **Demo**：暂无

---
## [Cloud-Boosted Low-Compute Multi-Channel Speech Enhancement](https://arxiv.org/abs/2608.07423)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-08-07
- **一句话贡献**：低延迟、低计算量的语音增强对可穿戴设备至关重要，但严格计算约束严重限制设备端性能。该工作提出云边协作框架，包含三种技术：(1) 延迟服务器输出作为额外输入，(2) 层特征增强（FiLM 调制）传输中间服务器表示指导边缘推理，(3) 协作多通道 Wiener 滤波（MCWF）融合服务器和边缘估计的加权协方差矩阵。在 DNS-Challenge 模拟数据上，完整框架相比仅边缘基线在标准条件下 SI-S
- **关键技术点**：可穿戴设备实时通信需要低延迟语音增强，但边缘模型容量受限。知识增强（Knowledge Boosting）已被提出，但语音增强性能提升有限，因为非平稳噪声的快速谱变化在通信延迟存在时难以处理。
- **主要指标**：- 标准条件：SI-SDR 5.74 dB（+3.77 vs 基线），PESQ 2.33，STOI 85.48% - 挑战条件：SI-SDR 2.33 dB（+3.49 vs 基线），STOI 73.73% - 延迟敏感性：64ms 最优，96ms 降至 4.39 dB，128ms 降至 4.26 
- **代码**：暂无 | **Demo**：暂无

---
## [HybridSB-MoE: Dual-Domain Schrödinger Bridges with Scene-Adaptive Expert Routing for Speech Enhancement](https://arxiv.org/abs/2608.12715)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-08-13
- **一句话贡献**：生成式语音增强面临三个结构性差距：谱域模型捕获谐波结构但破坏相位，时域模型保持相位但丢失谐波，薛定谔桥（SB）缩短噪声到干净语音的传输路径但推理步数与训练松散关联。HybridSB-MoE 提出双域框架，包含三个核心贡献：(1) 非对称不确定性融合——谱域路径通过专家分歧捕获认知不确定性，时域桥路径通过随机动力学建模偶然不确定性；(2) 异构 MoE——top-k=2 路由跨越五种不同架构原型，架
- **关键技术点**：语音增强面临三个关键挑战：(1) 单域承诺——现有方法在时域或频域操作，牺牲了另一域的互补归纳偏置；(2) 均匀处理异质噪声——单一网络同时处理平稳家电嗡鸣、谐波引擎噪声和非平稳人群噪声，这三类噪声需要结构不同的处理策略；(3) 松散控制的采样成本——生成式 SE 通常需要多次迭代细化步，训练目标与推理预算之间缺乏形式化联系。
- **主要指标**：- PESQ 3.88（SB-SE 3.70，ROSE-CD 3.85，SGMSE+ 3.45） - STOI 0.96，CSIG 4.82，CBAK 3.85，COVL 4.82 - CBAK 增益：+0.10 超过 SB-SE，+0.48 超过 ROSE-CD - 消融：w/o 不确定性融合 P
- **代码**：暂无 | **Demo**：暂无

---
## [A Novel Binaural Cue Preservation Loss for DNN-Based Binaural Speech Enhancement](https://arxiv.org/abs/2608.16299)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：面向助听器 DNN 双耳语音增强，本文提出两种新颖双耳线索保持损失以缓解降噪引入的通道间关系畸变：双耳重建误差损失（L_BRE）直接惩罚时频掩蔽对左右谱关系的破坏，联合双耳线索损失（L_BC）将 ILD 与 IPD 在复单位圆上联合建模以规避相位缠绕。与 SOTA 的 L_ILD+10·L_IPD 基线 cue loss 相比，两种损失均保持接近仅降噪模型的 SI-SDR 与 MBSTOI，同时降
- **关键技术点**：现有 DNN 双耳语音增强普遍以独立的 ILD 误差与 IPD 误差加权项作为空间保持目标。其缺陷有三：直接相位相减在 ±π 边界受相位缠绕干扰；误差均基于增强输出，无法隔离 T-F 掩蔽本身引入的通道间畸变；显式 cue 损失通常以牺牲降噪性能为代价。且评估缺乏统一标准。
- **主要指标**：- SI-SDR：仅 L_NR 基线最高；L_BC 与 L_BRE 接近该基线且优于 baseline cue loss - MBSTOI：L_BC、L_BRE 与 L_NR-only 相当，均优于 baseline cue loss - ILD 误差：L_NR-only 最差，L_BC 最低（优于
- **代码**：暂无 | **Demo**：暂无

---
## [SlimDiffuSE: Towards Efficient Diffusion-Based Speech Enhancement using Slimmable Networks](https://arxiv.org/abs/2608.21188)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-08-24
- **一句话贡献**：扩散生成模型虽在语音增强上达到先进水平，但因需在大量反向扩散步中反复评估庞大模型而计算开销巨大。本文提出 SlimDiffuSE，将可瘦身网络（slimmable network）引入扩散增强：用利用率因子 u 控制每步激活的网络宽度，多宽度联合训练，并按步动态调度容量。实验证实早期时步需高容量、后期低容量即可，随后用贪心搜索求出最优宽度调度，在 DNS 测试集上相比高复杂度基线削减 87.5% 
- **关键技术点**：判别式 DNN 方法在中高 SNR 表现良好，但在低 SNR 下性能骤降；生成式方法可重建被噪声完全掩蔽的内容。基于 SDE/DDPM 的扩散增强（如 SGMSE+）性能领先，然而 PC 采样需要 N 步、每步评估体量巨大的分数网络，总计算量 C_total=2N·FLOPs(Sθ)，与去噪任务的实际难度无关，难以部署到实时或资源受限设备。已有的剪枝需维护多套网络，早退仅改深度而缺乏宽度维度的灵活调度。
- **主要指标**：- 高复杂度基线 HC（u=1.0）：PESQ 2.85 / SI-SDR 16.9 dB / ESTOI 0.93 / SI-SIR 27.4 dB，125.40 GMACs/Frame - 预定义混合配置 C1/C2：PESQ 2.82/2.83，逼近 HC，计算量降约 56%（→54.8 GM
- **代码**：暂无 | **Demo**：暂无

---
## [μNet: Ultra-Low-Memory and Low-Complexity Speech Enhancement for Embedded Digital Signal Processors](https://arxiv.org/abs/2608.21155)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-08-24
- **一句话贡献**：针对嵌入式DSP上语音增强对内存、计算量、延迟与整型运算支持的严苛约束，本文提出超低内存低复杂度端到端模型 μNet。该模型仅需 90 KB 静态内存与 28 MMACs，支持低至 4 ms 的算法延迟，可实现完整 int8 量化。在 DNS Challenge 数据集上，μNet_MSE 取得 4.03 BAK(MOS)、PESQ 1.90 与 13.24 dB SI-SDR，MUSHRA 主观
- **关键技术点**：主流DNN语音增强模型计算复杂度和内存占用大，且普遍工作于 10–40 ms 高延迟区间，难以满足助听器、透明模式耳穿戴设备及直播对话增强对超低延迟的硬性需求；这些场景依赖 Cadence HiFi 4/5 等资源受限消费级 DSP，通常只允许整数运算。现有低延迟方案（非对称窗、可学习变换、未来帧预测等）尚未同时统一解决延迟、内存与 int8 定点运算的联合优化。
- **主要指标**：- PESQ：µNet_MT 2.18 / µNet_MS 2.13 / µNet_MSE 1.90 / µNet_{−30dB} 2.27（对比 RNNoise 2.04、GTCRN 2.26、Noisy 1.58） - SI-SDR：µNet_MSE 13.24 dB / µNet_{−25dB
- **代码**：暂无 | **Demo**：https://sshetu-iis.github.io/uNet/ulm/

---
## [Ouroboros: Self-Referential Backdoor Attacks on Speech Enhancement via Clean Audio Triggers](https://arxiv.org/abs/2608.30329)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-08-31
- **一句话贡献**：本文首次系统研究语音增强模型的后门攻击。现有后门方法仅面向分类任务且依赖推理阶段主动注入触发器，与语音增强模块的被动处理特性矛盾。作者提出 CleanTrigger 机制，将训练集中的纯净目标语音作为天然触发器，构建自指式攻击框架 Ouroboros，仅需训练数据投毒、无需推理期干预。在 VB-DEMAND 与 WSJ0-CHiME3 上对 MP-SENet、SEMamba、CMGAN、FlowS
- **关键技术点**：语音增强常作为实时语音服务的被动预处理模块部署，攻击者无法在推理期可控修改用户音频流，因此传统依赖主动注入人工触发器（超声波、加性噪声、特定片段）的后门威胁模型不成立；现有音频后门研究又局限于关键词唤醒、说话人识别等分类任务。
- **主要指标**：- 攻击成功率 ASR：10%投毒率下四模型两数据集均达 99.27%~100% - 主任务 PESQ 相对变化：-2.17%~+1.80%，优于 BadNets（-3.16%~+0.59%） - 物理世界验证：真实录制的干净语音触发率 96.7%~100% - 滤波防御：Lowpass 后 ASR
- **代码**：暂无 | **Demo**：暂无

---
## [U-PAST: A Phase-Aware Audio Spectrogram Transformer-U-Net for Single-Channel Speech Enhancement](https://arxiv.org/abs/2609.00431)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：CNN在语音增强中只能通过逐层卷积间接捕获长程时频依赖。本文提出U-PAST，一种混合Transformer-U-Net结构，在复数谱图域通过自注意力显式建模依赖。它将复数STFT切分为token，送入多层Transformer编码器，再用U-Net式解码器重建增强复数谱图。在DNS Challenge、VoiceBank-DEMAND、LibriMix上以1.17M~2.40M参数评测4种变体，
- **关键技术点**：传统CNN/时域增强模型依赖局部感受野，长程时频依赖难以直接建模，失配场景泛化受限。
- **主要指标**：- SI-SDR（声学失配条件）：所有模型中最优 - SI-SDR（其余条件）：落后大模型基线0.26~0.63 dB - DNSMOS（数据集失配）：最强感知质量
- **代码**：暂无 | **Demo**：暂无

---
## [Test-time adaptation for speech enhancement with an autoregressive speech prior](https://arxiv.org/abs/2609.03622)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：监督语音增强在训练/测试条件失配时性能显著退化。本文提出单句测试时自适应（TTA）方法：在NAC隐空间训练自回归干净语音先验，对单个无标注带噪语句，仅通过最小化增强语音分布与该先验的KL散度来微调预训练增强模型，全程无需干净标签或源域数据。在DNS Challenge V5与TIMIT-DEMAND等失配数据集上DNSMOS OVRL分别提升+0.18与+0.15。
- **关键技术点**：监督SE模型在噪声类型、混响等与训练分布失配时明显退化。现有方案各有局限：监督微调与UDA需带标签源数据；TTT约束原始训练流程；RemixIT依赖伪标签；掩码熵极化仅适用时频掩膜类SE。本文目标是对预训练SE模型仅用目标域单条无标注语音完成源自由自适应，且不修改训练流程。
- **主要指标**：- DNS V5（OVRL/SIG/BAK）：+0.18/+0.08/+0.23 - TIMIT-DEMAND：+0.15/+0.06/+0.22 - EARS-WHAM：+0.09/+0.08/+0.09 - 分位数分析：低log-density样本获益最多且需更多步数
- **代码**：https://sofienekammoun.github.io/TAAP-SE/ | **Demo**：https://sofienekammoun.github.io/TAAP-SE/

---
## [Discriminative Flow Matching: Beyond Time-Conditioning in Generative Restoration via Flow-State Representations](https://arxiv.org/abs/2609.04525)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：条件流匹配（CFM）以显式时间坐标 t 同时驱动插值路径与速度网络的条件化，但恢复任务中源与目标分布统计相关（目标信号内嵌于含噪输入），同一 t 可能对应不同的退化程度与传输进度，时间条件存在固有歧义。本文提出判别式流状态假设并据此提出判别式流匹配（DFM）：用冻结判别式增强模型编码器提取的判别式流状态表征（DFSR）替代显式时间 t 条件化速度网络，并实现样本自适应推理。在 Interspeec
- **关键技术点**：CFM 的目标向量场随时间变化，故需用 t 条件化速度网络。标准 OT-CFM 中源与目标统计独立，流状态 S(p_t)=W_2(p_t,p_1) 满足线性关系，t 是传输进度的可靠代理。但恢复任务初值 x_0=αx_1+βν，命题 2 证明存在不同的 (α,β,t) 组合产生相同边际分布，即同一状态可在不同 t 达成，全局插值坐标无法无歧义描述传输进度；近期工作（如 ARF）直接移除时间条件化，又丢失按进度自适应调节速度的机制。
- **主要指标**：- SI-SDR：DFM 19.63 dB，优于 FlowSE 18.99、ARF 19.04、CFM+DL 19.47、BBED 19.10、SGMSE+ 16.86 - PESQ：DFM 2.96，优于 FlowSE 2.86、ARF 2.82、CFM+DL 2.87 - 真实录音 P.808 
- **代码**：暂无 | **Demo**：暂无

---
## [DriftSE: Speech Enhancement with Generative Drifting](https://arxiv.org/abs/2609.12252)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-09-10
- **一句话贡献**：本文提出DriftSE，一种将语音增强表述为潜在分布均衡问题的新型单步生成式框架。训练时，漂移场（drifting field）在潜在域中驱动生成器的推前分布与干净语音流形对齐；推理时丢弃漂移过程，实现严格的一次前向（1 NFE）生成。作者指出增强质量根本上取决于潜在表示的选择：语义潜在表示保留音韵结构但缺乏物理声学线索，而声学潜在表示重建物理信号却存在语言幻觉风险。为此引入双潜在漂移（dual-
- **关键技术点**：基于扩散的语音增强虽性能优异，但推理需迭代求解高度弯曲的反向轨迹，通常需要10~100次函数评估（NFE），难以满足实时低延迟要求。级联与蒸馏等方法仍受连续轨迹建模约束，亟需一种不依赖轨迹建模、原生支持单步生成的生成式范式。
- **主要指标**：- 指标含入侵式（WER/PESQ/SI-SDR/ESTOI）、非入侵式（DiMOS/WVMOS/NISQA/SCOREQ）与计算量（Para/GMACs/NFE）。EARS-WHAM离线NCSN++双潜在（DistilHuBERT+PANNs）WER 14.33%（SOTA）、PESQ 2.46、
- **代码**：https://github.com/LiangXu123/DriftSE | **Demo**：https://github.com/LiangXu123/DriftSE

---
## [Adapting Personalized Speech Enhancement for Low-Latency Audio-Visual Target-Speaker Extraction](https://arxiv.org/abs/2609.30631)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-09-28
- **一句话贡献**：本文提出 AV-PVQE，反向的思路是从个性化语音增强模型 PVQE 出发适配到在线音视频目标说话人提取（TSE）。PVQE 虽输出音质高，但在双人混合中有 46% 的概率错误恢复竞争说话人（目标混淆）。作者在 PVQE 的说话人条件输入上引入 AV-HuBERT 唇动特征并与注册向量以门控残差融合，联合微调视觉网络与重建网络，将目标混淆降至 1.6%，且无未来帧、算法延迟仅 20 ms。在 LR
- **关键技术点**：现有在线视听 TSE 模型多从零训练、只在合成双人混合上评估，监听音质与真实会议行为缺乏验证；而个性化语音增强模型音质好却在混合中频繁选错目标说话人。
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Bridge, Distill, Refine: High-Fidelity One-Step Generation for Multi-Bandwidth Speech Extension](https://arxiv.org/abs/2610.22910)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-10-19
- **一句话贡献**：本文针对生成式带宽扩展（BWE）模型多为固定带宽训练且依赖迭代采样、灵活性与效率不足的问题，提出三阶段框架BDR-BWE：先在压缩复数STFT域学习截止频率感知的条件流桥，再用渐进一致性蒸馏将多步传输压缩为一步生成器，最后以对抗精炼改善高频细节与谐波相干性。模型仅1.80M参数，推理只需1-2次网络评估，在VCTK全部评测带宽上取得SOTA的LSD（较最强基线FlowHigh相对降低7.9%-14
- **关键技术点**：现有神经BWE中，重建型模型（TFiLM、AP-BWE等）生成高频易过平滑，对抗模型需在单阶段权衡频谱保真与感知真实；扩散/流方法（NU-Wave2、FlowHigh）虽建模缺失频谱的不确定性但采样步数多，且多数系统绑定固定源-目标采样率对，难以应对实际中变化的输入截止频率。
- **主要指标**：- LSD（VCTK输入8/12/16/24kHz，NFE=1）：0.755/0.690/0.632/0.524（NFE=2再降至0.748/0.685/0.627/0.519） - 关键对比：一步模型较FlowHigh的LSD相对降低7.9%/9.6%/11.6%/14.4%，FAD在3/4设置最
- **代码**：暂无 | **Demo**：https://aizhiqi-work.github.io/bdr-bwe-demo/

---
## [CRESiST: Self-Enhancing Explorative Policy Learning for Simultaneous Speech Translation](https://arxiv.org/abs/2611.06501)

- **方向**：语音大模型 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-11-05
- **一句话贡献**：LLM同传普遍采用前缀增量生成，导致KV缓存反复重算、必须依赖外部VAD切分，破坏跨句上下文且无法原生处理无限流。本文基于Qwen2.5-Omni-7B提出端到端交错读写的同传框架CRESiST，并以Actor-Critic自我增强管线学习流式策略：RNN-T Actor在(T×U)对齐格点上采样读写轨迹，LLM Critic用一致性奖励与延迟奖励评估轨迹并经反向蒸馏将最优策略回传Actor，全程
- **关键技术点**：现有LLM-based SimulST的前缀增量生成使KV缓存每步失效，计算量二次爆炸，只能外挂VAD强制切分，损害指代消解与长程连贯；而已有交错读写架构依赖MFA等静态启发式对齐构造监督轨迹，无法刻画人类译员的动态预测性，RL类方法又仍需离线对齐数据且难以多语扩展。
- **主要指标**：- 不切分流式（τ=0.5）：MuST-C en-zh 73.73 COMET/LongYAAL 1.14s，en-de 85.96/0.76s；ACL 60/60 en-zh 79.45/1.49s，en-de 85.59/1.08s - 关键对比：ACL en-de上比StreamATT（70.
- **代码**：暂无 | **Demo**：暂无

---
## [Back to Mel: Learning to Bridge Fidelity and Perception in Generative Speech Enhancement](https://arxiv.org/abs/2611.22628)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-11-18
- **一句话贡献**：针对生成式语音增强中可学习latent牺牲声学保真、扩散采样多步低效的问题，本文重新审视Mel谱的两大互补先验——层级频率带结构与RND伪逆值域恢复+退化相位，提出流匹配框架BaME：以2.9%于DiT-331M参数的子带感知Transformer（SaT）做Mel增强，用融合退化相位的phase-aware声码器重建波形，并以质量引导双相位（QDV）与一步保真-感知对齐（OS-FPA）实现单步生
- **关键技术点**：生成式SE大量转向VAE/NAC等学习latent，但其为压缩/合成设计，丢失说话人特质与细粒度谱细节，SSL语义保真不保声学保真；Mel带通结构先验长期未被利用，传统Mel+声码器管线完全抛弃相位先验；多步FM采样推理慢，一步化方法又常在保真与感知间失衡。
- **主要指标**：- DNS-2020（无混响）：BaME PESQ 3.430、SpkSim 0.957、WER 1.607%、UTMOS 4.119；PESQ较最强基线BSRNN(3.347)+0.083 - EARS-WHAM_v2去噪：PESQ 2.673 vs CleanMel 2.531；EARS-Rev
- **代码**：https://github.com/Andong-Li-speech/BAME | **Demo**：暂无

---
## [MT-Sidon: Speaker-Activity-Guided Joint Target Speech Extraction and Restoration](https://arxiv.org/abs/2612.16446)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：语音对话模型需要干净的逐说话人音轨，而野外单通道录音既被噪声/混响/压缩退化，说话人数量又未知，现有恢复、分离与目标提取方法难以同时应对。本文提出MT-Sidon，将恢复模型Sidon扩展为说话人活动引导的目标语音提取与修复联合建模：用冻结的Sortformer diarizer估计帧级活动，经speaker kernel注入w2v-BERT 2.0编码器，逐帧预测SSL-VAE潜变量并解码出每位
- **关键技术点**：恢复模型只输出单轨、分离与级联方案在真实噪声下不可靠，统一恢复-分离模型（GENESES、DialogueSidon）又假定恰好两个说话人；传统TSE依赖注册语音、在仿真混合上训练后对真实对话泛化差，且基于时频掩码的方法无法复原丢失频段或压缩损伤。
- **主要指标**：- LibriTTS test-clean WER：4.18%（test-other 8.88%）；FLEURS CER：8.75% - Switchboard WER：26.62%，OpenDialog WER：26.14% - REAL-T EVAL1+EVAL2 TER：0.361（DEV 0
- **代码**：https://github.com/sarulab-speech/Sidon | **Demo**：https://hf.co/spaces/sarulab-speech/MT-Sidon-demo

---
## [ASPEN: Verified-Latency Speech Enhancement from Zero to Eight Milliseconds](https://arxiv.org/abs/2612.44109)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-12-29
- **一句话贡献**：助听器与透传耳机要求语音增强延迟仅几毫秒以避免梳状滤波失真，而现有帧式系统（DeepFilterNet3 40ms、aTENNuate 46.5ms、GTCRN 32ms）远超该范围，根源在于分析与合成共用同一窗、缩短延迟必牺牲频率分辨率。ASPEN 采用 WOLA 结构并解耦分析与合成窗：长分析窗（A=512）保证细分辨率，短合成窗单独决定延迟，实现 0/3.875/7.875/15.875ms
- **关键技术点**：低延迟语音增强中帧式分析-合成共用窗导致延迟与频率分辨率强耦合，无法在几毫秒内兼顾；且多数论文声称的流式延迟缺少严格可验证性，跨块状态泄漏难以排除。
- **主要指标**：（论文未报 STOI，主观质量用 SCOREQ）： - VoiceBank-DEMAND PESQ-WB：ASPEN 8.85M@7.875ms 3.005，对比 GTCRN 2.429（+0.576）、DTLN 2.390（+0.615）；15.875ms 达 3.042 - SI-SDR：ASP
- **代码**：暂无 | **Demo**：暂无

---
## [Variational Bayesian Inference with Multi-Aspect Neural Guidance for Speech Dereverberation](https://arxiv.org/abs/2612.44178)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-12-29
- **一句话贡献**：针对现有混合式去混响方法中神经网络仅提供单一先验引导、且CTF阶数固定导致混响强弱下算力浪费或不足的问题，本文提出VING：在卷积传递函数（CTF）概率信号模型下，由3.1M参数多任务DNN同时预测语音先验精度、后验均值初始化与CTF，再经变分EM推理（VEM）取MAP估计。REVERB测试集上取得PESQ 3.19、ESTOI 0.94、ASR WER 8.0%（tiny）/4.1%（mediu
- **关键技术点**：WPE等模型驱动方法可解释但难以利用语音先验；纯判别式/生成式DNN易引入损害ASR的伪影。混合式VINP虽将VBI引入任意判别DNN，但神经网络仅给出先验精度α，后验均值与CTF靠经验初始化，且CTF长度不随混响强度自适应，长混响欠拟合、短混响算力冗余。
- **主要指标**：- SimData：PESQ 3.19（VINP 2.82，+0.37）、ESTOI 0.94、DNSMOS 3.93 - SimData ASR WER：8.0%（tiny Whisper）/4.1%（medium），均优于VINP的8.2%/4.2% - SimData-hard：PESQ 2.
- **代码**：暂无 | **Demo**：暂无

---
## [Separate First, Then Associate: A Two-Stage Approach for Real-World Audio-Visual Speech Enhancement](https://arxiv.org/abs/2608.14812)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Training DeepFilterNet with Accurate Room Acoustic Simulations Improves Single-Channel Speech Enhancement](https://arxiv.org/abs/2608.20971)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-08-24
- **一句话贡献**：论文系统研究合成房间冲激响应（RIR）数据集真实度对单通道语音增强模型DeepFilterNet3训练效果的影响，对比基于镜像源法（ISM）的DNS4标准RIR数据集与采用混合波动/几何声学仿真生成的Treble高保真数据集。在保持模型与训练流程不变的前提下，全部8种训练配置下高保真数据集均带来稳定但温和的客观指标提升，并在未见实测RIR环境上将ASR词错误率（WER）从0.1663降至0.127
- **关键技术点**：消费与嵌入式设备普遍采用单麦克风采集，缺乏空间信息使增强极具挑战。主流深度增强方法依赖改进源法（ISM）生成RIR做数据扩充，但ISM基于镜面反射假设，无法刻画衍射、干涉、房间模态等波动现象，且DNS4数据集使用单一均匀吸声系数近似整个房间，低频与中频建模误差显著。Gusó等曾为DeepFilterNet3隔离研究频变吸收与声源指向性等单因素，本文则从实用数据集生成视角对比完整流水线的整体真实度。
- **主要指标**：（中位数，ISM vs Hybrid）： - PESQ：Small 30ep 2.17 vs 2.35（+0.18）；Full 120ep 2.27 vs 2.43（+0.16） - SI-SDRi：Small 30ep 1.20 vs 1.41（+0.21）；Full 120ep 1.35 vs 
- **代码**：https://github.com/TrebleTechnologies/iwaenc2026milo | **Demo**：暂无

---
## [StrixAE: An Intelligent Agent for Audio Enhancement under Complex Distortion Coupling in Real-World Scenarios](https://arxiv.org/abs/2609.03414)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：StrixAE面向真实世界中噪声、混响、干扰说话人等多失真耦合与个性化增强并存的难题，提出以MLLM（Audio-Reasoner）为控制器、编排多个开源专家增强模型作为工具的音频增强智能体范式。采用"CoT监督微调+音频感知强化学习（APRL）"两阶段训练。在真实盲测集上全面超越TF-GridNet等开源方法，多数指标优于部分闭源方案。
- **关键技术点**：现有音频增强要么单任务方法、要么全一模型，二者均无法同时应对真实场景未知组合的复合失真与按人定制需求；标注含混合失真的配对数据稀缺，且缺乏统一基准评测泛化性。
- **主要指标**：- Real Recordings：DNSMOS 3.18/NISQA 3.67/UTMOS 2.84/SCOREQ 3.59 - URGENT 2025 track1 Rank1：DNSMOS 2.88/NISQA 3.22、全面超越Rank2/3 - 较TF-GridNet：+0.17 (DNS
- **代码**：暂无 | **Demo**：暂无

---
## [Open-Ear Active Noise Cancellation on Wireless Smart Glasses](https://arxiv.org/abs/2612.22696)

- **方向**： | **子方向**：Enhancement | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Bringing Wireless Lookahead to Open-Ear Active Noise Control](https://arxiv.org/abs/2612.20022)

- **方向**： | **子方向**：Enhancement | **评分**：7/10 | **日期**：—
- **一句话贡献**：（仅标题，未精读）
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [SB-RF: Schrodinger Bridge Rectified Flow for One-Step Robust Speech Enhancement](https://arxiv.org/abs/2606.05575)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-06-02
- **一句话贡献**：生成模型在语音增强上取得优异结果但通常面临多步推理问题。提出SB-RF，将Rectified Flow (RF)与Schrodinger Bridge (SB)理论结合的单步生成框架。SB-RF通过熵正则最优传输在干净和噪声语音分布之间构建条件桥。通过RF的速度匹配目标对齐SB轨迹与最优传输测地线，实现高质量一步增强。在VoiceBank-DEMAND基准上达到生成方法的领先性能，并验证了低SNR
- **关键技术点**：基于Schrodinger Bridge和Rectified Flow的条件生成模型。通过熵正则最优传输构建干净-噪声条件桥。
- **主要指标**：在VoiceBank-DEMAND上达到生成方法领先性能，低SNR条件下强鲁棒性。
- **代码**：暂无 | **Demo**：暂无

---
## [DBHN-Net: Dual-Branch Hybrid Neural Network For Low-Complexity Monaural Speech Enhancement](https://arxiv.org/abs/2606.05911)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-06-03
- **一句话贡献**：基于人工神经网络(ANN)的语音增强方法性能优异但高计算复杂度和高能耗阻碍实际部署。尖峰神经网络(SNN)有降低功耗的潜力，但离散二元激活和复杂时空动力学导致信息丢失。提出双分支混合神经(DBHN)网络：SNN分支降低功耗，ANN分支解决信息丢失。BandSplit和TF-Mamba模块压缩能耗同时增强性能。结果显示模型在三个公共数据集上保持优越性能，同时相比基线模型实现平均7.5倍计算复杂度降低
- **关键技术点**：双分支网络整合ANN和SNN：SNN分支降低功耗，ANN分支处理信息丢失。BandSplit和TF-Mamba模块用于压缩能耗和增强性能。交互模块和TF-Cross Attention-Fusion模块促进分支间信息融合。
- **主要指标**：保持优越性能同时实现平均7.5倍计算复杂度降低。
- **代码**：暂无 | **Demo**：暂无

---
## [CoFi-Lite: Pushing the Limits of Ultra-Lightweight Speech Enhancement](https://arxiv.org/abs/2607.10142)

- **方向**：语音前端（语音增强） | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-07-11
- **一句话贡献**：超轻量模型对边缘设备上深度学习语音增强算法的部署至关重要。虽然近期方法在计算复杂度和性能之间取得一定平衡，但进一步推进复杂度极限需要更精细的设计。本文提出CoFi-Lite，将频谱建模解耦为粗粒度和细粒度流，通过两个并行对称编码器-解码器路径同时提取全带包络和低频细节。引入新型Cross-Path Fusion模块促进高效特征交互。仅需12.87M MACs/s和83.12k参数，性能超越超轻量基
- **关键技术点**：双流并行编码器-解码器，粗粒度流提取全带包络，细粒度流提取低频细节。Cross-Path Fusion模块连接两流促进特征交互。
- **主要指标**：仅12.87M MACs/s和83.12k参数，性能超越GTCRN且仅需40.26%计算量。放大版本与AdaptCRN性能持平同时降低19.34%计算量。
- **代码**：暂无 | **Demo**：https://acceleration123.github.io/CoFiLite-demo/

---
## [Teaching Speech Enhancement Models to Sing: Domain Adaptation from Speech Enhancement to Singing Voice Separation](https://arxiv.org/abs/2607.11630)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-07-13
- **一句话贡献**：最先进的语音增强模型受益于大规模标注数据集，而唱歌声音分离模型受限于可用的训练数据。为解决这一限制，本研究将唱歌声音分离形式化为从语音增强到唱歌声音分离的域适应问题。研究了两种微调策略：全微调和使用低秩适应（LoRA）的参数高效微调。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：SDR提升0.29-1.8 dB。生成模型展现出对未见测试集的更好泛化能力。
- **代码**：暂无 | **Demo**：暂无

---
## [Listen first: Output-based multi-microphone speech enhancement](https://arxiv.org/abs/2607.12529)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-07-14
- **一句话贡献**：传统上，助听器语音增强（SE）算法依赖基于输入的特征估计，通常来自语音活动检测器（VAD）来配置波束形成器。然而，在用户最需要帮助的挑战性声学场景中，从噪声麦克风信号提取的特征可能变得不可靠。本研究引入一种新范式，其中声音处理系统的设置由评估其输出的特征决定。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：在低SNR下持续优于传统MVDR基线，SNR、ESTOI和PESQ均有提升。
- **代码**：暂无 | **Demo**：暂无

---
## [Model-Agnostic Meta-Learning Initialization for Distributed Multichannel Active Noise Control](https://arxiv.org/abs/2607.29117)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-07-31
- **一句话贡献**：分布式多通道主动噪声控制（DMCANC）是大面积降噪的可扩展框架，但现有方法依赖零或随机初始化，导致自适应滤波器收敛缓慢，限制了节点间协作效率。本文提出基于模型无关元学习（MAML）的初始化策略，通过聚合不同节点和声学环境的异构声学特征（主通道和次通道脉冲响应），学习可泛化的初始控制滤波器系数。在6节点DMCANC系统上验证，使用宽带噪声（100-2000Hz多种范围）进行MAML训练。结果表明该
- **关键技术点**：DMCANC系统中多个节点独立运行本地单通道ANC控制器并通过间歇通信交换信息实现全局控制。现有DMCANC实现依赖零或随机初始化，在时变噪声和大规模系统中收敛缓慢。自适应滤波器初始化对ANC系统收敛行为至关重要，但DMCANC领域此前未系统研究。
- **主要指标**：- 单频噪声（315Hz, 500Hz）：所有节点最快收敛，稳态衰减与其他方法相当 - 宽带噪声（200-800Hz）：最快收敛，稳态性能一致 - 真实压缩机噪声：从控制开始即抑制噪声，其他方法（IC-DMCANC, MGDFxLMS, 集中式）约10秒后开始明显衰减 - 步长设置：单频1e-8，宽
- **代码**：暂无 | **Demo**：暂无

---
## [Neural Array-Generic Direction-of-Arrival Estimation Exploiting Array Transfer Functions](https://arxiv.org/abs/2608.09425)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-08-10
- **一句话贡献**：DOA 估计是多通道音频处理的关键组件，但许多深度学习方法与训练时使用的麦克风阵列绑定，对未见设备泛化差。该工作提出阵列通用神经 DOA 估计框架，使用测量或模拟的复值方向阵列传递函数（ATF）匹配真实多麦克风设备。使用独立卷积编码器处理多通道频谱图和 ATF 元数据，通过交叉注意力融合表示，使用多源笛卡尔向量输出预测源方向。在混响和扩散噪声下的模拟 2D 和 3D 定位任务中，方法泛化到未见阵列
- **关键技术点**：现有神经 DOA 方法通常针对特定阵列配置训练，当部署到不同阵列（如不同麦克风数量、几何形状）时性能严重下降，需要重新训练。
- **主要指标**：- 泛化到未见阵列（包括手机式配置）而无显著性能下降 - 与常规和基于学习的基线竞争
- **代码**：暂无 | **Demo**：暂无

---
## [DAVE: A Decoupled Audio-Visual Enhancement Framework for Real-World Speech Separation](https://arxiv.org/abs/2608.09288)

- **方向**：语音大模型（语音前端） | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-08-10
- **一句话贡献**：真实世界条件下音视频语音增强因不可靠的视觉输入和缺乏大规模真实声学条件训练数据而具有挑战性。现有方法通常将视觉特征直接融合到分离网络中，使其对退化视觉信号脆弱。DAVE 提出解耦音视频增强框架：构建 DAVE-Corpus（219,411 个混合样本，从公共会议语料库通过组合声学增强生成），引入渐进多目标优化策略联合改善语音分离、可懂度、说话人身份保持和感知质量，发展认证选择性增强链（仅对无参考分
- **关键技术点**：真实世界中视觉输入可能被遮挡、模糊或低光，现有方法将视觉特征直接融合到分离网络，使系统在视觉退化时性能严重下降。同时缺乏大规模真实声学条件的训练数据。
- **主要指标**：- 在真实世界混合场景和视觉退化条件下展示鲁棒性 - 解耦设计的优势在视觉退化条件下体现
- **代码**：暂无 | **Demo**：暂无

---
## [RT-SEMamba: Real-Time Speech Enhancement with Progressive Knowledge Distillation](https://arxiv.org/abs/2608.12099)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-08-12
- **一句话贡献**：RT-SEMamba提出基于因果Mamba的实时语音增强模型，并采用渐进式知识蒸馏策略将8层教师模型压缩为1层学生模型。因果时频Mamba块在保持Mamba状态空间模型高效序列建模能力的同时，引入因果约束实现实时流式处理。在Voicebank-DEMAND上，8层教师PESQ达3.32，蒸馏后的1层学生PESQ 3.18（优于朴素1层模型的3.06），推理速度提升2.75倍。
- **关键技术点**：状态空间模型（如Mamba）在语音增强中展现出潜力，但非因果Mamba无法用于实时场景。同时，Mamba模型的计算开销与层数成正比，如何在保持增强质量的同时大幅降低推理延迟，是实现实时部署的关键。
- **主要指标**：- 8层教师 PESQ: 3.32 - 蒸馏1层学生 PESQ: 3.18 - 朴素1层基线 PESQ: 3.06 - 推理加速: 2.75x
- **代码**：暂无 | **Demo**：暂无

---
## [Rethinking LM-Based Generative Speech Enhancement](https://arxiv.org/abs/2608.12082)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-08-12
- **一句话贡献**：本文提出统一比较框架，系统评估了6种基于语言模型（LM）的生成式语音增强范式，包括离散域（D/CAR, D/CNAR）和连续域（DDiff, CFM）方法。研究发现连续域方法整体优于离散域方法，其中CNAR（条件非自回归）在离散域中表现最佳。辅助损失微调显著提升DNSMOS、NISQA、PESQ和POLQA指标。在URGENT 2025数据上完成实验。
- **关键技术点**：基于语言模型的生成式语音增强方法近年来涌现出多种范式，但缺乏统一的比较框架。不同方法在离散域vs连续域、自回归vs非自回归、扩散vs流匹配等维度上的优劣缺乏系统性分析。
- **主要指标**：- DNSMOS (CNAR vs CFM etc.) - NISQA - PESQ - POLQA - 辅助损失微调：所有指标显著提升
- **代码**：暂无 | **Demo**：暂无

---
## [A Regularized Block Diagonal RLS Algorithm for Acoustic Echo Cancellation](https://arxiv.org/abs/2608.20693)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-08-24
- **一句话贡献**：针对经典RLS算法计算复杂度高达O(N²)、且长滤波器下数值不稳定而难以在资源受限设备上实时部署的问题，本文提出正则化分块对角RLS算法（RBD-RLS）。该算法将N阶自相关矩阵近似为M个L×L分块对角结构（N=ML），把大规模矩阵递归更新分解为互相独立可并行的子块运算，复杂度降至O(NL)；同时对每个子块施加Tikhonov正则化以保证初始阶段数值稳定。在N=512、最优配置（λ=0.9999,
- **关键技术点**：AEC需用自适应滤波实时估计回声路径h(n)。NLMS等LMS族复杂度仅O(N)，但输入强相关（如语音）时收敛慢；RLS利用输入二阶统计量，收敛最优，但每步更新P(n)含O(N²)矩阵运算，滤波器阶数N通常为512~2048，且P(n)递归中减法易在有限精度下破坏正定性，导致增益向量发散。FRLS虽将复杂度降至O(N)，但数值不稳定；RLS-DCD数值稳健，却仍隐含O(N²)的数据拷贝开销，通用处理器上延迟不可接受。上述矛盾促使作者寻求兼顾收敛、复杂度与数值稳定性的折中方案。
- **主要指标**：- MIS（归一化失调，dB）：白噪声下RLS与RLS-DCD约5000次迭代（0.6s）达-30dB；RBD-RLS约1s收敛，稳态精度持平RLS，显著优于NLMS；有色噪声下L越大收敛越接近RLS；回声路径切换场景L=128时重收敛轨迹接近RLS/RLS-DCD - ERLE（dB）：真实数据上
- **代码**：暂无 | **Demo**：暂无

---
## [Array-Agnostic Ambisonics Encoding via Diffusion Posterior Sampling](https://arxiv.org/abs/2608.24558)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-08-26
- **一句话贡献**：现有 Ambisonics 编码方案受固定麦克风阵列布局限制。本文提出生成式框架 ADEPS（Array-agnostic Diffusion Encoding via Posterior Sampling），将物理采集模型嵌入扩散后验采样推理过程，从而补偿阵列失真并实现对任意麦克风阵列的零样本编码，性能优于传统基线。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [GAN-based Joint Dereverberation and Directional Filtering](https://arxiv.org/abs/2608.26403)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-08-26
- **一句话贡献**：神经方向滤波（NDF）可在紧凑阵列上按期望指向性模式重建虚拟指向性麦克风（VDM）信号，但强混响会破坏空间线索，而一阶心形的方向性指数仅约4.8 dB、难以抑制混响能量。本文提出NDDF，将去混响与方向滤波统一为单一学习问题，直接从阵列输入重建去混响VDM信号，并用判别式与GAN两种范式实现。实验表明NDDF全面超越级联基线（一阶目标、RT60=0.2s时PESQ 4.34 vs 3.08，fwS
- **关键技术点**：NDF通过学习理想指向性麦克风的输入输出行为，可在小孔径阵列上获得高指向、频率无关的响应，但高指向对应窄主瓣，而X-Y立体声等录音格式要求固定的一阶心形（DI仅约4.8 dB），在强混响下无法抑制反射能量，重建的VDM混响严重、空间线索被掩盖。级联"去混响前端+NDF"流水线逐级独立优化，各级最优未必导致整体最优，因而需要统一公式同时处理去混响与方向滤波。
- **主要指标**：- 一阶目标RT60=0.2s：NDDF PESQ 4.34、fwSDR_seg 34.61 dB vs 级联DR-SwWPE+NDF 3.08/20.67 dB 与DR-SwWPE+DMA 2.37/18.64 dB。 - 一阶目标RT60=0.8s：GAN（掩码）C50 27.37 dB vs 
- **代码**：暂无 | **Demo**：暂无

---
## [Low-Power End-to-End Cochlear Implant Speech Denoising with Spiking Neural Networks](https://arxiv.org/abs/2608.28493)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-08-28
- **一句话贡献**：人工耳蜗（CI）可帮助重度至极重度听障人群恢复听觉，但用户在噪声环境下仍难以理解语音。现有基于深度神经网络（DNN）的增强方案虽有效，却因能耗过高不适合低功耗CI处理器。本文提出一种受Deep ACE架构启发的脉冲神经网络（SNN），以单一网络端到端同时完成语音增强与CI编码两项任务。实验表明，该模型在声码化短时客观可懂度（VSTOI）和信噪比改善量（SNRi）上与Deep ACE持平，同时能耗降
- **关键技术点**：CI处理链需在受限功耗与体积的硬件上将麦克风信号实时转为电刺激脉冲，噪声环境下倾听尤为困难。Deep ACE等深度方案用DNN联合增强与编码，效果显著但乘法密集、功耗高，难以嵌入电池供电的CI处理器。SNN采用事件驱动的二值脉冲通信，能耗极低且天然适配神经形态硬件，但如何在不损失CI编码性能的前提下实现低功耗增强尚待解决。
- **主要指标**：- VSTOI（声码短时客观可懂度）：与Deep ACE相当 - SNRi（信噪比改善量）：与Deep ACE相当 - 能耗：较Deep ACE降低6倍以上
- **代码**：暂无 | **Demo**：暂无

---
## [ABSE-NET: A Lightweight Neural Model for Active Binaural Speech Enhancement in Open-Fit Hearing Aids](https://arxiv.org/abs/2609.00966)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-09-01
- **一句话贡献**：开放式助听器因佩戴舒适广受关注，但开放设计造成耳道声学泄漏，使现有双耳语音增强（BSE）性能下降。本文提出ABSE-NET，将主动噪声控制（ANC）与BSE结合的主动框架，级联双耳MVDR与轻量级神经网络（LNN），同时增强目标语音并抑制声学泄漏，且部署时无需耳内麦克风。
- **关键技术点**：开耳式助听器因耳道开放造成声学泄漏，传统BSE无法处理。早期方案需额外耳内麦克风。
- **主要指标**：- 增强语音质量：优于现有BSE+ANC SOTA方法 - 声学泄漏抑制：有效降低耳道泄漏声压级
- **代码**：暂无 | **Demo**：暂无

---
## [DualSpecSE: A Dual-Path Speech Enhancement Network Integrating Mel and Complex Spectrograms](https://arxiv.org/abs/2609.13911)

- **方向**：语音前端（语音增强） | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-09-12
- **一句话贡献**：Mel域增强方法虽可提升ASR性能，但必须级联预训练声码器才能重构波形，引入级联误差且丢失细粒度相位与幅度细节。本文提出DualSpecSE双路径框架，在不依赖外部声码器的前提下同时输出增强Mel谱与复数谱：Mel分支学习粗粒度ASR友好表征，复数分支精修细粒度谱细节。在DNS Challenge 2020测试集上，仅1.85M参数即达WB-PESQ 3.25、NB-PESQ 3.68、ESTOI
- **关键技术点**：Mel谱紧凑且感知动机强，但现有Mel域增强方法重构波形需接入外部声码器，带来级联误差与相位/幅度信息丢失；而纯线性域复数谱方法缺失ASR友好的粗粒度语义约束。两域优势难以兼得。
- **主要指标**：- WB-PESQ：3.25（CleanMel 2.91、TF-GridNet 3.12） - ESTOI：0.936（TF-GridNet 0.935） - CHiME-4 WER（波形输出，simu/real）：14.76% / 13.21%（CleanMel 15.95% / 14.03%） 
- **代码**：https://github.com/StellanLi/SenSE-demo | **Demo**：https://github.com/StellanLi/SenSE-demo

---
## [Directivity-Conditioned Low-Latency Neural Filtering for Speech Enhancement in Hearing Aids](https://arxiv.org/abs/2609.15760)

- **方向**：语音前端（助听器神经定向滤波） | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-09-14
- **一句话贡献**：现有神经定向滤波（NDF）方法虽能在推理时自适应调节指向性方向与形状，但总时延高达40-50 ms，且忽略麦克风位置随头径变化、头影效应等听力设备真实约束。本文针对耳背式（BTE）助听器提出10 ms低时延双耳神经滤波框架 FiLM-OnlineSpatialNet（FiLM-OSN），将 FiLM 条件机制注入 OnlineSpatialNet 架构并引入余弦型可配置主瓣宽度。实验表明在 PES
- **关键技术点**：助听器场景要求总时延≤10 ms，但现有 NDF 工作时延过高；降低 STFT 窗长虽可降时延，却因谱分辨率下降使宽频带 LSTM 序列变短而显著损伤性能。同时传统 DMA 指向性模式无法精确指定主瓣角宽，且完全抑制来向噪声不利于空间态势感知。
- **主要指标**：- FiLM-OSN_{8ms,L1+IPD}：PESQ 2.06±0.46 | ESTOI 0.77±0.08 | SI-SDR 5.72±2.73 dB - FiLM-JNF（32 ms/40-50 ms）：PESQ 2.10±0.46 - FiLM-JNF（8 ms）：PESQ 1.72±0.
- **代码**：暂无 | **Demo**：https://sp-uhh.github.io/film-osn/

---
## [Absolute Quality Ratings of Speech Enhancement Systems by Listeners of Different Ages and Degrees of Hearing Loss](https://arxiv.org/abs/2609.18714)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：本文考察 SE 系统的语音质量（SQ）评测结论能否从年轻健听者外推到老年及听力损失听众。作者组织 0–100 分绝对质量评定，筛查后保留 42 名年轻健听者与 67 名 60–95 岁老年听众，用 Netflix 真实影视对白素材评测含 Open-Unmix、DeepFilterNet2、理想相位敏感掩蔽及助听器放大变体在内的 9 种条件。结果显示：年轻组 4 个核心 SE 系统两两差值 4.4–
- **关键技术点**：SE 文献与 ITU-T 等主观标准普遍依赖年轻健听者，客观 SQ 指标亦由此类数据驱动；而老年用户才是助听器、可访问音频等 SE 技术的主要受众，年轻听感下"有意义"的系统间质量差在老年群体是否成立尚不清楚。
- **主要指标**：- 条件主效应：FF=181.2，p<0.001；条件×年龄-听损交互：FF=26.8，p<0.001 - 年轻组核心 SE 间差值：4.4–21.9 分（Holm 校正全显著）；老年组最大 ≤8.4 分，最小差值均不显著 - 压低效应：60+N1/N2/N3 较 60+N0 条件均分低 10.1/
- **代码**：暂无 | **Demo**：暂无

---
## [BLINC: Blind Calibration For Training-Free Speech Enhancement Adaptation](https://arxiv.org/abs/2609.21898)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：语音增强模型在域偏移下性能退化，而多数测试时自适应（TTA）方法需反向传播更新权重，存在永久改变模型与误差累积风险。本文提出BLINC，一种免训练TTA：不动模型权重，用直方图匹配把预测的时频掩码重量化为双峰目标分布，分布参数仅由含噪信号的语音活动占比等盲特征估计，系数在验证域离线以PESQ拟合。在EARS/WHAM!/VoiceBank/DNS多域评测中，BLINC在AM与CMGAN两模型上取得
- **关键技术点**：训练数据无法覆盖说话人与声学环境的全部多样性，SE模型部署时必然遭遇域偏移；含噪录音的干净参考不可恢复，自适应只能无监督。域偏移下掩码型SE模型的TF掩码丧失双峰特性、取值向中间堆积，增强性能随之下降。现有TTA用自监督损失更新部分权重，需要测试时梯度计算并永久改变模型。
- **主要指标**：- 感知质量（跨目标域平均）：AM模型PESQ 2.17、CSIG 3.21、COVL 2.66，CMGAN模型PESQ 2.66、COVL 3.22，两模型均为全方法最高 - 关键对比：AM上PESQ较最强基线LaDen（2.13）高0.04，CMGAN上较MPol（2.64）高0.02；RTF 
- **代码**：https://github.com/tobiaaa/SETTA | **Demo**：暂无

---
## [Bearings: Self-Supervised Soundfield Embeddings from First-Order Ambisonics](https://arxiv.org/abs/2609.23152)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：主流自监督音频编码器只回答"是什么"而缺失"在哪里"，对空间近乎失明。本文提出 Bearings，一个从无标注一阶环绕声（FOA）中学习可复用声场嵌入的自监督框架：以掩码自编码方式重构方向分布与双时间尺度扩散度，解码器交叉注意冻结单通道编码器的声学嵌入。所得声场嵌入经轻量融合头即可直接接入任意冻结声学编码器，无需重训任一模型，使 SELD 的定位相关 F 分数从 4 以下跃至 50.4（TAU-N
- **关键技术点**：通用自监督音频表征（BEATs、Dasheng 等）仅建模单声道内容；现有空间音频预训练（w2v-SELD、GRAM-Ambisonics、BAT）把空间与声学纠缠于单一骨干并绑定特定 SELD 配置，空间表征难以复用到不断更新的冻结声学编码器上。
- **主要指标**：- TAU-NIGENS 2021（GRAM-Clean 融合）：F20° 2.8→50.4，ER20° 0.83→0.55，LE_CD 102.1°→19.3° - STARSS23：F20° 2.5→38.9，ER20° 0.83→0.51，LE_CD 147.8°→22.0° - 对比联合预训
- **代码**：https://github.com/labhamlet/Bearings | **Demo**：暂无

---
## [Generative Learning for Ambisonic Upscaling](https://arxiv.org/abs/2609.23479)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：Ambisonic上混（AU）长期由确定性方法主导：混响中扩散声场破坏方向稀疏假设，使模型基与判别式网络的输出出现空间模糊、性能骤降。本文将AU重构为给定低阶观测下高阶球谐分量的条件生成问题，首次系统比较两大连续时间范式——得分模型（SGM）与流匹配（FM）。混响HARP测试集上FM高阶通道平均STFT-SDR达7.53 dB，较最强判别基线CTN（4.90 dB）高2.63 dB，方向角误差低至
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- STFT-SDR（混响HARP四人数平均）：FM 7.53 dB，较CTN（4.90）+2.63、较SGM（4.69）+2.84、较COMPASS（3.27）+4.26 dB - STFT-SDR（消声平均）：FM 15.03 dB优于CTN 10.97，SGM因随机噪声注入反降至10.02 -
- **代码**：暂无 | **Demo**：暂无

---
## [P2Flow: Phoneme-aware Progressive Flow Matching for Extreme Speech Super-Resolution](https://arxiv.org/abs/2609.24138)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：生成模型在语音超分辨（SSR）中潜力显著，但现有工作集中于标准或通用设定，1/2 kHz→16 kHz 的极端带宽受限场景几乎空白，当前方法在此出现显著性能崩塌。本文提出 P2Flow，一个音素感知渐进流匹配框架：以 HuBERT 音素后验引导补全缺失高频，配合分频带渐进重建与声码器后训练。在 TIMIT、VCTK 的 2 kHz→16 kHz 设定下取得 LSD 0.935、ViSQOL 3.9
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- LSD：0.935（TIMIT 2k→16k），较最强基线 AP-BWE 0.998 低 0.063 - ViSQOL：3.954，较 FLowHigh 3.712 高 0.242；STOI：0.908，较 AP-BWE 0.875 高 0.033 - VCTK 同样全面领先：LSD 0.979
- **代码**：https://github.com/ningyuan33/P2Flow | **Demo**：暂无

---
## [SE-MSB: End-to-End Unpaired Speech Enhancement using Mamba Schrödinger Bridges](https://arxiv.org/abs/2609.26000)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：真实语音的混响、噪声、削波难以精确模拟，配对数据几乎不可得，监督式增强在跨域环境性能受限。本文提出 SE-MSB，首个完全非配对、端到端在原始波形上运行的语音增强框架：以扩散薛定谔桥（DSB）学习干净与退化语音分布间的随机输运过程，仅用两独立分布样本训练；搭配自研高效 Mamba 扩散网络，借线性序列复杂度与少步采样能力，同等计算预算下超越非配对基线，推理快约两个数量级，并在混合退化任务上逼近监督
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://anonymous.4open.science/r/Latent-DSB | **Demo**：暂无

---
## [HC-AINet: An Auditory-Inspired Network with Harmonic Compensation for Low-Complexity Speech Enhancement](https://arxiv.org/abs/2610.30818)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-10-23
- **一句话贡献**：针对低算力听觉子带方法增益过于平滑、难以区分谐波峰与带间噪声的问题，提出HC-AINet：三角ERB滤波器组将特征压缩至32/64带，轻量网络预测全局增益、谐波增益与融合权重；由带噪谱导出的谐波位置图把谐波贡献限制在原始频率栅格的选定频点上补偿，再以最小相位线索条件化紧凑相位估计器重建波形。64带模型仅约0.27M参数、1.08 G MAC/s，在VoiceBank-DEMAND取得PESQ 3.
- **关键技术点**：资源受限设备上增强质量与模型规模难兼顾；RNNoise/PercepNet等听觉子带方法以非均匀分辨率省算力，但增益频率分辨率随之受限——一个ERB带内谐波与带间噪声共存，共享增益无法独立调节窄带结构，oracle 32带ERB增益重建仍留残差，且直接复用带噪相位使相位误差无从解决。
- **主要指标**：- VoiceBank-DEMAND（64带）：PESQ 3.20、CSIG 4.27、CBAK 3.65、COVL 3.74、STOI 0.95，0.27M参数 - 对比自家HC-APNet-64 PESQ 2.86→3.20（+0.34，参数0.22→0.27M）；PESQ为表中最高，高于GTC
- **代码**：暂无 | **Demo**：暂无

---
## [When Do Self-Supervised Representations Help Speech Restoration?](https://arxiv.org/abs/2610.30869)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-10-23
- **一句话贡献**：本文追问"SSL特征清洗是否总利于语音恢复"，通过t-SNE与Spearman相关分析发现感知相关性坍缩现象：轻度退化为SSL特征距离与感知质量强相关，一旦超过临界退化严重度，相关性崩溃，最小化SSL损失不再带来质量提升。据此提出Early Restoration Injection（ERI），将恢复主干中间层的部分恢复特征经轻量条件网络注入SSL，缓解坍缩。在VoiceFixer测试集上ERI取
- **关键技术点**：主流SSL特征清洗方法默认"clean-degraded的SSL特征距离越小、恢复质量越好"，该假设从未被检验；在强噪声、窄带、削波、丢包等严重退化下，清洗目标与感知恢复目标实际失配，SSL损失梯度失效。
- **主要指标**：- PESQ：2.82（全场最优，较SEMamba++的2.76提升0.06，较最强回归基线TF-GridNet的2.47提升0.35） - ESTOI：0.71（最优，vs 0.68）；LPS：0.92（最优） - OVRL：3.10；UTMOS：3.86（仅次于SIDON的3.97）；RTF从0
- **代码**：暂无 | **Demo**：暂无

---
## [Noisy Target Training Meets Drifting for Weakly-Supervised Speech Enhancement](https://arxiv.org/abs/2610.32870)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-10-26
- **一句话贡献**：针对弱监督语音增强中 NyTT 因训练目标含噪而残留噪声的问题，本文引入基于无配对干净语音的 Sinkhorn drifting 损失，在语音质量评估（SQA）模型 UrgentMOS 的潜空间中把增强分布推向干净分布，同时保留 NyTT 的波形级保真监督。在 VoiceBank-DEMAND 上，方法在不损失 SI-SDR（18.58 dB）的前提下将 PESQ/DNSMOS/UTMOS 从 2
- **关键技术点**：标准监督训练（CTT）依赖人工加噪合成配对数据，与真实录音存在声学域不匹配；NyTT 用观测含噪信号本身作目标从而可用真实数据，但其最优解理论上必然残留噪声，mean-teacher 等变体（NyTT+）也仍未显式促使增强语音分布匹配干净语音分布。
- **主要指标**：- VBDM：NyTT+ w/ UP-Drift SI-SDR 18.58 dB、PESQ 2.69、DNSMOS 3.59、UTMOS 3.93 - 对比 NyTT+ 基线：PESQ +0.06、DNSMOS +0.06、UTMOS +0.12，SI-SDR 持平 - 对比无配对 DriftSE：
- **代码**：暂无 | **Demo**：暂无

---
## [TIMUSE: Text-Initialized Masked Semantic Token Modeling for Universal Speech Enhancement](https://arxiv.org/abs/2610.34814)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：该文针对离散 token 通用语音增强中"感知质量-保真度"取舍问题：生成式模型易产出听感自然但篡改语言内容或说话人音色的语音。作者提出两阶段框架 TIMUSE，先用 LoRA 微调预训练文本扩散语言模型，以掩码生成建模从退化语音中恢复干净的语义 token，再用条件流匹配重建 24 kHz 波形并保留原始退化语音作为声学参考。在 URGENT 2026 系统级评测中 6 项指标 5 项取得离散系
- **关键技术点**：通用语音增强需同时去除噪声、混响、带宽受限、削波及复合失真。连续域方法直接估计波形或声学特征，感知质量受限；离散 token 方法将增强转化为序列生成，感知质量强但存在质量-保真权衡。已有工作先生成声学 token 负担重，或用流匹配但语义恢复阶段建模能力不足，缺乏双向语言先验。
- **主要指标**：- URGENT 2026 DNSMOS OVRL：3.225，全部系统最高 - BAK：4.093；NISQA：4.042（连续域最佳仅 3.952） - 内容准确率：80.61%，说话人相似度 0.640（较离散基线 0.592 提升 0.048） - 同配方控制实验：AATC 内容准确率 79
- **代码**：暂无 | **Demo**：https://cantabile-kwok.github.io/timuse/

---
## [Virtual-Flow: Virtual Microphone-based Speech Enhancement via Semi-supervised Flow Matching](https://arxiv.org/abs/2611.11130)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-11-08
- **一句话贡献**：虚拟麦克风估计（neural-VME）想用小型阵列等效大阵列，但监督式扩展需要每个虚拟位真值、数据集随 VM 数爆炸。Virtual-Flow 把 VME 建成条件 flow matching 生成任务并只依赖伪目标：利用"直达路径语音在 RM 间只是时延叠加"这一先验，用激励语音估计各 RM 时延、在 μ±3σ 等距网格取虚拟时延、生成 RM 时移相干叠加的伪 VM 谱，配合真实 4-rm 输入
- **关键技术点**：消费设备麦数≤4 限制空间分辨率；已有 VME 单 VM 或需真值多 VM；判别式网络难当生成任务、GAN（Spatial-Magnifier）训练不稳且仍要目标；大规模 VM 数组的最优排布无解。
- **主要指标**：- VM-BF PESQ（4麦生成12虚拟麦）：半监督 Virtual-Flow 2.79±0.02 > 有真值的 Spatial-Magnifier 2.61±0.06、FlowSE 2.40、SGMSE+ 2.38；SI-SDR 10.3 dB vs 未处理 −11.4 - 上界差距：16 物理
- **代码**：暂无 | **Demo**：暂无

---
## [Textraction: Unified Text-Guided Speaker Extraction and Enhancement for Single- and Multi-Channel Audio](https://arxiv.org/abs/2611.12493)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-11-09
- **一句话贡献**：现有文本引导提取消要 LLM 嵌入（贵）要么只支持单通道/绝对方位、无法表达 keep/remove 指令极性。Textraction 用一个统一网络覆盖单/双通道、语义/空间提示与增强任务：SC/MC 专用编码器+5 个共享 TF-Locoformer 块，提示与 SC/MC 身份经 cross-attention 注入每一层，一次前向直接输出目标，无分离-选择两阶段；文本侧用对比微调的轻量 E
- **关键技术点**：注册语音/摄像头/阵列几何等条件常缺失；LLM 嵌入器计算重且需 LoRA 微调；冻结 CLAP 对指令极性不敏感（keep/remove 余弦近重合）；既有工作不联合单/多通道、不支持任意 keep/remove 组合或相对空间关系。
- **主要指标**：- 属性提取：MC SI-SDR 11.11 dB / STOI 0.797 / WER 76.1→33.3%；SC 10.83 dB（语义提示下第二麦仅 +0.28 dB，作者如实分析） - 空间引导提取：SI-SDR 10.53 dB，接近用 oracle DOA 的 SSF 与 oracle 
- **代码**：暂无 | **Demo**：https://aviad3189.github.io/Textraction/

---
## [Learning Temporal Stabilization for Double-Talk-Robust Delay Estimation in Acoustic Echo Cancellation](https://arxiv.org/abs/2611.33689)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-11-26
- **一句话贡献**：AEC自适应滤波器须先补偿远端参考与麦克风的体时延才收敛，GCC-PHAT在短分析窗持续双讲下产生与真峰同样尖锐的伪峰，灾难性时延跳变且经典中值滤波/置信门控都难压制。本文保留GCC-PHAT为完全不可训练backbone，仅在时延-滞后相关图上叠加13.2K参数因果2D CNN稳定器，利用"真实时延呈持续脊线、双讲伪峰为瞬时尖峰"时序先验甄别。对比调优经典估计器与WebRTC AEC3匹配滤波器
- **关键技术点**：作者压力测试表明学习型TDE在干扰/低SNR/强混响/喇叭非线性/噪声参考下不如GCC-PHAT，全学习前端MAE高达100-200ms——替换前端路线失败；真正脆弱点仅在算法时延受限下的短窗持续双讲，中值滤波只消一半损伤（21.5→11.7ms），峰锐度门控几乎无效，遗留问题本质是峰的时序可信度判别。
- **主要指标**：- 恒延+持续双讲：MAE 2.0ms（经典GCC-HT 10.1/AEC3-mf 9.8ms）、粗差2.7%（vs 17.3%/15.3%） - 频繁跳变：3.9ms vs AEC3-mf 20.5ms（约5倍）；真实1A/1B：4.1/5.3ms vs 12.2/14.7ms；100-400ms
- **代码**：暂无 | **Demo**：暂无

---
## [Neural Microphone-Beamforming Fusion for Array-Agnostic Speech Enhancement with Smart Glasses](https://arxiv.org/abs/2612.07338)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-12-07
- **一句话贡献**：针对智能眼镜多通道语音增强需在未见麦克风阵列几何上保持性能的问题，论文系统比较了原始麦克风信号与max-WNG波束器输出两种输入表征，发现二者频段互补：低频麦克风占优，高频及大几何扰动下波束输出更稳。作者提出固定分频与可学习线性两种融合模块，并配合在眼镜框上逐样本随机生成阵列的训练策略实现阵列无关。在WSJ0仿真中，小骨干FT-JNF经随机阵列训练后，可学习融合在未见随机阵列上ΔSI-SDR达13
- **关键技术点**：端到端多通道增强网络多在固定阵列上训练，几何扰动后性能崩塌（SpatialNet大扰动下ΔSI-SDR由22.9 dB跌至9.6 dB）；波束域输入鲁棒但损失低频空间细节，何种输入更利于跨阵列泛化缺乏系统研究。
- **主要指标**：- FT-JNF随机阵列训练在未见随机阵列测试：B-Dep/B-Ind融合ΔSI-SDR 13.8/13.7 dB，超麦克风基线12.4与波束基线10.5 dB；WER 9.4%对基线15.7/16.0%。 - 参考阵列训练直接泛化时波束输入优势显著：test-random下BF基线8.0 dB对M
- **代码**：暂无 | **Demo**：暂无

---
## [SWORD: Word-Level Fusion of Enhancement Variants for Noise-Robust Semantic Speech Transmission](https://arxiv.org/abs/2612.11801)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-12-09
- **一句话贡献**：语义传输只发转录文本与说话人嵌入以省带宽，但麦克风噪声会让识别器听错，接收端TTS把错词流畅复述且无从察觉。本文提出SWORD：发送端对同一录音生成5个增强变体（原始、MTL-Mimic、TF-GridNet三种观察相加混合），同一Whisper逐一解码后对齐成混淆网络，LambdaMART词级选择器依投票份额、整句置信度、强制对齐声学分等32维特征在分歧槽位选词。在LibriSpeech 109
- **关键技术点**：语义发送端以转录为唯一载荷，识别器噪声下听错即是成品错误；在识别器前级联增强器常因处理伪影反使WER升高；现有方法要么每条录音只选一路信号（Conf-OA），要么对5份转录多数投票（ROVER），无法利用"某词只被少数变体说对"的词级互补性。
- **主要指标**：- 全条件WER（Whisper-base）：SWORD 12.41%/12.79%/23.73%（域内A/B、说话人无关），较beam search低1.8–4.0点，较Conf-OA低2.9–6.2点 - 恶劣噪声（0–5dB）：较beam search低3.2–12.0点，较Conf-OA低4
- **代码**：暂无（论文承诺录用后开源） | **Demo**：暂无

---
## [Latency Controllable Speech Enhancement](https://arxiv.org/abs/2612.30650)

- **方向**：语音前端 | **子方向**：Enhancement | **评分**：7/10 | **日期**：2026-12-21
- **一句话贡献**：流式语音增强的延迟预算从助听器的几毫秒到电话/离线场景的数百毫秒不等，由于延迟-质量存在权衡，现有方法须为每个预算单独训练模型，部署维护代价高。本文提出延迟可控框架：在因果Conv-TasNet骨干中插入延迟控制适配器（LCA），每个适配器对应一种空洞卷积lookahead配置，推理时选择适配器即可运行时切换延迟。单模型支持7种延迟模式，各操作点上SDR/DNSMOS反超逐延迟专用模型，推理MAC
- **关键技术点**：lookahead越大越能利用未来上下文区分语音与噪声、提升增强质量，但延迟预算高度依赖应用：助听设备为避免直声与处理声混合产生的梳状滤波染色仅容几毫秒，电话/VoIP约百毫秒，离线广播可达数百毫秒。现有SE系统均按单一固定lookahead训练部署，支持多预算需维护多个完整模型，开发、验证与部署复杂度高。
- **主要指标**：- SDR平均增益（对比7个逐延迟独立模型）：标准编码+0.13dB，超低延迟编码+0.53dB - 关键对比：5ms因果模式下LCA较纯因果Conv-TasNet SDR提升+0.45dB（源自大lookahead系统的蒸馏） - 支持7种延迟所需参数：LCA共享16.5M / 不共享24.5M 
- **代码**：暂无 | **Demo**：暂无

---
