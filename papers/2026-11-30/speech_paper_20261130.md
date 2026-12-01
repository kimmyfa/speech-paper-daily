# 2026-11-30 语音论文速递

**共收录**: 29 篇 | **语音大模型**: 25 篇 | **语音前端**: 4 篇

> 目标日期 2026-11-30（北京时间）arXiv 语音相关论文共命中 29 篇（已剔除纯音乐生成 3 篇、水下物理声学 1 篇、非语音认知语言建模 1 篇与全部替换投稿）。
> 以下是按评分排序的结果。

---
## 语音大模型

## [1] Accelerating Token-and-Duration Transducer ASR Inference: A Production Case Study of Parakeet TDT 0.6B

**arXiv ID**：arXiv:2611.36848 | **方向**：语音大模型

**作者**：Aditya Chatterjee, Sanjay Singh Chauhan, Prabhsimran Singh, Arushi Dhingra, Mayank Jain, Rahul Mittal

**机构**：NVIDIA（Bangalore / Pune，印度）

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.36848 | **PDF**：https://arxiv.org/pdf/2611.36848.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对Parakeet TDT 0.6B在生产部署中推理吞吐与延迟不足的问题，本文在单块H100上构建了分阶段优化推理引擎：编码器采用行打包FP8与形状特化融合GEMM，贪心TDT解码用持久化megakernel消除逐步launch与主机同步，再叠加前端重叠、精度门控帧合并与选择性剪枝。批量1024下达50,058 RTFx，为TensorRT基线14倍；批量128的p95延迟由664ms降至55ms，且WER反从7.86%降至6.56%。

### 🔧 技术方案

**问题背景：** 官方NIM基线中编码器占墙钟时间约80%，TDT解码需每步kernel launch与主机同步，且16秒分块处理损害精度，难以同时满足离线转写的峰值吞吐与级联S2S管线的延迟约束。

**模型架构：** Parakeet TDT 0.6B由24层FastConformer编码器（192注意力头，输入为80ms帧、宽度1024的行）与TDT解码器（token embedding加两层LSTM预测网络及joint网络，输出8192 token、blank与5档duration）组成，含v2英文与v3多语言两套权重。

**核心创新：** (1) 行打包FP8编码器：E4M3操作数配FP32累加、残差流降为FP16，无padding按行打包；宽GEMM用A-stationary内核仅搬运权重，残差GEMM用八块cluster的TMA多播并经共享内存交换归约统计量，每层10次launch融为特化内核。(2) 持久化解码megakernel：单次launch在132个SM上以J/L1/L2/P四阶段与全局计数屏障调度解码全部1024条语音，权重驻留共享内存，token embedding折叠为查表。(3) 精度门控帧合并与选择性剪枝：残差流余弦相似度超阈值的相邻行合并取均值、输出前按映射还原原位，配合前馈单元剪枝10%与注意力头剪枝24/192，并以0.20点WER为门控；前端log-mel以15%/85%分帧重叠隐藏到编码器流之后。

**训练策略：** 纯推理侧优化，无需端到端微调；用174条与测试集不相交的语音完成剪枝头贪心选择（ridge重拟合，λ=2）、FP8静态尺度标定与精度门控配置，测试前冻结全部配置。

### 📊 实验结果

**数据集**：FLEURS 25语言+LibriSpeech（19,185条/53小时）、Open ASR Leaderboard英语集（72,341条/158小时）、Bias+LibriSpeech（10,379条/26小时）；基线为NVIDIA Parakeet TDT NIM容器，硬件为单块H100 SXM。

**主要指标**：
- 吞吐：批量1024时50,058 RTFx，三个集合上分别达基线（3,511 RTFx等）的14倍、17倍、15倍
- WER：7.86%降至6.56%（v3多语言）、6.06%降至5.12%（Open ASR）、3.35%降至1.99%（v2），增益主要来自消除16秒分块，帧合并与剪枝仅令WER上升0.05-0.16点
- 延迟与能耗：批量128时p95由664.3ms降至55.0ms，每秒音频能耗由0.1204J降至0.0135J（约9倍）
- 消融：编码器整体megakernel反而慢至0.69倍，证实其为"megakernel排斥"的计算与操作数带宽受限架构；置信度跳过使解码时间降21.4%

**是否开源**：暂无（论文未提供代码/Demo）

### ⭐ 评分：8/10
评分理由：这是一篇完成度很高的生产级系统论文，覆盖FP8量化、融合、megakernel与帧合并的全链路，吞吐、延迟、能耗收益显著，paired-bootstrap统计与失败消融（编码器不宜megakernel）尤其可信，"编码用特化融合、解码用持久化"对同类架构具方法论价值。缺点是模型与算法本身无新意、精度改善主要靠免分块、且未开源限制复现。

## [2] Quantifying and Bridging the Spoken–Written Vocabulary Gap in Japanese TTS with Large-Scale Ruby-Guided Speech Synthesis

**arXiv ID**：arXiv:2611.37197 | **方向**：语音大模型

**作者**：Hikaru Asano, Yotaro Kubo, So Kuroki

**机构**：东京大学, Sakana AI

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.37197 | **PDF**：https://arxiv.org/pdf/2611.37197.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
日语TTS从转录语音中学发音，但阅读书面文本时所需的汉字词汇大量在口语语料中从未出现，导致系统性误读。本文先在247k小时播客文本与190.6B token书面文本上量化这一口语-书面词汇鸿沟，再以"ruby引导的教师模型+声学验证"流水线构建139k小时的HTR数据集（5900万条验证合成语音、覆盖126k个难读词-读音对），训练仅接受纯文本的学生模型。在自建SpeechFreq-Yomi基准（15,150句）上，加入HTR数据后目标句发音准确率从52.9%提升至92.3%，在学生端复现了带读音提示教师模型的水平。

### 🔧 技术方案

**问题背景：** TTS发音能力受限于语音-文本对分布，而书面语汉字词在口语中严重欠采样：等规模下书面文本不同汉字词约为播客的1.9倍，51.1%的高频书面汉字词在播客中完全缺席，68.8%出现不足十次，且播客数据加倍仅新增12%词表，说明单纯扩大真实语音数据无法弥合该缺口。

**模型架构：** 底座为Qwen3-TTS-12Hz-1.7B-Base。教师模型输入将非假名片段以特殊token包裹、注入"平假名读音|书面形"作为特权信息；学生模型结构相同但训练时剥离全部ruby标注，仅靠纯文本习得读音，用speaker x-vector条件保持音色并冻结sub-talker。

**核心创新：** (1) 系统化量化词汇鸿沟并提出SpeechFreq-Yomi基准：按Zipf频率设100个分箱加"未见"箱，每箱50个词-读音对各3句共15,150句，以Kana-Whisper ASR转写判分。(2) 试点实验证明难读词需每词数百次暴露才能习得：暴露量512-1024次时准确率饱和于77-78%，而39%的基线与播客对照一致，为数据规模设计提供依据。(3) HTR数据构建流水线：频率过滤（书面≥256次、口语≤1024次）→基模型五句合成误读检测筛出106,395个目标对→每词收集至多600句→vLLM-Omni以11个参考音色合成8120万条→声学重打分验证目标读音并过滤截断/重复，留存73%得59.3M条、139,368小时、125,539个词-读音对。

**训练策略：** 自然数据为215k小时播客（87.2M句，按DNSMOS≥3.0、日语概率≥0.85、Whisper log-prob≥-0.4过滤），混合后共355k小时（合成占39.3%）；8张H200、每次更新640句；播客-only峰值学习率5e-5，混合数据需8e-4才能学到新读音；单轮训练136k步（播客）或229k步（混合）。

### 📊 实验结果

**数据集**：HTR数据集（139k小时合成语音）、SpeechFreq-Yomi（15,150句）、常用汉字读音基准

**主要指标**：
- SpeechFreq-Yomi总体准确率：基座82.6%→播客微调86.8%→+HTR 95.6%
- 目标句准确率：52.9%→92.3%（+39.4分）；未见词50.0%→88.7%，追平ruby教师（89.3%）
- 与商业基线对比（目标句）：优于Sarashina2.2-TTS（72.9%）、ElevenLabs v4 Turbo（68.5%）及Gemini Flash级模型（81.8%）
- 常用汉字基准读音准确率95.2%（Sarashina2.2-TTS为90.9%）、目标片段CER 3.60%；持续误读词条由500降至28，频率-准确率Spearman相关由0.92降至0.77

**是否开源**：论文未提供代码、数据或demo链接，暂无

