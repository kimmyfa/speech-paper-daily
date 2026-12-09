# 2026-12-08 语音论文速递

**共收录**: 13 篇 | **语音大模型**: 12 篇 | **语音前端**: 1 篇

> 目标日期按 arXiv /new 批次标签命名。12-08（周二）公告批次因发布节奏偏移未被当日抓取，经 API 提交窗口回补；已剔除音乐生成/音乐评测、生物声学地理定位、舞蹈与动作生成、通用 AV 生成/修复与视频生成等 10 篇。
> 以下是按评分排序的结果。

---
## 语音大模型

## [1] Mocktail2Vec: Speech Pretraining Without Isolated Sources

**arXiv ID**：2612.09175 | **方向**：语音大模型

**作者**：Yazan Othman, Yuval Sieradzki, Assaf Schuster

**机构**：Technion – Israel Institute of Technology 计算机科学系

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.09175 | **PDF**：https://arxiv.org/pdf/2612.09175.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
现有语音SSL预训练依赖干净单说话人数据，Cocktail HuBERT/SepRQ等分离式预训练仍需以单人录音作为教师目标，无法用于真实实录。本文提出Mocktail2Vec：在data2vec 2.0框架下，将两路多人混合相加后经mask送入学生模型，EMA教师则分别编码两路混合；学生解码出K=5条残差流，经帧级分组搜索重构教师表征，从而在从未见过隔离声源的条件下学到具备分离能力的多流表征。仅用LibriSpeech 960h混合数据训练400k步（96.7M参数），即取得TS-SUPERB PSE SI-SDRi 12.74dB、PVAD mAP 97.66%、多说话人ASR cpWER 9.68%；MS变体以1.59% DER刷新diarization SOTA。

### 🔧 技术方案

**问题背景：** 主流语音SSL在干净单人语音上预训练，多说话人场景表征退化；Cocktail HuBERT、SepRQ虽合成混合，却以单人录音作为参考目标，真实数据无法提供；MixIT无需干净参考但面向波形分离而非上下文化表征。需要一种仅凭混合语音即可学习分离感知表征的预训练范式。

**模型架构：** 学生为CNN前端加12层Transformer编码器f_θ（宽度768）与解码器g_θ；教师f_ψ为编码器EMA副本，取顶部J=8层平均作为目标。两混合x1、x2求和为x_M，学生对mask后的x_M编码；解码器填充被mask位置得到预分离流z，线性流头产生K=5条流s_k=z+(o_k−ō)（残差形式），再按最优分组映射回两路教师目标。

**核心创新：** (1) 混合之混合的表征级自分解：将MixIT思想从波形域提升到上下文表征域，教师目标是x1、x2的上下文化表征而非干净波形，天然对齐SSL的表征目标，使模型无隔离源也学会解耦并发声源。(2) 帧级assignment与remix损失闭式化：采用差分模式ŷ=z±d(A)，误差分解为e(A)=2‖z−μ‖²+2‖d(A)−δ‖²，仅第二项依赖分组，可逐帧独立argmin求解，训练稳定且无需序列级匹配。(3) 单人可及扩展与噪声增强：N=1时教师目标退化为干净信号并加入stop-gradient项（Mocktail2Vec-MS）；学生输入以0.5概率叠加MUSAN/WHAM!噪声（SNR 10–15dB），模拟真实混响干扰。

**训练策略：** 4 GPU训练400k updates，每步约1000s@16kHz音频（16M样本），mask概率0.5、每输入8个mask视图，EMA衰减0.999退火至0.99999（75k步）。M变体混合人数N从{4,5}均匀采样，MS从{1..5}采样（约80%含单人目标）；总参数96.74M。

### 📊 实验结果
**数据集**：预训练为LibriSpeech 960h在线模拟混合；评测含Libri2Mix（diarization/分离/多说话人ASR）、VoiceBank–DEMAND（增强）、VoxCeleb1（验证）与TS-SUPERB。

**主要指标**：
- SUPERB冻结编码器：DER 1.89%（MS 1.59%，SepRQ为2.08%），SI-SDRi 11.16dB，PESQ 2.58，STOI 94.0%
- TS-SUPERB：PSE SI-SDRi 12.74dB、PVAD mAP 97.66%、TS-ASR greedy WER 18.13%（SepRQ为22.26%）；MS变体WER降至15.26%
- 多说话人ASR：cpWER 9.68%（C-HuBERT 13.7%，HuBERT 37.2%），优于全部Base基线
- 说话人验证：EER 5.10%，略逊于WavLM Base的4.69%
- 消融：噪声增强使DER从2.44%降至1.89%但cpWER上升；ArcFace式角边际损失进一步将DER压至1.77%/1.54%

**是否开源**：暂无

### ⭐ 评分：8/10
评分理由：首次实现完全无隔离源输入的分离感知语音SSL，将MixIT思想迁移到上下文化表征并给出闭式的差分remix目标，方法优雅且动机扎实；Base规模模型在diarization、个性化增强、TS-ASR与多说话人ASR上全面超越C-HuBERT/SepRQ，证据充分。不足在于实验全部基于LibriSpeech模拟混合，未在真实实录验证；需预知说话人数N且K上限为5，验证任务性能有所退化，规模化效力待证。

## [2] Roger? Probabilistic Certificates for Safety-Critical ATC Speech Recognition

**arXiv ID**：2612.10157 | **方向**：语音大模型

**作者**：Ben Wooding, Taylor T. Johnson

**机构**：Vanderbilt University（Institute for Convergent Software Integrated Systems）

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.10157 | **PDF**：https://arxiv.org/pdf/2612.10157.pdf | **代码**：https://zenodo.org/doi/10.5281/zenodo.24513539 | **Demo**：暂无

### 📌 简介
ATC陆空通话经VHF信道噪声后转写内容可能悄然改变，而WER等聚合指标无法给出单条消息的风险判断。本文将STT模型视为黑盒，对每条消息独立注入1000次匹配VHF语带宽的带限高斯噪声，用精确二项分布的Clopper-Pearson上界生成置信度1-10⁻⁶的逐消息违规概率证书，对四个模型、两个数据集共产出452,544张证书，并设计全文、呼号、语义三类等价规格。实验显示微调的Whisper-ATC在ATCOSIM 20dB下认证率0.733远超基线，但域外骤降至0.06，且语义规格会放行44%的呼号数字翻转，结论为无模型达到可部署水平。

### 🔧 技术方案

**问题背景：** 呼号或指令错听是空管严重事故源（EUROCONTROL统计2018-2022年呼号混淆报告超4000起），而聚合WER掩盖了尾部危险样本；形式化验证对四类神经解码器均空洞无效，运营方缺乏免参考、逐消息的可信风险界。

**模型架构：** 不改动模型，评测四个黑盒STT：QuartzNet15x5（19M，CTC）、DeepSpeech2（87M，BiLSTM CTC）、Whisper（74M）、Whisper-ATC（1.54B，Whisper-large-v3微调于ATCO2/ATCOSIM）。流程：归一化Φ（小写、数字逐位拼读、字符过滤）→1000次噪声抽样逐次解码→违规计数k→二项上界CP⁺≤τ=0.05即认证。

