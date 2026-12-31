# SPEECH LM CODEC（按评分降序）

共 50 篇

## [EntangleCodec: A Unified Discrete Audio Tokenizer via Semantic-Acoustic Entanglement](https://arxiv.org/abs/2606.02739)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：9/10 | **日期**：2026-06-01
- **一句话贡献**：现有音频分词器难以同时支撑理解与生成：重建导向codec声学保真但语义匮乏，语义导向分词器多采用语义/声学双流结构造成冗余与错位。EntangleCodec提出在量化前通过CLIP式对比学习，将音频与LLM生成的多维rich caption对齐，把语义-声学信息纠缠进单一共享表征流，并配Rectified Flow扩散解码器。重建UTMOS 3.96接近专用codec（Xcodec2 4.02）；
- **关键技术点**：音频语言模型需要既语义丰富又声学保真的离散token，但重建导向与语义导向两类tokenizer各执一端；后者多采用独立语义流+双编码器，需要后期融合，且监督多为ASR文本，丢失说话人、情感、韵律、声场与音乐结构等非文本语义。作者认为双流分离是冗余的根源，主张在单编码器内于量化前一次性纠缠语义与声学。
- **主要指标**：- 重建：Speech UTMOS 3.96（次佳Xcodec2 4.02）、LibriTTS UTMOS 3.94 - 理解（同Qwen3-0.6B）：MMAU-mini 34.2(+1.5)、MMAU 35.1(+2.5)、MMAR 34.3(+7.4) - 缩放：8B得56.2/52.6/42
- **代码**：https://github.com/luckyerr/EntangleCodec | **Demo**：暂无

---
## [LILAC: An Idempotent Neural Speech Codec](https://arxiv.org/abs/2608.05727)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：9/10 | **日期**：2026-08-06
- **一句话贡献**：现有神经音频编解码器不是幂等的——12 个基线系统在单次解码-重编码周期中平均至少重写 15% 的 token，多次循环后质量严重退化。LILAC 是首个在设计上保证幂等的全卷积 24kHz 语音编解码器（0.75 kbit/s, 9.375Hz），利用可逆分析变换（可逆 1×1 卷积 + 加性耦合块）和有限标量量化（FSQ）实现结构级幂等性保证。在 LibriSpeech 和 LibriTTS-
- **关键技术点**：神经编解码器作为 token 接口在语音生成管线中广泛使用，但重编码解码输出会导致 token 漂移：EnCodec 一次循环后仅 80.5% token 一致，Mimi 32.9%，FocalCodec 10.9%，DAC 1.7%。现有方法（Code Drift, ICASSP 2025）通过辅助损失缓解但无法消除。
- **主要指标**：- LibriSpeech: UTMOS 4.14, dWER 0.101, PESQ 2.60, STOI 0.935, SI-SNR +2.2 dB - LibriTTS-R: UTMOS 4.24, dWER 0.086, PESQ 2.60, STOI 0.944, SI-SNR +6.0 
- **代码**：https://github.com/Rick-McCoy/lilac-codec | **Demo**：https://rick-mccoy.github.io/lilac-demo

---
## [Speaker-Normalized Semantic Speech Tokens via Iterative S2U-T2U Refinement](https://arxiv.org/abs/2608.16235)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：语义语音 token 应保留语言内容、抑制说话人与时长信息，但现有 S2U tokenizer 常继承这些声学因素。本文提出 ISTP（迭代语义 token 提纯）：通过迭代 S2U-T2U 交替训练，以 T2U 预测与文本一致性作为提纯信号，逐步将对齐导向文本可预测的 token 空间。中英文实验表明 S2U-T2U 一致性强鲁棒提升（WER 降 72.0%-86.7%，BLEU 增 58.88
- **关键技术点**：现有 S2U tokenizer（如 HuBERT 量化）保留说话人、韵律和时长信息，同内容不同说话人产出不同 token 身份或序列长度，给 T2U 建模和隐私带来困难。已有方法依赖声学扰动（R-Spin）、并行话语（PINT）或对齐约束，且 BT4ST/DUB 等 T2U 反向翻译仅生成伪数据、不改动 tokenizer 本身。
- **主要指标**：- S2U-T2U 对齐：T0→T4 WER 相对降 72.0%-86.7%，BLEU 增 58.88-73.39 - TTS 英文 WER：Iter0 1.80 / Iter4 1.97，SIM 0.63→0.71；对比 CosyVoice3 2.02/0.72、MaskGCT 2.62/0.71
- **代码**：暂无 | **Demo**：暂无

---
## [Compressing Streaming Neural Audio Encoders via Latent-Space Distillation](https://arxiv.org/abs/2609.04102)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：针对Apple端上Dictation等常驻音频tokenizer与稀疏激活大模型共享DRAM预算的问题，本文提出在预量化潜空间做编码器蒸馏的压缩配方：学生编码器在平方误差目标下回归教师逐帧潜变量，仅加一层仿射层弥合宽度差，无需标签、无需微调即以2.8倍压缩在六组师生对中的五组保持相对WER损失≤1.9%，并比同容量独立训练的tokenizer相对改善3.9%。
- **关键技术点**：系统级Dictation的tokenizer（每80ms输出一个向量）常驻内存且与IFP剪枝的200亿参数稀疏模型共享DRAM预算，需至少2.8倍参数压缩且不损失识别精度。若在离散token或解码器输出上蒸馏，前者须穿过不可微argmin，后者让学生容量浪费在端上并不存在的解码器上，故目标选在量化与bridge之前、两种token接口共享的末层潜变量。
- **主要指标**：- Stage-0三对师生：WER +0.4%/+1.9%/+0.8% - 同容量独立训练基线12.36、蒸馏学生11.90 → 相对改善3.9% - Stage-1：J1 +1.5%、J2 -5.3%（全部反超教师）、J3 +7.7%（最大退化） - 消融：教师质量是学生WER最强预测因子；两种接
- **代码**：暂无 | **Demo**：暂无

---
## [DTM-Codec: Dynamic Token Masking for VFR Speech Coding with Efficient Boundary Selection](https://arxiv.org/abs/2606.29480)

- **方向**：语音前端 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-06-28
- **一句话贡献**：本文提出动态Token掩码策略（DTM-Codec）用于可变帧率语音编码。针对语音中不同帧信息密度不同的问题，自适应地调整编码比特分配，对高信息密度帧精细编码，对低信息密度帧粗略编码。在保持音质的前提下显著降低比特率。
- **关键技术点**：可变帧率编码器-解码器框架，动态掩码模块预测各帧的信息重要性。
- **主要指标**：比特率降低30%的同时保持相同主观质量MOS分数。
- **代码**：暂无 | **Demo**：暂无

---
## [OLIVE: View-Augmented Latent Prediction with Waveform Reconstruction for Speech SSL](https://arxiv.org/abs/2606.30356)

- **方向**：语音前端 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-06-29
- **一句话贡献**：本文提出视图增强的潜在预测框架OLIVE用于语音自监督学习。通过在表示学习过程中引入多种视图增强（时频变换、噪声添加等），同时结合波形重建目标，提升模型对下游任务的泛化能力。在多个语音任务上验证了方法的有效性。
- **关键技术点**：多视图对比学习框架，共享编码器和多个视图增强变换。
- **主要指标**：在下游任务上相比单一视图SSL方法相对提升10-15%，同时改善波形重建质量。
- **代码**：暂无 | **Demo**：暂无

---
## [EffVOC: Low-Delay Efficient Speech Waveform Reconstruction from Spectral Representations Without Phase](https://arxiv.org/abs/2609.04226)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-07-14
- **一句话贡献**：EffVOC 面向无相位谱表示的低延迟语音波形重建。现有方法中，Griffin-Lim 算法（GLA）算法延迟极高；RTISI 系列在 20 ms 延迟下质量骤降；DiffPhase、BAPEN 等神经网络方法依赖整句重建、延迟无限；BigVGAN、Vocos、MelFlow 等生成式声码器普遍存在 32 ms 以上延迟。EffVOC 在已有 20 ms 低延迟声码器基础上统一支持幅度谱与 Mel
- **关键技术点**：GLA 及其快速变体需大量迭代、算法延迟极高；RTISI 虽延迟 20 ms，但缺少前视致重建精度严重下降。神经网络方法用生成式手段大幅提升质量，但依赖整句重建或延迟超 32 ms；MelFlow 用流匹配实现实时，仍为 32 ms 延迟。低延迟声码器目前仅支持 Mel 输入与宽带合成，幅度谱输入及更高带宽的适用性尚无定论。
- **主要指标**：- MOS：F=64 幅度谱 4.17、F=32 Mel 4.15，对比 MelFlow 3.95、GLA 3.95、RTISI-DM 2.76，真实语音 4.20 - PESQ-WB：F=64 幅度谱 4.31（优于 BAPEN 4.26）；POLQA 4.45；LPS 0.976；ESTOI 0
- **代码**：暂无 | **Demo**：暂无