### ⭐ 评分：8/10
评分理由：问题量化、试点实验、数据流水线与师生对照形成完整闭环，139k小时规模与严格的声学验证环节工程扎实，52.9%到92.3%的提升有说服力且超越多个商用TTS。不足在于数据与代码未开源、Kana-Whisper判分器自身引入误差、对未见词是否泛化读音规则未获证明，且语料只针对特定基座的误读词。整体属实质贡献而非方法突破。

## [3] Codec training with implicit bandwidth extension for high fidelity speech synthesis

**arXiv ID**：2611.36094 | **方向**：语音大模型

**作者**：Thomas Merritt, Rasmus Dall, Felipe Espic, Vivian Hu, Felix Vaughan, Ger Carney, Marco Marchini, Erik Henriksson, Moritz Haller

**机构**：Spotify

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.36094 | **PDF**：https://arxiv.org/pdf/2611.36094.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
高保真TTS长期面临两难：codec在低采样率训练则输出带宽不足，加独立带宽扩展（BWE）后处理则链路冗余且未联合优化。本文基于X-Codec提出隐式BWE训练：编码器以16kHz或8kHz低采样率语音输入量化，声学解码器直接输出48kHz波形，解码器在上采样路径中自行学会补全高频，无需任何额外损失或推理组件。两阶段方案主观自然度58.4，远超48kHz原生codec的42.9；LSD 1.69与UDM+/AP-BWE等SOTA后处理持平。下游1.2B TTS上16→48kHz直接训练WER降至0.03、自然度高出原生48kHz约12分。

### 🔧 技术方案

**问题背景：** 语音codec通常在16/24kHz低保真数据上训练；直接改用48kHz训练需同时学会既可重建又可被下游LM预测的编码，难度显著增大。外挂经典频谱折叠或扩散式BWE模块则引入推理复杂度，且与codec各自独立训练、并非互益。

**模型架构：** X-Codec：声学编码器特征与冻结WavLM语义表示融合，经带延迟模式（delay pattern）的残差矢量量化RVQ编码，25Hz码率、8个码本×1024词条，再由声学解码器还原波形。本文将编码器输入降为16/8kHz、相应上调解码器解压率输出48kHz。下游接约1.2B参数、VALL-E风格的transformer LM预测codec token并合成。

**核心创新：** (1) 隐式带宽扩展：利用解码器上采样容量，让高频细节在纯声学重建目标下自然涌现，省去附加BWE损失与后处理组件即达SOTA扩展质量。(2) 两阶段训练：先在等采样率下收敛codec，再冻结编码器与RVQ、更换高分辨率解码器、仅以声学重建损失续训，保护码空间可预测性的同时专攻BWE任务，综合表现最佳。(3) 与直接训练的对照发现：联合全损失训练在8kHz输入时分析合成指标更优，但其码序列更难被下游LM预测、TTS自然度反降，揭示重建指标与可合成性可能背离。

**训练策略：** 专有5万小时48kHz英语单人录音；codec训练100万步、batch 32；损失为GAN+多配置全带STFT+PQMF子带STFT的声学重建项、WavLM语义MSE与commitment损失，第二阶段仅保留声学项；TTS训练20万步、batch 512；WavLM恒以16kHz输入。

### 📊 实验结果
**数据集**：专有5万小时48kHz英语语音；TTS客观评测2000条×365音色；主观MUSHRA式30人、每系统600条评分。

**主要指标**：
- 分析合成LSD（16→48kHz，8kHz截断）：proposed直接训练1.69（高频带1.86），优于AP-BWE 1.72、持平UDM+ 1.68；主观自然度两阶段58.41，接近带后处理的UDM+ 59.11。
- 关键对比：48kHz原生X-Codec的LSD最优（1.53）但主观仅42.87，比proposed两阶段低约15.5分，证明低码率编码+高分辨率解码感知更优。
- TTS：16→48kHz直接训练WER 0.03（48kHz原生0.17、16kHz原生0.06）；主观自然度两阶段57.44对48kHz原生45.16，提升12.3分。8→48kHz直接训练WER 0.05对8kHz原生0.26；说话人相似度0.96-0.98基本持平。
- 统计检验：Wilcoxon符号秩+Holm-Bonferroni校正，p<0.05。

**是否开源**：暂无

### ⭐ 评分：8/10
评分理由：把带宽扩展从推理后处理变为codec训练的自然副产物，思路简洁且机理清晰；客观/主观双轨评测、8kHz与16kHz和直接/两阶段多重消融配合严格统计检验，实验扎实。"重建最优不等于合成最优"的发现对codec设计有实际指导价值。局限是仅验证X-Codec单一架构与英语数据，私有数据集可复现性低，方法本身属增量式改进。

## [4] Where More Than Which: Distilling Tag-Contrastive Guidance for Non-Verbal Vocalizations

**arXiv ID**：arXiv:2611.35660 | **方向**：语音大模型

**作者**：Guoqiang Hu, Yizhou Peng, Changsong Liu, Yi-Wen Chao, Yuxi Wang, Yihao Wu, Mengjun Wu, Qianen Zhang, Chenyang Lyu, Eng Siong Chng

**机构**：南洋理工大学（NTU）、Alibaba-NTU联合实验室、阿里巴巴集团

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.35660 | **PDF**：https://arxiv.org/pdf/2611.35660.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对副语言发声生成中内联标签"插而不发"的类别失灵问题，论文诊断出VoxCPM2基线瓶颈不在位置而在类别实现：加标签后位置差距基本闭合，类别命中率仍落后真实录音约20个百分点。作者提出标签对比引导（TCG）并将其蒸馏进flow-matching训练目标，NV识别器下类别实现率从40.6%升至50.5%，音频LLM评审下从36.5%升至52.1%，CER/WER仅增0.9/0.3点，盲听中48%偏好蒸馏模型、仅15%偏好基线。

### 🔧 技术方案

**问题背景：** NVVSpeech Challenge 2026中无系统NV准确度超过3/5，整体分数掩盖了位置与类别实现两个子问题。作者用同seed合成带/不带标签的孪生对发现：加标签后无NV比例从58%降至28%（接近真实录音25%），位置差距基本闭合，但类别实现仍差约20点；11种似然微调变体改善均不超5点——录音一旦NV开始，音频历史已揭示类别，teacher forcing损失对文本标签不再敏感。

**模型架构：** 基于20亿参数VoxCPM2 flow-matching语音生成模型，自回归生成160ms音频patch；教师为冻结的Track-2基线，学生从同checkpoint初始化，推理仅用标准CFG（w=2）解码，无需反事实分支。

**核心创新：** (1) TCG推理时引导：同一音频历史下，对仅标签不同的请求文本与反事实文本（删除、随机替换或固定回退标签）求flow速度差，经正交投影后叠加到CFG速度上，抵消周围词汇的共同干扰。(2) 对比蒸馏：把教师的标签局部差并入回归目标 u=(z−y0)+λ'(v_T(x)−v_T(x̃))，将对比从推理时移入训练目标，推理零额外开销。(3) 关键发现：对比来源（标签局部）比对比位置（推理vs目标）更本质，仅蒸馏CFG差的对照至多得5.3点增益。

**训练策略：** 7个公开NV语料库46.6k录音扩增至65.9k样本（稀有类重复）；训练400步、batch 126、学习率5e-6；推理λ=8，蒸馏λ'=4（回退标签+投影）。

### 📊 实验结果

**数据集**：NVVSpeech Track-2测试集（普通话+英语1600句，16类NV）与1200条无上下文项；NV-Bench（529句）；评估用Whisper-medium识别器、Qwen3-Omni-30B音频评审及DNSMOS P.835。

**主要指标**：
- 类别实现率：识别器40.6%→50.5%、评审36.5%→52.1%（蒸馏vs基线），亦超TCG推理外的CCA、Guided-sample等对比训练
- 无上下文评审20.5%→37.9%；PCER 84.7→72.4；DNSMOS 3.04→3.09
- 词汇代价：CER 6.15→7.06、WER 3.09→3.37
- 盲听NV准确度偏好：vs基线48.1%:15.3%（p<0.001）、vs Drama 3为56.7%:31.0%
- NV-Bench上蒸馏学生识别器47.8%，超真实录音的44.0%

**是否开源**：暂无

### ⭐ 评分：8/10
评分理由：将NV失灵解耦为位置与类别并给出孪生对诊断，视角新颖；标签局部对比及其蒸馏优雅且推理零开销，消融与盲听相互印证，自动指标超真实录音颇具说服力。不足在于breath/sigh/gasp增益有限、听者仅10人、外部系统仅自动评分且未开源代码，工程可复现性待补。