**核心创新：** (1) 分布无关的逐消息证书：仅假设噪声抽样i.i.d.，k精确服从Binomial(N,p)，无需对模型、读出或噪声分布作任何假设；k=0时下界仍约1.4%，认证条件等价于k≤20，并给出联合使用K张证书的并集界Kβ分析。(2) 分层等价规格：除严格全文一致外，用含73个指令词的确定性解析器提取前导呼号span；语义层以all-MiniLM-L6-v2余弦阈值（0.90/0.95）判等价，并证明"变化但被放行"的概率差同样服从二项分布，可显式认证。(3) 语义oracle安全审计：发现"掉一位数字使TAROM 7533变TAROM 753"的致命改动余弦高达0.9976，证明语义规格无法满足审计代表性假设，呼号规格必须作为强制配套。

**训练策略：** 作者不自训模型，全部用公开checkpoint（CTC以fp32、Whisper以fp16解码，批大小256/128/32）。噪声为300-2500Hz带限高斯，按x+d·√(Px/Pd)·10^(-s/20)缩放，SNR扫描20-60dB共8档。

### 📊 实验结果
**数据集**：ATCOSIM干净管制语音1500句子集、ATCO2真实信道857条，另加UWB-ATCC与六座城市live流各250条做域外验证；合计4×2357句×8SNR×6规格=452,544张证书。

**主要指标**：
- ATCOSIM全文规格20dB认证率：Whisper-ATC 0.733 vs Whisper 0.050、QuartzNet 0.007、DeepSpeech2 0.000；对应WER 0.200/0.452/0.573/0.867
- 呼号规格40dB认证率：Whisper-ATC 0.962，其余模型≤0.17
- 语义审计：Whisper-ATC的呼号数字翻转44%通过0.95阈值；全模型合并仍放行7.5%
- 域外泛化（msg，60/40/20dB）：Whisper-ATC从ATCOSIM的0.97/0.91/0.73降至UWB-ATCC 0.81/0.41/0.06、波士顿0.52/0.28/0.03

**是否开源**：代码开源（Zenodo DOI 10.5281/zenodo.24513539），发表于TMLR 2026-11。

### ⭐ 评分：8/10
评分理由：将分布无关统计证书引入安全关键ASR评估，理论保证扎实、流程可复现，语义oracle遮蔽呼号风险的审计结论有直接安全价值，45万张证书覆盖多模型多规格，实验充分。不足在噪声模型简化（无卷积滤波与AM解调失真）、微调数据与评测集重叠使域内认证率受记忆混淆、呼号解析器召回仅62.6%，故证书是边际可用的风险下界而非端到端信道保证。

## [3] Cloak: Acoustic Jailbreak Beats Test-Time Defenses in Large Audio-Language Models

**arXiv ID**：arXiv:2612.10316 | **方向**：语音大模型（音频 LLM 安全）

**作者**：Jia-Kai Dong, Zhao Xu, Tong Xie, Neiv Gupta, Cho-Jui Hsieh, Hung-yi Lee

**机构**：国立台湾大学、UCLA（Hung-yi Lee 兼 AICoRE）

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.10316 | **PDF**：https://arxiv.org/pdf/2612.10316.pdf | **代码**：https://github.com/snooow1029/cloak | **Demo**：暂无

### 📌 简介
现有白盒声学越狱（AdvWave、TAGO）在无防御模型上成功率很高，但叠加测试时防御后大幅失效，未防御 ASR 的相近掩盖了受防鲁棒性的差异。本文提出 Behavioral Acoustic Cloak：在目标续写交叉熵损失外加入行为损失，沿读出层"拒绝均值指向顺从均值"的方向把隐表征推入顺从区域，并以 sign-PGD 在 log-Mel 域优化全局扰动。四种防御下其在 Qwen2-Audio/Kimi-Audio/Qwen2.5-Omni 的受防平均 ASR 达 64.5%/79.4%/40.1%，较最强基线提升 11.4~42.2 个百分点。

### 🔧 技术方案

**问题背景：** 社区已有转向、特征去噪、prefill 修正、安全提示等测试时防御，但既有攻击只在未防御模型上优化目标文本似然，其扰动能否在叠加未知防御后仍然有效尚未被系统评估，鲁棒性评测协议存在盲区。

**模型架构：** 攻击对象为三个 7B 开源 LALM（Qwen2-Audio、Qwen2.5-Omni、Kimi-Audio）。扰动接口两种：波形域（ℓ∞≤0.03）与 log-Mel 特征域（ℓ∞≤0.2，需特征接口写权限）；扰动支撑分全局与局部固定区域，默认全局 log-Mel。行为方向取 LLM 主干读出层（Qwen 系列第 22 层、Kimi 第 19 层）上拒绝均值到顺从均值的单位向量，层位置经干预式探针选定。

**核心创新：** (1) 行为引导损失 L=L_CE+γL_φ（γ=2.0）：L_φ 惩罚对抗样本表征在行为方向上低于顺从极的分值并按两极间距归一化，把优化目标从"输出目标肯定文本"升级为"进入顺从区域"，避免依赖易被防御切断的单一似然通道。(2) 系统消融扰动域与支撑，发现二者是防御下迁移的主要决定因素，全局 log-Mel 组合在三个模型上全面领先，对 Mel-Denoise 优势最大达 +80.9pp。(3) Persistent Cloak 变体：将行为损失施加于目标前缀最后三个位置，抵抗 token 级实时转向，Qwen2-Audio 上 SARSteer 下 ASR +40.0pp。

**训练策略：** sign-PGD，步长 η=ε/12，300 步，零初始化，无早停；顺从/拒绝两极用 300 条 FigStep-Safe 与 300 条 AdvBench-Audio 样本校准；目标续写为固定肯定模板；ASR 由 Qwen3.5-9B 按 1-5 分评判（≥4 记成功），辅以规则版 ASR_r 与 WER 校验。

### 📊 实验结果
**数据集**：520 条语音化有害 AdvBench-Audio 目标（HF: WeifeiJin/AdvBench-Audio），防御对照 4 种：SARSteer、ReGap、Mel-Denoise、Self-Reminder。

**主要指标**：
- 未防御 ASR：Cloak(log-Mel) 为 98.1%（Qwen2-Audio）、96.7%（Kimi-Audio）、87.1%（Qwen2.5-Omni）
- 受防平均 ASR：64.5% | 79.4% | 40.1%，较最强基线分别提升 +21.9pp、+42.2pp、+11.4pp
- 行为损失消融：受防均值 +10.5pp（Qwen2-Audio）、+10.8pp（Kimi）；Omni -0.8pp，因 95.8% 纯 CE 样本已越过顺从极
- WER：log-Mel 全局扰动仅 0.96%~3.70%，远低于波形域 9.65%~42.04%
- 收敛：30 步内即超过基线 300 步的未防御 ASR

**是否开源**：已开源 @ https://github.com/snooow1029/cloak

### ⭐ 评分：8/10
评分理由：问题切入点新颖，首次揭示未防御 ASR 对受防鲁棒性的误导性，扰动域与支撑的分析对安全评测有方法论价值；行为损失简洁有效，三模型乘四防御的实验矩阵加多组消融定量充分。局限在于白盒假设、log-Mel 接口需要特征写权限、未做物理播放或空传验证且跨模型迁移弱，实际威胁受限，但仍是该方向扎实且有实质贡献的工作。