---
## [Rethinking Speech Codecs: From Compression to Autoregressive Generative Modeling](https://arxiv.org/abs/2609.04237)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-07-27
- **一句话贡献**：主流神经语音编解码器以压缩保真为目标训练，其离散 token 序列缺乏自回归建模所需的时序条件依赖，统计分布偏离自然语言的 Zipf 幂律，与 LLM 的下一个 token 预测范式严重错位，导致语音大模型续训效率低下。本文提出 ARDDS 编解码器训练框架：在 codec 训练中引入辅助自回归解码器，通过温度控制的软量化实现梯度回传，显式约束 token 序列的自回归可预测性；同时提出异构下采样
- **关键技术点**：现有语音编解码器以多尺度梅尔谱重建损失、LSGAN 判别损失等联合优化，仅关注率失真与感知质量，对 token 序列的时序结构没有任何约束。作者统计发现各代表 codec 的 token 频率-排名关系明显偏离文本 Zipf 幂律分布，token 缺乏可预测的条件依赖；且第一层语义 token 速率（如 XCodec 50 Hz）远高于对应文本，增加语音大模型续训练负担。这是"压缩目标"与"生成目标"的结构性错位。
- **主要指标**：- XCodec:ARDDS 下游：StoryCloze 70.1%（+6.4）、AISHELL-I CER 2.5%（-2.7）、SeedTTS WER 2.3%（-2.4） - 编解码器内在质量：重建 WER 4.13、SPKSIM 0.88、UTMOS 4.30、PESQ-nb 3.53，与基
- **代码**：暂无 | **Demo**：暂无

---
## [Dissecting Sensitivity to Training Language in Self-Supervised Speech Learning Using Neural Audio Codec Tokens](https://arxiv.org/abs/2607.26350)

- **方向**：自监督学习、语音表示 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-07-28
- **一句话贡献**：本文系统分析基于神经音频codec（NAC）token的自监督学习（SSL）中的语言敏感性。实验表明：下游性能对NAC训练语言不敏感，但强烈依赖于SSL预训练语言。这一发现表明单个NAC可以跨语言重用，而SSL预训练语言与目标语言对齐至关重要。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- RQ1：DAC训练语言对重建语音下游性能影响有限，CoV < 3.38% - RQ2：SSL预训练语言敏感性强，CoV达42.99% - RQ3：固定SSL预训练语言后，NAC训练语言影响有限，CoV < 3.90% - 结论：NAC可跨语言重用，SSL预训练语言需与目标语言对齐
- **代码**：暂无 | **Demo**：暂无

---
## [Multi Codec Discrete Diffusion Model for Text Guided Speech Inpainting and Editing](https://arxiv.org/abs/2608.06424)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-08-05
- **一句话贡献**：语音修复（inpainting）和编辑（editing）需要在不完全重新合成整个语音的情况下重建或修改缺失/错误区域。离散扩散天然适合该任务，因为它能迭代精炼 mask token 同时联合条件于左右声学上下文。SIEDD 提出分层多码本离散扩散框架 HiCoDD，遵循 RVQ 粗到细生成顺序，将先前生成的 codebook 表示为干净承诺声学上下文，仅对当前精炼 codebook 应用扩散。在 
- **关键技术点**：语音编辑中，自回归编解码器语言模型按固定因果顺序生成，无法同时利用左右上下文，早期错误会传播。离散扩散可同时条件于双边上下文并反复精炼，但简单将所有 RVQ codebook 扁平化处理会忽略粗到细的层次依赖。
- **主要指标**：- 语音编辑：WER 0.121（最佳），SIM 0.98（最佳），MCD 270.0（最佳），F0 Dist. 8.57，Energy Dist. 0.005 - 对比 VoiceCraft（WER 0.124, SIM 0.97, MCD 392.25）和 SSR-Speech（WER 0.14
- **代码**：https://github.com/iftachShoham/SIEDD | **Demo**：暂无

---
## [BiMTokenizer: Preserving Semantic-Acoustic Balance in Low-Bitrate Speech Tokenization via Bidirectional State-Space Modeling](https://arxiv.org/abs/2609.00562)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：语音编解码器面临声学保真与语义保真的冲突。近期方案普遍采用双塔架构解耦语义与声学建模，但结构开销巨大。本文回归单塔范式，提出BiMTokenizer——约1.1 kbps的低码率编解码器，采用双向状态空间骨干结合残差球面网格量化（RSLQ）。实验在干净与噪声环境下均取得最优声学重建与最低WER，参数量不足双塔基线一半，下游语音理解任务上展现强语义表征。代码与权重已开源。
- **关键技术点**：传统低码率编解码器难以兼顾声学重建与语义保真；双塔架构虽缓解冲突却带来参数冗余。
- **主要指标**：- 码率：约1.1 kbps - WER：低码率基线中最低 - 参数量：不足双塔基线一半
- **代码**：暂无 | **Demo**：暂无

---
## [CRAW: Codec Robust Audio Watermarking](https://arxiv.org/abs/2609.03107)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-02
- **一句话贡献**：语音克隆技术使合成语音日益以假乱真，现有后验式音频水印在神经编解码器与降噪器下几乎全部失效。本文提出CRAW，在TimbreWatermark基础上用四项互补组件解决鲁棒性与保真度矛盾：扩宽的失真层（含FACodec再合成）、Q-Former式注意力池化、PESQ梯度推理期感知掩蔽、以及Rep3纠错码。CRAW在FACodec/EnCodec/TiCodec上F1达0.982/0.987/0.82
- **关键技术点**：O'Reilly与RAW-Bench证实现有后验式水印（WavMark、AudioSeal等）在低码率神经编解码器或降噪器下检测率塌缩趋近随机，因为"再合成"变换整体重建波形而水印信号幅度远低于语音主体；生成式水印虽构造鲁棒却无法对已存在音频水印。CRAW目标是在后验范式内同时获得对神经再合成攻击的鲁棒性与高感知保真度。
- **主要指标**：- FACodec：CRAW 0.982 vs 最强基线AWARE 0.149 - EnCodec 6kbps（未见）：0.987 vs AWARE 0.252 - TiCodec（未见）：0.826 vs AWARE 0.075 - 降噪0dB（未见）：CRAW 0.944/0.956 - 保真度
- **代码**：https://github.com/DavidC1212/craw | **Demo**：https://davidc1212.github.io/craw-audio-samples/

---
## [PACodec: A Low-bitrate Neural Speech Codec with Parallel Additive Vector Quantization](https://arxiv.org/abs/2609.03363)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：针对RVQ顺序依赖导致码编解码器码率难以下降的问题，提出并行加性矢量量化（PAVQ）的低码率神经语音编解码器PACodec。PAVQ采用"全局—局部—全局"设计，多个独立VQ并行量化同一全局特征、结果相加聚合。PACodec仅用4个码本大小为128的VQ即实现1.4 kbps（16kHz）与4.2 kbps（48kHz）码率，在同等音质前提下较基线省流约30%，参数量仅6.7M为所有模型中最小。
- **关键技术点**：主流神经语音编解码器皆采用残差矢量量化（RVQ），VQ间顺序依赖、逐级细化使得进一步降低码率困难，且不利于语音解耦任务。HiFi-Codec的GRVQ按通道分组引入部分并行但仍有RVQ依赖，SQCodec的FSQ需超大码本。PACodec从量化结构入手，用并行加性聚合替代残差迭代。
- **主要指标**：- 1.4kbps：LSD 0.89、STOI 0.93、UTMOS 3.80、DNSMOS 3.26 - 4.2kbps：LSD 0.78、UTMOS 3.93、DNSMOS 3.17 - 同音质省流约30%（600bps/1.8kbps） - 消融：删VQ1→WER/CER升高（内容）；删VQ4
- **代码**：暂无 | **Demo**：https://anonymity225.github.io/PACodec/

---
## [Masked Autoregressive Speech Enhancement with Continuous Neural Audio Codec Representations](https://arxiv.org/abs/2609.03940)