## [5] Concept-Based Adversarial Audio: Query-Free Attacks via CLAP Dependencies

**arXiv ID**：2611.35515 | **方向**：语音大模型

**作者**：Rasmus Torp, Manzi Fabrice Niyigaba, Adam Breuer

**机构**：Dartmouth College

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.35515 | **PDF**：https://arxiv.org/pdf/2611.35515.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
本文针对对抗音频攻击普遍依赖目标模型梯度或查询接口、难以威胁真实黑盒部署系统的痛点，指出大量音频大模型（描述、检索、分类）复用同一批公开CLAP检查点这一共享供应链依赖，并提出完全免查询的攻击框架：仅用4个公开CLAP检查点构造集成，通过clapPGD波形扰动与ConceptAttack概念合成两类攻击，对从未接触过的下游系统实施bypass与trigger。在无任何目标反馈下，对与攻击方零参数共享的AF2系统达69.2%无目标ASR，空录回传场景仍有18-19%目标ASR，全面压倒传统PGD基线。

### 🔧 技术方案

**问题背景：** 现有音频对抗研究默认攻击者可查询或白盒访问目标模型，而实际部署的音频AI无法触达。同时业界普遍直接复用MS-CLAP、LAION-CLAP等公开检查点作为冻结音频编码器，这一"公共权重依赖"攻击面此前从未被系统研究。

**模型架构：** 攻击构造仅使用4个公开CLAP检查点等权集成（MS-CLAP-22、MS-CLAP-23、LAION-CLAP 630k-audioset-best与fusion-best）。两类机制：(a) clapPGD——对源音频做1000步投影梯度下降，ε=0.0025，随机初始化，逐步重采样dropout掩码，源概念排斥与目标吸引权重比2:5；(b) ConceptAttack——先对每个源概念用LoRA微调Stable Audio Open 1.0，生成时在每步去噪中注入CLAP集成梯度（零样本分类得分最大化+音频-文本余弦相似度最大化双目标），每个源-目标对采M=10个候选，再由OpenBEATs-Large与Audio-MAE++-Large两个独立裁判模型筛选（任一裁判以≥90%置信度判为源概念方可保留），返回最强对抗样本。

**核心创新：** (1) 首个免查询音频对抗威胁模型：不掌握目标的任务、架构、参数与数据，仅假设其依赖CLAP即可离线造攻击，无需任何反馈回路。(2) 首个"概念级"对抗音频：区别于ε球内的受限波形扰动，在概念流形上合成语义合法的有害音频使其被判读为良性（或反向触发），更大的合法音频搜索空间带来远超扰动攻击的黑盒迁移性。(3) 自动化概念保持机制：用与被引导模型无关的两个音频判别模型充当裁判，无需人工听审即可过滤语义漂移的候选，保证攻击有效性不以牺牲源概念为代价。

**训练策略：** 不触碰目标模型。攻击侧先以LoRA按概念微调Stable Audio Open；AudioCaps/Clotho上以GPT-4o-mini将100条录音改写为50个caption变体扩充概念集，并用Stable Audio 3 Medium生成实现；clapPGD为1000迭代、随机初始化、集成+dropout联合优化。

### 📊 实验结果

**数据集**：ESC-50、UrbanSound8K（分类）；AudioCaps、Clotho（检索/描述），共4项下游任务、5个依赖CLAP的系统（EnCLAP、ClapCap、AF1、Pengi、AF2）。

**主要指标**：
- 无目标ASR（ESC-50）：对微调Pengi达86.2%（clapPGD仅49.8%），对冻结AF1达88.0%，对零参数共享AF2达69.2%（clapPGD仅18.3%）
- 描述质量（FENSE，AudioCaps）：AF1上0.471对0.280、AF2上0.339对0.205，目标ASR@10检索30.4%对0.6%
- 鲁棒性：8kHz重采样往返后仍保留约74%目标ASR，可存活32kbps MP3、0.125×奈奎斯特低通与20dB噪声；iPhone 16 Pro户外空录回传对AF2仍有18-19%目标ASR；目标CLAP微调20轮后攻击效果几乎不衰减
- 关键对比：所有任务上ConceptAttack显著超越clapPGD与Adversarial Illusions基线

**是否开源**：暂无（仅匿名链接提供部分示例音频，无代码仓库）。

### ⭐ 评分：8/10
评分理由：威胁模型视角新颖，首次将公开CLAP检查点的复用揭示为音频AI的供应链级攻击面，免查询设定极具现实意义；实验覆盖4任务、5系统、数字退化、空录回传与微调鲁棒性，证据链完整。不足是仅验证CLAP家族、缺少人类听审确认概念保持、合成攻击计算开销偏高且未开源代码，属于高启发性的安全增量工作。

## [6] Crossfeed: Self-Improving Unified Audio Models across Understanding, Judging, and Generation with Zero External Data

**arXiv ID**：arXiv:2611.36734 | **方向**：语音大模型

**作者**：Yu-Xiang Lin, Hung-yi Lee

**机构**：National Taiwan University（含 NTU AI-CoRE）

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.36734 | **PDF**：https://arxiv.org/pdf/2611.36734.pdf | **代码**：https://github.com/YuXiangLin1234/Crossfeed | **Demo**：暂无

### 📌 简介
本文提出Crossfeed，一种零外部数据的统一音频模型后训练自进化框架：模型自行生成描述、转写与对话脚本并合成音频，据此构建监督数据与偏好对，同步提升理解、评判、生成三种能力，且无需教师模型。框架引入"自合并"，仅保留每次微调更新的一半以抑制能力回退。在UNISON与Audex-2B上，理解Overall准确率由66.73升至69.08，优于自一致性解码（65.77）且推理仅需一次前向；同时TTA的CLAP（0.496→0.513）与TTS的WER全面改善。

### 🔧 技术方案

**问题背景：** 统一音频模型的自我改进长期依赖外部语料或教师模型，且针对单一能力微调常引发其他能力回退，已有自提升工作也极少同时覆盖生成侧。

**模型架构：** 在两类UMM上验证：UNISON以Qwen2.5-Omni-7B为LALM骨干条件化MM-DiT块做扩散生成；Audex-2B以共享LLM骨干加模态编码器/解码器自回归生成离散音频token。流程分四阶段：源自合成工件→源自监督的理解/评判→自奖励偏好优化→自合并。

**核心创新：** (1) 扰动负样本：模型对指令做事件顺序、时间、词替换等轻微语义改写后合成"接近错误"负例，免人工标注即可构造对比数据。(2) 概率伪标签与帕累托偏好对：以G-Eval式期望分数与Yes概率映射分数（4ŷ+1）取均值作1-5评判伪标签，用RAFT回归微调评判器；生成侧按同指令下多准则帕累托支配选偏好对，对自回归用token级DPO、对扩散用Diffusion-DPO。(3) 自合并：以0.5权重平均微调前后模型（扩散模型先合并LALM再合并DiT；自回归模型将理解与生成两个checkpoint取平均），显著减少跨基准回退。

**训练策略：** 5000条自生成指令，每条8个音频候选、8个MCQ各8票投票（共识≥4票），偏好对分数差阈值0.25；LoRA rank 64/alpha 128，AdamW，weight decay 0.01，warmup 5%，各阶段1 epoch；Stage2学习率5e-5（Audex）/1e-4（UNISON）、batch 32；Stage3学习率1e-5、batch 64、DPO β取0.1/2000；单张H200 GPU完成。

### 📊 实验结果
**数据集**：理解MMAU/MMAR/MMSU/TREA；评判PAM-Audio、Clotho、XACLE、RELATE、BVCC、QualiSpeech；生成AudioCaps、AudioTime、SEED-TTS-Eval、CV3-Eval、LibriTTS。

**主要指标**：
- 理解Overall：UNISON 66.73→69.08（+2.35），Audex-2B 59.37→63.40（+4.03）
- 评判：UNISON Audio-REL PCC 0.575/SRCC 0.550，Audex-2B Speech-OVL SRCC 0.566
- TTA：CLAP 0.496→0.513，时间结构F1 0.730→0.775
- TTS：Seed WER 1.49→1.46，CV3-Hard WER 20.32→18.39，UMOS同步提升
- 消融：去掉自合并后UNISON在MMAU/MMAR/TREA回退；1K指令即有增益

**是否开源**：代码已开源 @ https://github.com/YuXiangLin1234/Crossfeed