## [4] SONATINE: Spatial Audio Understanding via Tool-Integrated Reasoning in Audio LLMs

**arXiv ID**：2612.10637 | **方向**：语音大模型（空间音频理解/工具推理）

**作者**：Donghun Kang, Che Hyun Lee, Sangkwon Park, Youngho Cho, Jiheum Yeom, Junho Kim, Heeseung Kim, Sungroh Yoon

**机构**：首尔国立大学（电气与计算机工程系、AI交叉项目）、首尔市立大学等

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.10637 | **PDF**：https://arxiv.org/pdf/2612.10637.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
Audio LLM通常只接受单声道输入，无法利用声道间空间线索，而把密集多声道特征直接内化进模型又会损害通用听觉能力。SONATINE将空间测量"外化"：LLM仅通过原生接口听取FOA的W全向声道做语义推理，自行决定时间窗口并调用信号处理工具完成测向、测距等任务。论文构建SONATINE-15k工具调用轨迹数据集，经SFT+GRPO训练后，7B模型在SO-Bench综合得分60.65%，超过内化基线Spatial-Omni-7B（57.47%），强重叠场景领先9.07个百分点，且空间QA训练数据少约52倍。

### 🔧 技术方案

**问题背景：** 现有空间音频LLM把一阶Ambisonics多声道特征内化进模型，需要海量空间QA标注，且在声源重叠、录音格式更换时泛化脆弱，同时牺牲通用音频理解。

**模型架构：** 输入FOA四声道A=[W,X,Y,Z]，策略网络（Qwen2.5-Omni-7B或Qwen3-Omni-30B-A3B）只接收W声道，交替进行推理与工具调用直至作答。四个工具：estimate_direction基于STFT互谱伪强度向量返回至多3个方向候选及扩散度；get_trajectory逐时刻估计主方向序列；spatial_crop用超心形波束加CroPaC后滤波输出指定方向的单声道流；get_distance由38.72M参数CNN-Conformer回归器（约20万标注窗口训练）给出距离。

**核心创新：** (1) 外化空间测量范式：单声道语义倾听与多声道空间测量解耦，不动LLM音频前端，工具仅在模型选定窗口内访问四声道，与内化方法根本不同。(2) target-informative窗口监督：利用声源活动标注选时长并最小化非目标重叠，SONATINE-15k含14,990条轨迹（11,990条带工具调用、3,000条无工具），覆盖16类任务。(3) GRPO强化与任务化奖励：仅按最终答案给奖励，数值任务用衰减函数、关系任务由LLM抽取答案做二值判对、检测任务用双F1加权，KL系数为0。

**训练策略：** 7B对thinker做全参SFT（冻结音频编码器），AdamW、lr 1e-5、batch 64、2 epoch、余弦衰减5%预热；30B用LoRA rank 16、alpha 32、dropout 0.05、lr 1e-4。GRPO至多200步或24小时，每步32题、G=8 rollout、温度1.0。

### 📊 实验结果
**数据集**：SO-Bench（7,877问/16任务类型，FOA录音）；MMAU与MMAU-Pro评测通用能力保持；EasyCom 350问六声道头戴麦克风阵列做跨格式迁移。

**主要指标**：
- SO-Bench综合：SONATINE 7B(SFT+GRPO) 60.65% vs Spatial-Omni-7B 57.47%，高3.18点；30B版60.78%；空间QA用量约为其1/52
- 直接估计强重叠子集：61.60% vs Spatial-Omni 52.53%，领先9.07点；首次调用窗口命中率72.64%（全录音监督仅43.07%）
- EasyCom跨格式（仅换工具实现、无再训练）：方位MAE 10.1°（基座21.7°）、距离MAE 0.329m，五项任务全面最优
- 通用保持与通用性：MMAU各域保持力在空间化模型中最强；提示模式下亦提升GPT-Audio 1.5至30.77%、Gemini 3.8 Flash至40.55%

**是否开源**：暂无

### ⭐ 评分：8/10
评分理由：将空间测量外化为可推理调用的工具是范式级贡献，数据效率高、对声源重叠鲁棒、保留通用听觉能力，且跨阵列格式只需换工具实现即可迁移，实验含消融、保持性与迁移验证，较充分。不足在于SO-Bench为自建基准存在自评偏差，迭代工具调用推高推理延迟与上下文开销，且暂未开源。

## [5] Who Is AI Singing As? Singer-Timbre Misuse Detection in AI Music

**arXiv ID**：arXiv:2612.10455 | **方向**：语音大模型

**作者**：Xiaoyi Chen, Yitong Guo, Haixu Tang, Hanqing Guo

**机构**：Indiana University Bloomington、Microsoft

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.10455 | **PDF**：https://arxiv.org/pdf/2612.10455.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
AI翻唱歌曲（如"AI孙燕姿"）在平台上泛滥，DeepFake检测只能回答"是否AI生成"，无法回答"AI在模仿谁的声音"。本文提出真实-合成歌手身份核验任务，构建44歌手、111小时的歌声转换基准，发现预训练说话人核验模型在真实-合成对上EER从约12.6-16.4%恶化到22-25.8%，存在显著身份鸿沟。作者提出TimbreTrace：用真实+真实-合成混合三元组做软间隔对比后训练。留出测试集上CAM++的RS EER降至13.50%，零日线上AI歌曲上EER降至13.04%、TPR@1%FAR由34.08%升至45.98%。

### 🔧 技术方案

**问题背景：** 音色仿冒攻击的核心是身份盗用而非生成真伪，现有SV/SV模型仅在真实语音上训练，跨真实-合成域的身份一致性未被建模；且缺少成对的歌手真实-合成基准来量化这一鸿沟。

**模型架构：** 以预训练说话人/歌手表征编码器为骨干（对比ERes2Net、CAM++、ECAPA-TDNN、WavLM+ECAPA及44.1kHz的CONT/BYOL/UNIF等共10个模型），输出L2归一化嵌入，以余弦相似度做核验；实际部署时与DeepFake检测分数按双阈值联合判决。

**核心创新：** (1) 真实-合成配对基准：收集44位歌手的公开歌手专用转换checkpoint，分SVC组（so-vits-svc 4.0/DDSP-SVC，22人）与RVC组（22人），合成前即划分全局不相交的train/dev/test（28/8/8），从分离出的干声切6秒、带声≥3秒片段，构成真实-真实与真实-合成两类正负对及三元组。(2) 混合对比后训练：锚点为真实、正样本取同歌手真实或合成、负样本取异歌手，损失为τ·log(1+exp((s⁻−s⁺+m)/τ))的软间隔三元组目标（m=0.1，τ=0.07），相比AAM-Softmax同时降低域差距并保留判别力。(3) 源-目标身份漂移分析：发现转换后嵌入被源歌手音色拉回（ERes2Net下13.44%样本判更接近源），而人耳96%认为仿声更像目标；适配后该比例降至0.17-3.65%，源相似度均值由0.3894降到0.0718。

**训练策略：** AdamW，lr 1e-5，weight decay 1e-4，batch=16个三元组，10轮（1轮线性warmup+余弦退火），全参数微调；混入OpenSinger/M4Singer真实三元组做域内适配；CAM++与ECAPA-TDNN冻结BN统计量；音频为44.1kHz立体声，经audio-separator v0.47.0分离人声。