- **方向**：语音前端 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：针对基于NAC的SE研究大多依赖离散token、且缺少对不同解码策略权衡的系统研究，本文提出掩码自回归语音增强（MARSE），在连续NAC编码器输出上把迭代解码建模为分块自回归概率过程。在相同Conformer、相同DAC与训练设置下比较因果/非因果随机/非因果oracle三种解码策略。MARSE性能与开销介于C-NAR与C-AR之间，可灵活权衡。
- **关键技术点**：基于token的SE因离散量化损失对音质与可懂度至关重要的声学细节；近期研究证明使用DAC量化前的连续表示为音质与可懂度带来显著提升。同时token类方法通常各自固定一种解码策略、实验设置各异，缺少对"解码策略"维度的公平对比。
- **主要指标**：- Libri1Mix（N=10）：MARSE-causal SIG 3.62/dWER 12.68/GFLOPs 1912 - 基线：C-AR 3.64/20.89/3856；C-NAR 3.60/12.84/1235 - 域外LibriDEMAND：MARSE-causal 3.54/3.11/
- **代码**：https://yotofujita.github.io/marse | **Demo**：https://yotofujita.github.io/marse

---
## [StreamWSR: Streamable and Lightweight Waveform-Domain Neural Speech Super-Resolution](https://arxiv.org/abs/2609.03381)

- **方向**：语音前端 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：提出StreamWSR，全因果、轻量化的波形域语音超分辨率模型。针对现有语音SR依赖声码器重构或显式相位预测、难以零前瞻流式推理的问题，采用紧凑帧级波形表征和因果长短期建模骨干，在波形域端到端预测高频分量。在VCTK-0.92数据集8/4/2kHz→16kHz三档设置下，以仅9.03M参数、2.12G FLOPs取得与代表性基线相当或更优的质量与可懂度，支持零前瞻流式推理。
- **关键技术点**：语音SR需低算法时延还原缺失高频分量。波形域方法计算代价高或时延大；mel类需外接声码器，STFT类相位缠绕难以建模，显式幅相预测结构复杂，均难在零前瞻约束下兼顾信息保留与端到端优化。
- **主要指标**：- 8kHz：LSD 0.73/ViSQOL 4.68；4kHz：0.92/4.27（优于TRAMBA）；2kHz：1.03/3.81 - 复杂度：9.03M参数、2.12G FLOPs（约为UDM+ 189G的1%） - 消融：频谱判别器换波形域后2kHz ViSQOL降至3.78
- **代码**：暂无 | **Demo**：https://tian1507.github.io/StreamWSR/

---
## [Clean Accuracy Does Not Guarantee Provenance Robustness: A Prospective Codec-Stress Evaluation of Audio Attribution](https://arxiv.org/abs/2609.07981)

- **方向**：语音前端 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-07
- **一句话贡献**：音频溯源归属（判断合成话语由哪个系统产生）在干净 benchmark 上报告接近满分，但分析师实际拿到的音频通常经过转码，性能大幅衰减。本文提出前瞻注册式测量协议：在训练任何归属模型前用保真元数据固定分析区域，评估单阶段 codec 转码后的 closed-set 归属。实验显示 WavLM-Base+ 在 support 内损失 53.5 与 70.3 点 Macro-F1，W2V2-BERT 
- **关键技术点**：音频溯源归属检测在实际取证中面对的音频几乎都经过转码传输，而现有评测多在无扰动干净信号上进行，导致近满分精度与真实性能脱节；衰减同时强依赖被测表征类型与 codec 条件，需要一个在训练前就固定评估范畴、避免选择偏差的协议。
- **主要指标**：- support 内损失：WavLM-Base+ 53.5 [43.5,63.6] 与 70.3 [63.0,77.5] Macro-F1；W2V2-BERT 2.0 61.0 [56.8,65.1] 与 49.8 [41.6,57.9] - 单一 support 网格内 WavLM 损失范围 -
- **代码**：暂无 | **Demo**：暂无

---
## [StreamAlign: Streaming Text-Aligned Speech Tokenization](https://arxiv.org/abs/2609.09719)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-09
- **一句话贡献**：StreamAlign 提出流式文本对齐语音分词框架：通过字符级 RNN-T 对齐与词级 ASR 引导的在线声学-文本对齐，配合 LLM 子词级聚合解决 ASR-LLM 词表不匹配；并引入前瞻性词边界分类器，将延迟从 560ms 降至 270ms。在 LibriSpeech 上取得最低 WER（4.41）与最高 UTMOS（4.23），其 SLM 在 speech continuation 上人类
- **关键技术点**：现有 text-aligned 分词（TASTE、TASLA）依赖离线 ASR，需完整话语才能分词，无法流式实时处理（延迟约 410ms+300ms）；且 ASR 与 LLM 子词词表不匹配，需在词级复制特征到各子词 token，丢失细粒度声学与副语言信息。
- **主要指标**：- WER：StreamAlign 4.41（SpeechTokenizer 4.63、WavTokenizer 4.95、Mimi 4.82、TASTE 8.38） - UTMOS 4.23（最高）；SECS 0.588；单元率仅 2.97Hz，延迟 270ms - SLM 总体一致率 70.6；
- **代码**：暂无 | **Demo**：https://ishlove77.github.io/StreamAlign/

---
## [UniStream: Multi-Expert Residual Vector Quantization for 48 kHz Causal Streaming Audio Coding](https://arxiv.org/abs/2609.09866)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-09
- **一句话贡献**：本文提出 UniStream，面向语音、音乐与环境声音的全因果 48kHz 流式神经音频编解码器。核心是 ME-RVQ（多专家残差矢量量化）：将每层单一共享码本替换为 4 个专家码本，由确定性 Top-K 路由器仅基于已解码量化状态路由，无需传输专家 ID，仅增加 5.5M 参数即扩展量化容量。配合训练期专属的 OT-CFM 流匹配正则（推理期完全移除），支持 12 kbps（Top-1）与 22
- **关键技术点**：现有 RVQ 类编解码器每层共享单一码本，难以用同一表示空间建模语音、音乐、环境声音的异构声学结构；现有 MoE 方案要么把专家放在量化瓶颈之外，要么需在码流中额外传输路由信息增加开销、阻碍流式部署；FlowMAC/FlowDec 等流式解码器需迭代推理，难以实时。
- **主要指标**：- PESQ/UTMOS/STOI（12k）：2.81 / 3.34 / 0.826；22.5k Top-2 为 3.41 / 3.87 / 0.864 - 语音 Mel-D：T1 8.21（vs EnCodec 13.07）；环境 Mel-D 10.16（vs 13.18） - ViSQOL（T2
- **代码**：暂无 | **Demo**：暂无

---
## [PhaseGAN: High-Fidelity Vocoder via Decoupled Amplitude and GAN-Driven Phase Reconstruction](https://arxiv.org/abs/2609.12918)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：PhaseGAN是一种面向TTS系统的轻量级神经声码器，针对神经网络声码器中最困难的相位重建问题，提出"mel→幅度谱→相位谱"的解耦重建流水线。第一阶段通过mel滤波器组伪逆插值将80维mel谱恢复到513维线性频域，再用ICCRN（Inplace Cepstral Convolutional Recurrent Neural Network）以MSE损失重建幅度谱；第二阶段借鉴计算机视觉中R3
- **关键技术点**：神经声码器重建波形本质上是生成任务，幅度谱重建相对简单（类似插值，输入mel谱已含幅度信息），而相位谱在输入中不含任何信息，且一个幅度谱对应多个听感相同的相位谱，呈"一对多"映射，是制约音质与建模效率的主要瓶颈。现有T-F域声码器（如APNet2、FreeV）多用强监督方式直接拟合相位标签，训练不稳定且易产生频谱伪影；GAN类声码器（HiFi-GAN等）存在训练不稳定与金属感伪影等问题。
- **主要指标**：- LJSpeech单说话人：PhaseGAN（1.63M参数）全面SOTA——UTMOS 4.238（真实语音4.37，HiFi-GAN 4.219/iSTFTNet 4.236/FreeV 4.015）、MOS 4.256、WB-PESQ 3.926、STOI 0.988、MCD 2.108（H
- **代码**：暂无 | **Demo**：https://github.com/phasegan/phasegan-audio-demo

---
## [LACE: Layer-Wise Compression for Dynamic Frame Rate Codecs](https://arxiv.org/abs/2609.17509)