### ⭐ 评分：7/10
评分理由：理解-评判-生成闭环自进化思路新颖，方法架构无关并在扩散与自回归两类模型上验证，实验覆盖多基准且对比自一致性解码更有推理成本优势。不足在于增益幅度有限、仅做一轮自进化、限于英文，自提升天花板受基座能力约束，实用价值有待多轮迭代验证。

## [7] TAPD: TTS-Guided Acoustic Policy Distillation for Paralinguistic Generation in Speech Language Models

**arXiv ID**：arXiv:2611.36091 | **方向**：语音大模型

**作者**：Tianyu Peng, Yingzhuo Deng, Jiajun Zhang

**机构**：中国科学院自动化研究所；中国科学院大学人工智能学院

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.36091 | **PDF**：https://arxiv.org/pdf/2611.36091.pdf | **代码**：https://github.com/youngjay2431/TAPD | **Demo**：暂无

### 📌 简介
语音大模型后训练中，TTS合成数据SFT只是离线模仿，学生自身生成轨迹得不到任何声学反馈，情绪、语速、音量等副语言属性随自回归解码漂移。本文提出TAPD：将冻结的可控TTS（CosyVoice2/3）作为on-policy声学教师，对学生rollout按音频chunk打分，取新增尾部teacher-forcing NLL作局部化反馈，配合熵引导选择蒸馏更新学生。在UltraVoice上，7B学生Step-Audio-2-mini的平均IFR较对齐的TTS-synthetic SFT基线提升5.53与5.06个百分点（两种教师设置）。

### 🔧 技术方案

**问题背景：** 现有做法把可控TTS仅当离线数据生成器。论文验证：句级TTS NLL区分匹配/冲突指令的pairwise准确率仅60-70%，而对局部扰动可达95%以上，说明反馈必须沿轨迹局部化，句级或全局奖励信号粒度不足。

**模型架构：** 学生为Step-Audio-2-mini（7B，离散音频token，音频编码器与adapter冻结）；教师为冻结的CosyVoice2或CosyVoice3（约0.5B）；Qwen3-32B离线生成并缓存风格指令。学生采样完整rollout，经token-to-waveform解码器在每K=12个音频token边界把累积前缀转为波形，教师在teacher forcing下只对新增suffix计NLL。

**核心创新：** (1) Chunk级on-policy声学蒸馏：只计当前chunk新增尾部的教师NLL作局部奖励，不需共享词表或教师logits，任意可控TTS皆可当教师。(2) 全局EMA奖励校准：β=0.95运行统计归一化，对称截断c=1.0加死区d=0.5，低于均值强化、高于均值抑制；句级归一化会抹掉响应间分差故弃用。(3) 熵引导选择蒸馏：仅对rollout内音频词表熵最高的ρ=0.5位置施加反馈，防止粗粒度chunk信号覆盖可靠token决策；首chunk剔除，句内Winsorize τ=0.9。

**训练策略：** 总损失0.5·L_TAPD+2.0·L_SFT，chunk权重stop-gradient。AdamW，lr 5e-6，1 epoch，有效batch 64（1×8×8），8卡BF16，DeepSpeed ZeRO-2，最大序列16384，rollout限300 token；训练数据1万条（情绪/语速/音量/复合各2500）。

### 📊 实验结果
**数据集**：UltraVoice副语言基准（情绪/语速/音量/复合四子集全量测试），Gemini-2.5-Flash自动评分，100条人工标注上IFR一致率87.5%。

**主要指标**：
- IFR（CosyVoice3教师）：TAPD 68.90% vs SFT基线63.37%，+5.53点；CosyVoice2设置68.75%，+5.06点；教师上限75.64-80.68%。
- MOS：4.235 vs 基线4.154（原学生3.668）。
- 维度增益：音量+5.67、复合+11.00点；较原学生复合维度+15.00点。
- 消融：随机token选择-6.69点、句级归一化-3.57点、去风格指令-2.45点、去死区-2.28点；保留熵选择的句级对照仅64.06%，证明chunk粒度本身贡献4.84点。
- TTS-GRPO（G=3）IFR仅63.13%，未超SFT。

**是否开源**：代码已开源 @ https://github.com/youngjay2431/TAPD 。

### ⭐ 评分：7/10
评分理由：把冻结TTS从数据源转变为轨迹评分器，on-policy局部化蒸馏思路新颖，无需共享词表即可换师；消融系统地支撑了chunk粒度、EMA校准与熵选择三个设计，两种教师结果一致。不足是仅验证单一学生架构、评价依赖Gemini判分、MOS增益仅约0.08且距教师上限仍远。对副语言可控生成有实质参考价值。

## [8] Preserving Pretrained Expert Routing for Paralinguistic-Aware ASR: A System Description for Track 1 of the NVVSpeech Challenge 2026

**arXiv ID**：2611.35670 | **方向**：语音大模型

**作者**：Guoqiang Hu, Chen Geng, Eng Siong Chng

**机构**：南洋理工大学（NTU）、北京建筑大学

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.35670 | **PDF**：https://arxiv.org/pdf/2611.35670.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
本文面向NVVSpeech 2026挑战赛Track 1任务——中英双语转录并内联定位16类非语言发声（呼吸、笑、哭、咳嗽等），提出一套保持预训练MoE路由结构不变的副语言感知ASR微调方案。以Qwen3-Omni-30B-A3B为骨干，关闭MoE负载均衡辅助损失并引入先验干预路由PIR，避免微调侵蚀预训练专家分工，同时构建融合7个公开语料、约32万条合成音频与网络伪标签数据的中双语料。在20,589句自建留出集上Track1Score达78.48（基线36.41），官方评测49.82（基线33.32），标签F1从0.632升至0.903。

### 🔧 技术方案

**问题背景：** 副语言感知ASR的瓶颈在非语言事件召回与分类而非转录：Whisper-medium距中文满分的29.95分差距中21.97分来自标签F1项，把CER压到零最多挽回1.63分。此外直接微调MoE语音大模型时，负载均衡辅助损失会把路由推向均匀分布，瓦解预训练阶段形成的专家专门化。

**模型架构：** 骨干为Qwen3-Omni-30B-A3B（48层MoE，每层128专家、top-8路由、激活约3B参数），仅全量微调文本侧MoE，音频编码器与图文对齐器冻结；NVV标签写作普通BPE文本token，免去词表手术。PIR在冻结预训练路由gate上叠加轻量干预：mode头将token分为词元/标签span/转录上下文三类，alpha头输出干预强度，delta头由可学习矩阵U∈R^{3×128}生成专家logit偏移，按p=(1−α)p_base+α·p_event混合后取top-8，全模型仅增约0.4M参数。

**核心创新：** (1) 将负载均衡损失系数置零以保护预训练专家分工，消融显示这是稀有类标签F1的最大单项增益（+0.17）。(2) 恒等初始化PIR：U=0、alpha头偏置−4（初始α≈0.018），训练起点为等价no-op，再渐进学习事件感知的路由修正；mode标签由目标序列零成本推导。(3) 数据金字塔与三级质检：统一7个公开语料约18.5万句/513小时，Gemini与ElevenLabs商用TTS及Maya1、Step-Audio-EditX合成约32万条，网络音频经VAD、强制对齐时长、Captioner验证三重回环伪标注；breath降采样、7个稀有标签升采样5倍、英文升采样2倍。

**训练策略：** Megatron-SWIFT于8×A100-80GB（TP2/EP8、bf16），Adam（β=0.9/0.95），lr 1e-5余弦退火至1e-6，batch 64，序列长4096，训练1个epoch；总损失L_ASR+0.01·L_mode（标签span加权CE）。推理为贪心解码+重复惩罚1.1，后处理剔除越表标签、截断退化n-gram。

### 📊 实验结果
**数据集**：训练集为再平衡后161,978句（重长尾、英文仅约5%）；评测为20,589句留出集与NVVSpeech Track 1官方集。

**主要指标**：
- Track1Score：留出集78.48 vs 基线36.41；官方49.82 vs 33.32
- 标签F1：总体0.903 vs 基线0.632（+0.27）；中文CER 4.43% vs 18.1%，英文WER 8.21% vs 28.0%
- 稀有类消融：关负载均衡使F1由0.652升至0.822，叠加再平衡至0.860
- 分类别F1从0.997（burp）到0.261（yawn），稀有标签为剩余主要差距

**是否开源**：暂无