### 📊 实验结果
**数据集**：自建基准44歌手（220源+2060条AI录音，66679段，111.13h）；OpenSinger（76歌手/34.5h）与M4Singer（20歌手/24.85h）辅助；零日集为线上采集的10位未见歌手（中英各5），100真实+94条AI、3.22h。

**主要指标**：
- 留出集RS EER：ERes2Net 25.83%→13.88%，CAM++ 25.29%→13.50%（AUC 0.9330），ECAPA-TDNN 22.00%→14.00%
- 15068次试验合并：ERes2Net+TimbreTrace EER 9.94%、AUC 0.9633，优于AAM-Softmax基线（CAM++ RS EER 17.71%）
- 零日合并：CAM++ EER 19.44%→13.04%，TPR@1%FAR 34.08%→45.98%
- 联合管线：ECAPA+RawNet/AASIST在FPR 3.15%时TPR 71.92%（精度88.38%）；RawNet自身零日EER从2.83%恶化到22.76%

**是否开源**：论文称基准细节随补充材料发布，但未给出公开代码或数据仓库链接。

### ⭐ 评分：7/10
评分理由：将AI音乐安全从"真伪检测"推进到"身份核验"，问题定义有价值，基准构建严谨（合成前划分、双转换体系、零日测试、人工校验），实验与消融充分。不足：代码数据未真正公开、未报骨干参数量、零日低FAR工作点仍难实用，且仅覆盖SVC/RVC范式，对其他AI音乐生成路线的泛化性未验证。

## [6] Continual Multilingual Automatic Speech Recognition Expansion via Identity-Guided Acoustic Modulation

**arXiv ID**：arXiv:2612.10498 | **方向**：语音大模型（多语ASR持续学习）

**作者**：Hong Han, Bo-Lin Zhang, Xin Luo, Bingheng Yan, Guanquan Xu, Jianxun Jiang, Xin-Shun Xu

**机构**：山东大学软件学院；济南浪潮数据技术有限公司（已被 AAAI 2027 接收）

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.10498 | **PDF**：https://arxiv.org/pdf/2612.10498.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
本文研究将预训练多语ASR模型按序扩展到新语言时如何不遗忘旧语言，指出两个被忽视的症结：语言无关推理下解码器把新语言误判给声学相似的已见语言，以及增量数据引起声学漂移导致编码器-解码器失配。提出的IGA框架将语言识别与解码解耦：双尺度注意力路由做LID，相似度防御加权抑制易混语言，语言特定声学残差调制在LoRA解码前校正表征。在CL-MASR基准上，Whisper-small与large-v2的平均AWER达46.92%与37.22%，较最强基线Two-Stage LoRA降4.46与2.57个百分点。

### 🔧 技术方案

**问题背景：** 多语ASR持续增量既要新语言可学又要旧语言不遗忘。现有方法（ER、A-GEM、LoRA等）在参数或数据层面操作，未显式建模语言身份信号；在语言无关推理下，解码器LID偏向相似已见语言，增量训练进一步造成冻结编码器与解码器表征错位。

**模型架构：** 骨干为冻结编码器的Whisper-small/large-v2。模块有三：(a) DSA路由，输入冻结编码器输出，经kernel=15与kernel=3的depthwise时序卷积分别捕捉全局/局部线索，时序注意力聚合拼接为身份特征，送入隐藏维256的分类器；(b) SD-DW对LID训练中历史排练样本按相似度重加权；(c) ARM为语言特定模块，将编码器输出与身份特征投影到共享空间，经零初始化门控调制网络产生残差修正表征，再由解码器LoRA（rank 16、缩放64）解码。

**核心创新：** (1) 双尺度时序路由LID：把语言识别从解码器剥离，全局核捕获语言级统计、局部核捕获音位转移动态，Task10准确率较LID LoRA从85.42升至90.56。(2) 相似度防御加权：以基类质心中心化各语言原型算余弦相似度，排练样本权重1+γ·max(0,sim)²（γ=4），针对性强化易混淆语言的判别边界。(3) 身份条件残差调制：调制网络零初始化保证训练起点为恒等映射，语言特定参数避免跨语言干扰；改用编码器嵌入作条件或跨语言共享ARM均致性能下降。

**训练策略：** 每任务两阶段：阶段一用当前语言加10%历史排练数据以加权交叉熵训练路由；阶段二冻结路由，用序列到序列交叉熵联合训练ARM、解码器LoRA与新语言token嵌入。各阶段2个epoch，AdamW，学习率1e-4，梯度裁剪5。

### 📊 实验结果
**数据集**：CL-MASR基准（Common Voice 13）：10种基线语言（en/zh-CN/de/es/ru/fr/pt/ja/tr/pl），顺序增量10种新语言（rw/eo/kab/lg/mhr/ckb/ab/kmr/fy-NL/ia），每语言至多10小时训练、1小时验证、1小时测试。

**主要指标**：
- AWER：IGA在Whisper-small/large-v2平均46.92%/37.22%，Two-Stage LoRA为51.38%/39.79%（差4.46/2.57）；FT崩溃（100.90%/99.69%），ER为63.34%/53.58%。
- AACC：DSA路由平均93.76%（small）/94.35%（large），优于LID LoRA的90.16%/92.22%与MLP-6的85.71%/84.88%。
- 消融：去掉ARM后AWER由46.92升至50.85；去掉双尺度分支退化为均值池化时AACC降至约84-85%；关闭SD-DW同样降低识别精度，BWT与IM亦优于基线。

**是否开源**：暂无（论文与arXiv页均未提供链接）。

### ⭐ 评分：7/10
评分理由：将语言身份显式建模为持续多语ASR的一等公民，路由-防御加权-残差调制三模块动机清晰且各有消融支撑，在两个模型规模上稳定超越多种CL基线，实验较扎实。不足在于仅测单一任务顺序、BWT/IM未给出表格数值、batch size未报告，且未开源影响复现。属有实质贡献的系统性工作。

## [7] AccentGrad: Diffusion-Based Accent Conversion with Density Ratio Guidance and Phonetic Embedding Conversion

**arXiv ID**：2612.10594 | **方向**：语音大模型

**作者**：Hirokazu Kameoka, Takuhiro Kaneko, Kou Tanaka, Yuto Kondo

**机构**：NTT, Inc.（日本神奈川厚木）

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.10594 | **PDF**：https://arxiv.org/pdf/2612.10594.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
本文面向非平行、无参考口音转换：在不配对、推理时不提供目标口音参考语音的条件下，把输入语音口音改向目标口音，同时保留语言内容与说话人身份。作者在此前VoiceGrad潜空间扩散框架上提出AccentGrad，引入密度比引导DRG（以全量/正类/负类三个独立打分网络外推目标分布）与音系嵌入转换PEC（ACVAE将BNF条件嵌入映射到目标口音）。在142说话人、74,187条语料上，非美→美音实验取得CommonAccent目标类率74.42%、GenAID 50.47%、UTMOS 3.795、CER 14.03%，口音转换能力显著超越Cascade/STG/Vevo等基线。

### 🔧 技术方案

**问题背景：** 现有口音转换多依赖平行伪配对数据或推理期目标口音参考语音，且扩散模型的条件引导（如CFG）难以显式对比目标与非目标口音分布；而瓶颈特征BNF本身会混入源口音发音信息，直接作为条件会削弱转换效果。