- **方向**：语音大模型（音频编解码） | **子方向**：Codec | **评分**：8/10 | **日期**：2026-09-16
- **一句话贡献**：动态帧率codec通过按段合并帧降低有效帧率，但现有方法要么只支持单码本，要么在多层量化前做一次统一压缩，迫使所有量化层共享同一套分段边界。LACE（Layer-Adaptive Codec Encoding）在每个RVQ量化层独立执行压缩，使各层拥有各自的分段边界，并提出 union alignment 与 boundary anchor 解决层间时长不一致以适配 TTS 训练。实验在 Libr
- **关键技术点**：神经音频编解码器帧率高导致序列过长，增大 Transformer 计算开销，且语音 token 与文本长度失配损害语音语言模型性能。动态帧率codec（CodecSlime 的 DP 法、FlexiCodec 的余弦相似度法、VARSTok 的密度峰值聚类法）通过压缩生成可变长分段降低有效帧率。但 RVQ 具有层次性：浅层捕捉主结构、深层编码细节，深层残差变化更快。现有方法强制所有量化层共享同一分段边界，对多码本codec 是次优的。
- **主要指标**：- 重构 DAC+DP+LACE（22.5Hz，约 8.6kbps）：WER 2.22%、UTMOS 3.81、PESQ 3.08、STOI 0.95、SpkSim 0.98（单次压缩为 4.92%/2.49/1.61/0.86/0.94） - 重构 EnCodec+DP+LACE：WER 2.18
- **代码**：https://github.com/espnet/espnet | **Demo**：暂无

---
## [RubatoCodec: Budgeted Adaptive Speech Tokenization with Streaming Decoding](https://arxiv.org/abs/2610.29434)

- **方向**：语音前端 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-10-22
- **一句话贡献**：可变帧率语音编码器的阈值分配让token数量由内容决定，生成模型需产出的序列长度无法由音频时长确定。本文提出RubatoCodec，基于X-Codec-2骨架，用Adaptive Firing在"精确话语级事件预算"下把50 Hz潜变量切分为变长事件（默认12.5事件/秒），每个事件携带离散码与显式时长，因果解码器支持流式合成。受控实验表明低事件率下自适应分配优于固定帧率；375k小时多语言模型在
- **关键技术点**：低帧率缩短token序列但要求每位置携带更多语言与声学信息；阈值式可变帧率编码的事件数由内容决定，同一设置在五个数据集上实测46.1–81.5事件/秒波动，序列长度与下游建模成本无法仅由音频时长确定，且在数据分布漂移下阈值校准失效。
- **主要指标**：- 12.5 Hz受控深度16：自适应vs固定帧率PESQ-WB 2.556 vs 2.442（+0.114）、dWER 0.62% vs 0.72% - LibriSpeech 2.43 kbit/s深度16：dWER 0.50%全对比最低（Qwen3-TTS-Tokenizer-12Hz为0.5
- **代码**：https://github.com/third-intelligence/RubatoCodec | **Demo**：暂无

---
## [One Waveform, Two Stories: Benchmarking Speech-Acoustic Conflict in Audio-Language Models](https://arxiv.org/abs/2611.00325)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-11-03
- **一句话贡献**：论文提出SAC-Bench，首个系统性评测同一音频内"言语声明与环境声学证据相互矛盾"时音频大模型（ALM）听词还是听声的基准。基于FSD50K的188个声学事件类构建616,031条唯一音频（2,069.9小时）、204万QA，覆盖语义、时间、空间三类共七个任务，配对相容/冲突条件及audio-only对照。对五个开源ALM评测显示：高音频单模态准确率与冲突下大幅退化并存，Event Ident
- **关键技术点**：ALM评测多在言语与环境声一致时进行，模型可靠语言捷径答对而无需真正感知声学事件，故相容条件下的成功无法区分忠实声学定位与文本偏置。已有冲突基准仅覆盖模态间冲突或词汇-韵律/场景级冲突，时间与空间定位基准又缺少矛盾言语声明，跨"何事/何时/何处"的音频内言语-声学冲突长期缺位。
- **主要指标**：- Event Identity（五选一准确率，Qwen3-Omni）：audio-only 84.6%、冲突下39.8%；五模型相容-冲突gap 24.8-46.5pp - 语音跟随率SFR：Identity冲突47.0-80.8%（远超20%随机参考）；Temporal Order最高92.4%
- **代码**：暂无 | **Demo**：暂无

---
## [Speech Tokenizers are Vulnerable: Transferable Semantic Attack and Robust Tokenizer](https://arxiv.org/abs/2611.14929)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-11-13
- **一句话贡献**：语音 tokenizer 是 ASR 与大音频语言模型（LALM）共同的语音前端，但其语义层面的脆弱性此前缺乏系统研究。本文提出 T-SemAttack：以多个代理语义编码器（S3Tokenizer、HuBERT、Whisper、MFCC）构成的集成联合漂移表征空间，并加入心理声学掩蔽约束保持感知质量，实现对 9 个开源/黑盒 ASR 与 4 个 LALM 的可迁移语义攻击。机理分析进一步揭示共享
- **关键技术点**：现有可迁移 ASR 攻击多针对整条识别管线（依赖 CTC 等解码目标），成本高且掩盖了前端表征的作用；已有 tokenizer 研究只评估高斯噪声耐受性，而"抗随机噪声"并不等于"抗语义扰动"。攻击者无需目标模型梯度，仅凭代理模型即可生成对下游 ASR/LALM 通用有效的对抗样本，这是 LLM 化语音系统的安全缺口。
- **主要指标**：- ASR 攻击效果：LibriTTS 平均 WER 61.35%（干净 2.50%），Seed-TTS-EN 81.87%、ZH 50.81%，E2E-VGuard 仅 23.15%/11.26% - 黑盒系统：讯飞 49.61%、GPT-4o-mini-transcribe 46.09%（Lib
- **代码**：https://wxzyd123.github.io/t-semattack | **Demo**：https://wxzyd123.github.io/t-semattack

---
## [Factorized Self-Supervised Speech Tokenization](https://arxiv.org/abs/2611.18898)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-11-17
- **一句话贡献**：针对现有语音分词器把内容、韵律、说话人、录音条件一股脑压进单流离散符号、导致码本膨胀与"微扰即崩"的痛点，Ubisoft La Forge 等提出 Facto：先对 WavLM 第六层自监督特征做线性因子分解 X≈CS，再用一个最小二乘线性估计器把闭集外新说话人的特征直接投影回共享内容空间，经 patch、PCA、k-means 得到低频单码本 token，配 FiLM 条件化 HiFiGAN 重
- **关键技术点**：：离散语音单位需同时编码内容与所有说话人×演绎组合，码本大、下游 LM 复杂。已有解耦方法依赖信息瓶颈、对抗或文本监督，结构复杂且 token 对扰动脆弱；Kamper 等人的线性因子化鲁棒但仅服务闭集训练说话人，提取新音色需已知说话人变换的伪逆，无法开放集使用。
- **主要指标**：- 噪声稳定性 UED：Facto 较基线降低约 50% - 12.5Hz 重合成 WER：5.0 vs Kanade 3.5、MOS 4.37、SIM 0.93 - Seed-TTS 12.5Hz：WER 2.7、SIM 0.94、Spoof-EER 46.4、MOS 4.36、MUSHRA 自然
- **代码**：https://ubisoft-laforge.github.io/speech/facto | **Demo**：https://ubisoft-laforge.github.io/speech/facto

---
## [High-Fidelity Binarized Neural Vocoder](https://arxiv.org/abs/2611.22593)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-11-18
- **一句话贡献**：本文提出首个面向1-bit权重/激活的二值化神经声码器BiVoC，解决现有高保真声码器全精度推理开销大、而直接二值化又导致频谱严重退化的矛盾。方法在其先前RNDVoC框架上，将逆问题建模、值域-零空间分解与细到粗非均匀子带引入1-bit设定，并设计二值卷积单元BCU与混合精度分配策略。LibriTTS上BiVoC仅1.08M参数、1.01G OPs即达PESQ 3.447、VISQOL 4.779
- **关键技术点**：端侧TTS与嵌入式声学设备要求声码器在严格延迟、功耗与内存预算下持续运行，而主流高保真声码器依赖全精度卷积。BNN理论上可带来32倍权重压缩与最高64倍卷积计算削减，但声码合成需精确的谐波连续性与相位结构，把HiFiGAN/Vocos的卷积层逐层替换为二值版本会出现严重的频谱塌落，故BNN此前从未被系统用于神经声码。
- **主要指标**：- LibriTTS：BiVoC M-STFT 0.962、PESQ 3.447、MCD 3.222、VISQOL 4.779、WER 6.98%，1.08M参数、1.01G OPs/5s - BNN对比：HiFiGAN+BNN PESQ 1.246 / Vocos+BNN PESQ 1.829，B
- **代码**：https://github.com/Andong-Li-speech/BiVoC | **Demo**：暂无