### ⭐ 评分：7/10
评分理由：作为挑战赛系统报告，"保持预训练MoE路由"切入角度有实质新意，负载均衡损失关闭与再平衡的消融量化清晰，数据构建与质检流水线完整可复用。不足在于PIR相对朴素微调缺少独立消融基线，留出集与官方分差达28分说明内部评测偏乐观，英文与稀有类改进仍有限。工程参考价值高，方法论普适性中等。

## [9] Lightweight Adaptation of Self-Supervised Features using Discovered Spoken-Term Pairs

**arXiv ID**：arXiv:2611.35657 | **方向**：语音大模型

**作者**：Camryn Abrahamson, Nicol Visser, Herman Kamper

**机构**：斯泰伦博斯大学电气与电子工程系（南非）

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.35657 | **PDF**：https://arxiv.org/pdf/2611.35657.pdf | **代码**：https://github.com/camrynx/correspondence/ | **Demo**：暂无

### 📌 一句话总结
WavLM等自监督语音模型的特征在未见过域与低资源语言上性能退化，而整体微调代价高昂。本文冻结主干，用无监督的DUSTED在目标域音频中发现口语词对，经DTW对齐为帧级配对后训练约30M参数的轻量适配网络（cAE与NCE两种目标）。在英语、Xitsonga语、法语上均稳定优于WavLM基线，英语跨说话人三音素ABX由6.91%降至5.87%，词同异AP由86.0%升至93.1%，部分指标超过全参数SpidR-Adapt。

### 🔧 技术方案

**问题背景**：SSL表征跨语言/跨域会退化，已有适配方法（如SpidR-Adapt）需全模型微调且依赖标注，在真实低资源场景不现实。核心问题是如何仅用少量无标注目标域语音、以极小训练代价完成表征适配。

**模型架构**：输入取WavLM Large第21层特征（主干315.5M参数冻结）。适配网络为9层2048单元前馈网络，第8层设128维瓶颈，tanh激活；cAE可训练参数29.9M，NCE为27.5M。数据流：DUSTED（基于HuBERT Base第7层特征k-means离散化）发现词对，再用余弦距离DTW在冻结SSL特征上对齐生成帧级配对，训练编码网络，以瓶颈/编码器输出作为适配后表征。

**核心创新**：(1) 完全无监督的适配信号构建：不需要任何转写，词对由DUSTED自动挖掘，短于0.5秒的词对丢弃；所有语言共用英语HuBERT检查点，但k-means码本在目标域重训。(2) 对应自动编码器cAE的双向重建目标：以配对一帧为输入重建另一帧（双向MSE损失），把说话人与通道变化当作"噪声"压入瓶颈，从而保留语音学细节。(3) 对比式NCE（InfoNCE，τ=0.1）的系统对照：配对帧拉近、非配对帧推远，且同词对内帧不作为负例以免丢失语言信息；实验揭示重建目标更利ABX、对比目标更利词级判别。

**训练策略**：Adam优化器，学习率1e-5，batch size 2048，30轮；特征按训练集统计做零均值单位方差归一化。基线SpidR-Adapt按其开源配方训练8000步、学习率5e-6（受显存限制批长由约4分钟音频降为40秒），且允许在测试集上做逐语言层选择，条件反而更优。

### 📊 实验结果

**数据集**：Buckeye英语（5.98h训练/4.56h测试）、NCHLT Xitsonga（1.20h/1.28h）、ZeroSpeech 2017法语LibriVox（2.28h/1.96h）

**主要指标**:
- 英语跨说话人三音素ABX：cAE 5.87% vs 基线6.91%（降1.04点），同说话人4.32% vs 5.35%
- 英语同异词整体AP：93.1% vs 基线86.0%；跨说话人SWDP AP提升8.4至21.9点，是主要增益来源
- Xitsonga：cAE WS/AS ABX 2.63%/3.04% vs 基线4.21%/4.88%，NCE AP 85.2% vs 64.9%，无标注即接近监督版SpidR-Adapt
- 与全参数SpidR-Adapt对比：英语、Xitsonga占优或持平，仅法语ABX落后（SpidR 6.43% vs cAE 7.90%）
- 数据量消融：英语从6h减到2h，cAE性能几乎不变；10个随机种子标准差ABX不超0.05%、AP不超0.1%

**是否开源**：代码已开源 @ https://github.com/camrynx/correspondence/

### ⭐ 评分：7/10
评分理由：将无监督术语发现与轻量表征适配结合的思路新颖，训练成本低、跨三种类型学迥异语言验证充分，方差与数据量消融扎实。不足在于评测止于ABX与同异词等内在任务，缺少ASR下游验证；gold词对消融显示发现质量提升不必然带来ABX改善；依赖英语HuBERT检查点也限制了真正无资源语言的适用性。

## [10] An evaluation study of consonants in synthetic speech: fricatives stand out

**arXiv ID**：2611.36516 | **方向**：语音大模型（TTS 评估）

**作者**：Sriyugesh Bhyravajjula, Ayushi Pandey, Kevin Tang

**机构**：Mahindra University（印度）, Karya（印度）, 杜塞尔多夫海因里希海涅大学（德国）/ 佛罗里达大学（美国）

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.36516 | **PDF**：https://arxiv.org/pdf/2611.36516.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
合成语音与真人语音的差异究竟集中在哪类音段，长期缺乏音素类别层面的系统证据。本文将 11 个 TTS 系统（16 种配置，含 CosyVoice 2、FishSpeech、Qwen3-TTS 三个零样本克隆系统）与 VCTK/LJSpeech 真人语音配对，按五类辅音提取类特定声学特征，用成对 Wilcoxon 检验与分类器定位最可分的类别。结果表明擦音是最具判别力的辅音类：六特征分类器 AUC 达 0.95（塞擦音 0.85、塞音 0.83），剔除 RMS 幅度后仍为 0.94，LFCC 表征下高达 0.98；擦音线索跨说话人泛化最好（0.86），但跨语料降至 0.40-0.43 接近随机，说明检测器必须在目标域内训练。

### 🔧 技术方案

**问题背景：** 现有合成语音评估多停留在整句级 MOS 或全局嵌入层面，难以回答伪影具体落在哪类音段上；此前关于擦音可分性的初步工作仅覆盖单一说话人与四个旧系统，五类辅音在判别力上缺乏受控的量化对比。

**模型架构：** 不提出新模型，而是"强制对齐+类特定特征+轻量分类器"的评估框架：MFA 3.2.3 给出音素边界，切分为 CV/VC/孤立三种语境；塞阻碍音使用 8 组时域与谱特征（时长、RMS、burst 幅度、峰值频率、动态幅度、谱倾斜、谱形状等），响音使用 LPC 共振峰/反共振峰特征；下游以 XGBoost（300 棵树、深度 4）、逻辑回归、线性 SVM 与三层窄 MLP 作域内检测器，并与 24 维 MFCC/LFCC 类中性基线对比。

**核心创新：** (1) 首次把辅音类别作为受控分析单元，覆盖 11 系统 16 配置与约 32.6 万个真人音素 token，在 188 个说话人-系统配对上执行 26,525 次成对 Wilcoxon 检验并施加 Holm 校正，以 Cliff's delta 报告效应量。(2) 特征消融分析：剔除 RMS 后擦音 AUC 仅从 0.95 降至 0.94，而塞音跌至 0.81，证明擦音线索并非单纯响度差异；谱倾斜是合成擦音中唯一系统性升高的特征（中位差 +0.22）。(3) 设计新系统/新说话人/新说话人+系统/跨语料四级泛化协议，揭示判别线索强依赖目标域。

**训练策略：** 按话语分组做 75%/25% 训练测试划分，说话人簇 bootstrap 5000 次生成置信区间；XGBoost 学习率 0.1、行采样 0.8，MLP 用 Adam（lr=1e-3）、batch norm 与 GELU；音频统一重采样至 16 kHz，预加重系数 0.97，塞阻碍音取中心 40 ms、256 点 STFT（Hamming 窗、10 ms 跳步）分析。

### 📊 实验结果

**数据集**：VCTK（30 名说话人，男女各 15）与 LJSpeech（单说话人），16 kHz；真人侧擦音 117,929、塞音 96,282、塞擦音 4,947、响音 107,253 个 token。