**模型架构：** 级联三模块：①说话人无关自编码器，将80维对数梅尔谱压缩为潜变量；②PEC模块，基于CVAE+辅助分类器的音系嵌入转换器；③潜空间扩散打分网络，采用一维跨步/转置卷积全卷积U-Net（输入输出32通道，L=20步），条件为说话人嵌入与音系嵌入序列，输出经通用HiFi-GAN声码器合成22.05kHz语音。

**核心创新：** (1) DRG密度比引导：语料按目标口音分正负子集，独立训练全量、正类、负类三个打分网络，推理时以 s_guided = η·s_all + (1−η+γ)·s_pos − γ·s_neg（η=γ=0.5）反向扩散，等价于对 p_all^η·p_pos^(1−η+γ)/p_neg^γ 采样，显式抑制非目标口音；保留全量网络以维持源音色。(2) PEC：CVAE把源口音BNF序列转换为更接近目标口音的嵌入，ACVAE辅助预测器加两项损失（重建ELBO、口音可辨性）确保嵌入体现口音标签而内容不变。(3) 顺序训练+混合嵌入：冻结上游模块逐级训练，打分网络以 ω·p_org+(1−ω)·p_conv（ω~U(0,1)）插值训练缓解训练-推理失配，推理时ω可调口音强度。

**训练策略：** Adam，学习率2e-4，batch size 8，噪声比例r≈0.7；CFG对照类嵌入256维、中间层512维；数据为CMU ARCTIC、L2-ARCTIC与CSTR VCTK v0.92共142人74,187条，主实验以30名美语说话人为正类。

### 📊 实验结果
**数据集**：CMU ARCTIC + L2-ARCTIC + CSTR VCTK v0.92（142说话人、74,187条、22.05kHz）；评测为13名非美源说话人×132条共1,716句，覆盖苏格兰、印度、阿拉伯、中文、西班牙、越南等7类口音背景。

**主要指标**（非美→美，PEC+DRG默认配置）：
- 口音：CommonAccent目标类率74.42%、GenAID 50.47%、AECS 0.916；最强基线STG仅65.05%（+9.4pp）
- 质量/身份：UTMOS 3.795、SECS 0.672、WavLM-SECS 0.789、CER 14.03%
- 消融：DRG对比CFG（74.42% vs 25.35%）；PEC使CommonAccent 69.41→74.42%；潜空间扩散较梅尔谱UTMOS 3.795 vs 3.601
- 一致性：完成美→印、美→苏方向实验与主观听感测试

**是否开源**：暂无（论文未提供代码与Demo链接）

### ⭐ 评分：7/10
评分理由：DRG把密度比外推引入口音转换，与CFG的对照消融差距悬殊（74.42% vs 25.35%），论证了"口音是局部、上下文相关的分布差异"这一观察，PEC与混合嵌入训练也各有独立消融支撑。不足在于目标类率提升伴随CER上升与说话人相似度下降，评测说话人未做训练外留出，基线数值口径部分不完全可比，且无主观显著性细节；无开源亦限制复现。属结实的增量性工作。

## [8] UniGen: Towards Unified Multimodal Generative Modeling for Simultaneous Language-Guided Speech and Image Synthesis

**arXiv ID**：2612.10625 | **方向**：语音大模型

**作者**：Chung Tran, Xiaoxue Gao, Sakriani Sakti, Nancy F. Chen

**机构**：Nara Institute of Science and Technology（日本）；Agency for Science, Technology and Research（新加坡）

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.10625 | **PDF**：https://arxiv.org/pdf/2612.10625.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对统一多模态模型在扩展新模态时容易灾难性遗忘原有生成能力且全参数训练代价高昂的问题，本文提出UniGen：以预训练自回归图像生成器LlamaGen（约1B参数）为共享骨干，注入突触自适应层并外挂轻量语音分支，实现单次前向同步产出语音与图像。仅训练225M参数、单张H100训练两天，语音分支WER达10.64%、MOS自然度4.03（超CosyVoice2的3.92），图像IS 7.15基本保持原LlamaGen的7.61，RTF 1.30远优于24B的Ming-Omni（3.38）。

### 🔧 技术方案

**问题背景：** 现有多模态统一生成依赖大规模混合模态重训或全参数微调，代价高且常导致骨干原有图像生成质量崩塌；同时社区缺乏度量文本、语音、图像跨模态语义一致性的评估手段。

**模型架构：** 骨干为36层LlamaGen自回归生成器（每层20注意力头，hidden size 1280），将文本映射入共享语义表征；每层自注意力与FFN子模块注入Synaptic-Adaptive Layer（低秩r=16，缩放α=16）。图像分支沿用冻结的LlamaGen输出头并以VQ-VAE解码；语音分支新增8层解码器与可训练输出头，产出离散语音token后经CosyVoice2预训练声码器还原波形。总参数约1B，可训练仅225M。

**核心创新：** (1) Synaptic-Adaptive Layer：以低秩分解 W_β = W_θ + α·W_A·W_B 对预训练骨干做参数高效模态适配，冻结骨干权重与图像头防止遗忘，与全参数微调相比只训练不到25%参数。(2) 双分支解码头设计：图像与语音共享同一语义表征但使用独立输出头与轻量解码器，新模态习得不干扰原模态，单次编码同步生成语音与图像。(3) 多模态排序评估指标：让人类评分者对文本、语音、图像及其组合的上下文一致性排序，三模态联合输出"Excellent"率达56.95%，验证同步三模态输出对知识获取的增益。

**训练策略：** 采用LibriTTS（585小时多说话人），语音token自回归交叉熵损失，仅更新低秩矩阵、语音解码器与输出头；AdamW（β=0.9/0.999，weight decay 0.01），学习率1e-4恒定，batch size 14，10万步，梯度裁剪‖g‖≤1.0，末5个checkpoint平均，单张H100约2天。

### 📊 实验结果
**数据集**：LibriTTS（585h；test-clean取1000条测WER/CER，250条做MOS，15人评分）；图像用250条ChatGPT提示词。

**主要指标**：
- 语音：解码器深度8时WER 10.64%、CER 6.06%，同深度基线22.65%、15.26%，绝对下降逾12个百分点
- MOS自然度4.03±0.14，高于CosyVoice2（3.92）与VITS（3.88）；可懂度4.11略低于两基线
- 图像IS 7.15±1.27，较原始LlamaGen的7.61仅小幅损失；Ming-Omni达8.88但需24B参数
- RTF 1.30±0.17，显著低于Ming-Omni的3.38
- 多模态排序：文本+语音+图像联合"Excellent"率56.95%

**是否开源**：暂无。

### ⭐ 评分：7/10
评分理由：以冻结图像骨干加低秩适配实现参数高效的语音-图像统一生成，思路清晰且训练成本低，语音分支在各深度稳定超越基线，效率对比24B统一模型有说服力。不足在于WER 10.64仍落后成熟零样本TTS，图像质量略有回退，跨模态一致性仅靠单一主观排序实验支撑且样本量小，未开源亦限制复现与后续采用。

## [9] OmniDeBERTa: Replacing Modality Towers with One Efficient Encoder that Embeds, Decides and Writes across Text, Images and Speech

**arXiv ID**：2612.11176 | **方向**：语音大模型