---
## [BiSAT: Bidirectionally Aligned Semantic-Acoustic Tokenization for Speech Language Models](https://arxiv.org/abs/2611.30723)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-11-24
- **一句话贡献**：面向语音大模型的低比特率单流tokenizer需同时保留声学与语义信息，现有统一方案在单一特征空间内容易互相干扰，且依赖冻结语义教师的固定对齐目标。本文提出BiSAT：声学支（mel重建）与语义支（CTC）各配独立编码器、码本与解码器，通过共享索引量化按两支联合距离选码，实现无须教师的双向对齐，输出25Hz、375bps单码流。基于其构建BiSAT-TTS（0.5B自回归LM+条件流匹配解码器），
- **关键技术点**：语义增强tokenizer丢弃声学细节、声学导向tokenizer保留过多不利于语言建模的变异；统一tokenizer要么融合表征导致目标干扰，要么以冻结SSL编码器为教师使语义目标静态化；对抗波形重建还会解耦重建质量与码内结构。
- **主要指标**：- 重建（BiSAT-32k，375bps）：LibriSpeech-PC WER 2.15%、SIM 0.976，优于CosyVoice 3（2.26%/0.969）与X-Codec2（2.27%，800bps） - 冻结码理解：EN ASR WER 37.71%（CosyVoice 3为74.1
- **代码**：暂无 | **Demo**：https://seekmind-lab.github.io/bisat-demo

---
## [WaveRVQ: Iterative Residual Vector Quantization in the Waveform Domain for Neural Audio Coding](https://arxiv.org/abs/2611.36921)

- **方向**：语音前端 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-11-30
- **一句话贡献**：神经音频编解码器普遍在潜空间做残差矢量量化（RVQ），逐级量化误差持续累积，低码率下重建质量明显劣化。本文提出WaveRVQ，把残差计算移到波形域：每轮迭代将输入波形与已重建波形之差重新送入共享参数的编码器-量化器-解码器，最终输出为各轮波形分量之和。在与基线完全同码率、同码本数（4.5-6.0kbps）下，该方法在SoundStream/EnCodec/DAC三种骨干上一致占优：噪声条件联合编码
- **关键技术点**：常规RVQ在潜域逐级量化残差，解码器只能看到聚合后的量化潜码，前级量化造成的实际波形失配无法被后续量化针对性修正，导致低码率时感知质量与说话人相似度受损。
- **主要指标**：- 联合编码增强（SoundStream，噪声条件）：PESQ 1.88 vs RVQ 1.74，WER 12.7% vs 15.4%，SPK-Sim 0.636 vs 0.550 - 主观评测：噪声MOS 3.51±0.11 vs 3.23±0.12（p=0.0004）；混响MOS 2.32 vs
- **代码**：暂无 | **Demo**：暂无

---
## [I, ERICA: Intelligent Embodied Real-time Interactive Codec Agents](https://arxiv.org/abs/2612.41148)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：本文提出 ERICA，首个端到端的光照真实、全身实时的 VR Codec Agent 系统，解决现有语音对话模型仅以"声音或平面屏幕头像"存在、无法与用户共享 3D 空间的问题。系统串联语音引擎（VAD→ASR→1B LLM→扩散头 TTS）、面部 GAN、身体 DiT 与 256k 高斯头像解码器，贯通 12.5Hz 音频、25Hz 面部、30Hz 身体至 120Hz 渲染的多时钟域。TTS 实
- **关键技术点**：语音对话模型虽流利，但以音频或 2D 屏幕呈现，存在"蒙娜丽莎效应"（面部无法随用户移动互向注视）；SARAH 使用现成语音而非协同设计模型，MIBURI 无 3D 用户追踪，缺少跨模态协同设计的一体化具身方案。
- **主要指标**：- TTS：自训练版 WER 1.14%、UTMOS 4.09、SpSim 0.954，对比基线 CSM（WER 2.10%/UTMOS 3.72）与 Kyutai（WER 1.07%/UTMOS 3.26），音质大幅领先 - 面部：Sync 0.906（基线 Fallingwater 0.696、
- **代码**：暂无 | **Demo**：暂无

---
## [LatentAttack: A Black-Box Framework for Audio Watermark Removal in Neural Codec Latent Spaces](https://arxiv.org/abs/2612.40493)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：8/10 | **日期**：2026-12-24
- **一句话贡献**：针对现有音频水印（尤其是嵌入神经编解码器潜空间、抗重合成型水印）的安全假设，本文提出LatentAttack：首个在黑盒设定下（仅需公开的嵌入器，无需检测器）于神经 codec 连续潜空间中去除水印的框架。其核心是训练一个轻量 Conformer 残差生成器，从带水印潜码中预测并减去水印残差，再经解码器重建音频。仅用 AlignMark、VoiceMark、NeuMark 三种潜空间水印的成对数据
- **关键技术点**：业界普遍将鲁棒水印直接嵌入 neural codec 的潜空间，认为"检测器闭源、嵌入方式不透明"即可防去除；而传统信号级扰动或端到端重合成攻击对这类水印效果有限。现有攻击要么需要访问检测器/嵌入密钥，要么以严重音质损失换取去除率，潜空间水印的"黑盒不可破"假设从未被系统检验。
- **主要指标**：- 检测攻击：Mimi 版 LatentAttack 使 VoiceMark/NeuMark/AudioSeal/WavMark 的 TPR 降至 0.00–0.01、BER≈0.50；Fish S2 版 AlignMark TPR 0.04、Perth 0.00 - 音质：平均 PESQ 3.23
- **代码**：暂无 | **Demo**：https://latentattack.github.io/latentattack-demo/

---
## [P2PSynCodec: An Ultra-Low-Bitrate Neural Speech Codec with Plain-to-Pseudo Synergistic Vector Quantization](https://arxiv.org/abs/2606.05876)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-06-03
- **一句话贡献**：大多数神经语音codec使用残差向量量化(RVQ)，后续VQ贡献更少但消耗相同比特率，效率低下。提出P2PSynCodec，使用Plain-to-Pseudo协同向量量化器(P2PSVQ)的超低比特率神经语音codec。P2PSVQ包含一个plain VQ和多个pseudo VQ。Plain VQ通过量化产生基本token，pseudo VQ通过神经预测生成辅助token且不消耗传输比特率。语音从
- **关键技术点**：P2PSVQ包含plain VQ(产生基本token)和多个pseudo VQ(神经预测，不消耗比特率)。语音从plain-VQ token + 预测的pseudo-VQ token联合解码。
- **主要指标**：0.5 kbps下达到与2.0 kbps竞品相当的质量，实现超低比特率语音编码。
- **代码**：暂无 | **Demo**：暂无

---
## [VoCodec: A Low-bitrate Streamable Neural Speech Codec with Voicing-driven Quantization](https://arxiv.org/abs/2606.05892)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-06-03
- **一句话贡献**：神经语音codec是语音传输和存储的关键，但大多数在帧间使用均匀量化，分配相同比特率而不考虑内容，造成浪费。提出VoCodec，具有发声驱动量化的低比特率可流式神经语音codec，根据感知敏感性为发声帧分配更高比特率、为非发声帧分配更低比特率。VoCodec在完全因果编码器-量化器-解码器框架中嵌入发声检测器，对发声帧使用残差标量-向量量化，对非发声帧使用简单标量量化。实验显示在16kHz Lib
- **关键技术点**：完全因果编码器-量化器-解码器框架。发声检测器决定量化策略：发声帧用残差标量-向量量化，非发声帧用标量量化。
- **主要指标**：1.1 kbps下优于基线，相比均匀量化策略降低约27%比特率。
- **代码**：暂无 | **Demo**：暂无