**主要指标**：
- 类别特定特征分类 AUC：擦音 0.95（AP 0.93、EER 0.12）、塞擦音 0.85、塞音 0.83、近音 0.76、鼻音 0.71；共享单元配对比较中擦音领先塞擦音 0.09、塞音 0.11
- 类中性基线：LFCC 下擦音 0.98，高于塞音与鼻音（各 0.95）；MFCC 下擦音 0.91 仅与鼻音 0.88 接近
- 稳健性：16 个配置中 15 个擦音领先；零样本克隆系统擦音仍为 0.95；逐音素 /s/ 最高 0.97，每个擦音均胜过所有塞音
- 泛化：新系统 0.93、新说话人 0.86、新说话人+系统 0.83、跨语料 0.40-0.43（低于或等于随机）
- 统计显著性：清擦音 75% 的检验显著（平均 |δ| 0.21-0.23）；克隆系统塞阻碍音显著比例 0.39，低于传统系统 0.53

**是否开源**：论文未提供代码，仅使用公开语料 VCTK 与 LJSpeech，暂无

### ⭐ 评分：7/10
评分理由：本文以罕见的统计规模（188 配对、2.6 万次检验、效应量与多重校正齐备）首次给出辅音类别层面的可分性证据，消融与四级泛化设计严谨，对 TTS 评估流程与合成语音检测的域适应都有直接参考价值。不足在于未做主观听感实验、未对比自监督嵌入，且塞阻碍音特征本为擦音设计，类别间对比的公平性存疑。属扎实的评估型贡献而非方法突破。

## [11] Same Speaker, Not Human: Forensic Voice Examiners and Modern Deepfake Speech

**arXiv ID**：2611.37073 | **方向**：语音大模型

**作者**：Kamil Malinka, Anton Firc, Milan Šalko, Martin Perešíni, Vojtěch Staněk

**机构**：Security@FIT, Brno University of Technology（捷克）

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.37073 | **PDF**：https://arxiv.org/pdf/2611.37073.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
本文研究实务法医语音鉴定人沿标准说话人比对流程能否识破现代语音克隆。作者设计两阶段案例研究：先让两名在职鉴定人做句级听辨，再由鉴定人A对捷克语全套材料执行真实鉴定流程（x-vector似然比LR+听觉+F0）。结果显示ElevenLabs v1全伪造录音获得LR 32.7与14.9，落入真实录音区间（3.1-388）且未被标记为合成，部分伪造4条中3条漏检，证明说话人比对LR度量身份而非来源。

### 🔧 技术方案

**问题背景：** 法庭语音证据需同时回答"谁说的"与"是否合成"，而现有鉴定工作流围绕说话人比对展开；通用深伪检测器在未知域、编解码与攻击条件下性能退化，无法即插即用于取证场景，本文实证该缺口。

**模型架构：** 无新模型，采用两阶段人因实验框架。阶段一听辨任务：2名鉴定人对英语集（45条，9说话人×YourTTS-2022/ElevenLabs v1-2024）与新建捷克集（20条，4公众人物×2系统）逐句判真/伪，置信度用五级量表；每条录音4句，含真、全伪造、部分伪造（4句中1句合成）三种条件。阶段二完整取证流程：鉴定人A使用某商业说话人比对系统（x-vector嵌入对参考录音计算LR），结合听觉印象、F0测量与自由结论，事先告知材料可能为真/全伪/部分伪但无逐项真值。

**核心创新：** (1) 首次让在职法医鉴定人对现代商业克隆完成真实说话人比对流程，暴露结构性缺陷：LR支持同一说话人身份的同时完全无法否定合成来源，克隆录音可同时获得强身份支持与"未检出合成"结论。(2) 引入部分伪造条件，发现记录级LR稀释效应：3句真话稀释1句假话，四条ElevenLabs部分伪造LR达6.6-85.7，与真录音不可分。(3) 双语对照并引入82名非专家众包基线：鉴定人仅在ElevenLabs全伪造上F1占优（0.79对0.48），英捷表现一致下滑排除二语听辨困难解释。

**训练策略：** 本文属人因实验，无模型训练与损失函数。克隆用约3分钟目标说话人语音零样本生成、不做说话人微调；ElevenLabs以默认设置生成；全部录音44.1kHz，做音量归一与降噪；统计分析按说话人与鉴定人聚合，避免把重复句判定当作独立样本夸大显著性。

### 📊 实验结果
**数据集**：英语集45条（9说话人，来自同期众包研究）+新建捷克集20条（4名公众人物便利样本），每条4句，真/全伪/部分伪三条件。

**主要指标**：
- 句级听辨检出率：YourTTS全伪造英语94%（68/72）、捷克84%；ElevenLabs全伪造仅65%/63%。
- 取证LR：真实录音3.1-388；YourTTS四条全伪造LR均低于中性值1并全部被标记；ElevenLabs两条获LR 32.7、14.9未被标记，其中一条F0从约88Hz偏移到114Hz仍获LR 32.7。
- ElevenLabs部分伪造：LR 6.6-85.7，四条中三条漏检；YourTTS部分伪造全部被标记。
- 鉴定人差异：捷克全伪造上鉴定人A仅4/16判对，B则16/16判对但把5/16真录音误判为伪，错误集中于低置信度。

**是否开源**：不开源，录音与提示词因滥用风险不予发布。

### ⭐ 评分：6/10
评分理由：视角独特，直指法庭语音证据链的结构性风险，身份LR与来源结论应分开报告的建议有实际价值。但仅2名鉴定人、1次完整流程，只能证明失效机制存在而非其流行度；比对系统内部与校准未审查，也未与专用深伪检测器做正式对照，英语捷克说话人不重叠限制可比性，属有警示意义的增量案例研究。

---

## 语音前端

## [12] WaveRVQ: Iterative Residual Vector Quantization in the Waveform Domain for Neural Audio Coding

**arXiv ID**：arXiv:2611.36921 | **方向**：语音前端

**作者**：Jin Sakuma, Takashi Maekaku, Keita Goto, Jinchuan Tian, Yusuke Shinohara, Shinji Watanabe

**机构**：LY Corporation（日本东京）| 卡内基梅隆大学（美国）

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.36921 | **PDF**：https://arxiv.org/pdf/2611.36921.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
神经音频编解码器普遍在潜空间做残差矢量量化（RVQ），逐级量化误差持续累积，低码率下重建质量明显劣化。本文提出WaveRVQ，把残差计算移到波形域：每轮迭代将输入波形与已重建波形之差重新送入共享参数的编码器-量化器-解码器，最终输出为各轮波形分量之和。在与基线完全同码率、同码本数（4.5-6.0kbps）下，该方法在SoundStream/EnCodec/DAC三种骨干上一致占优：噪声条件联合编码增强MOS从3.23升至3.51，SpeechLM版TTS的WER从15.1%降至10.8%，而整体推理RTF仅增加1.7%。

### 🔧 技术方案

**问题背景：** 常规RVQ在潜域逐级量化残差，解码器只能看到聚合后的量化潜码，前级量化造成的实际波形失配无法被后续量化针对性修正，导致低码率时感知质量与说话人相似度受损。

**模型架构：** GAN式编解码框架（编码器-矢量量化器-解码器+MS-STFT判别器）。WaveRVQ将编码-量化-解码作为迭代单元：第i轮残差波形为输入与所有已重建波形之和的差，直接重新编码量化（单码本VQ或多码本RVQ皆可），输出为各轮波形相加。编码器与解码器跨迭代共享权重，模型规模与基线相同：SoundStream骨干降采样240、隐维512、量化维24、6.0kbps、1.8M参数；EnCodec降采样320、量化维256、4.5kbps、22.5M；DAC量化维128、4.5kbps、63.4M；均6码本×1024条目，迭代/码本组合取(2,3)、(3,2)、(6,1)。

**核心创新：** (1) 波形域残差定义：与潜域RVQ不同，每轮以解码后的真实波形误差为修正目标，直接优化感知失配；频域注意力热图显示迭代间出现频率分工，100-200Hz基频区分辨率更细、高频更粗，近似人类听觉。(2) 跨迭代参数共享：不增加参数量与码率，仅编解码前向计算随迭代次数线性增长，且codec仅占总RTF约3.4%，代价可忽略。(3) 量化器解耦的通用设计：可套用于单码本VQ或任意RVQ配置，在三种架构同一训练代码下均取得增益。

**训练策略：** GAN框架：LSGAN对抗损失，commitment损失（跨迭代平均）、波形L1、mel谱损失、判别器特征匹配，权重依次为1.0/1.0/45.0/1.0/2.0；码本用EMA更新，直通估计器回传梯度。数据为LRAC Challenge 2025（约702.7小时语音+335小时噪声），噪声增强概率80%（SNR均匀采样-5~30dB），混响增强概率50%。

### 📊 实验结果
**数据集**：LRAC Challenge 2025（干净/噪声/混响三条件评测）；TTS实验用LibriSpeech test-clean