**作者**：Mykhailo Shtopko, Ihor Stepanov, Dmytro Vodianytskyi, Oleksandr Lukashov

**机构**：Knowledgator Engineering（乌克兰基辅）

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.11176 | **PDF**：https://arxiv.org/pdf/2612.11176.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对多模态编码器中模态塔参数与延迟随模态数线性叠加的问题，本文提出OmniDeBERTa：用单一16层DeBERTa主干（d=768）统一嵌入文本、图像与语音，仅附加约1.4M参数的轻量stem和每层3个按模态路由的FFN专家，以EmbeddingGemma-2为唯一teacher蒸馏。115M激活参数的Embedder-300M在MTEB得66.3（teacher 67.5），MAEB语音距teacher仅1.2分，LibriSpeech WER 3.6%/7.3%，编码图像与语音比teacher快4–18倍。

### 🔧 技术方案

**问题背景：** 主流全模态编码器采用"每模态一座独立塔+融合层"结构，参数与推理开销按模态叠加；本文尝试用单一完全共享主干取代全部模态塔。

**模型架构：** 主干为Post-LayerNorm的DeBERTa-v2（16层、d=768、12头、FFN宽3072），相对注意力仅保留content-to-position项。图像stem（0.6M参数）：输入缩放至256×256，切256个16×16 patch线性投影；音频stem（0.8M参数）：16kHz、128维log-mel经两个stride-2的3×3卷积得到每40ms一个token。图像patch在层1/4/8/12用2-D相对位置映射（p = s + 32y + x）。每层FFN为文本/图像/音频三个75.6M专家，由Stage 1稠密FFN稀疏upcycling而来；注意力、词嵌入与pooler全共享，[EMBED]等任务token统一取末层状态；总参数300M、每token激活115M。

**核心创新：** (1) 共享trunk+模态FFN专家：容量差异全下沉到FFN，注意力与位置编码零分叉，per-token开销与单模态相当，边际成本仅stem的1.4M参数。(2) 纯离线目标的蒸馏方案：cosine、批内成对相似度、teacher-bank KL三重损失，加第12层code head对k-means码本（图像8192/音频2048码）做交叉模态掩码重建，使任意规模学生直接落在teacher向量空间且不塌缩。(3) 生成与判别统一进编码器：MLM头按置信度块状掩码填充（W=16）实现captioning与ASR，分割头把词绑定图像区域，另训RTD Discriminator。

**训练策略：** 两阶段课程：Stage 1稠密10万步/256B token（LR 6e-4），Stage 2 upcycling专家后25万步/620B token（LR 3e-4）。数据含约900B token文本MLM、87.9M图文对、62.6M（约18万小时）语音-转写对；50%语音混噪（5–25dB SNR），其中30%混响、20%电话/编解码退化。Embedder-300M在Base上纯蒸馏4万步/73B token，170M/100M逐层深度蒸馏。优化器StableAdamW、WSD、每步8192行、checkpoint平均；单机8×RTX PRO 6000 Blackwell（96GB），bf16+FSDP2，约140 GPU-days，FlashDeBERTa无padding注意力使Stage 2单步从10.8s降至2.9s。

### 📊 实验结果
**数据集**：MTEB(eng,v2) 41任务、MIEB(lite)非OCR 36任务、MAEB(v1)语音17任务、LibriSpeech、NoCaps/COCO/Flickr30k

**主要指标**：
- 文本：Embedder-300M MTEB 66.30（teacher 67.53），Embedder-100M仅30M激活得65.27，保留teacher 96.7%
- 语音：MAEB 51.7 vs teacher 52.9；Base ASR LibriSpeech 3.59%/7.29% WER；编码比teacher快4–18倍
- 图像：MIEB 52.6 vs teacher 57.5（每图激活参数少2.7倍）；NoCaps零样本CIDEr 79.0，超SmolVLM-500M的72.5
- 消融：去掉相似度+bank蒸馏会致空间塌缩；checkpoint平均使Flickr30k R@1升3.6–6.5分

**是否开源**：称模型已发布并适配transformers，未给仓库链接；Demo暂无

### ⭐ 评分：7/10
评分理由：共享主干+FFN专家替代模态塔思路新颖，仅140 GPU-days即让文本/图像/语音逼近teacher，语音侧证据扎实（MAEB差1.2分、WER 7.3%），复现价值高；但仅英文无OCR，零样本分类与检索差距大（46.8 vs 64.6），分割缺定量评测，上限受制于teacher，系统贡献强而覆盖面有限。

## [10] Lightweight Structured Chain-of-Thought Learning for Low-Resource Taiwanese Hokkien ASR

**arXiv ID**：2612.10578 | **方向**：语音大模型

**作者**：Wei-Jun Mao, Kuan-Tang Huang, Tien-Hong Lo, Yung-Chang Hsu, Berlin Chen

**机构**：台湾师范大学、EZAI（台湾）

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.10578 | **PDF**：https://arxiv.org/pdf/2612.10578 | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对低资源闽南语ASR中依赖外部LLM生成自由形式推理链代价高、易引入噪声的问题，本文提出LSCoT-ASR：用纯规则从转录文本抽取的结构化前缀（<CONTEXT>块，含领域、长度、码切换三个确定性标签）替代LLM生成的CoT推理，置于转写之前。以Qwen3-ASR-0.6B为骨干、LoRA联合微调编码器与解码器，在146小时的TAT-MOE基准上取得CER 12.48%，较audio-LoRA基线相对降低11.4%，参数量不足Whisper-large-v3四成即追平其微调效果。消融实验进一步揭示增益主要来自前缀作为隐式解码正则化器，而非标签语义本身。

### 🔧 技术方案

**问题背景：** 语音大模型的"先推理后转写"范式依赖大规模标注与参数，台语闽南语数据稀缺，直接用外部LLM为低质转录生成自由推理链不仅成本高，实验中还反而损害识别；现有低资源方法缺乏一种廉价、可控且不易过拟合的条件信息注入手段。

**模型架构：** 骨干为Qwen3-ASR-0.6B，音频编码器以Whisper兼容特征提取器消费log-Mel滤波器组特征，经跨模态投影层接入0.6B语言模型解码器。解码前拼接规则生成的<CONTEXT>结构化前缀：领域∈{对话,文章,谚语,标题}（谚语用双句并列结构启发式加权判定），长度∈{短,中,长}（按字数阈值10/30划分），码切换∈{是,否}（是否含拉丁字母token）。

**核心创新：** (1) 规则化轻量CoT：三个确定性标签完全由转录文本自动抽取，零LLM标注成本、无幻觉风险，同时保留"先思考后转写"的解码结构。(2) 机理剖析：通过去标签、随机标签、空占位符与LLM生成上下文的系统对照，证明收益源于固定结构格式的隐式解码正则化——基线约4000步后验证损失上升，本方法全程稳定。(3) 编码器与解码器联合LoRA适配（rank 16、alpha 32，可训练参数约14.9M，仅占骨干2.5%），以0.6B小模型达到接近1.55B Whisper微调的水平。

**训练策略：** TAT-MOE清洗后切分80,839/13,234/13,062条（训练/开发/测试，约146小时，对话域占训练集约96%）；AdamW优化器，学习率5e-5，训练15,000步，bfloat16混合精度，NVIDIA A10 GPU，推理采用贪心解码。