---
## [Streaming Neural Speech Codecs through Time-Invariant Representations](https://arxiv.org/abs/2607.05250)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-07-06
- **一句话贡献**：神经语音编解码器日益广泛地用作基于编解码器语音生成系统的中间表示。TiCodec引入分解表示，通过时间不变表示提取(TIRE)模块将时变语音内容与时不变信息分离，可能减少帧级建模的信息量。本工作研究TIRE表示捕获的信息性质及其对低延迟语音处理的适用性。通过一系列探测任务，分析编码器层的影响，表明中间层捕获互补的说话人和环境相关信息，同时包含较少语言内容。进一步研究TIRE训练的多种片段选择策略，
- **关键技术点**：基于TiCodec的分解表示框架，包含TIRE(时间不变表示提取)模块。将语音分解为时变内容(如语言信息)和时不变信息(如说话人特征、环境特征)。Dual-TIRE进一步利用多层编码器的互补性。
- **主要指标**：语音重建质量和说话人相似度。流式推理(660ms块)下无显著性能退化，验证了低延迟语音生成的可行性。 **消融实验** 编码器层选择策略、跨文件采样、dual-layer架构的 ablation study。 ### ⭐ 评分：7/10 TiCodec的分解表示设计有理论价值，信息分析揭示了编码器各
- **代码**：暂无 | **Demo**：暂无

---
## [KVAE: Family of Tokenizers for Multimodal Generative Models](https://arxiv.org/abs/2608.05798)

- **方向**：多模态tokenizer | **子方向**：Codec | **评分**：7/10 | **日期**：2026-08-06
- **一句话贡献**：LDM的生成质量高度依赖tokenizer的latent空间特性，但重建指标无法可靠预测下游生成性能。KVAE系列提出面向音频、图像和视频的统一tokenizer方案：KVAE-Audio是48kHz全频带连续音频tokenizer（50Hz latent, 64通道）；KVAE-3D提供4×16×16和4×8×8两种因果视频tokenizer；KVAE-2D为8×压缩的32通道图像tokeniz
- **关键技术点**：视觉tokenizer的latent空间特性（diffusability）直接影响扩散模型的训练动态和生成质量，但重建指标（PSNR等）与下游生成性能之间存在reconstruction-generation dilemma。现有开源tokenizer如Wan-2.2（48通道）×16×16）、HunyuanVideo-1.5（32通道×16×16）在压缩率和通道数选择上各有局限。
- **主要指标**：- KVAE-4×8×8 (16ch): PSNR 36.0, SSIM 0.92, LPIPS 0.047 (对比HunyuanVideo-1.0 34.3/0.90/0.047, Wan-2.1 34.3/0.89/0.044) - KVAE-4×16×16 (64ch): PSNR 35.2,
- **代码**：https://github.com/kandinskylab/kvae | **Demo**：暂无

---
## [Language-Statistical Analysis of Neural Audio Codec Tokens Across Architectures, Corpora, and Noise Conditions](https://arxiv.org/abs/2608.31037)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-08-31
- **一句话贡献**：神经音频编解码器（NAC）将语音转为离散token序列，此前研究声称其服从类语言统计定律。本文对13个NAC（覆盖多码本残差量化RVQ、单码本VQ与非VQ三类架构）在三个语料库、干净/白噪声/真实DEMAND噪声三种条件下系统估计Zipf与Heaps参数、unigram熵、码本占用率及JSD。结果显示：语料身份对各指标解释力极低，声学条件与量化器元类别按指标差异主导，unigram熵与元类别关联最
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- unigram熵：与量化器元类别关联最强的指标 - 码本占用率：单码本VQ噪声下出现占用与分布形状迁移 - clean-to-noise JSD：与mel倒谱失真相关，DEMAND噪声下关联最清晰
- **代码**：暂无 | **Demo**：暂无

---
## [When Does Predictor-Based RL Align with Human Perception? A Study of Subjective Rewards in Codec-Based Speech Language Models](https://arxiv.org/abs/2608.31035)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-08-31
- **一句话贡献**：本文系统研究了基于预测器的强化学习（RL）奖励在编解码器语音语言模型中对齐人类感知的条件。使用 GRPO 算法，以动漫风格、自然度、喜好度和唤醒度四个主观预测器作为奖励，并引入 CER 区域约束防止转录漂移。实验发现：各奖励主要优化自身指标，不可互换；Best-of-8 重排在感知上与 GRPO 相当，表明 GRPO 本质是将奖励选择行为摊销到策略中，而非统一优于重排。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 单奖励实验：各奖励主要提升自身指标，主观预测器不可互换 - 奖励差距分析：符号化奖励差距显著预测听者选择 - Best-of-8 重排结果：在感知上不劣于 GRPO
- **代码**：暂无 | **Demo**：暂无

---
## [TokenMapper: A Step Toward Interoperable Speech Token Translation](https://arxiv.org/abs/2609.12563)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-09-11
- **一句话贡献**：神经音频编解码器将语音离散化为 token 序列，但不同编解码器的词表与码本结构各异，导致跨模型 token 空间无法直接通信。现有方案必须先解码成波形、再用目标 tokenizer 重新编码，引入额外延迟并可能丢失信息。为此本文提出 TokenMapper，一种方向感知（direction-aware）的框架，在离散域直接实现异构语音 tokenizer 之间的 token 到 token 翻译
- **关键技术点**：不同神经语音编解码器（如单码本的 GLM-4-Voice 与 8 码本 RVQ 的 MiMi、DualCodec）token 空间在词表和码本结构上互不兼容，阻碍了对话式语音智能体、语音到语音翻译等多语音模型的直接协作。跨系统传 token 目前须经波形解码再编码，既增加延迟又可能损失信息。
- **主要指标**：- LibriSpeech WER：原生 3.29-4.75%，翻译 5.85-9.98%（最好 GLM→DualCodec 5.85%，最难 DualCodec→Moshi 9.98%，平均仅增 2.56-5.96% 绝对值）；VCTK WER 翻译 7.95-9.92%，差距 2.96-6.83
- **代码**：暂无 | **Demo**：https://talkov.github.io/TokenMapper.github.io/

---
## [NeuMark: Neural Codec Resynthesis-Robust Audio Watermarking in the Codec Latent Space](https://arxiv.org/abs/2609.25719)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：现有音频水印多嵌入于波形、音色特征或生成潜变量，可抗传统DSP攻击，但当生成语音经VALL-E、CosyVoice等语音大模型所用神经音频编解码器（EnCodec、DAC、WavTokenizer）重合成后，与编解码器保留结构不对齐的水印证据会被抹除，溯源失效。NeuMark提出编解码潜空间水印框架：以冻结的SpeechTokenizer编码语音得到8层RVQ声学token流，通过Transfor
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/goannan/NeuMark | **Demo**：暂无

---
## [SemiCodec: Bridging Speech Tokenization and High-fidelity Reconstruction with Semi-discrete Representations](https://arxiv.org/abs/2610.14834)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-10-14
- **一句话贡献**：语音表征需同时支持离散建模接口与高保真波形重建，但离散token丢失细粒度声学信息、连续latent又依赖专用生成目标。本文提出SemiCodec半离散神经语音codec，同步输出SSL引导的离散token与64维连续latent并相加融合重建；针对联合训练中连续通路"重建捷径"问题，设计Preserve-then-Ground两阶段训练范式。在LibriSpeech test-other上PES
- **关键技术点**：语音兼具离散语言内容与连续声学信息，DAC/Mimi/SAC等离散codec便于next-token预测但低帧率下丢失声学细节；Semantic-VAE、dots.tts等连续表征保真度高却需回归/流匹配/扩散等特殊目标。直接联合优化双通路时，信息量大的连续路径会抢走重建梯度，导致离散token欠训练、码本利用不足。
- **主要指标**：- PESQ-NB/WB：4.15 / 4.03（GT为4.55/4.64） - STOI / ViSQOL / SIM / WER：0.975 / 3.77 / 0.96 / 5.02% - MUSHRA：86.95±1.35 - 关键对比：25FPS下超越最强离散基线SAC（62.5FPS，PE
- **代码**：暂无 | **Demo**：https://pennyw1-se.github.io/SemiCodec-Demo-Page/