**主要指标**：
- 联合编码增强（SoundStream，噪声条件）：PESQ 1.88 vs RVQ 1.74，WER 12.7% vs 15.4%，SPK-Sim 0.636 vs 0.550
- 主观评测：噪声MOS 3.51±0.11 vs 3.23±0.12（p=0.0004）；混响MOS 2.32 vs 2.13（p=0.007）
- 纯编码（EnCodec）：干净PESQ 2.07升至2.53，噪声WER 11.9%降至8.4%
- SpeechLM TTS：WER 10.8% vs 15.1%，SPK-Sim 0.739 vs 0.664，UTMOS 3.28 vs 3.05
- 推理开销（H100，batch=1）：总RTF 0.585 vs 0.575，仅增1.7%

**是否开源**：论文声明录用后释放源码，当前暂无

### ⭐ 评分：8/10
评分理由：将RVQ残差从潜域搬到波形域的思路简洁、模型无关且理论直观，零参数开销换来跨三骨干、多条件的一致提升，辅以显著性检验、频率分工分析与TTS下游验证，证据链完整（IEEE SLT 2026录用）。不足在于仅覆盖LRAC单一数据集与4.5-6.0kbps码率区间，个别配置如DAC混响PESQ反而下降，且代码尚未开源，复现需等待。

## [13] Clustering-Free End-to-End Spoof Diarization with Encoder-Decoder Attractors

**arXiv ID**：arXiv:2611.37187 | **方向**：语音前端

**作者**：Bongsu Jung, Donghee Kim, Wooil Kim

**机构**：仁川国立大学（Incheon National University）

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.37187 | **PDF**：https://arxiv.org/pdf/2611.37187.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对部分伪造检测长期依赖帧级聚类与oracle类别数的问题，本文提出首个免聚类端到端伪造话语分割框架E2E-SD，将任务重构为可变基数时序集合预测。系统以WavLM特征加gMLP后端生成帧嵌入，由编码器-解码器吸引子头直接解出各伪造类吸引子与存在概率，经匈牙利匹配端到端训练。PartialSpoof上JER_spoof达16.01±0.95%，较此前最优24.38%相对提升34.3%，句级utt-EER仅1.31%，且估计类别数与oracle差距只有0.08点。

### 🔧 技术方案

**问题背景：** 主流spoof diarization沿用3C流水线（帧嵌入、聚类、类别对齐），需事后聚类且依赖oracle K，定位与检测目标难以联合优化；已有吸引子方案仍建立在AHC聚类与片段合并之上，类数估计与对齐不稳定。

**模型架构：** 三级结构：(1)特征编码器：预训练SSL（默认WavLM-Large）经可学习层加权和，接5层gMLP序列后端输出512维帧嵌入；(2)EDA头：LSTM编码器汇总时间乱序后的帧嵌入，LSTM解码器自回归生成类特定吸引子，线性+sigmoid头输出存在概率；(3)分配模块：帧-吸引子余弦相似度经可学习仿射缩放（w=10、b=-5初始化）后匈牙利匹配帧标签，索引0吸引子固定锚定bonafide类。

**核心创新：** (1)可变基数时序集合预测：以存在概率阈值θ=0.5推断类数（K_max=8），彻底去掉聚类与oracle K，估计与oracle类数仅差0.08点，对θ∈[0.3,0.7]不敏感。(2)bonafide锚定约束ConP：将0号吸引子锁定为真实语音，匹配代价由K!降至(K-1)!，去掉后JER_spoof恶化2.48点，主要失效模式为伪造类被并入bonafide。(3)scaled CE分配损失：对余弦相似度做仿射缩放再做交叉熵，优于cosine CE（18.74%）、对比损失（21.01%）与P2SGrad（21.80%）；配合时间乱序输入（去除后+2.49点）学到攻击无关表征。

**训练策略：** 总损失为分配CE加λ=1.0倍存在BCE。Adam（β1=0.9、β2=0.999、weight decay 1e-6），学习率1e-5（含SSL微调），仿射参数用0.01倍学习率且不衰减，每10 epoch减半；batch为2条全长语句×4步累积，无数据增强，梯度裁剪norm 3.0，dev损失早停（patience 5，至多100 epoch）。单张RTX 4090训练约6小时。

### 📊 实验结果
**数据集**：PartialSpoof（训练/开发/评估25,380/24,844/71,237条，源自ASVspoof 2019 LA，攻击分Known/Varied/Unknown）；迁移评测用LlamaPartialSpoof及19LA、21LA、21DF、ITW。

**主要指标**：
- JER_spoof：16.01±0.95%（WavLM-L），较最强吸引子+AHC基线24.38%相对下降34.3%，也优于3C基线28.05%
- JI_bona：7.77±0.68%；Unknown攻击JER：22.33±1.77%；K-accuracy：88.44±1.65%
- utt-EER：1.31±0.15%（PartialSpoof）、19.71±1.30%（LlamaPS）；LlamaPS seg-EER 41.93±2.60%
- 受控SSL对比：wav2vec2-L 21.90%、XLS-R 19.60%，均胜各自基线；冻结SSL前端使JER恶化约9点

**是否开源**：暂无

### ⭐ 评分：7/10
评分理由：首次把免聚类端到端吸引子范式引入伪造话语分割，问题重构有实质新意；消融覆盖分配损失、锚定、乱序、θ敏感性与oracle-K对照，证据链完整，对最强基线增益显著。不足是仅用单一语料训练，跨域seg-EER仍逊于专用定位模型，非语音帧依赖外部VAD且基线未重实现。整体为可靠且有参考价值的增量突破。

## [14] Hierarchical Permutation Consistency Learning for Self-Conditioned End-to-End Speaker Diarization

**arXiv ID**：arXiv:2611.37193 | **方向**：语音前端

**作者**：Bongsu Jung, Wooil Kim

**机构**：仁川国立大学（韩国）

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.37193 | **PDF**：https://arxiv.org/pdf/2611.37193.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
带自条件（SC）的端到端神经网络日志（EEND）逐层把中间预测回注下一层输入，但各层独立做 PIT 会解出互相冲突的说话人排列，形成层间排列不一致（HPI），排列噪声沿 SC 通路传播并破坏逐层精炼。本文提出分层排列一致性学习目标：GW-PIT 以单一全局排列约束所有层，CI-PIT 用高斯核加权邻层代价矩阵后由匈牙利算法解出目标层排列，在 LW-PIT 与 GW-PIT 之间连续插值。在 CALLHOME 上 CI-PIT 将 2/3 说话人 DER 从 8.30%/13.04% 降至 7.52%/12.52%，且与 SC 协同才有效。

### 🔧 技术方案

**问题背景：** SC-EEND 沿用逐层独立 PIT，相邻层对同一通话可能给出不同说话人编号，回注信号因此携带互相矛盾的排列信息，使自条件收益几乎消失；现有工作未把层间排列一致性作为显式优化目标。

**模型架构：** EEND-NA 加 SC，输入为 23 维 log-Mel（10ms 移步）堆叠 15 帧成 345 维、100ms 帧移；Transformer 编码器 8 层、d=256、4 头、FFN 2048；每层经多头注意力（可学习 query）抽吸引子 A_l，预测 Ŷ_l=Sigmoid(E_l A_l^T)，再以共享投影 W 回注：E_{l+1}=Block(E_l+Ŷ_l A_l W)。

**核心创新：** (1) 识别并形式化 HPI 现象，提出 PMR、ASR、ESR 三个排列一致性诊断指标，证明 SC 失效根因是层间排列冲突而非容量不足。(2) GW-PIT 把 min 算子移到层求和之外，全层共享一个排列，从构造上消除层间错配，但约束过刚，3 说话人时反而退化。(3) CI-PIT 以 w_{l,i}=exp(−(l−i)²/2σ²) 加权聚合各层 S×S BCE 代价矩阵，再对目标层跑匈牙利算法，σ→0/∞ 分别退化为 LW-PIT/GW-PIT，实现局部化软对齐。

**训练策略：** SimConv（LibriSpeech 仿真，8kHz+MUSAN 增强）2/3 说话人各约 2500 小时预训练 100 epoch，CALLHOME 域适应微调 100 epoch；500 帧切片、batch 64、Adam+Noam（10 万步 warmup）、微调固定 lr 1e-5、末 10 个 checkpoint 平均；推理整段单次前向，0.25s collar，中值滤波窗 11，阈值 0.5。

### 📊 实验结果
**数据集**：CALLHOME（NIST SRE 2000），2/3 说话人测试重叠率 13.1%/17.0%