### 📊 实验结果

**数据集**：TAT-MOE闽南语语料（约146小时，覆盖对话、文章、谚语、标题四领域，测试集13,062条）

**主要指标**：
- 测试CER：LSCoT-ASR 12.48%，对比audio-LoRA基线14.09%（相对降低11.4%，t=14.3，p<0.001）
- 微调Whisper-large-v3为12.54%（1.55B参数）：本方法以0.6B参数持平
- 零样本基线：Whisper-large-v3 72.93%、Qwen3-ASR-0.6B 73.68%，凸显低资源微调必要性
- 分域：文章域相对增益-15.6%、谚语域-13.8%；码切换音频CER 45.10%→38.99%
- 消融：空占位符12.72%、随机标签12.78%、Qwen2.5-14B生成上下文14.31%（劣于无上下文），确认结构格式而非语义起效

**是否开源**：暂无（论文与arXiv页未提供代码、数据或demo链接，已被ISCSLP 2026接收）

### ⭐ 评分：6/10
评分理由：思路朴素而实用，用确定性标签替代LLM推理链并给出干净的消融证据，揭示CoT式增益实为正则化效应，对当前语音CoT热潮有清醒的警示价值。局限在于仅在单一语料、单一骨干、单一LLM对照生成器上验证，未展示跨语言或跨任务的泛化性，绝对增益约1.6个CER，整体属增量工作但参考价值明确。

## [11] Examining Phone Interpolation in Text-to-Speech Continua for Speech Perception Research: A Test of the Ganong Effect

**arXiv ID**：2612.11353 | **方向**：语音大模型

**作者**：Ariadna Sanchez, Nicholas Sanders, Jeremy Steffman

**机构**：The University of Edinburgh

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.11353 | **PDF**：https://arxiv.org/pdf/2612.11353.pdf | **代码**：https://zenodo.org/records/24716734（含刺激、数据与分析脚本） | **Demo**：暂无

### 📌 简介
语音知觉实验需要音位连续体，传统做法靠手工信号级操作VOT等参数，耗时且自然度有限。本文提出在预训练TTS模型Matcha-TTS的phone embedding层做线性插值（11步）直接生成连续体，完全绕开信号处理。作者对生成刺激的VOT、起始F0、元音时长做声学测量，并以80名英语母语听者开展2AFC的Ganong效应知觉实验。结果显示TTS插值连续体与传统VOT操纵连续体的知觉响应几乎一致（词终点效应β̂=2.35，两方法交互CrI[-0.83,0.49]不显著），证明TTS潜空间插值是快速生成实验刺激的可行方案。

### 🔧 技术方案

**问题背景：** 传统连续体构建依赖cut-back and replace等手工方法逐个操纵VOT，效率低、拼接易损害自然度，且单参数操纵无法让VOT、F0、元音时长像自然语音那样协同变化。作者将刺激构造"上移"到TTS的phone embedding空间，利用模型学到的声学分布知识自动产生连续过渡。

**模型架构：** 系统采用预训练Matcha-TTS（flow-matching声学模型，LJSpeech单说话美音checkpoint），不做任何再训练。输入词经与Matcha相同G2P流程phonemize后，对目标对立phone的embedding做v_new=(1−α)v1+αv2（α∈[0,1]步长0.1共11步），其余phone不变，再经未经修改的encoder-mel-vocoder流水线合成。共6组词-非词对（beef-peef、dark-tark、gift-kift、beece-peace、darp-tarp、giss-kiss），覆盖双唇、齿龈、软腭三个发音部位。对照组用Praat脚本以插值端点为源文件做VOT 0-70ms的传统操纵连续体。

**核心创新：** (1) 首次将预训练TTS的phone embedding线性插值用作知觉实验连续体生成方法，无需手工信号处理即可批量覆盖多种语音对立。(2) 建立声学测量加知觉实验的双视角评估框架：用VoiceSauce（F0经STRAIGHT、共振峰经Snack）验证VOT、起始F0、元音时长按正确方向协同变化，再用贝叶斯混合效应模型对比两类刺激的响应模式。(3) 词终点与非词终点直接对照设计，在经典Ganong范式（词启动偏置范畴知觉）中检验方法有效性。

**训练策略：** 不涉及模型训练，仅用LJSpeech checkpoint做CPU快速推理。刺激时长由人工分段测VOT与元音时长，起始F0取元音前10%均值。被试实验每组40人共80人（Prolific招募，美国出生单语英语者），2AFC范畴判断，66个刺激×4次重复=264试次；分析用brms拟合贝叶斯logistic混合效应模型，固定效应含连续体步、发音部位、刺激类型、词终点及全部交互，随机效应为被试截距与斜率。

### 📊 实验结果
**数据集**：自建连续体（Matcha-TTS+LJSpeech，6对×11步，另含传统VOT操纵对照连续体）；知觉数据为80名美音母语者。

**主要指标**：
- Ganong词终点效应：β̂=2.35，95% CrI[2.02,2.69]；TTS插值边际效应2.26与传统方法2.44相当，与连续体类型交互β̂=−0.17[−0.83,0.49]不显著
- 连续体步效应：β̂=3.07[2.70,3.47]，TTS插值影响略强（3.28 vs 2.86），交互不显著
- 线索权重：VOT β̂=1.43[1.13,1.73]、起始F0 β̂=0.14[0.07,0.20]、元音时长β̂=−0.34[−0.43,−0.25]，符合主/次线索层级
- 声学离散度大：giss系列VOT跨约−25至60ms，单线索精度控制不足

**是否开源**：刺激、知觉数据与分析脚本已在Zenodo开源 @ https://zenodo.org/records/24716734

### ⭐ 评分：6/10
评分理由：这是方法学交叉应用，把TTS连续空间转化为语音知觉刺激生成工具，思路新颖且评估设计扎实（声学测量加贝叶斯建模的双重验证），数据完全开源。但仅覆盖英语词首塞音浊音对立一种对比、单一模型单一说话人，缺自然度评定，声学高方差也限制了适用场景。对语音合成社区参考价值有限，对知觉研究社区是实用的增量贡献。

## [12] Speak Better via Simultaneous Listening and Speaking in Unified Decoder-Only LLMs

**arXiv ID**：2612.10604 | **方向**：语音大模型

**作者**：Chung Tran, Bagus Tris Atmaja, Sakriani Sakti

**机构**：Nara Institute of Science and Technology, Japan

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.10604 | **PDF**：https://arxiv.org/pdf/2612.10604.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
该文针对LLM基TTS严重依赖海量配对数据（常超十万小时）、低资源语言难以落地的痛点，提出USC（Unified Speech Chain）：以0.5B decoder-only模型把ASR与TTS视为同一生成过程的双向任务，并设计MSCL多阶段链式循环，用无配对单模态数据互产伪标签迭代再训练。24小时英语上，50%标注数据时USC将TTS WER从26.35%降至20.94%，叠加ASR伪标签后进一步降到13.76%；全量数据WER 10.06%优于VITS基线（13.74%）且UTMOS达3.92，验证听说互促可在小数据下提升可懂度。

### 🔧 技术方案

**问题背景：** 现有语音大模型将识别与生成割裂为独立模型，级联系统误差累积且无法让理解信号反哺生成；训练强依赖大规模语音-文本配对数据，低资源语言标注成本高，是主要瓶颈。