---
## [LiveAnon: Improving Privacy and Utility in Streaming Speaker Anonymization with Codec Language Models](https://arxiv.org/abs/2610.15379)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-10-14
- **一句话贡献**：流式说话人匿名化需在有限延迟内隐藏说话人身份，同时保留语言内容与情感；现有流式系统依赖离散内容瓶颈，常丢失情感且需情感专用监督。本文提出 LiveAnon，一个基于语音转换的流式匿名化系统：将冻结的流式 Zipformer ASR 编码器隐层特征直接作为自回归 codec 语言模型的内容条件，并以 VALL-E 式参考 codec prompt 续写指定目标音色，无需分离说话人编码器。同时提出封顶
- **关键技术点**：语音中身份与情感/内容联合编码，匿名化存在隐私—效用权衡；离散量化瓶颈虽抑制speaker信息，但同时丢弃情感线索，流式场景又受限于未来上下文与延迟，现有方法需额外的韵律或情感蒸馏组件。
- **主要指标**：- WER：4.31%（原始 1.83） - 情感 UAR：44.09%（原始 70.07） - EER-S / EER-L：32.28% / 48.75% - 关键对比：优于 SVA vctk-1fix（WER 4.54、UAR 39.71、EER-S 15.92），EER-S 提升 +16.36
- **代码**：暂无 | **Demo**：https://jin1025.github.io/LiveAnon/

---
## [Probing Neural Audio Codecs with Speaker Traits and Speech Characteristics](https://arxiv.org/abs/2610.20955)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-10-15
- **一句话贡献**：针对RVQ神经音频码本堆栈如何编码说话人特质与语音特性不明的问题，本文对17个公开多码本编解码器在性别、年龄、口音、嗓音质量、情感、语流、非语言声七种特质上做探针分析：用前k个码本部分解码重构语音，由机器听者比较其在原始音频与重构上的判定，定义trait depth为重加权Cohen's κ首达全深度90%时的相对码本深度。结果显示性别特质深度最浅、语流次之，嗓音质量与年龄组需更深堆栈，其余特质居
- **关键技术点**：语音大模型社区普遍假设RVQ堆栈从粗到细、首码本承载说话人身份，蒸馏类编解码器又把语音内容压入首码本，但性别、口音、情感等具体特质在第几层被编码并可恢复仍不明；现有评测局限于可懂度、说话人相似度或单一特质，缺少跨深度跨特质的系统定位。
- **主要指标**：- 17编解码器均值下性别trait depth最浅、语流次之，嗓音质量与年龄组最深，情感/口音/非语言声居中 - 语流六类均在相对深度约30-40%处达90% κ，类间差异最小 - 非语言声中笑仅需约20%相对深度，喷嚏、咳嗽需50-60% - 帧率与蒸馏：同设计下25Hz DualCodec、5
- **代码**：暂无 | **Demo**：https://jihwanlee15.github.io/codec-trait-depth/

---
## [SEMAC: Spherical Energy Matching Ambisonics Codec for Efficient Higher-Order Ambisonics Compression](https://arxiv.org/abs/2610.32981)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-10-26
- **一句话贡献**：高阶Ambisonics（HOA）声道数C=(N+1)²随球谐阶数二次增长，Opus CMF2/3须编码全部声道导致低码率传输不可行。SEMAC提出"方向能量匹配"：编码端用球面滤波器组（36波束×21频带、50帧/s）提取全阶方向能量包络作边信息，用CELT仅编码4–16个降维传输声道；解码端扩回全阶并按波束逐带重缩放，强制匹配编码端观测的输入能量分布。五阶MUSHRA听测（512/768 kb
- **关键技术点**：Opus CMF2/3虽优化声道编码组织，但均码全部C路波形，总码率随阶数二次增长；现有参数化HOA编码器（DAC、COMPASS、IVAS等）质量依赖声源方位/数量等场景参数估计，信号自适应变换（PCA/SVD）又须传输基矩阵边信息，均有各自的鲁棒性或开销短板。
- **主要指标**：- MUSHRA评分（11名有效听者）：SEMAC 16/36传输声道在两个码率下均达"Excellent"区间，中位数高于36声道全阶CMF3且评分散布更紧 - 等传输声道对比：SEMAC-BEAM9（C_tp=9）显著高于同为9传输声道的CMF3-SH2阶数截断基线 - 码率敏感性：C_tp=4
- **代码**：暂无 | **Demo**：暂无

---
## [From Speech Tokens to Stolen Voices: Attacker-Chosen-Text Speaker Impersonation via Representation Inversion](https://arxiv.org/abs/2610.34688)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：论文研究端到端语音大模型"分离部署"场景下的新型隐私风险：前端在本地把语音编码为 token 或连续特征后上传，原始波形不出设备；但攻击者若截获仅 3 秒的前端表示片段，能否用受害者音色说出任意指定文本。作者提出 STIA，用同说话人跨语句配对训练条件流匹配生成模型，把离散、连续或混合表示直接转为说话人条件，再结合攻击者选定文本合成语音，无需受害者音频、转写或说话人嵌入恢复阶段。在 Moshi、K
- **关键技术点**：现有表示反演工作仅能从语音大模型前端表示中反演出说话人嵌入，证明身份信息残留，但嵌入恢复不等于可生成新内容；零样本克隆方法又依赖受害者参考音频。攻击者手上的往往只是单次交互中的短片段表示，缺少波形与源转写，因此"表示到任意文本语音"的可复用条件化路径尚无人验证。
- **主要指标**：- Moshi CAM++ 相似度：0.78（两阶段基线 0.22） - Moshi 目标文本 WER：3.80%（基线 13.37%） - Kimi-Audio CAM++/ECAPA：0.82/0.85（基线 0.13/0.20） - Qwen3-Omni CAM++/ECAPA：0.75/0.
- **代码**：暂无 | **Demo**：暂无

---
## [StreamSE: Neural Audio Codec-based Streaming Speech Enhancement for On-device Inference](https://arxiv.org/abs/2610.37024)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-10-28
- **一句话贡献**：生成式语音增强感知质量高，但非因果结构与迭代采样使其难以流式端侧部署。本文提出StreamSE：一个在冻结神经音频编解码器潜空间上运行的20M参数流式增强模型，因果Transformer逐帧从带噪潜变量直接回归干净连续潜变量，并以自身历史帧的量化预测作条件反馈，每帧单次前向即可增强、无需采样与look-ahead；另将RVQ截断至8个粗层级，每帧token减半且提升混响鲁棒性。在DNS Chall
- **关键技术点**：端侧场景（电话/助听器/语音助手）要求因果性与单帧80ms内算力，而现有生成式方法或整句非因果（SELM）或需迭代采样（扩散类），高感知质量难在流式端侧实现。
- **主要指标**：- StreamSE（ℓ=0，fp32）：有混响SIG/BAK/OVL 3.417/3.990/3.086，无混响3.617/4.124/3.361，真实录音3.399/3.830/3.016 - 关键对比：9项指标类别组合中7项全场最优（含两个合成类全部6项，均超最强离线基线），ℓ=0有混响OVL
- **代码**：暂无 | **Demo**：暂无

---
## [AKDQ: Adaptive Key-Delta Quantization for Low-Bitrate RVQ-based Neural Speech Codecs](https://arxiv.org/abs/2610.39885)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-10-30
- **一句话贡献**：RVQ神经语音编解码器对每帧固定分配相同数量码本，而相邻语音帧高度相似，独立量化造成码率冗余，低码率下尤为昂贵。本文提出即插即用的自适应关键-增量量化AKDQ：K帧用全部VQ量化作为参考锚点，D帧仅对帧间残差用少量VQ量化，由bit-bank驱动的因果调度器在目标码率下决策K/D，不改动编解码骨干、无需额外可训练模块。在LibriTTS上，DAC上1.5kbps的重建质量接近基线RVQ 2.0kb
- **关键技术点**：SoundStream/DAC等RVQ编解码器每帧均匀分配码本，未利用相邻帧潜变量强相关性；直接减少VQ数或以FSQ等紧凑量化降码率往往需改架构或扩容量；已有的VRVQ虽可按帧分配但需引入可学习重要性子网络。
- **主要指标**：- DAC@1.0kbps：MOS 3.830±0.370 vs RVQ 3.210±0.555，UTMOS 3.674 vs 3.395（+0.28），STOI 0.905、LSD 0.894、SIM 0.961均优于基线 - DAC@1.5kbps：MOS 4.220±0.210，逼近RVQ@2
- **代码**：暂无 | **Demo**：暂无