**主要指标**：
- 2 说话人 DER：7.52%（CI-PIT, σ=1），基线 LW-PIT 8.30%，降 0.78 点，FA 由 3.65% 降至 2.59%
- 3 说话人 DER：12.52% 对 13.04%，而 GW-PIT 恶化至 13.66%
- 一致性诊断：LW-PIT 层 1 与层 8 的 ESR 距离 15.68，CI-PIT 降至 1.24
- 消融：无 SC 时 CI-PIT 单独使用反而 8.67% 劣于基线，加 SC 后 7.52%，增益专属解锁 SC；σ 增大到 2/3 恶化到 7.97%/8.12%

**是否开源**：暂无本文代码，基线复现基于 BUTSpeechFIT 的 EEND 开源库

### ⭐ 评分：7/10
评分理由：首次把层间排列一致性显式作为 SC-EEND 的优化目标，问题诊断（HPI 与三指标）清晰有启发，CI-PIT 公式优雅且同时是两端点的统一泛化。DER 降幅约 0.5-0.8 点属中等但机理归因扎实，消融设计专业。不足是仅验证 CALLHOME 2/3 说话人、未与 EEND-EDA/TS-VAD 同台对比，且未开源，跨域泛化未知。

## [15] Semantic Sound Separation with Latent Mixture Invariant Training

**arXiv ID**：2611.37874 | **方向**：语音前端

**作者**：Dimitrios Bralios, Henry Li, Robin Scheibler, Arnaud Doucet, John R. Hershey

**机构**：Google DeepMind、University of Illinois Urbana-Champaign

**发布日期**：2026-11-30 | **论文**：https://arxiv.org/abs/2611.37874 | **PDF**：https://arxiv.org/pdf/2611.37874.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对无监督声源分离中MixIT缺乏语义约束、易过分割的问题，本文提出latent MixIT：将MixIT目标从波形域扩展到冻结CLAP嵌入空间，仅用混合信号监督即可学到每个分离槽位的源级语义嵌入，推理时无需文本提示。方法以槽位编码器、Transformer潜解码器与TasNet/Locoformer分离器联合优化（SI-SDR加嵌入级l2损失）。在FUSS测试集上，联合训练使Locoformer过分割比例从0.53降至0.34、单源SI-SDR提升7.6 dB；所提FUSS Retrieval基准上无监督R@10达73.2，接近监督PIT的74.4，低能量源检索远超分离后波形路线。

### 🔧 技术方案

**问题背景：** 波形域MixIT虽可用混合信号自监督训练分离器，但对"分离出的声音是什么"无语义感知，导致严重过分割；已有语义引导方案多依赖文本提示，且无法直接给出源级嵌入供检索使用。

**模型架构：** 三模块：(1) 槽位编码器，64维log-mel谱投影至256维后经TDCN++主干（4超级块×8空洞残差块），池化为N=4个256维槽位表示；(2) 潜解码器，单层4头Transformer加可学习CLS token，将槽位子集组合映射为512维单位向量，对齐冻结的LAION-CLAP嵌入空间；(3) 分离器，TasNet版经FiLM按槽位条件化、跨槽仅在掩码估计处交互，Locoformer版在频带分解TF-Locoformer（64 mel子带、Conv-SwiGLU+RoPE自注意力）上增加跨槽注意力，预测跨槽softmax实值掩码。整体10.7~20.6M参数。

**核心创新：** (1) 潜在空间MixIT：把混合之和的CLAP嵌入作为目标，由解码器非线性组合被分配槽位的嵌入来逼近，绕开嵌入空间不满足波形加性的问题，首次在无隔离源条件下学到源级语义表示。(2) 音频+潜变量双目标共享同一分配矩阵联合优化（λ=25），语义约束把分离器拉向"一个可命名声源一个槽位"，显著抑制过分割。(3) 提出FUSS Retrieval基准，支持免分离器、免多次CLAP前向的直接潜嵌入零样本检索，并揭示低能量源上潜检索比"先分离再CLAP"更鲁棒。

**训练策略：** 约30万条10秒16 kHz AudioSet片段，混合信噪比均匀采样[-10,10] dB合成混合之混合；25万步、batch 64、Adam、学习率5e-4、500步线性预热；波形损失SI-SNR，嵌入损失l2，CLAP全程冻结。

### 📊 实验结果
**数据集**：训练用AudioSet（约30万条10秒16 kHz）；评估用FUSS混响测试集（999条有效标签混合）；检索标签来自FSD50K（200类）。

**主要指标**：
- 分离SI-SDR（2-4源）：Locoformer联合训练16.0 dB、TasNet 12.9 dB，较纯Audio MixIT分别+0.7/+2.2 dB；单源场景+7.6/+3.1 dB
- 过分割比例：Locoformer 0.53→0.34，TasNet 0.69→0.63；等分割比例相应上升
- 检索R@10：混合基线51.0，联合训练TasNet潜检索73.2，接近CLAP oracle（82.2）与监督PIT（74.4）
- 关键对比：最低能量源上潜检索仅降15.7点，波形路线降39.7点；Locoformer无监督R@1达36.4，与监督PIT（37.2）差0.8
- 局限：全监督PIT分离质量仍占优（单源38.8 dB）；欠分割略有增加

**是否开源**：暂无（论文未提供代码与Demo链接）

### ⭐ 评分：7/10
评分理由：将MixIT推广到语义嵌入空间思路干净，双目标共享分配的实现简单且跨两种架构验证了通用性，过分割抑制与低能量源检索的量化证据充分，新增FUSS Retrieval基准有社区价值。不足在于分离绝对性能仍明显落后监督PIT，受AudioSet与FUSS分布差异影响，且未开源、未探索文本端联合对齐，实用落地还需补强。

---

## 其余论文（快速浏览，未附全文精读）

- **Spectral Boundary Failures in Voiceless Obstruents Across Modern Neural TTS Architectures**（arXiv:2611.35127，评分 6/10）：https://arxiv.org/abs/2611.35127
- **What Is in a WER? Reproducible Evaluation of Whisper for Sudanese Arabic**（arXiv:2611.35185，评分 6/10）：https://arxiv.org/abs/2611.35185
- **Segmented vs. Contextual Phoneme Encoding for Cross-Language Audio Deepfake Detection**（arXiv:2611.35283，评分 6/10）：https://arxiv.org/abs/2611.35283
- **Efficient domain-adaptation of Whisper on resource constrained devices**（arXiv:2611.36405，评分 6/10）：https://arxiv.org/abs/2611.36405
- **GenAV-1.5M: Scaling In-the-Wild Audio-Visual Data for Generation**（arXiv:2611.36699，评分 6/10）：https://arxiv.org/abs/2611.36699
- **Patient-Specific Residual-Error Modeling in Personalized Mandarin Dysarthric ASR: Distributional Fidelity and Correction Diagnostics**（arXiv:2611.37554，评分 6/10）：https://arxiv.org/abs/2611.37554
- **An Eight-Layer Framework for Synthetic ATC Speech Generation: Real-First ASR Adaptation and Operational Information Preservation at KDAB**（arXiv:2611.35366，评分 5/10）：https://arxiv.org/abs/2611.35366
- **SoundVote: Selecting Test-Time Transformations for Reliable Audio Event Detection**（arXiv:2611.36761，评分 5/10）：https://arxiv.org/abs/2611.36761
- **HumanCtrl-Bench: Evaluating Controllability in Human-Centric Audiovisual Generation and Editing**（arXiv:2611.36824，评分 5/10）：https://arxiv.org/abs/2611.36824
- **A linguistic evaluation of transcription errors produced by an automatic speech recognition system**（arXiv:2611.37415，评分 5/10）：https://arxiv.org/abs/2611.37415
- **Investigating the effect of spontaneous speech features on by-speaker automatic speech recognition performance**（arXiv:2611.37690，评分 5/10）：https://arxiv.org/abs/2611.37690
- **SANA-Video 2.5: Scaling Hybrid Linear Attention for Efficient Audio-Video Generation**（arXiv:2611.37711，评分 5/10）：https://arxiv.org/abs/2611.37711
- **Predicting Sight and Sound for Audio-Visual Perception, World Modeling and Intuitive Physics**（arXiv:2611.37579，评分 4/10）：https://arxiv.org/abs/2611.37579
- **Acoustic Sensitive Language Model Perplexity for Automatic Speech Recognition**（arXiv:2611.35000，评分 4/10）：https://arxiv.org/abs/2611.35000

---

*Generated on 2026-12-01*