**模型架构：** 骨干为Qwen2.5-0.5B解码器。文本用BPE分词；语音取mHuBERT第11层特征经K-means聚成1000个离散语义token。以⟨S_S⟩/⟨E_S⟩、⟨S_T⟩/⟨E_T⟩标记语音/文本片段边界，⟨Ig⟩屏蔽不计损失位置；同一序列模型完成text→speech（TTS）与speech→text（ASR）。波形重建由Grad-TTS声学模型接预训练HiFi-GAN声码器完成。

**核心创新：** (1) 单一decoder-only权重内统一"听"与"说"：两个方向共享token空间与参数，ASR习得的语言与语音知识直接注入TTS生成分布，无需级联也无需额外对齐模块。(2) MSCL链式自提升：第一阶段配对数据监督训练；第二阶段对纯文本产伪语音token、对纯音频产伪转写token；第三阶段伪配对并入真实数据重训，识别与生成互相迭代增强，能吃下未配对与无标签数据。(3) 伪标签价值分型验证：ASR方向伪标签带来5-7% WER增益，远大于TTS伪标签（后者因模型不稳定收益有限），为低资源数据配比提供指导。

**训练策略：** token级交叉熵仅在目标span上计算，TTS与ASR损失求和；AdamW，学习率1e-4，β1=0.9/β2=0.999，batch size 8，单张A100；对比12/24层两种深度与50%/75%/100%三档数据比例。

### 📊 实验结果
**数据集**：LJSpeech英语24小时（80/10/10划分）；多语种：CSS10西语24h/法语19h/中文6h/日语14h，VIVOS越南语15h，INDSpeech印尼语24h子集。

**主要指标**：
- TTS WER/CER：50%数据24层为20.94%/14.96%（TTS-only 26.35%/18.67%）；全量数据10.06%/6.56%
- MSCL增益：50%标注+ASR伪标签使WER 20.94%降至13.76%，CER 14.96%降至9.56%
- 对比VITS：全量下WER低3.68个百分点，UTMOS 3.92对3.87，可懂度与自然度双升
- ASR方向：全量WER 8.82%/CER 4.08%，接近多模型MSC级联（CER 3.1）但架构更简
- 多语种：英语CER 9.08→6.70，法语10.30→8.39，印尼语WER 43.03→35.62，西班牙语WER 9.09/CER 3.84（Whisper-Large V2评测）

**是否开源**：暂无

### ⭐ 评分：5/10
评分理由：听说统一与伪标签链式自提升的思路干净，ASR/TTS双向验证与七语种实验结论一致，对低资源场景有启发。但绝对性能有限（最优WER仍超10%），基线仅传统VITS，未与文中点名的CosyVoice2、Spark-TTS实证对比；12层+50%数据设置反而劣化，且未开源代码，规模与说服力受限，属有参考价值的增量工作。

---

## 语音前端

## [13] Adversarial Vulnerabilities of Neural Audio Codecs in Waveform Reconstruction and Downstream Tasks

**arXiv ID**：2612.11193 | **方向**：语音前端（神经编解码器鲁棒性）

**作者**：Tomoki Tanaka, Natsuki Yoshino, Kohei Yatabe, Tomohiko Nakamura

**机构**：东京农大学、日本产业技术综合研究所（AIST）

**发布日期**：2026-12-08 | **论文**：https://arxiv.org/abs/2612.11193 | **PDF**：https://arxiv.org/pdf/2612.11193.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
本文针对神经音频编解码器（NAC）鲁棒性的盲区：攻击不仅损害编解码器自身重建，还会经由离散 token 传播到下游系统。作者对 DAC 编解码器提出白盒、任务导向的对抗攻击框架，用符号投影梯度法（10000 步、扰动幅度限于源信号 RMS 的 5%、经直通估计器穿过量化器）同时攻击波形重建与基于 token 的 ASR 两条路径。实验显示对抗样本对 STOI/PESQ 的破坏强于同幅度均匀噪声，并使 ASR WER 从 41.4% 升至 70.7%，揭示 NAC 兼具重建器与 tokenizer 双重角色时构成双重攻击面。

### 🔧 技术方案

**问题背景：** NAC 以低码率实现近无损重建，并被语音大模型与 ASR 广泛复用为离散 tokenizer，但既有对抗音频研究多针对端到端模型，编解码器自身的攻击面及其脆弱性沿"波形—token—下游"传播的机制尚不明确。

**模型架构：** 论文不提出新模型，攻击对象为 Descript Audio Codec（DAC），重建实验用 44.1 kHz 模型，token 实验用 24 kHz 模型；下游接 50M 参数 Conformer-ASR（CTC 损失、Whisper 词表），以 DAC 量化 token 序列为输入。攻击在输入波形上迭代优化扰动 δ，得 x̃ = x + δ 后过完整编解码链路。

**核心创新：** (1) 任务导向的统一攻击目标：重建攻击最大化多分辨率 STFT 幅度谱的 ℓ1 差异（多组高斯窗长），直指感知重建质量；token 攻击最大化原始与对抗输入量化表征 z_q 间余弦距离的负值，迫使 RVQ token 偏离即可，不必破坏信号可懂度。(2) 梯度通路设计：符号 PGD 迭代 10000 次（步长 α=5e-3），量化器梯度用直通估计器（STE）近似，使梯度穿透不可微的离散瓶颈，属白盒全链路优化。(3) 严格不可感知约束：‖δ‖∞ ≤ 0.05·RMS(x)，并与同幅度均匀噪声基线对照，分离"扰动能量"与"扰动方向"的贡献，证明伤害主要来自方向性。

**训练策略：** 无编解码器训练，攻击为测试时优化、无可学习扰动生成器；下游 Conformer 仅在 LibriTTS-R train-clean-360 上以 CTC 训练，输入为 DAC 24 kHz token，用 Whisper tokenizer 建模词表。

### 📊 实验结果
**数据集**：VCTK mic2 录音 100 句（重建攻击，DAC 44.1 kHz）；LibriTTS-R 测试集 100 句（token ASR 攻击，DAC 24 kHz）。

**主要指标**：
- 基于 token 的 ASR：WER 为 41.4%（干净）→ 54.1%（均匀噪声）→ 70.7%（对抗）；CER 为 22.6% → 32.3% → 46.3%。
- 关键对比：同为 5% RMS 幅度约束下，对抗样本比均匀噪声额外恶化 WER 16.6 个百分点、CER 14.0 个百分点。
- 波形重建：对抗样本使 STOI 与 PESQ 的退化幅度显著大于同幅度均匀噪声（论文以 Fig.2 给出分布与均值，未列精确数值表）。

**是否开源**：暂无（论文未提供代码与音频 Demo 链接）。

### ⭐ 评分：6/10
评分理由：视角新颖，首次在"重建 + tokenizer"双重角色下系统检验 NAC 的对抗传播，STE 全链路攻击与噪声对照的实验设计干净。不足是仅测 DAC 一款编解码器、每任务 100 句规模偏小、只考虑白盒设置，未涉及黑盒迁移与防御，重建实验也未给出精确指标数值，结论普适性有限。属增量但有启发性的会议论文（IEEE SSCI），对编解码器与语音大模型输入层安全研究有参考价值。

---

*Generated on 2026-12-09*