---
## [Which Acoustic Features Survive Compression? Tracker-Estimated First-Formant Statistics for Codec-Robust Audio Deepfake Detection](https://arxiv.org/abs/2611.13258)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-11-09
- **一句话贡献**：在干净录音上训练的深伪检测器经过电话/流媒体编解码后常大幅退化，但"哪些手工声学描述子在压缩后仍具判别力"从未被逐特征量化。本文对 36 个 utterance 级特征（共振峰、PNCC、LFCC、韵律）在 ASVspoof 2019 LA 上筛选，并在官方 ASVspoof 2021 LA 的 7 种 codec 条件下评估。33 个特征统计显著，但仅 4 个达到大效应量（|r|>0.5），且全
- **关键技术点**：司法与生物识别场景中，检测器依赖的精细谱线索会被有损压缩扭曲或抹除，且神经嵌入不可解释。现有工作把前端当整体黑盒，缺乏逐特征、逐 codec 条件的退化测量。
- **主要指标**：- 4 特征 F1-SVM：2021 LA 总体 EER 22.9%（范围 21.6–25.0%，最差 G.711 μ-law），跨 codec 波动 3.4pp；36 特征 SVM 23.5%，PSTN 达 31.1%，波动 13.1pp - 对比 AASIST：干净集 1.73%→2021 LA
- **代码**：暂无（代码与预计算结果随补充材料发布，未提供公开仓库链接） | **Demo**：暂无

---
## [ESDCodec: Ultra-Low Bitrate Speech Codec with Enhanced Semantic Disentanglement and Subband Decoding](https://arxiv.org/abs/2611.14043)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-11-10
- **一句话贡献**：针对神经语音编解码器在约 1kbps 以下码率重建质量急剧退化、且语义-声学解耦不充分的问题，本文提出双流编解码器 ESDCodec：语义路采用 SimVQ 式冻结码本加可学习线性投影器生成单枚语义 token 并做 SSL 蒸馏，声学路用 RVQ 补充细节；解码端引入仅 9.6M 参数的子带感知条件网络，预测子带幅度/相位先验注入上采样各级。模型 89.78M 参数，在 0.85kbps 下 P
- **关键技术点**：低码率（≤1kbps）下 RVQ 类编解码器重建质量显著劣化；单码本方法（WavTokenizer、Single-Codec）虽省码率但缺显式语义建模，双流方法（Mimi、SemantiCodec、DualCodec）语义-声学解耦与低码率目标仍难统一。
- **主要指标**：（0.85kbps，LibriSpeech test-clean）： - PESQ 2.49、STOI 0.921、V/UV F1 0.936、Pitch 误差 33.86、ViSQOL 2.74、WER 4.18%、MUSHRA 88.2（GT PESQ 4.64） - 关键对比：同码率双流基线 
- **代码**：https://github.com/vspeech/ESDCodec | **Demo**：暂无

---
## [AURA: Auditory Spatial Intelligence via a Unified Representation from a General-Audio Encoder through Complete Alignment](https://arxiv.org/abs/2611.13687)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-11-10
- **一句话贡献**：现有空间音频语言模型依赖单独训练的空间编码器，使空间与语义处理分裂在不同特征空间。本文发现无空间监督训练的通用音频编解码器（X-Codec）冻结表征本身保留空间信息，但双声源场景下 LLM 对其左右方向预测处于随机水平，并将其归因于"音频-文本信息不对称"。据此提出 AURA：六槽双耳表征（显式耳间差分）加场景/几何监督完成音频-文本对齐，编解码器与 Qwen3-8B 全程冻结，仅训练 64.63
- **关键技术点**：空间音频理解系统需专用空间编码器（BAT/OWL 等），通用 LALM 在空间任务上接近随机（Qwen2-Audio 单声源方向 8.85% vs 随机 12.57%）。核心问题是：不经空间监督的通用编解码器能否同时支撑"识别声音"与"定位声音"，其空间信息为何不可用。
- **主要指标**：- 单声源 DoA 73.58%（BAT 72.28%，DSPAST-BAT† 80.84%）；双声源 DoA 48.21%（最强基线 37.90%，+10.31） - 单/双声源 DER 42.69%/64.72%（全表最低）；关系方向 BA 68.86% - MMAU 44.50%、MMAR 3
- **代码**：暂无 | **Demo**：暂无

---
## [UMelCodec: An Ultra-Low-Bitrate and Lightweight Mel-Domain Neural Speech Codec](https://arxiv.org/abs/2611.25569)

- **方向**：语音大模型 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-11-20
- **一句话贡献**：针对几百 bps 级超低码率语音编码需同时保持可懂度、自然度与细粒度声学细节这一难题，现有纯声学码率偏高，而引入预训练语义表征的编解码器虽降码率却带来额外模型规模与算力开销，且可能丢失声学细节。论文提出 UMelCodec，一种仅依赖声学表征、工作在 325 bps 的轻量级 mel 域神经语音编解码器，采用两阶段架构。在 LibriTTS 上，它仅用 19.67 M 参数、1.93 G MACs
- **关键技术点**：Opus/EVS 等传统码率多在数 kbps 以上；SoundStream、EnCodec、DAC、BigCodec 等波形域神经码本计算代价大；APCodec、MDCTCodec、Spectral Codec 虽在频谱域降低建模负担但码率仍偏高；WavTokenizer、Mimi、SNAC 用较复杂结构压码率；FlowMAC、FMelCodec 用流匹配迭代精修但增加推理步数；SemantiCodec、FocalCodec 靠大预训练模型降码率却使模型体积暴涨并牺牲声学细节。
- **主要指标**：（325 bps）： - 参数量：19.67 M（最低） - MACs：1.93 G（最低） - RTF：GPU 0.006（156.37× 实时，RTX 3090）；CPU 0.120（8.36× 实时，Xeon E5-2680 v3） - test-clean：ViSQOL 3.80、LSD 0
- **代码**：暂无 | **Demo**：https://redmist328.github.io/UMelCodecdemo/

---
## [EchoSeal: Robust Message-Conditioned Generative Speech Watermarking across Frozen Neural Vocoders](https://arxiv.org/abs/2612.21367)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-12-15
- **一句话贡献**：EchoSeal 针对冻结神经声码器难以在不重训的前提下扩展溯源水印能力的问题，提出轻量消息条件化生成水印框架：三层 MLP 将 16-bit 二进制消息编码为连续水印 token，经门控交叉注意力把消息条件化残差注入冻结声码器中间特征，配合时间广播与 logit 共识解码实现鲁棒恢复。在 BigVGAN/DiffWave/HiFi-GAN 上干净语音比特准确率达 100%/99.95%/99.6
- **关键技术点**：现有语音水印要么是 AudioSeal、WavMark 等波形级后处理，无法利用合成器内部声学表征；要么如 GROOT 与扩散生成机制深度绑定。预训练声码器被部署为固定合成器，全量微调代价高且会改变合成行为，缺乏跨异构冻结声码器的可复用生成内水印接口。
- **主要指标**：- 干净比特 ACC：BigVGAN 100%、DiffWave 99.95%、HiFi-GAN 99.68% - 鲁棒性平均 ACC：16 种声学攻击 0.9810-0.9912；14 种 codec（MP3/Opus/AAC/EnCodec）0.9703-0.9820；复合攻击 0.9525-0
- **代码**：暂无 | **Demo**：暂无

---
## [When Does Encoder Depth Improve Speech Deepfake Detection? A Study Across Neural Audio Codecs and Bitrates](https://arxiv.org/abs/2612.46938)

- **方向**：语音前端 | **子方向**：Codec | **评分**：7/10 | **日期**：2026-12-29
- **一句话贡献**：针对冻结预训练语音编码器的浅层截断检测器在经神经音频编解码器（NAC）有损传输后优势是否仍成立这一未被检验的问题，论文仅保留 WavLM Large 前 K 层 Transformer，接注意统计池化（ASP）与二分类头，构成可训练参数仅 0.71M 的轻量检测器，并在配对传输条件下首次系统评估编码器深度与编解码器、码率的交互。结果显示 K8 配置在 ASVspoof2021 DF 上 EER 达
- **关键技术点**：既有研究基于未传输的干净录音证明截断编码器即可支持准确 spoof 检测，但传输环节可能逆转这一结论；神经编码会将真实语音嵌入推向伪造簇，低码率 EnCodec/DAC 不成比例地推高真实语音错误，而"何时该用更深的编码器"在编解码场景下从未被量化。
- **主要指标**：- DF21 EER：4.47%（K8 pooling，3 次运行 ±0.30），优于全深度 K24 的 7.62% - 跨数据集 EER：LA19 0.31%、LA21 3.39%、LSV 3.49%、FoR 5.46% - 关键对比：优于 AASIST（DF21 15.27%）、SE-Rawfo
- **代码**：暂无 | **Demo**：暂无

---
