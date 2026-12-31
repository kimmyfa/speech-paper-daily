# TTS SPEECH SYNTHESIS（按评分降序）

共 184 篇

## [NepTTS-Bench: Native-Speaker Benchmarking and NepaliMOS for Nepali Text-to-Speech](https://arxiv.org/abs/2611.03718)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：90/10 | **日期**：2026-11-04
- **一句话贡献**：尼泊尔语已有多套开源与商用 TTS，却无共享评测基准，各论文测试文本、听音人与协议互不可比。本文提出 NepTTS-Bench：205 句音系学驱动提示（含 77 组最小对立对）、180 名母语者产生的 6,962 条 MOS 评分、7 个 ASR 回环 CER 与 SCOREQ 自动基线，并训练语言匹配预测器 NepaliMOS。关键结果：自动指标与母语判断严重背离（ElevenLabs SCO
- **关键技术点**：低资源语言 TTS 评测缺乏统一测试集、听音池与协议，MOS 高度协议依赖；现有自动指标（SCOREQ、DNSMOS、UTMOS、ASR 回环）主要在高资源语种验证，只奖励"信号干净、易转录"，对尼泊尔语送气/卷舌等音系错误不敏感。
- **主要指标**：- 人评 MOS：自然语音 3.95、TingTing Asmita 3.55、Piper 3.50、ElevenLabs v3 3.47、Edge TTS Sagar 3.38、gTTS 2.60 - 与人类 MOS 相关性（n=9，BH 校正）：NepaliMOS ρ=0.90（p=0.001，
- **代码**：暂无 | **Demo**：暂无

---
## [Memory Efficient Audio Synthesis with Decoupled Temporal Depth Diffusion Transformers](https://arxiv.org/abs/2607.23811)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：—
- **一句话贡献**：Siri Expressive Voices基于Apple设备端AFM 3 Core Advanced基础模型实现实时设备端语音合成。本文介绍了该能力的内存高效音频合成架构：将基础模型生成的语义音频token转换为高保真音频的detokenizer，在Apple Matrix Coprocessor (AMX)的严格计算和内存预算下工作。通过三组件设计（流式编码器、时间解码器、深度解码器）系统化解
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Enhancing Flow Matching with A Unified Guidance Framework for Efficient and Robust Speech Synthesis](https://arxiv.org/abs/2607.00363)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：2026-07-01
- **一句话贡献**：Flow Matching (FM) 作为语音生成的强大范式，但仍受高推理延迟和音色泄露问题困扰。针对这些瓶颈，本文提出统一引导框架，通过数据引导和模型引导两个互补策略提升生成效率和数据鲁棒性。数据引导通过异质增强解耦语言内容与声学残差，模型引导设计高效推理路径减少延迟。该框架在保持合成质量的同时显著提升效率。
- **关键技术点**：基于Flow Matching的语音合成框架，通过统一引导框架增强生成效率。
- **主要指标**：相比基线方法在保持质量的同时显著提升合成效率，有效解决音色泄露问题。
- **代码**：暂无 | **Demo**：暂无

---
## [WordVoice: Explicit and Decoupled Multi-Dimensional Word-Level Control for LLM-Based TTS](https://arxiv.org/abs/2607.06461)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：2026-07-07
- **一句话贡献**：尽管近年基于LLM的TTS系统达到了显著的自然度，但它们主要依赖隐式端到端生成范式，导致粗粒度控制。在需要精确风格干预和严格时间对齐的场景(如有声书配音和视频配音)中，无法显式操控词级声学属性仍是关键瓶颈。这一限制主要由细粒度标注数据集的严重稀缺和多维控制信号融入离散自回归生成的架构挑战所加剧。提出WordVoice框架：首先构建WordVoice-5A，一个4.7k小时的双语数据集，具有五维词级
- **关键技术点**：WordVoice基于LLM的TTS架构，包含两个核心创新：(1)bound-token机制：在LLM中引入边界token，实现显式声学规划；(2)细粒度声学调制模块：在token-to-waveform阶段桥接离散token与连续波形。
- **主要指标**：多维声学属性的解耦控制精度，零样本合成稳定性保持。实验验证了WordVoice在word-level控制的优越性和解耦能力。 **代码开源** 代码和音频样本已公开：https://xxh333.github.io/wordvoice-demo/ ### ⭐ 评分：9/10 WordVoice解决了
- **代码**：https://xxh333.github.io/wordvoice-demo/ | **Demo**：https://xxh333.github.io/wordvoice-demo/

---
## [VoxENES 2026: Benchmarking Generalization of Speech Spoofing Detectors Against LLM-Era TTS and Voice Conversion](https://arxiv.org/abs/2607.11706)

- **方向**：语音前端（语音鉴伪） | **子方向**：TTS | **评分**：9/10 | **日期**：2026-07-13
- **一句话贡献**：现代LLM驱动的TTS和语音转换系统产生的合成语音与现有欺骗检测基准中代表的技术存在差异，导致对探测器鲁棒性的过高估计。VoxENES 2026是一个双语音（英语和西班牙语）基准，包含53628个音频样本，使用10种当代语音合成方法生成，并在10种标准化后处理条件下评估。基准测试显示当前最佳模型整体EER为28.98%，多数模型在现代生成器和扰动下接近或低于随机水平。
- **关键技术点**：VoxENES 2026基准测试框架，对8种预训练检测器进行zero-shot评估，探索现代语音合成方法带来的时间泛化差距。
- **主要指标**：最佳模型整体EER为28.98%，多数模型在现代生成器和扰动下接近或低于随机水平。结果揭示了当前检测器对脆弱特征的依赖，VoxENES 2026可作为开发鲁棒欺骗对策的实用测试平台。
- **代码**：暂无 | **Demo**：暂无

---
## [Experience-Calibrated Contrastive Decoding for Mitigating Hallucinations in LM-TTS](https://arxiv.org/abs/2608.00722)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：2026-08-04
- **一句话贡献**：基于语言模型的TTS（LM-based TTS）生成的语音可能偏离目标文本（语音幻觉）。本文提出条件信息视角，区分来自文本的"对齐信息"和来自声学上下文及学习规律的"经验信息"，并提出ECCD（Experience-Calibrated Contrastive Decoding），一种无需训练的解码时控制方法。ECCD通过对比同一语音LM在有/无文本条件下的预测分布，增强对齐支持同时保留有用经验信
- **关键技术点**：LM-based TTS（如VALL-E、SeedTTS）在解码时可能生成与目标文本不一致的语音内容，即语音幻觉。现有方法依赖架构改动或额外训练（如外部对齐模块、重训练），解码时控制（decoding-time control）仍缺乏探索。核心挑战在于如何在保持语音自然度的同时抑制幻觉。
- **主要指标**：- SeedTTS-Eval: 四个模型WER/CER最多降低55.6%，所有设置均取得改进 - CV3-Eval: 25个多语言设置中24个取得改进 - 主观评测: CMOS +0.644，同时保持说话人相似度 - 信息论分析：验证了对齐信息和经验信息的动态平衡
- **代码**：暂无 | **Demo**：暂无

---
## [GROW: Group-Relative Advantage-Weighted On-Policy RL of Autoregressive-Diffusion TTS](https://arxiv.org/abs/2608.03215)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：2026-08-05
- **一句话贡献**：流匹配TTS的强化学习因确定性ODE采样而复杂化：轨迹级策略梯度方法需将ODE转换为SDE并跟踪每步似然比，引入随机扰动和大量开销。本文提出GROW，一种组相对优势加权的on-policy RL方法，直接在标准流匹配目标上运作。对每个prompt采样一组on-policy utterances，在组内标准化可懂度和说话人相似度奖励，结合Wasserstein-2速度惩罚锚定到预训练参考模型。在Di
- **关键技术点**：流匹配（Flow Matching）TTS模型（如DiTAR）使用确定性ODE从噪声到数据采样，不涉及随机性。传统RL方法（如策略梯度）需要估计策略的似然比，但确定性ODE的似然比计算需要轨迹级展开，将ODE转换为SDE引入随机扰动，计算开销大且不稳定。GRPO（Group Relative Policy Optimization）虽然不需要隐式奖励模型，但需要每个token的log概率，而流匹配模型在连续空间中的log概率难以直接获得。
- **主要指标**：- 平均WER: 从2.016降至1.558（相对降低22.7%） - 说话人相似度: 从0.676提升至0.715 - UTMOS: 保持不变（未退化） - 训练效率: 10-NFE rollout + 32-NFE evaluation，比32-NFE DiTAR-GRPO快2.9倍 - 线性优
- **代码**：https://github.com/yanghaha0908/GROW | **Demo**：暂无

---
## [SemBridge: Semantic Token Anchoring for Continuous-Latent Autoregressive Speech Generation](https://arxiv.org/abs/2608.07462)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：2026-08-07
- **一句话贡献**：连续潜向量自回归语音生成避免了离散 token 的量化损失，但连续声学目标不提供显式 token 级语言结构，导致 LM 需间接学习语言结构，损害内容保真度。SemBridge 提出训练阶段语义 token 锚定框架，使用离散语义 token（GLM-4-Voice, 12.5Hz, 16384 词表）直接监督 AR LM 状态，并引入语义对齐声学 VAE（SA-VAE）组织连续目标空间。语义监督
- **关键技术点**：连续 AR 语音生成中，LM 需从声学预测中推断语言结构，缺乏显式 token 级语义目标。现有方法使用连续语义特征对齐（如 SemaVoice、MELA-TTS），但离散语义 token 提供更明确的分类目标且能抑制与语言无关的声学变化。
- **主要指标**：- 中文 CER: 0.95%（最佳），SIM: 0.758 - 英文 WER: 1.81%（最佳），SIM: 0.699 - 中文困难集 CER: 9.79%，SIM: 0.717 - CV3-EVAL 中文 CER: 3.34%，英文 WER: 4.22% - 歌声合成：中文 CER 8.32%
- **代码**：https://github.com/ASLP-lab/SemBridge | **Demo**：https://tiamojames.github.io/SemBridge_demo/

---
## [Luna-TTS Family: A Unified Speech-Text Foundation Model](https://arxiv.org/abs/2608.11593)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：2026-08-12
- **一句话贡献**：针对现有TTS系统在语音质量、自然度、可控性和多语言泛化能力上的不足，Luna-TTS提出基于扩散语言模型的统一语音-文本基座模型系列。模型基于Qwen3-0.6B通过渐进式因果→双向→块因果注意力适配，在100万小时中英日韩四语数据上预训练。Luna-TTS全非自回归版本在Seed-TTS-Eval上达到test-zh CER 0.73%/SIM 79.7%和test-en WER 1.49%/
- **关键技术点**：现有TTS系统在多语言、多场景下的语音质量、自然度和可控性仍不理想，尤其是实时推理场景中非自回归模型与自回归模型之间的效率-质量权衡问题。扩散模型在TTS中展现出潜力，但缺乏统一的预训练框架和高效的实时解码方案。
- **主要指标**：- test-zh CER: 0.73% - test-zh SIM: 79.7% - test-en WER: 1.49% - test-en SIM: 76.8% - Luna-TTS Realtime RTF: 0.024 - Luna-TTS Realtime 首块延迟: 41.6ms - 
- **代码**：暂无 | **Demo**：暂无

---
## [CineDub: Scaling End-to-End Video Dubbing to Multi-Speaker Dialogues with Coherent Sound Effects](https://arxiv.org/abs/2608.15734)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：2026-08-18
- **一句话贡献**：CineDub 是一个统一扩散式视频配音框架，直接在未裁剪视频上实现多说话人多轮对话配音，无需人脸裁剪或说话人分离。通过隐式耦合整体条件（ICHC）范式结合语义捆绑转录，将 CineDub-Multi 上 cpWER 降到 13.93%，相对最强基线降低 68.0%；同时扩展出语音+音效联合生成，在 CineDub-SA 上 WER 达 18.65%、Desync 0.19。单说话人 GRID/C
- **关键技术点**：层级式方法（HPMDubbing、AlignDiT、FunCineForge）依赖人脸/嘴唇裁剪、主动说话人检测、说话人分离等多阶段预处理，管线脆弱且训练数据难以规模化；整体式/流式方法（DeepAudio、DeepDubber）直接处理全帧视频，但缺乏细粒度唇形时序对齐，且多说话人场景下存在说话人-话语漂移。现有 V2SA 级联方案还面临幻影语音与声道声学不一致问题。
- **主要指标**：- GRID：WER 13.27（优于 DeepAudio 19.18），SIM 0.94，MCD-DTW 4.35；零样本 CineDub* WER 10.36 - CHEM：WER 2.21，MCD-DTW 5.03，LSE-C 7.83 - CineDub-Multi：cpWER 13.93%
- **代码**：暂无 | **Demo**：https://cinedub2026.github.io

---
## [Motion-Omni: End-to-End Joint Speech and Full-Body Motion for Spoken Dialogue](https://arxiv.org/abs/2609.04250)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：2026-08-28
- **一句话贡献**：口语对话模型（SDM）只能产出语音而不能产出伴随动作，语音驱动动作模型则无法规划对话应答，常规级联方案需在音频完成后再做一次完整动作推理，且动作目标无法反向更新语音与对话参数。本文提出 Motion-Omni，首个原生端到端输出面部表情与手、上体、下体全身动作的口语对话框架，动作直接从产出语音的 Speech Generator 隐状态生成。以 Qwen2.5-7B-Instruct 为骨干的 M
- **关键技术点**：级联方案存在两大结构性代价：动作模型在音频生成完成后要执行第二次独立推理；运动目标永远无法更新语音或对话参数。近年口语运动模型也未完全解决该问题。核心挑战有三：语音与动作处于异构帧率（12.5 Hz 语音单元 vs 30 Hz 动作）、共享参数时两条损失互相干扰，且没有大规模一致嗓音的运动监督与公开评测基准。
- **主要指标**：- WER：Motion-Omni-Q7 2.62%，Omni-modal LLM 中最低（Qwen2.5-Omni 2.72、Ex-Omni 2.67） - VoiceBench Overall：47.63（LLaMA-Omni 41.12、Ex-Omni 43.57、Moshi 29.51） -
- **代码**：GitHub 与 Hugging Face（论文注明 Code and data available） | **Demo**：https://step-out.github.io/Motion-Omni-Page/

---
## [VoxTubeS: Distributable Speaker-Anonymized Synthetic Speech Corpora and Their Analysis](https://arxiv.org/abs/2609.12432)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：9/10 | **日期**：2026-09-11
- **一句话贡献**：大型语音语料支撑研究的同时也会暴露说话人身份，因为语音属于可识别的生物特征，而源自媒体的语音数据又难以可靠地再分发。本文提出 VoxTubeS——一个面向再分发的说话人匿名化合成语音语料家族，包含三种方法族、七个变体，均源自 CC BY-NC-SA 4.0 授权的 VoxTube 语料（1,511 说话人的 129 万条质量过滤英语话语）。合成方法涵盖语音转换、潜空间匿名化与可控语音合成三种范式。
- **关键技术点**：大规模公共语音语料是说话人识别、语音生成等研究的基石，但语音是生物特征信号，可暴露说话人身份、人口属性与录音环境。说话人识别训练天然需要说话人判别性的变化，而释放的数据可能被链接、检索和复用。VoxCeleb 官方已停止分发源媒体，说明生物特征语料获取脆弱；VoicePrivacy 倡议给出评估框架，但强话语级匿名化未必产生有用的训练语料。
- **主要指标**：- 话语级不可链接 EER：OHNN-BigVGAN-SC 38.02% 最高之一（仅次 DAIEN-NCFG(-1.0) 44.28%、(-0.75) 39.97%），OHNN-HiFiGAN 32.70%，SALT-k4/k8 26.84%/26.08%，Auth 仅 1.49%。会话级链接（L
- **代码**：https://zenodo.org/records/22699494; https://huggingface.co/datasets/nii-yamagishilab/VoxTubeS | **Demo**：https://nii-yamagishilab.github.io/voxtubes-demo-pages/

---
## [Taming Long-form Text-to-Speech](https://arxiv.org/abs/2609.16989)

- **方向**：语音大模型（TTS） | **子方向**：TTS | **评分**：9/10 | **日期**：2026-09-16
- **一句话贡献**：针对 Qwen3-TTS、VoxCPM2 等自回归神经编解码器 TTS 模型在长文本提示下内容准确率和说话人相似度骤降的问题，提出纯推理端方法 LACI（Localized Attention-Constrained Inference）：利用突发性音频-文本对齐头实时检测"跳词"与"幻觉"两类失效，回滚到失效起点并在临时注意力约束下重新生成。在 AppTek Call Center 数据集上，Q
- **关键技术点**：自回归神经编解码器语言模型是当前 SOTA TTS 的主流范式，在短文本上表现优异，但输入文本变长时内容可靠性显著恶化（Qwen3-TTS-0.6B 在 500 词以下 worst-of-N WER 为 5.4%，1500 词以上升至 35.2%），语音克隆也无法从长参考音频获益。分析发现该差距根源于生成音频与输入文本 token 之间的注意力错位（attention misalignment）。现有训练期方法（Tacotron 2 位置敏感注意力、时长模型等）需要训练干预且稳定性难保证；推断期多候选生成法成本线性增长且不修复可能跨 RNG 种子持续存在的失效；最接近的工作 ACI 采用全时段
- **主要指标**：- Qwen3-TTS-0.6B worst-of-N WER：<500 词 5.4% 维持不变，500-1000 词 6.5%→3.9%，1000-1500 词 11.2%→3.3%，≥1500 词 35.2%→3.4% - Qwen3-TTS-1.7B 最长两个桶基线最差 WER 45.7% 与
- **代码**：暂无 | **Demo**：暂无

---
## [The Evolving Bottleneck in Speech Generation: Interface Co-design and Staged Alignment from CosyVoice to Qwen-Audio-3.0-TTS](https://arxiv.org/abs/2609.16514)

- **方向**：语音大模型（TTS 技术回顾） | **子方向**：TTS | **评分**：9/10 | **日期**：2026-09-16
- **一句话贡献**：这是对 CosyVoice 四代系统（CosyVoice→2→3→Qwen-Audio-3.0-TTS）的技术回顾论文，核心提出"演进瓶颈"论点：代际进步来自反复转移系统的主导瓶颈，而非单纯扩大模型、tokenizer 与数据。文章用四维接口契约（representation/ownership/availability/gradient reach）重构代际设计变化，并提炼五阶段渐进对齐训练范式
- **关键技术点**：语音合成须同时优化语言正确性、说话人保真、韵律自然度、音质、多语方言覆盖、可控性、延迟、长句稳定性与不完美参考语音鲁棒性，这些目标在不同模块失效，改进其一便会暴露新约束。"更大模型、更好 tokenizer、更多数据"的叙事无法解释为何各代重点不同，本文以接口契约视角解释四代瓶颈的连续转移。
- **主要指标**：- CosyVoice 2 消融：VQ 换 FSQ 使中文 CER 2.56→1.45、英文 WER 3.81→2.57、hard 集 WER 9.66→6.83 - Qwen-Audio-3.0-TTS tokenizer 对比：25Hz/K=6561 参考（CER 1.45、WER 2.57）；
- **代码**：https://github.com/FunAudioLLM/CosyVoice | **Demo**：暂无

---
## [Expose Your Disguise: Recovering Source Speaker Identity From Voice Conversion](https://arxiv.org/abs/2607.23650)

- **方向**：语音前端 | **子方向**：TTS | **评分**：8/10 | **日期**：—
- **一句话贡献**：语音转换(VC)允许攻击者模拟目标说话人，对生物识别安全构成重大威胁。在取证情境中，从转换后的音频中恢复源说话人身份对于缩小嫌疑人范围至关重要。本文提出TRIDENT，一个用于从转换音频样本中恢复源说话人原始身份的回溯框架。采用三叉戟架构：主提取器加两个辅助分支识别底层语音转换机制和提取目标说话人潜在表示。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [VoiceDesigner: Text-to-Voice Generation and Editing via Unified Diffusion Modeling and Data Augmentation](https://arxiv.org/abs/2608.13613)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-17
- **一句话贡献**：现有文本到语音生成（TTV）系统面临两大核心挑战：一是生成声音的多样性不足，难以覆盖真实人类说话人和虚构角色；二是缺乏灵活的声音编辑能力，如声音克隆和属性修改。本文提出VoiceDesigner，一个统一的声音生成与编辑框架。在数据层面，作者设计了混合数据流水线，利用DSP音频效果合成（变调、共振峰偏移、混响等）和生成式仿真（零样本TTS+语音转换）来构造覆盖人类和非人类声音的多样化数据集。在模型
- **关键技术点**：现有TTV系统主要基于有声书和播客等自然语音数据训练，难以生成小说创作和游戏制作中所需的虚构角色声音（如龙、恶魔、机器人等），也无法处理如"低沉雷鸣般的龙吼"这类基于角色身份而非显式声学属性的描述。此外，声音克隆方法主要针对常规人声设计，对非传统或强风格化声音的克隆鲁棒性不足；指令式声音编辑方法编辑能力有限且难以保持语音质量。更重要的是，生成和编辑通常作为独立系统实现，增加了训练和部署成本。
- **主要指标**：- TTV生成：WER 1.22%（最低），Style-ACC 0.66（最高），MOS-C 3.93（开源最高） - 声音克隆（Seed-TTS基准）：WER 1.70%（最低），SIM-o 0.757（开源最高，仅次于闭源SeedTTS） - 角色声音克隆主观：MOS-T 3.93（最高），MO
- **代码**：暂无 | **Demo**：https://voicedesigner-demo.github.io/

---
## [Iterative Self-Learning for Expressive Text-to-Speech Synthesis](https://arxiv.org/abs/2608.15910)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：表达性 TTS 采用显式标签控制（如重音、情感）直观可解释，但大规模标注代价高昂。本文提出迭代自学习（ISL）框架：用种子数据训练 Matcha-TTS，冻结后用 Invert-Classify 梯度反演恢复无标注语音的离散情感/重音伪标签，再对合成数据+伪标签数据重训并循环。在词级重音（Naver-Prosody）与语句级情感（ESD）两任务、多档低资源切分下验证，1% 情感切分伪标签 F1 由
- **关键技术点**：显式条件标签控制提供可解释、可定向的表达控制，但情感/重音标注依赖人工听觉判断，大规模获取昂贵且主观性强。现有多数半监督 TTS 解决的是语音-文本配对或转写稀缺，而非表达性标签稀缺；自动分类器方案需针对每个任务/数据集单独设计且跨域适应差。ASR 中的迭代自学习（IPL）被证明行之有效，但尚无工作将其与表达性标签恢复机制结合用于生成式 TTS。
- **主要指标**：- 伪标签 F1（情感 1%）：0.33 → 0.40 - Emo2vec F1：1% ISL 29.87 vs 控制 26.58 | 5% ISL 49.58 vs 控制 39.38 vs 100%GT 45.95 - TTSDS 总平均：情感 1% 89.90 vs 88.70 | 重音 0.5
- **代码**：暂无 | **Demo**：暂无

---
## [FireRedTTS3: Unified Speech Generation and Editing with Semantically Enriched Speech Representations](https://arxiv.org/abs/2608.17492)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-19
- **一句话贡献**：面向连续自回归TTS（LLM-DiT范式）中误差累积导致的音色漂移、韵律崩塌等问题：现有方案或经VQ量化损失声学细节，或需额外语义模块与多阶段tokenizer训练管道。本文提出FireRedTTS3，在表示层面缓解误差累积：新tokenizer RedAE通过冻结的多任务音频理解编码器对潜空间做语义蒸馏，单阶段GAN训练，无需额外模块；配合轻量LLM-DiT框架，Base变体支持24语言21方言
- **关键技术点**：Flow-matching类方法依赖预训练文本编码器、非自回归架构难以下游对齐文本LLM的指令跟随能力；VQ/RVQ类量化方法会在语音编辑等声学敏感任务上产生失真。连续自回归（LLM-DiT）框架把离散token预测改写为潜变量去噪，可复用文本LLM的指令跟随能力，但连续特征处于无界空间，预测误差在自回归步间累积，造成音色漂移与韵律崩塌。此前方案或需额外语义模块/多阶段tokenizer训练（Ming-UniAudio、VibeVoice、dots.tts），或引入FSQ瓶颈增加架构复杂度（VoxCPM），本文旨在以表示级语义增强在保持简单架构的前提下解决该问题。
- **主要指标**：- Seed-TTS-Eval平均：WER/CER 3.04%（最低）、SIM 78.8%（最高），Test-ZH SIM 80.9%、Test-EN SIM 77.2%，优于 dots.tts(Pre.)(3.14/78.7)、VoxCPM2(3.65/76.7) 等 - MiniMax-MLS-
- **代码**：https://github.com/FireRedTeam/FireRedTTS3 | **Demo**：暂无

---
## [AuK Technical Report: An Open-Source Foundational Model for Speech Generation and Editing](https://arxiv.org/abs/2609.08936)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-08
- **一句话贡献**：AuK 是一个开源语音基座模型，通过自然语言指令与音频上下文这一统一接口，把语音生成与编辑融合为单一框架。作者构建约 30.3 亿条指令-音频实例、195 万小时有效监督数据，覆盖语音生成、内容编辑、增强与分离、副语言编辑、声学编辑五大任务族。模型结合多模态大语言模型语义条件、语音/通用音频/音乐联合训练 VAE 声学条件，以及 dual-stream MMDiT 加 unified single
- **关键技术点**：语音生成与编辑长期被拆分为零样本合成、内容替换、去噪分离、音色/风格迁移、声学属性修改等相互独立的子任务，各系统接口与数据结构不兼容、难以组合复用，缺乏统一的指令驱动通用模型。
- **主要指标**：- AuK-Flash：4 步推理、无需 CFG，相比完整模型 4.5 倍墙钟加速 - 零样本与指令控制语音生成、通用指令编辑：领先水平 - 信号级复原任务（增强/分离）：竞争力良好
- **代码**：开源（源码与模型权重发布） | **Demo**：暂无

---
## [Self-Distilled Pronunciation and Accent Control for Neural Text-to-Speech](https://arxiv.org/abs/2609.17234)

- **方向**：语音大模型（TTS 发音 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-16
- **一句话贡献**：端到端 TTS 丢弃 G2P 词表环节后，生僻词与日语声调重音只能由模型猜测。本文提出自蒸馏方案：冻结基座对"含常见词且拼写正确的载体句"输出自身波形作为教师，学生输入把该词替换为带标记的带重音片假名，仅用 rank-16 LoRA 训练此配对即装好"读音+重音"信道，全程零录音、零标注。Sarashina2.2-TTS 上重音实现率 0.89（Fleiss κ=0.85），明文假名仅 0.57；
- **关键技术点**：串联式 TTS 在合成前由 G2P 前端查词表，端到端 TTS 取消该环节后生僻汉字、专有名词、领域术语只能靠模型猜测；日语重音为词库性指定，读错会伤害可懂度。现有补救均付出录音代价：UtterTune 需 15,097 条人工修正对齐对，Sarashina2.2-TTS 需约 4,000 小时监督微调，CosyVoice 3 发音修补与 GLM-TTS 混合音素输入仅在基础训练时可用。核心问题：发布后的冻结模型如何以零录音成本安装读音与重音控制信道。
- **主要指标**：- 读词准确率（319 生僻词×42 留出音色）：无编辑 vs 本文——Sarashina .511→.821、CosyVoice 2 .279→.749、Irodori .586→.837、T5Gemma .398→.752，四种骨架增益 +0.310/+0.470/+0.251/+0.354（均
- **代码**：暂无 | **Demo**：暂无

---
## [xvector-emotion-arithmetic: Task-Vector Arithmetic for Emotional Expressivity Control in Language-Model-Based TTS](https://arxiv.org/abs/2606.05367)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-06-03
- **一句话贡献**：本文对LM-TTS中情感表达的控制进行系统消除研究。发现x-vector是情感韵律的主导载体，而非模型权重、连续codec嵌入或离散codec token。提出基于x-vector空间质心算术的跨说话人情感控制方法τ_emo = E[x(s_i, emo)] - E[x(s_i, neutral)]，无需微调即可实现情感风格迁移。在英语跨说话人场景获得+0.29 EECS提升，在英到葡萄牙语跨语言
- **关键技术点**：基于Qwen3-TTS-12Hz-1.7B-Base，ECAPA-TDNN作为说话人编码器(可学习，与主干共同训练)。x-vector直接注入codec嵌入序列。
- **主要指标**：EN跨说话人：+0.29 EECS gain (avg4spk)，SECS_W ≥ 0.88；EN→PT-BR跨语言：+0.09 EECS gain。WER ≈ 0.006 (基本不变)。
- **代码**：https://github.com/danielbrito91/xvector-emotion-arithmetic | **Demo**：暂无

---
## [UniVoice: A Unified Model for Speech and Singing Voice Generation](https://arxiv.org/abs/2606.05852)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-06-04
- **一句话贡献**：本文提出UniVoice，一个基于条件流匹配(CFM)的统一语音和歌唱生成框架。核心创新是将条件分解为内容、旋律和音色三个独立因素，使用共享的Diffusion Transformer (DiT)主干网络。对于语音，旋律条件替换为学习的null melody token，让模型从语言和声学上下文推断韵律。训练数据包括30k小时语音和35k小时歌唱数据。UniVoice在语音PER达到5.26%，与
- **关键技术点**：基于条件流匹配(CFM)和Diffusion Transformer (DiT)主干，24层Transformer，隐藏维度1024，16头注意力，约0.3B参数。使用FlashAttention-2和RoPE进行高效长上下文建模。在Song Bloom VAE潜在特征(25Hz，维度48)上操作。
- **主要指标**：语音PER 5.26% (vs F5-TTS 5.21%, CosyVoice3 5.30%)，歌唱PER 16.22% (vs Vevo1.5 24.72%)，参数量0.3B。
- **代码**：暂无 | **Demo**：https://nips-unvoice.netlify.app/

---
## [GLASS: GRPO-Trained LoRA for Acoustic Style Steering in Zero-Shot Text-to-Speech](https://arxiv.org/abs/2606.05889)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-06-04
- **一句话贡献**：GLASS提出一种基于后生成奖励的声学风格控制框架，用于零样本TTS的风格控制。核心思想是将每个声学属性视为奖励定义的控制方向，使用GRPO(Group Relative Policy Optimization)训练轻量级LoRA适配器。奖励设计包括语音token长度(语速)、F0均值(音高)和WER( intelligibility anchor)。独立训练的适配器可通过LoRA算术进行交换、插
- **关键技术点**：基于自回归TTS(AR TTS)，将语音token策略π(y|x)作为 speech-token policy。GLASS冻结TTS主干，为每个风格方向学习一个轻量级LoRA适配器。使用CosyVoice2-0.5B或Seed-TTS作为主干。
- **主要指标**：语速控制：Fast LoRA实现5.59 SPS (vs 基线3.65)，Slow LoRA实现2.30 SPS；音高控制：High-pitch LoRA将F0提升至156.1Hz(男)/241.0Hz(女)，Low-pitch LoRA将F0降至108.9Hz(男)/164.6Hz(女)。Spea
- **代码**：暂无 | **Demo**：暂无

---
## [A Geometric Perspective on Composable Emotion Steering in Text-to-Speech Models](https://arxiv.org/abs/2607.00946)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-01
- **一句话贡献**：先前工作已探索混合TTS系统中的情感控制，但对这些模块的几何特性及其对可控性的影响尚缺乏理解。本文首次系统比较语音语言模型(SLM)和条件流匹配(CFM)模块作为激活steering位点用于混合情感语音合成的效果。使用线性探测和局部本征维度(LID)表征情感表示，评估单语和跨语言场景下的情感控制能力。
- **关键技术点**：比较SLM和CFM模块作为激活steering sites用于混合情感语音合成。
- **主要指标**：系统比较SLM和CFM模块的steerability，揭示几何属性对情绪控制的影响，为方法选择提供理论指导。
- **代码**：暂无 | **Demo**：暂无

---
## [BlueMagpie-TTS: A Token-Efficient Tokenizer, Language Model, and TTS for Taiwanese-Accent Code-Switching Speech](https://arxiv.org/abs/2607.06054)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-07
- **一句话贡献**：本文针对台湾口音混语语音合成问题，提出从文本端进行优化的方案。现有TTS系统对台湾国语的适配不佳，口音默认偏向其他普通话变体，分词器对台湾文本过度分割，且在中英文切换边界发音退化。核心解决方案包括：PangolinTokenizer（字节级BPE分词器， token率0.485为最低）、Barbet（传统中文语言模型，14项评测第一）、BlueMagpie-TTS（结合Barbet和VoxCPM2
- **关键技术点**：PangolinTokenizer为字节级BPE分词器，在台湾语境数据上训练，token率0.485为最低（9个分词器中最小）。Barbet是基于PangolinTokenizer的十亿参数传统中文语言模型，在14项评测中排名第一。BlueMagpie-TTS将Barbet通过学习桥接层连接到VoxCPM2预训练声学栈，保持声学栈固定。
- **主要指标**：CER从11.45%降至4.81%（相对降低58.0%），WER从14.83%降至5.36%（相对降低63.9%）。盲听实验中10位听众500句句子，65.6%投票偏好BlueMagpie-TTS。
- **代码**：暂无 | **Demo**：暂无

---
## [Flowley: Precise Video-to-Audio Generation with Cross-Modal Alignment in Latent Space](https://arxiv.org/abs/2607.06405)

- **方向**：语音前端 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-07
- **一句话贡献**：视频到音频(V2A)生成旨在为无声视频合成语义一致且时间同步的真实音频。尽管已有进展，许多方法仍依赖多阶段训练，导致高计算成本和长推理时间；或先将视觉输入转换为文本以利用预训练的文本到音频模型，这牺牲了细粒度时间线索。提出Flowley，一个端到端单阶段训练架构，通过结合视觉特征和文本提示生成配乐。核心创新是渐进式软掩码交叉注意力(Progressive Soft-masked Cross-Att
- **关键技术点**：Flowley基于端到端单阶段架构，结合视觉特征和文本提示生成音频。核心是Progressive Soft-masked Cross-Attention机制。
- **主要指标**：在VGGSound上实现SOTA，集成SoundCap后零样本设置下超越最强闭源方法的音频质量。 **对比基线** 优于现有V2A方法，无需预训练音视频对齐模块。 ### ⭐ 评分：8/10 Flowley通过创新的注意力机制解决了V2A的时序同步问题，单阶段训练提高效率。SoundCap弥补了数据
- **代码**：暂无 | **Demo**：暂无

---
## [Fréchet Distance Loss on Speech Representations for Text-to-Speech Synthesis](https://arxiv.org/abs/2607.06027)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-07
- **一句话贡献**：本文提出Speech Representation Fréchet Distance loss (SR-FD)，一种用于少步扩散/流匹配TTS的训练时分布正则化器。核心思想是在微调时使用与部署相同的少步采样器合成语音，然后通过SR-FD将合成语音的Whisper和CTC特征均值和协方差与离线计算的三种互补内容目标的参考统计量匹配。该损失无需判别器，推理时无额外计算量。在Seed-TTS Engli
- **关键技术点**：基于Tokenizer-free流匹配自回归TTS，使用few-step sampler进行推理。SR-FD在训练时对合成语音提取Whisper和CTC特征，计算与参考统计量的Fréchet距离。
- **主要指标**：四步WER从2.2279%降至1.4147%（相对降低36.5%），超越原始十步基线1.7366%。说话人相似度和质量代理保持十步水平。
- **代码**：暂无 | **Demo**：暂无

---
## [FdAudio: MeanFlow-Anchored Fréchet-Distance Post-Training for One-Step Text-to-Audio Generation](https://arxiv.org/abs/2607.10421)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-11
- **一句话贡献**：本文提出FdAudio，通过MeanFlow一致性目标锚定的Fréchet距离后训练实现高质量一步文本到音频生成。现有 Few-step 采样模型（如MeanAudio）严格的一步生成质量仍落后于多步方法。FdAudio通过多表征Fréchet距离损失直接优化一步分布，同时引入MeanFlow一致性目标防止多步退化问题。
- **关键技术点**：基于MeanAudio框架的后训练方法，使用预训练embedding空间的分布优化。
- **主要指标**：相比MeanAudio基线，FD分数降低11.4%，FAD分数提升28.8%，实现SOTA一步T2A生成质量。
- **代码**：https://github.com/nobel861017/FdAudio | **Demo**：https://fdoneaudio.github.io/

---
## [ZipL-Dialog: Memory-Efficient Long-Form Spoken Dialog Synthesis via Latent Flow Matching](https://arxiv.org/abs/2607.12496)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-14
- **一句话贡献**：零样本对话TTS受益于流匹配，但分钟级密集mel频谱图生成导致严重的内存瓶颈，通常迫使不自然的分块合成。本研究提出ZipL-Dialog，将条件流匹配转移到4倍时间压缩（25 Hz）的潜在空间。
- **关键技术点**：潜在流匹配模型，使用确定性mel自编码器辅助mel域监督，优化ZipFormer分层下采样调度以在压缩下保持声学保真度。
- **主要指标**：最大峰值GPU内存降低11.22倍，推理速度提升2.23倍，同时保持感知自然度。
- **代码**：暂无 | **Demo**：暂无

---
## [Harness TTS: Towards Context-Aware Expressive Speech Synthesis with Harness Layer](https://arxiv.org/abs/2607.17900)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-21
- **一句话贡献**：Harness TTS提出了一种轻量级的控制层来包装TTS引擎，实现上下文感知的 expressive 语音合成。该方法将风格控制重新表述为封闭集提示工具路由：离线构建风格化提示工具注册表，在线使用LLM planner根据优先级感知观察模式选择适当工具。
- **关键技术点**：基于LLM的planner作为决策核心，使用Qwen3-4B作为路由决策器，配合CosyVoice3和VoxCPM2作为TTS executor。
- **主要指标**：- 路由任务：Qwen3-4B+CoT在explicit子集达到74.3% T-Exact@1 - 合成任务：Harness在CosyVoice3上比Instruct提高23.1-35.6个百分点win rate - UTMOSv2提升0.11-0.38 - P95 First-ID延迟41.2ms
- **代码**：暂无 | **Demo**：暂无

---
## [Synthetic Speech, Real Signal: Paralinguistic Preservation and Cross-Lingual Augmentation via Voice Cloning](https://arxiv.org/abs/2607.22304)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-24
- **一句话贡献**：语音合成数据增强在语言任务（如ASR）中已有广泛探索，但在副语言学任务（如临床情感识别）中却鲜有研究。语音克隆是一种有前景的数据增强方法，但通常只评估语音可懂度（WER）或说话人相似度（SS），而非下游任务性能。本文评估了8个开源语音克隆模型在5个副语言学任务上的表现，包括情感、情感、讽刺、口音和抑郁/焦虑检测，证明了大多数模型能保留信号且性能下降较小。
- **关键技术点**：评估了8种开源语音克隆模型，覆盖自回归、Flow-matching和混合架构，包括XTTS v2（GPT-2自回归+Perceiver）、Zonos（Mamba2 SSM+Transformer解码器）、E2-TTS和F5-TTS（Flow-matching）、OpenAudio S1-mini（Qwen3 LLM+在线RLHF）、CosyVoice 2/3（自回归+Flow-matching）、MaskGCT（Masked生成式编解码Transformer）。
- **主要指标**：在Repeat条件下，前5个模型保留了超过90%的信号（P≥0.90）。E2-TTS、OpenAudio、MaskGCT、CosyVoice3，F5-TTS的平均性能下降为-1.7pp到-4.9pp。在跨语言任务中，OpenAudio在抑郁检测上提升+3.3pp，CosyVoice3在焦虑检测上提升
- **代码**：暂无 | **Demo**：暂无

---
## [Extracting Voice Styles from Frozen TTS Models via Gradient-Based Inverse Optimization](https://arxiv.org/abs/2607.25351)

- **方向**：TTS | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-28
- **一句话贡献**：针对TTS系统只发布合成模型和预设风格向量但不发布参考编码器的问题，本文提出通过梯度下降直接优化风格向量，从冻结TTS模型中提取语音风格。使用WavLM统计量作为目标，无需转录和对齐。在154个说话人上，ECAPA相似度从0.132提升到0.403，验证器接受53%提取声音 vs 预设1%。
- **关键技术点**：基于SupertonicTTS 2，风格向量s∈R^(50×256)，共12800参数。
- **主要指标**：ECAPA相似度从0.132提升到0.413，ResNet从0.099提升到0.401。每个说话人都有提升。验证器在EER点接受53%的提取声音 vs 预设的1%。
- **代码**：https://github.com/kdrkdrkdr/supertonic.embed | **Demo**：暂无

---
## [Zero-Shot Face-to-Speech Synthesis via Latent Space Adaptation of a Style-Diffusion TTS Model](https://arxiv.org/abs/2607.26742)

- **方向**：TTS、语音合成 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-29
- **一句话贡献**：Face-to-Speech (F2S)框架从静态面部图像预测语音。轻量级Face Adapter配合face encoder上层的soft-tuning，将face recognition特征对齐到冻结StyleTTS 2模型的style空间。在LRS3数据集上评估，未见身份语音自然度高（UTMOS 3.7-4.0），face-to-voice检索持续高于随机，零样本跨语言迁移到西班牙语也产生流
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- Face→voice检索：Top-1 9.3%（2.2×随机），Top-5 35.1% - SECS（embedding级）：0.40-0.42 - UTMOS（英语）：3.7-4.0 vs 真实语音3.61 - 零样本西班牙语：UTMOS 2.7-2.9，face-to-style映射与语言无
- **代码**：暂无 | **Demo**：暂无

---
## [Stable Autoregressive Speech Generation with Low-Frame-Rate High-Dimensional Continuous Tokens](https://arxiv.org/abs/2607.29363)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-31
- **一句话贡献**：自回归语音生成中，高帧率高容量表示保留更多信号细节但易受分布漂移和误差累积影响，低帧率压缩表示简化AR建模但可能丢弃重要信息。本文提出协同设计低帧率（8Hz）、高维（768维）、高带宽连续表示与流式生成框架。Locodec tokenizer通过局部编码和训练目标塑造表示空间几何——围绕低维核心流形组织高维空间以改善可插值性，同时保持高维坐标能量层次以改善可辨识性。MP-ELD生成框架使用多路径信
- **关键技术点**：自回归语音生成面临信息容量与长程稳定性的权衡。高带宽表示保留更多信号细节但预测误差在AR系统中累积导致漂移（响度、音色、语速、频谱质量退化甚至崩溃）。现有方法依赖语义-声学解耦（如SSL/ASR模型提供语义空间）来降低建模难度，但外部模型引入偏置，限制了tokenizer编码非语义信息的能力。
- **主要指标**：- 8Hz 768维token：重建质量保持，单token可预测性显著改善 - WER：具有竞争力（与使用外部SSL/ASR模型的方法相比） - 长形式合成：稳定（无累积漂移） - 无需外部SSL/ASR模型、预训练文本语言模型或后训练阶段
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond One-Size-Fits-All: Personalized and Culturally Adaptive Emotional TTS](https://arxiv.org/abs/2608.00998)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-04
- **一句话贡献**：本文提出个性化和文化自适应的情感TTS框架，通过交互遗传算法（IGA）对个体化的唤醒度-效价（A-V）感知空间进行交互优化。传统情感TTS使用离散标签或平均A-V值，无法捕捉个体间和文化间的情感感知差异。该方法将情感个性化定义为低维感知优化问题，通过用户交互反馈迭代优化A-V坐标。在中日印尼三国用户评估中，MOS从3.37提升到3.75，WER相对降低23.5%，个性化偏好率76%，文化适应偏好率
- **关键技术点**：情感感知因人而异，也因文化而异。Russell的效价-唤醒度（A-V）二维模型提供了连续的情感表示空间，但不同个体对同一A-V坐标的情感感知可能不同。现有情感TTS使用从平均标注得到的A-V值，导致建模情感与感知情感不匹配。
- **主要指标**：- MOS: 从3.37提升到3.75 - WER: 相对降低23.5%（情感语音更自然，识别率提高） - 个性化偏好率: 76%（相比默认A-V值） - 文化适应偏好率: 64-70%（跨文化听众偏好文化自适应版本）
- **代码**：暂无 | **Demo**：暂无

---
## [SwanTale: Unified Multi-Speaker Speech and Audio Generation](https://arxiv.org/abs/2608.02023)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-04
- **一句话贡献**：字节跳动提出SwanTale，一个统一的多说话人表达性语音和音频生成模型，同时支持零样本和指令（instruct）两种任务。SwanTale从数据和模型两端入手：数据方面提出SwanData-Caption流水线进行数据清洗、合成覆盖增强和多层级标注；模型方面提出SwanVAE支持高质量多音频模态生成，结合Flow-based Transformer、统一MoE、课程学习和GRPO后训练。在零样本
- **关键技术点**：动画配音、音频剧、广告、游戏等场景需要同时支持多种语音生成任务：没有参考录音的语音设计（指令任务）、基于参考音频的语音克隆（零样本任务）、环境音效控制、说话人风格自然语言控制等。现有方法通常只支持其中一种任务，缺乏统一框架。
- **主要指标**：- 零样本任务：说话人相似度、自然度、可懂度领先基线 - 指令任务：表达分数、指令遵循度最优 - SwanVAE重建质量：在多个音频模态上优于基线codec - 支持复杂指令：如"用低沉的声音在咖啡馆背景中朗读一段悲伤的新闻"
- **代码**：暂无 | **Demo**：https://swanaigc.github.io/#swantale

---
## [Beyond Prompt Adherence: Auditing Attribute-Level Voice Control in Speech Generation](https://arxiv.org/abs/2608.00545)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-04
- **一句话贡献**：现有语音生成模型的评估仅关注prompt遵循度，忽视属性级控制保真度。本文提出配对审计框架，系统评估CosyVoice3、VoxCPM2、Fish-Speech-S2三个系统的属性级语音控制能力。通过5940个输出样本覆盖6个参考说话人、10段文本、3个随机种子和11种条件。研究发现目标属性变化经常伴随非目标属性的意外变化，CosyVoice3的deep响应率84.4%但93.8%有非目标变化。提
- **关键技术点**：语音生成模型支持自然语言描述控制语音属性（如"用低沉的声音说话"、"带点口音"），但现有评估仅检查输出是否与prompt匹配（如是否真的低沉），忽略其他属性是否意外变化（如说话人身份、语速、音色是否改变）。这种评估方式无法发现"属性耦合"问题。
- **主要指标**：- CosyVoice3: deep响应率84.4%，但93.8%有非目标变化 - 联合成功率（目标属性命中 + 无显著非目标变化）：从4.8%提升到约14%（使用VoDER-Cal三候选池） - 不同系统差异显著：CosyVoice3属性控制强度高但耦合严重，Fish-Speech-S2耦合少但控
- **代码**：暂无 | **Demo**：暂无

---
## [Vorch-Streamer: Extending Human Audio-Visual Generation to Real-Time Long-Form Streaming](https://arxiv.org/abs/2608.05663)

- **方向**：音视频生成 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-06
- **一句话贡献**：实时长形式虚拟人音视频生成需要因果连续合成，但预训练双向模型（如LTX2.3）在自回归推理中面临暴露偏差累积和语音内容时序错位两大难题。Vorch-Streamer提出后训练框架，通过合成80K虚拟人片段语料库，结合mixed Teacher Forcing/Diffusion Forcing训练因果生成器，并采用长视野Self Forcing与DMD蒸馏将双向教师模型质量迁移至因果轨迹。引入基于
- **关键技术点**：现有双向音视频扩散模型（如LTX2.3）依赖全局双向注意力进行去噪，无法增量式流式输出。自回归复用生成块作为上下文时产生暴露偏差，导致误差累积和视觉漂移。此外，全局文本提示描述了完整语音内容，但因果块只能利用有限局部上下文，无法确定当前应生成哪部分语音。
- **主要指标**：- 生成速度：27.12 FPS（22.8B参数，单H200 GPU），对比LTX2.3 1.83 FPS（14.8×加速），OmniForcing 12.12 FPS（2.2×加速），Hallo-Live 11.51 FPS（2.4×加速） - Sync-C/Sync-D：6.62/8.95（对比
- **代码**：暂无 | **Demo**：https://vorch-project.github.io/Vorch-Streamer-project/

---
## [Pixel-TTS: Image based Text Rendering for Robust Text-to-Speech](https://arxiv.org/abs/2606.14750)

- **方向**：TTS | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-06
- **一句话贡献**：传统TTS系统依赖离散Unicode字符嵌入，每个字符独立处理，导致跨语言适配时需扩展嵌入矩阵且在未见字符上泛化能力差。Pixel-TTS提出首个基于视觉文本渲染的端到端语音合成框架：将文本渲染为16×16灰度图像，经2D卷积层投影为像素级嵌入，利用视觉相似性使结构相似字符（如A-À、e-é）产生相近嵌入。在LibriSpeech-PC上WER 2.28%（对比Text-TTS 2.53%），MO
- **关键技术点**：传统TTS将每个字符映射为独立one-hot嵌入向量，Unicode编码不同的视觉相似字符（如A和À）被完全独立处理。跨语言适配时需扩展嵌入矩阵，未见字符无法处理。此外，Unicode同形攻击和l33tspeak噪声下传统方法性能急剧下降。
- **主要指标**：- 300k步后LibriSpeech-PC: WER 2.28%, CER 0.81%, UTMOS 4.01, SIM 0.58（对比Text-TTS: 2.53%/1.16%/4.06/0.59） - MOS: Pixel-TTS 4.63±0.11 vs Text-TTS 4.25±0.14
- **代码**：即将发布 | **Demo**：暂无

---
## [Beyond Naturalness: Probing Automated TTS Evaluators on Linguistically Grounded Dimensions](https://arxiv.org/abs/2608.09930)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-10
- **一句话贡献**：自动 TTS 评估方法（MOS 预测器和 Audio-LLM 评判器）被期望反映人类感知，但尚不清楚它们能多好地捕获听众实际感知的不同语音维度。该工作将"自然度"解构为 10 个语言学感知维度的标注模式，构建首个维度级 TTS 元评估基准，包含 860 句由训练有素的语言学家标注的语料。对 4 个 MOS 预测器和 4 个 Audio-LLM 评判器的基准测试显示：MOS 预测器仅关注声学信号质量
- **关键技术点**：现有 TTS 评估主要使用 MOS 预测器或 Audio-LLM 评判器，但它们是否真正理解语音的多维感知特性（如发音清晰度、韵律自然度、语速适当性等）缺乏系统评估。
- **主要指标**：- MOS 预测器：仅与声学信号质量相关，无法检测语言错误 - Audio-LLM 评判器：选择性检测，依赖提示词设计，不能泛化到所有维度 - 两类评估器均无法可靠捕获语言结构化的语音错误（如音段替换、省略）
- **代码**：暂无 | **Demo**：暂无

---
## [SonicWeave: Chunk-Routed Mixture-of-Experts for Unified Audio Scene Generation](https://arxiv.org/abs/2608.09571)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-10
- **一句话贡献**：文本条件通用音频生成正从孤立的语音、音乐和音效合成走向单一模型组合可控连贯音频场景。SonicWeave 提出基于分块路由 MoE 的流匹配模型，核心是冲突门控先验-证据路由机制（CPE-MoE），通过结合全局先验（编码文本条件和扩散相位）和局部证据（进化声学状态）来路由连续声学块。当局部状态不可靠时，学习到的冲突门偏向先验；当区域偏离全局场景上下文时，允许局部证据影响路由。支持语音、音乐、音效、
- **关键技术点**：统一音频场景生成中，异构组件（语音、音乐、音效）对共享骨干提出冲突的结构要求，复杂混合场景可能包含局部不同或重叠内容，需要细粒度适应。现有音频 MoE 主要在域级别路由，token 级路由忽略声学信号的局部连续性。
- **主要指标**：- 在 TTS、TTA、TTM 上一致优于 Dense 和 Base-MoE 基线 - 复杂场景合成质量改进 - 路由分析显示扩散阶段中内容相关的专家专业化
- **代码**：暂无 | **Demo**：https://caiyunrui.github.io/SonicWeave

---
## [Phoenix TTS: A Joint Training Framework for Tokenizer and Flow Matching Based Text-to-Speech](https://arxiv.org/abs/2608.11737)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-12
- **一句话贡献**：Phoenix TTS针对语义token与声学空间之间的特征不匹配问题，提出联合训练语义Tokenizer和Flow Matching解码器的统一框架。UniSpeechTokenizer基于W2v-BERT 2.0第16层特征+6层Conformer编码器+VQ（码本8192），以25Hz帧率输出语义token，并通过LLM（Qwen2.5-0.5B，24层）预测语义token序列。Flow M
- **关键技术点**：现有神经编解码语言模型TTS系统中，语义tokenizer和声学tokenizer/解码器通常独立训练，导致语义token携带的信息与声学解码器期望的特征之间存在不匹配。这种不匹配限制了语音质量和说话人相似度。
- **主要指标**：- LibriSpeech-PC WER: 1.94%（GT 2.06%） - SeedTTS-EN WER: 1.56% - SeedTTS-ZH CER: 1.16% - SIM: 0.718 (LibriSpeech-PC), 0.720 (SeedTTS-EN), 0.778 (SeedTT
- **代码**：暂无 | **Demo**：暂无

---
## [Confucius4-TTS: Cross-lingual Zero-Shot TTS](https://arxiv.org/abs/2608.11650)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-12
- **一句话贡献**：Confucius4-TTS针对跨语言零样本TTS中参考音频缺乏转录文本的问题，提出无需参考音频转录本的跨语言语音克隆方法，支持14种语言。两阶段架构包括T2S（24层decoder-only Transformer，hidden size 1280）和S2A（DiT CFM），说话人编码器结合ECAPA-TDNN和w2v-BERT 2.0自监督特征。在500K小时14语言数据上训练，CV3-Ev
- **关键技术点**：跨语言零样本TTS面临两个核心挑战：(1) 目标语言的参考音频通常没有对应文本转录，限制了训练数据的可用性；(2) 跨语言场景中说话人特征与语言特征的解耦困难，容易出现"口音泄露"问题。
- **主要指标**：- CV3-Eval 跨语言平均WER: 3.73% - Seed-TTS-Eval EN WER: 1.49% - Seed-TTS-Eval EN SIM: 0.700 - Seed-TTS-Eval ZH CER: 0.94% - Seed-TTS-Eval ZH SIM: 0.765
- **代码**：https://github.com/netease-youdao/Confucius4-TTS | **Demo**：暂无

---
## [CookVoice: Unified Voice-Singing Generation](https://arxiv.org/abs/2608.11590)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-12
- **一句话贡献**：CookVoice提出统一的语音与歌声生成框架，将语音信号分解为内容（content）、韵律（prosody）和风格（style）三个正交要素，并分别建模。Flow Matching DiT结合HiFi-GAN自编码器，总参数量仅43.51M（DiT-S），在168小时数据上训练。模型支持文本/语音风格控制和离散/连续韵律控制，F0相对音高归一化有效解耦风格与韵律。S-SIM达91.65%（TTS
- **关键技术点**：语音生成和歌声生成通常由独立系统处理，缺乏统一的生成框架。现有方法在风格控制、韵律控制和内容保真度之间的权衡不理想，且参数量大、推理效率低。
- **主要指标**：- S-SIM (TTS): 91.65% - S-SIM (TTSV): 95.00% - F0-CORR (TTS): 0.7102 - F0-CORR (TTSV): 0.8425 - 推理步数: 4 ODE steps - 参数量: 43.51M
- **代码**：暂无 | **Demo**：https://haoweilou.github.io/CookVoice/

---
## [MiDashengLM-Gen: Unified Audio Scene Generation](https://arxiv.org/abs/2608.11804)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-12
- **一句话贡献**：MiDashengLM-Gen提出基于LLM驱动的自回归流匹配统一框架，实现语音、音乐和音效三种音频场景的端到端统一生成。模型采用LLM+per-token条件流匹配架构，无需依赖外部声码器或编解码器。在Seed-TTS基准上WER达2.79%，在MECAT benchmark上达到竞争性结果。代码和Demo已全部开源。
- **关键技术点**：现有音频生成系统通常针对单一场景（语音、音乐或音效）独立设计，缺乏统一的生成框架。不同场景的音频在时域结构、频域分布和语义内容上差异巨大，统一建模面临挑战。
- **主要指标**：- Seed-TTS WER: 2.79%（专用TTS参考: 1.24%） - MECAT benchmark: 竞争性结果
- **代码**：https://github.com/xiaomi-research/midashenglm-gen | **Demo**：https://xingws.github.io/midashenglm-gen-demo/

---
## [VoxAudio: Vocalized Audio Synthesis via Multi-Reward Autoregressive Flow Matching](https://arxiv.org/abs/2608.12951)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-13
- **一句话贡献**：有声语音合成（vocalized audio synthesis）指在环境声景中嵌入可理解语音的音频生成任务，现有 T2A 系统要么将引述语音退化为不可理解的嘟囔，要么依赖独立的 TTS 模型后期混合，丧失对语音发生时机和场景交互的控制。VoxAudio 提出因果自回归流匹配模型，在架构层面采用逐块因果分解与独立噪声级别，支持滑动窗口流式推理和 KV 缓存；在偏好层面引入多奖励负感知微调（NFT）
- **关键技术点**：现有文本到音频（T2A）系统无法在环境声景中生成可理解语音，引述台词通常变为不可理解的发声纹理。解耦流水线（分别合成语音和背景音再后期混合）无法控制语音与场景的时序交互和相对响度，破坏了听觉场景的连贯性。根本原因在于数据层面缺乏联合标注、架构层面非自回归公式不支持流式输出、训练范式缺乏人类偏好对齐。
- **主要指标**：- VoxBench-10s：WER 3.8%，TG-IoU 0.654，MOS-O 4.47，MOS-C 4.51 - AudioCaps：CLAP 0.657，PEAV 0.126，MOS-O 4.09，MOS-C 4.79，RTF 0.32 - seed-tts-eval：WER 1.61%（
- **代码**：https://voxaudio.github.io | **Demo**：https://voxaudio.github.io

---
## [VoiceChat-TTS: A Low-Latency Continuous Speech Synthesis Model for Interactive Agents](https://arxiv.org/abs/2608.13831)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-17
- **一句话贡献**：现有语音语言模型大多局限于轮次式交互，无法支持用户实时打断（barge-in）等全双工行为。近期端到端双工S2S模型虽降低了延迟，但因ASR、打断处理和高质量合成需联合优化，往往牺牲语音质量。本文提出VoiceChat-TTS，一种低延迟、连续、流式的TTS模型，可直接消费LLM文本token流，通过控制token支持显式打断，并在无文本输入时生成静音。模型在保持模块化和高语音质量的同时实现持续响
- **关键技术点**：现有流式TTS系统（如Audio Flamingo 3-Chat、VoXtream、SpeakStream、Qwen3-TTS）主要解决单轮响应内的流式生成，但缺乏全双工交互所需的持续始终在线行为——解码器需在对话时间内保持活跃，无文本时生成静音，并在用户打断时迅速停止。端到端S2S模型虽能降低延迟，但架构复杂且语音质量下降。
- **主要指标**：- 未见说话人单轮CER：1.00% | WER：2.00% | SECS：0.757 | Squim-MOS：4.380 - 未见说话人四轮CER：1.20% | WER：2.20% | SECS：0.685 | Squim-MOS：4.376 - 见说话人单轮CER：1.20% | WER：2.
- **代码**：https://github.com/NVIDIA-NeMo/Speech | **Demo**：暂无

---
## [Omni-LiveAvatar: Minute-Level Real-Time Streaming Joint Audio-Visual Avatar Generation](https://arxiv.org/abs/2608.13602)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-17
- **一句话贡献**：现有联合音视频生成模型依赖双向注意力与多步去噪，推理延迟高且仅能生成短视频，无法用于实时长时交互。本文提出Omni-LiveAvatar，首个支持分钟级实时流式联合音视频数字人生成的框架。核心贡献包括：(1) 渐进式自回归蒸馏，将19B参数的双向联合音视频扩散模型LTX-2转化为4步因果生成器，无需辅助稳定机制，在单卡H200上实现33倍加速（21.99 FPS）；(2) 同步音视频长短时记忆机制
- **关键技术点**：现有联合音视频生成模型（如LTX-2、Ovi）依赖双向注意力与多步去噪，推理速度慢且仅能生成短片段。近期工作如OmniForcing和Hallo-Live尝试通过自回归蒸馏实现实时生成，但依赖音频sink token、额外未来音频上下文或外部奖励模型等模态特定补偿手段，而非从本质上解决蒸馏框架的不稳定性。此外，现有方法局限于短片段生成，分钟级流式数字人生成尚未被探索，主要面临三大挑战：大尺度多模态模型蒸馏困难，音频建模与跨模态耦合增加蒸馏难度；跨模态漂移，视觉与音频漂移随时间累积并相互放大；异构语义调度，需协调缓慢变化的视觉上下文与快速变化的语音内容。
- **主要指标**：（仅标题，未精读）
- **代码**：https://github.com/Aoko955/Omni-LiveAvatar | **Demo**：暂无

---
## [Adding Voice Cloning to Text-to-Audio-Video Models with a Single Zero-Initialised Layer](https://arxiv.org/abs/2608.15690)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：本文针对文生音视频（T2AV）模型无法控制输出说话人身份的问题，提出在音频骨干上仅加一个零初始化的线性层，把预训练 T2AV 模型改造成参考语音克隆模型：参考音频扩散潜变量前置进音频流，冻结 Qwen3-TTS 编码器的全局说话人嵌入经该层以 FiLM 调制目标音频。在基于 VCTK 的 674 对说话人-文本、30 说话人基准上，微调后的 k6a_5b（5B）在三套说话人验证网上的 SECS（E
- **关键技术点**：现有 T2AV 扩散模型（基于 Kandinsky 5.0、LTX-2、3MDiT 等）能按文本合成视频与配乐，却无法控制语音身份。TTS 语音克隆系统（XTTS、Qwen3-TTS 等）虽能克隆音色，但仅生成纯语音、依赖专用说话人分支架构，无法产出对应视频；给 T2AV 模型加此能力需昂贵的从头训练，或进行可能破坏视听先验的架构手术。
- **主要指标**：- k6a_5b SECS vs reference：ECAPA-TDNN 0.766 / WavLM-SV 0.944 / Resemblyzer 0.866，全部第一，三网平均领先最强基线 Qwen3-TTS 0.6B 达 0.041（Wilcoxon p<10^-89） - 可懂度（k6a_5
- **代码**：暂无 | **Demo**：暂无

---
## [DuplexGen: Decoupling Content, Timing, and Acoustics for Synthetic Dialogue Speech](https://arxiv.org/abs/2608.16053)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-18
- **一句话贡献**：现有对话合成管线先生成内容、再用标记或规则插入重叠/打断/反馈词，时序是"规定"而非"涌现"。DuplexGen 将内容、时序、声学显式解耦：DeepSeek-V4 生成脚本，两个 Moshi 式 full-duplex 对话模型实时互听执行脚本（时序自然涌现），CosyVoice 无改时序重渲染。FTO Wasserstein 距离由 0.695 降至 0.366（相对降 47%），重叠转变比例
- **关键技术点**：常规方法（Behavior-SD、PersonaPlex 等）依赖对话标记、行为标签或手工时序规则拼接语音，重叠间隔分布坍缩到单一峰值，背离真实对话；而 full-duplex 模型（Moshi、SyncLLM）交互自然但自由生成、无法遵循预设脚本。可控内容与涌现交互难以兼得，二者结合少被探索。本文假设对话生成应按语义、交互、声学三类决策独立解耦，实现零训练管线。
- **主要指标**：- FTO Wasserstein 距离：0.366（拼接基线 0.695，降 47%）；KS 0.197（基线 0.432） - 重叠转变/长尾间隔比例：38.5%/30.8%（真实 42.8%/20.5%） - 重渲染 WER：≤1.7%；说话人一致性（CAM++）：0.82 - 反馈词落于韵律
- **代码**：暂无 | **Demo**：暂无

---
## [sanoTTS: The Smallest Real-Time Neural TTS on a General-Purpose Microcontroller](https://arxiv.org/abs/2608.21378)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-08-25
- **一句话贡献**：针对 Piper/VITS 这类约 15M 参数的优质神经 TTS 面向 Linux 级设备、无法在通用单片机（MCU）上实时合成的问题，本文提出 sanoTTS，一个从 VITS 条件 VAE 教师蒸馏出的确定性学生堆栈，无需神经加速器即可在通用 MCU 上运行到 22.05kHz PCM。部署图仅 567,008 参数，两个 int8 blob 共 679,832 字节；在 ESP32-S3 
- **关键技术点**：面向 MCU 时参数量只回答了一半问题：模型还须在未见文本上保持可用质量，并在设备算力/内存内完成合成。已有工作边界不统一：TinyTTS 使用 NPU；TinyVocos 仅测声码器而非完整 TTS；SlimTTS 报告了 562k 参流水线但未在物理 MCU 上执行。作者主张知识蒸馏比单纯剪枝更能迁移教师行为，并对完整神经路径在实体 MCU 上计时。
- **主要指标**：- 参数量：嵌入式 567,008；质量级 1,454,284 / 1,834,380 - ESP32-S3：最终 0.22x 实时，峰值 arena 约 289KB，全程约 45 MMAC/秒音频 - ESP32-C3（无FPU）：整数流水线后 5.72x 实时（离线） - 质量（diverse2
- **代码**：https://github.com/Ampixa/saanotts | **Demo**：暂无

---
## [Phrase-Localized Language-Contrastive Guidance: Training-Free Localized Accent Control for Code-Switching Text-to-Speech](https://arxiv.org/abs/2609.01016)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：语音合成处理语码转换（code-switching）时，常使外语短语带上主语言口音。本文提出短语定位的语言对比引导（LCG），一种免训练的推理框架，用每个区域各自的语言引导替换整句单一语言引导，为语码转换短语恢复母语口音。配套提出自注意力探测技术，无需外部对齐即可定位短语边界。在多样语言对上稳健提升短语母语度、抑制口音泄漏，并保持说话人身份与自然度。
- **关键技术点**：交叉语言 TTS 的语码转换中，外语短语常以主语言口音发音。主流方案需多语言训练数据或外部对齐，成本高且约束强。
- **主要指标**：- 短语母语度：稳健提升 - 口音泄漏：有效抑制 - 说话人相似度与自然度：保持
- **代码**：暂无 | **Demo**：暂无

---
## [Hearing the Whispers: Black-Box Membership Inference Attacks on Finetuned TTS Models](https://arxiv.org/abs/2609.01723)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-01
- **一句话贡献**：该论文首次针对现代生成式 TTS 模型提出黑盒成员推断攻击（MIA）框架，在说话人级和记录级两个粒度上审计隐私泄露。方法上，作者刻画了 TTS 双条件输入（文本+参考语音）的查询空间并提出两条评估准则，发现"复述查询"（Recitation）最有效；在表征工程中，采用 WavLM 多层级特征结合改进的 DTW 时序对齐和 LSTM 评分器。在 CosyVoice2、F5-TTS、XTTS-v2 三
- **关键技术点**：现有黑盒 MIA 对生成模型采用"查询生成+表征工程"两阶段流水线，但 TTS 的双条件输入（文本+参考语音）产生了巨大的未探索查询空间，且语音的多层级特性与时序变异性导致低层声学特征（Mel谱、MFCC）无法捕捉成员推断信号。
- **主要指标**：- 说话人级 MIA AUC（CosyVoice2 on VCTK）：0.980 - 说话人级 MIA AUC（CosyVoice2 on British Dialect）：接近 1.0 - 说话人级 MIA AUC（XTTS-v2 on VCTK）：0.841 / British Dialect：
- **代码**：暂无 | **Demo**：暂无

---
## [Scalable Direction-Following TTS via Voice Impression-Guided Pseudo Triplet Construction](https://arxiv.org/abs/2609.02623)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-02
- **一句话贡献**：本文提出 direction-following TTS 任务：给定脚本、参考语音（pre-mod）与自然语言表演指示，生成保持说话人身份和文本内容、且风格按指示方向改变的新语音（post-mod）。针对缺乏(参考语音、指示、修改语音)三元组训练数据的难题，提出基于印象可控TTS与LLM的可扩展伪三元组构建流水线，得到350,617个伪三元组（127.6小时）。风格精调器基于rectified f
- **关键技术点**：大规模零样本TTS语料每条脚本通常只有一次朗读，缺少对"相对风格修改"的刻画；即使有小规模重复朗读语料，也缺少描述修改意图的方向文本。这一稀缺性制约了扩散/流式生成模型及跨说话人鲁棒的说话人保持型风格变换。
- **主要指标**：- UTMOS自然度：Full条件 seen 2.96±0.01 / unseen 2.97±0.01，与pre-mod基线(2.95/2.97)相当，无明显退化 - LLM方向对齐评分（1-5）：Full seen 3.79±0.01 / unseen 3.24±0.02；Recorded 3.7
- **代码**：暂无 | **Demo**：https://ntt-hilab-gensp.github.io/IS2026pseudo/

---
## [Alignment-Free Text-Audiobox for Voice Dubbing and Full-Duplex Dialogue Synthesis](https://arxiv.org/abs/2609.03992)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：Text-AB是统一的语音生成框架，同时支持跨语言配音、全双工对话与情绪化对话合成（Mono/Stereo两种变体）。核心三点：用DAC-VAE将48kHz语音压缩为25Hz低帧率隐变量（约1920倍压缩率）；去对齐设计，直接用mT5文本编码器+交叉注意力连接文本与语音，去掉强制对齐与时长预测；模型与数据规模提升到3B参数/48万小时。配音人评全面超越内部工业系统，短对话接近真人录音（人类相似度仅
- **关键技术点**：定向配音的级联ASR→MT→TTS管线中TTS是瓶颈，旧Audiobox依赖强制对齐与显式时长预测，时长回归器易欠拟合、对齐误差在口语/噪声场景严重伤害性能；全双工对话合成需联合建模对话上下文与轮次动态而非单轮独白拼接。
- **主要指标**：- 配音人评（相对内部系统）：可分享性+0.40/+0.38，音色自然度+0.39/+0.45 - 规模消融：配音WER 44.45%(300M)→13.98%(3B)；SpkSim 0.64→0.76 - 短对话vs GT人类相似度仅差-0.09；长对话相对内部系统+0.86 - 情绪对话：愤怒S
- **代码**：暂无 | **Demo**：暂无

---
## [Brain2Speech-Net: Intelligible, Real-Time Brain-to-Speech Synthesis Without Text Decoding](https://arxiv.org/abs/2609.04455)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-03
- **一句话贡献**：针对瘫痪或 ALS 患者失去语音能力的问题，speech BCI 需从皮层神经信号直接合成语音。现有级联式"脑→文本→语音"系统推理延迟高（RTF 大于 1.6）且错误逐级累积；直接预测离散语音单元的方法在脑内数据不足 6 小时时缺乏语言结构先验，产出不可懂语音。本文提出 Brain2Speech-Net，首个在有限数据下保持可懂且超实时的单阶段神经-语音框架：以可微音素瓶颈（帧级音素后验）保留语
- **关键技术点**：级联范式先解码文本再由独立 TTS 合成，强 LM 先验可能覆盖神经证据而非修正之，多级处理既抬高延迟又使后端继承且无法恢复前端错误。speech BCI 脑内数据极度稀缺，纯端到端大词表训练困难；而直接声学单元方法在小样本下因缺显式语言结构而不可懂。
- **主要指标**：- 闭集 PER：0.109，DSU 基线 0.758，NTS-Cascade 0.078（+LLM 重排 0.069） - 闭集 WER 0.068、MCD 4.632，优于 DSU（1.011/6.004） - 开集 PER/WER：0.373/0.472，显著优于 DSU（0.785/1.05
- **代码**：https://b2s-lang.github.io/ | **Demo**：暂无

---
## [ProLombard: Structured Multi-Scale Modeling for Normal-to-Lombard Speech Conversion](https://arxiv.org/abs/2609.04828)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-04
- **一句话贡献**：常规语音到 Lombard 语音转换（N2L）旨在噪声环境下提升语音可懂度，但现有方法仅在语句级或帧级建模 Lombard 效应，忽略了其层级结构及其与说话人身份、音素级内容纠缠的本质，导致说话人表征中 Lombard 泄漏、内容特征分离不彻底。本文提出 ProLombard，一种结构化多尺度 N2L 框架，在语句级、音素级和帧级三个时间尺度上显式建模 Lombard 效应：设计对齐说话人编码器（
- **关键技术点**：现有解耦式 N2L 方法（如 PGD-N2L、LombardTokenizer）面临两大瓶颈。其一为 Lombard-说话人纠缠：预训练说话人确认模型以身份判别为目标而非去除风格变化，导致 Lombard 信息残留在说话人嵌入中（Lombard 泄漏）；对抗式或互信息式解耦缺少显式跨风格对齐监督，在说话人稀缺的低资源场景下难以兼顾身份保持与解耦。其二为 Lombard-内容纠缠：Lombard 效应随音素变化（共振峰位移、元音时长延长），帧级解耦无法覆盖；现有音素级方法多用外部模型分割后做简单池化，分割边界不可靠且会损伤内容保真。
- **主要指标**：- LMUSHRA（EMALG）：ProLombard 72.40±1.90，优于 CycleGAN 69.37、PGD-N2L 61.41（真实 Lombard 93.31） - QMUSHRA：82.01±1.59，优于 PGD-N2L 74.25、StarGAN 69.94 - F0RMSE 
- **代码**：暂无 | **Demo**：暂无

---
## [KABURI-TTS: Phoneme-Keyed Activity-conditioned Bi-channel Utterance Rendering for Interaction](https://arxiv.org/abs/2609.07200)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-07
- **一句话贡献**：全双工口语对话需大量"双通道、一说话者一通道"的会话语音数据，现有会话式 TTS 对双方同时发生的 backchannel、打断与重叠等自然对话现象不鲁棒。本文提出 KABURI-TTS：以 per-speaker 音素栅格为输入，在独立通道上渲染两位说话人的语音，并逐帧以说话人音素及其推导的 voice activity 为条件。主观评测表明其在 utterance 级与 interaction
- **关键技术点**：真实全双工对话中双方会重叠发言、插入 backchannel 并用打断切换话轮，而主流会话 TTS 通常按轮次串行合成，难以复现这类同时性现象；双通道、逐说话人分隔的会话数据集采集成本高、规模有限，进一步制约模型对重叠语音的建模能力。
- **主要指标**：- 用户评测：utterance 级与 interaction 级自然度均优于强基线 - voice activity 分析：产生更多重叠与更频繁 turn-taking
- **代码**：暂无 | **Demo**：暂无

---
## [Stabilizing Instruction Supervision for Instruct-TTS via Controllable Diversification and Drift Filtering](https://arxiv.org/abs/2609.08204)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-08
- **一句话贡献**：Instruct-TTS 通过 LLM 将结构化风格标签改写为自然语言指令用于训练，但研究发现超过 40% 的无约束改写存在语义漂移，污染监督信号并削弱泛化能力，作者将其形式化为 instruction supervision instability 问题。提出的数据为中心稳定方案通过可控指令多样化、LLM 漂移过滤、attribute 对齐监督三机制同时提升覆盖度与保真度。在 InstructT
- **关键技术点**：Instruct-TTS 用 LLM 改写把结构化 style 标签展开成自然语言训练指令，期望模型学到"指令-韵律"对应关系。但无约束改写极易产生语义漂移（标签指定风格被弱化/替换/引入未标注属性），改写结果与真实音频语义不符，形成矛盾监督，即 instruction supervision instability：指令覆盖不足与单条指令失真的双重不稳定。
- **主要指标**：- 指令跟随率：34.5%（无微调）→51.0%（naive 微调）→56.4%（本方法） - 语义漂移：40.4%→15.4%（constrained rewriting）
- **代码**：暂无 | **Demo**：暂无

---
## [Noise Adaptive Streaming Audio-Visual Speech Token Enhancement for Robust Full-Duplex Spoken Dialogue Models](https://arxiv.org/abs/2609.08390)

- **方向**：语音前端 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-08
- **一句话贡献**：全双工对话系统需同时听说，但其纯音频感知在背景噪声与重叠语音下常失效，产生不连贯响应。现有音视频对话方案多直接改造大型语音对话模型以处理视觉输入，多模态训练代价高。本文提出 AV-STE，一种模块化流式音视频前端，在带噪音频与唇部视频输入下、于送入语音 LLM 之前恢复被破坏的语义 speech token，下游对话模型（如 Moshi）完全冻结。集成实验显示 GPT-4o 评判的平均响应连贯性在
- **关键技术点**：全双工系统（如 Moshi 类 streaming speech-to-speech 模型）的感知链对音频毁坏敏感，噪声或说话人重叠会使语义 speech token 严重受损产生不连贯响应；近年研究显示唇部视觉线索可增强音频毁坏下的鲁棒性，但典型做法是让语音对话模型本身融合视觉模态，需昂贵复杂的多模态后训练。
- **主要指标**：- 集成冻结 Moshi：GPT-4o 评判平均响应连贯性 1.42→1.91（同数据集说话人干扰），并基本保持 turn-taking 行为 - 跨域 Seamless Interaction 上亦有增益
- **代码**：暂无 | **Demo**：暂无

---
## [Deterministic Prompting for Speaker-Stable Low-Resource Greek TTS](https://arxiv.org/abs/2609.10022)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-09
- **一句话贡献**：针对现代希腊语缺乏干净高质量单说话人TTS数据的问题，提出基于WhisperX对齐过滤的数据清洗流水线，并在Parler-TTS（880M）上先全量微调（500M解码器，50 epoch）再做说话人专属LoRA（25M参数量，3.5h单说话人数据、2 epoch）。发现LLM生成风格提示导致说话人漂移，改用确定性提示（五分组箱标签拼接）后，最佳配置取得WER 10.7%、MOS-I 4.00、MO
- **关键技术点**：现代希腊语公开语料要么干净单说话人数据极少（CSS10仅约4h），要么多说话人且含转写及声学噪声（Common Voice约32h/412人，清洗后15.5h）；其丰富屈折形态与词重音系统对韵律建模要求高，碎片化多说话人微调会得到"说话人平均化"的不稳定音色，VITS基线质量不足无法正式评估。
- **主要指标**：- Det.+LoRA WER：10.7%（ASR底线7.8%）；CER 3.7%（LLM+LoRA WER 21.1%） - MOS-I：Det.+LoRA 4.00（真人4.36）；MOS-C：Det.+LoRA 4.24 vs LLM+LoRA 3.56（真人4.30） - SIM-S：约0.
- **代码**：https://gsyllas.github.io/greek-stable-tts/ | **Demo**：暂无

---
## [AlignDPO: Preference-Gated Alignment for Reducing Hallucination in Decoder-Only TTS](https://arxiv.org/abs/2609.12855)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-11
- **一句话贡献**：解码器式文本到语音（TTS）模型扩展效率高，但在自回归生成过程中由于文本-语音对齐较弱，容易出现内容幻觉（漏读、重复或凭空编造内容词）。作者发现鲁棒性受对齐注意力头锐度的非单调关系支配：中等锐度最佳，过度锐化不仅不优于未对齐的骨干模型，甚至更不鲁棒。基于此提出AlignDPO，一种后训练方法：将轻量级的CTC（连接时序分类）对齐项折叠进直接偏好优化（DPO）中，且仅应用于chosen样本，无需任何
- **关键技术点**：解码式TTS（VALL-E范式）泛化与扩展性好，但缺乏显式文本-语音对齐，自回归生成时注意力不受约束，导致内容词漏读、重复、编造等幻觉，损害语义保真度。已有的记忆单调对齐方案多需引入架构改动、外部强制对齐器、教师模型或推理时约束（如ACI），增加部署复杂度和建模灵活性损失，且DPO等偏好优化虽然提升质量但未显式对齐结构、不直接针对幻觉。
- **主要指标**：- Seed-TTS-Eval英文706句：Base vs DPO vs DPO+M的WER为14.2%/7.0%/5.2%，CER为9.4%/4.0%/2.7%，HAL幻觉率29.75%/15.01%/11.33%，SEV-HAL严重幻觉率4.39%/1.42%/0.57%（约0.6%，Wilso
- **代码**：暂无 | **Demo**：https://align-dpo-demo.vercel.app

---
## [Cross-Lingual F5-TTS 2: A Simplified Framework for Language-Agnostic Voice Cloning](https://arxiv.org/abs/2609.15184)

- **方向**：语音大模型（跨语言语音克隆TTS） | **子方向**：TTS | **评分**：8/10 | **日期**：2026-09-14
- **一句话贡献**：零样本TTS推理时通常依赖音频提示的文本转写，跨语言克隆场景下该转写常不可得。本文提出Cross-Lingual F5-TTS 2，用预训练F5-TTS合成同说话人提示音，与真实语音构成配对进行有监督微调，无需强制对齐即去除转写依赖。实验在LibriSpeech-PC与Seed-TTS上取得最高说话人相似度SIM-o 0.687/0.683/0.768，可懂度不降（WER低至2.014%），并泛化
- **关键技术点**：F5-TTS依赖提示音转写承担双重角色：文本条件与时长估计参考。Cross-Lingual F5-TTS用MMS强制对齐分割训练对并训练音节级语速预测器（SRP）来消除该依赖，但对齐对边界错误敏感、随语言扩展成本上升，且提示音带头尾静音时SRP会低估语速、高估时长导致语音被拉伸。
- **主要指标**：- LIBRISPEECH-PC WER：2.014%（三个系统中最低） - SIM-o：0.687（LibriSpeech-PC）、0.683（test-en）、0.768（test-zh），均最高 - UTMOS：3.704（LibriSpeech-PC）、3.544（test-en）、2.76
- **代码**：暂无 | **Demo**：https://qingyuliu0521.github.io/Cross-Lingual_F5-TTS_2_demo/

---
## [2. DiffuPlex: Accelerating Full-Duplex Spoken Dialog Models via Rolling Masked Diffusion](https://arxiv.org/abs/2610.12214)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：全双工语音对话模型（Moshi、PersonaPlex等）每80ms交互帧都需调用一次时间骨干网络，逐帧自回归推理成为部署瓶颈。本文提出DiffuPlex滚动掩码扩散框架：每次骨干"wake"用流专属MASK token一次性预测多个未来用户/助手帧，仅消费高置信前缀，若用户实际输入偏离预测则只修订未播放的未来部分。基于personaplex-rl-seamless骨干，Listen与Speak两
- **关键技术点**：现有全双工语音模型采用单流序列化或并行用户/助手双流，每80ms交互帧都要前向一次时间骨干（Moshi、PersonaPlex均如此）；细粒度利于响应打断与附和，但逐帧顺序计算使累计GPU开销极高。而双人对话中95.3%时间为单说话人，未来帧本可联合预测，但全双工场景验证助手草稿所需的用户语音尚未到达，使投机解码难以直接迁移。
- **主要指标**：- 骨干调用效率：Listen/Speak每次wake推进1.91/2.23帧（AR为1.00） - 部署墙钟加速：1.455×/1.590×；端到端GPU加速1.458×/1.593× - Core LM累计耗时：656.8s降至408.4s/365.5s，加速1.608×/1.797× - 实时
- **代码**：暂无（拟评审后开放） | **Demo**：https://diffuplex.github.io/

---
## [3. Edit Who Speaks, Control How They Speak: Global Timbre Editing and Local Instruction Control for TTS](https://arxiv.org/abs/2610.11437)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-10-09
- **一句话贡献**：本文针对TTS中"全局音色编辑+局部表达控制"的双重瓶颈：现有接口只能克隆参考声音或用文本描述新声音，无法直接编辑给定参考音色并用其合成；整句级指令也无法对应到不同文本片段。提出EDICT框架：第一阶段训练1.7B音色编辑器，按九维属性相对编辑指令在codec空间生成经编辑的参考音色；第二阶段在冻结TTS骨干的段落边界重建KV缓存实现局部指令控制并抑制控制泄漏。在自建TimbreEdit-Benc
- **关键技术点**：现有声音指定接口分为声音克隆（声学参考）与声音设计（文本描述）两类，均无法直接修改给定参考音色并用编辑后的新声音合成新文本；多数指令式TTS对整句使用单一prompt，TED-TTS等仅用注意力掩码而不刷新声学历史，旧KV状态把前段条件带入后续片段造成控制泄漏，保留全部历史又会削弱新指令、丢弃又失去连续性所需的上下文。
- **主要指标**：- 音色编辑SIM-T（TimbreEdit-Bench，描述式指令）：EDICT-Stage I 0.793（WavLM）/0.648（ERes2Net），指令条件系统中最优 - 编辑Δ（目标-源相似度差）：+0.195/+0.207，为唯一输出比源更靠近目标的指令条件系统（Qwen3-TTS-V
- **代码**：暂无 | **Demo**：https://danny-nus.github.io/EDICT-demopage/

---
## [MultiPartyTurnBench: Benchmarking Floor Control in Multi-Party Spoken Dialogue](https://arxiv.org/abs/2610.20172)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-10-15
- **一句话贡献**：全双工语音系统须在多方场景中对话语权做出进入、保持与让出决策，而现有评测只覆盖双方轮次切换或端到端代理行为。本文提出 MultiPartyTurnBench：240 条通道分离合成对话（6.89 小时），覆盖 2-5 说话人与 6 种交互类型，定义 EOT（话轮结束）与 INT（成功打断）两个事件级任务，用误报率约束下的召回与带符号延迟做因果评测。结果显示显著不对称：预算内 EOT 召回最高 92
- **关键技术点**：双方基准只评事件、自然多方语料只评下一说话人预测、代理基准只评端到端行为，均缺受控多方下对真实话权交接与易混淆非事件的因果评测。
- **主要指标**：- EOT 召回（预算内）：VAP 92.6%@FPR 7.5%、Kyutai SVAD 92.5%@4.3%、Mimi EP 90.5%@3.8%，最快 p50 143 ms - INT 召回：最高 Kyutai SVAD 仅 56.2%@6.6%，VAP 11.7%、Mimi EP 13.9%、
- **代码**：暂无 | **Demo**：https://multiparty-turnbench.github.io/

---
## [CoSTA: Compressed Speech Token Adaptation for Efficient Spoken Dialogue Models](https://arxiv.org/abs/2610.21143)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-10-15
- **一句话贡献**：口语对话模型（SDM）生成与合成共享语音 token 空间，导致自回归序列过长、推理代价高；直接换低码率 tokenizer 会引入压缩-质量权衡且需重训解码器。本文发现语音 token 序列可被 BPE 无损压缩且遵循近似 log-linear 缩放规律（8 种 tokenizer 配置上 R²≥0.98），据此提出 CoSTA：通过后验词表扩展、发音适配与对话适配三步，让原有 SDM 生成压缩
- **关键技术点**：现有 SDM（Step-Audio 2、GLM-4-Voice 等）自回归生成与语音解码耦合在同一 token 空间，25 Hz 序列长、耗生成预算；换低码率 codec 需重训 tokenizer-解码器-SDM 整套链路，且根本未解耦两者。
- **主要指标**：- 模型侧效率：CoSTA-ZH 生成压缩率 ρg=66.81%，相对扩展 token 生成速度 1.736×；CoSTA-EN 70.17%、1.659×（Vanilla-FT 均 ρg=100%、速度约 1.0×） - 系统效率：单卡 A100 + vLLM，并发 1/4/8 下全响应延迟降 3
- **代码**：https://github.com/yingzhuodeng/CoSTA | **Demo**：暂无

---
## [Steering intonational tunes in text-to-speech synthesis](https://arxiv.org/abs/2610.27403)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-10-21
- **一句话贡献**：本文研究分阶段层级 TTS 中英语核语调（如陈述降调与疑问升调）由哪个模块计算、能否被控制。作者用交换干预在 CSM 与 S2 中定位到：backbone 隐状态经 depth model 把 tune 写入波形，level-0 token 几乎不携带 tune。随后以人类模仿语音（转写无标点）的 backbone 状态拟合均值差向量并在生成循环内注入，使 56%–72% 录音翻转到另一条件，UT
- **关键技术点**：基于残差向量量化的 TTS 常拆分 token 堆栈：自回归 backbone 只产生 level 0，较小的 depth model 补全其余层。该拆分出于效率，但对韵律控制的影响未被测量；风格标签、示例提示与语义前导均难稳定诱发不同 tune，仅句末问号可靠。
- **主要指标**：- 全层 token 交换归一化位移：CSM 0.99 [0.97,1.01]，S2 0.91 [0.82,0.99] - 仅替换 backbone 状态 h_t：0.98 [0.94,1.02] / 0.91 [0.82,0.98] - 仅替换 level-0 token：0.00 [0.00,0
- **代码**：https://github.com/jpvigneaux/steering-intonation-tts | **Demo**：暂无

---
## [HeyGen Voice: Scene-Aware Voice Cloning for Talking Videos](https://arxiv.org/abs/2610.30470)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-10-23
- **一句话贡献**：现有声音克隆把参考录音的话筒、房间与说话方式当作音色本身，生成语音与画面场景脱节。本文提出面向talking video的场景感知克隆模型HeyGen Voice：参考录音只保留音色/口音/节奏，目标图像加caption决定"怎么说、在哪说"。模型为多模态自回归transformer+flow-matching解码器，输出44.1kHz，经五阶段课程训练。其控制声音榜 Elo 1201 排第一，用
- **关键技术点**：常规TTS数据中参考与目标同条录音，参考已解释全部声学信息，模型无动机看图像，而真实同人异景配对稀缺；已有方法只做对一半：描述引导TTS无图像，人脸/图像条件合成留不住特定说话人，音视频联合生成无法指定声音；图像+caption还欠定声学，长文本分块会漂移音色与房间。
- **主要指标**：- ImageBind：voice-clone音频-音频0.637、音频-图像0.282全场最高 - ECAPA相似度：voice-clone对目标0.590（Cartesia 0.582/ElevenLabs 0.556），full-clone对参考0.757（Cartesia 0.745） - 
- **代码**：暂无 | **Demo**：https://heygen.com/heygen-voice

---
## [DRAMA-Eval: A Benchmark for Context-Aware, Multi-Turn, Multi-Speaker Speech Generation](https://arxiv.org/abs/2610.31796)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-10-26
- **一句话贡献**：语音生成正转向上下文感知、多轮、多说话人合成，但现有基准将指令跟随、对话生成与音视频模型音频分支的评估彼此割裂，无法联合度量场景级能力。本文提出DRAMA-Eval：以结构化脚本（场景上下文+角色设定+轮级指令）为条件，提供客观、局部、全局三层统一评测，并用LALM裁判对照真实音频做AB偏好判分，以平局调整胜率计分。发布1038例、12.5小时中英双语人工质检测试集。评测12个开源/商业系统显示：
- **关键技术点**：指令可控模型面向孤立句，多轮对话模型仅以裸转录+说话人ID为条件，音视频模型音频分支评估停留在音质、可懂度等表面属性；上下文建模、指令执行与多说话人长程一致性从未被联合考察。
- **主要指标**：- 客观：SeedAudio中文CER 2.58%、FireRedTTS3英文WER 3.97%最优；MOSS-TTSD一致性0.78但中文B3仅35.9，音色保持≠表现力 - 局部：SeedAudio中英B1 62.2/56.5、B3 64.2/57.0最高，StepAudio 3 Gen中文B2
- **代码**：https://github.com/ASLP-lab/DRAMA-Eval | **Demo**：https://ASLP-lab.github.io/DRAMA-Eval-Demo

---
## [X-Dubbing: Speech-to-Speech Translation under Temporal and Visual Constraints](https://arxiv.org/abs/2610.32042)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-10-26
- **一句话贡献**：X-Dubbing针对配音译文难以自然贴合源视频时间与口型约束的问题，将其建模为时间感知S2TT与视频感知TTS的协同任务：Dubbing Translator（Qwen2.5-Omni-3B）基于VAD时序预算生成含<pause>标记的字幕，Voice Actor（X-Voice流匹配DiT）在暂停与视觉条件下合成同步语音，并以合成语音作端到端反馈对翻译器做DPO，无需配对配音数据。mTEDx法
- **关键技术点**：视觉盲的定时翻译器局部对齐差、语速失配，视频感知TTS用无约束译文硬凑时长则扭曲语速；端到端S2ST不建模视觉约束，且配对配音语料稀缺无法微调适配。
- **主要指标**：- ASR-BLEU 42.34、chrF++ 64.06，较最强基线SeamlessExpressive高3.90/3.79 - SpkSim 0.497（较Hibiki 0.358提升0.139）；UTMOS 3.748接近最优Hibiki 3.864 - 时序对齐：SyllRate ρ=0.6
- **代码**：暂无 | **Demo**：暂无

---
## [ImageTTS: Repurposing Pretrained Image Diffusion Transformers for Speech Synthesis](https://arxiv.org/abs/2610.34807)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-10-27
- **一句话贡献**：论文系统研究预训练文生图模型能否在表示与生成先验两个层面迁移到语音合成，提出 ImageTTS：把对数梅尔谱转成伪 RGB 图像，用冻结的 FLUX.2 图像 VAE 编码，仅微调 3.9B 的 DiT，并以条件隐空间流匹配训练。冻结 VAE 重建可达 0.99 STOI 与 0.95 说话人相似度；图像预训练初始化在 100k 步把 WER 由 4.2% 降到 2.7%。扩展到 100K 小时数
- **关键技术点**：图像扩散模型已被广泛复用于视觉下游任务，但鲜有工作验证其隐表示与去噪先验能否跨模态服务语音合成。语音合成同时要求语言内容准确与短参考下的音色保持，比一般生成任务更严苛；已有 Riffusion 仅提供微调 Stable Diffusion 的初步证据，缺乏对表示迁移与初始化迁移的系统拆分。
- **主要指标**：- 冻结 VAE 重建（LibriTTS，F=512）：STOI 0.99，SIM 0.95，PESQ 3.86，DNSMOS 3.72 - 初始化对比（100k 步）：WER 2.7% vs 随机初始化 4.2%；随机初始化训到 150k 步仍为 3.8% - Seed-TTS test-en：W
- **代码**：暂无（作者称接收后开源） | **Demo**：https://paperdemos.github.io/ImageTTS-demos/

---
## [TTSonic: A Unified Framework for Composable and Controllable Speech Generation](https://arxiv.org/abs/2611.04282)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-04
- **一句话贡献**：现有语音生成系统多针对单一能力独立训练，难以在统一模型中保持质量与可控性一致。TTSonic 提出 2B 参数的统一可组合框架，以语义-声学解耦 speech tokenizer 为表征基座，组合文本、自然语言指令、参考音频、文本描述音色四类条件，支持 zero-shot TTS、声音/韵律克隆、指令跟随、语音转换与噪声参考克隆。Seed-TTS-Eval 中文 CER 0.78%、test-ha
- **关键技术点**：实际语音基础模型需同时具备稳定质量、精确可控与多能力组合，而现有方法按任务单独建模，扩展新能力需重训端到端模型；核心难点在于构造既保留语义/韵律又剥离说话人声学特征的离散表征，使同一框架可按任务重组条件路径。
- **主要指标**：- Seed-TTS-Eval：test-zh CER 0.78%/SIM 0.784（全表最低，超 dots.tts 0.96、FireRedTTS3 1.01）；test-en WER 1.66%；test-hard CER 5.64% 优于 Auk 5.91 与 CosyVoice 3 5.8
- **代码**：暂无 | **Demo**：https://bytedance.github.io/TTSonic/

---
## [VIPBench: A Human-Aligned Benchmark for Voice Identity Perception in the Age of Voice Cloning](https://arxiv.org/abs/2611.05638)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-05
- **一句话贡献**：现有说话人识别基准（VoxCeleb等）以元数据说话人标签为目标，无法衡量"听者是否把两段声音感知为同一个人"，而语音克隆时代这一感知对齐关乎知识产权与声纹安全。本文提出VIPBench：1290名听者对100位公众人物9800对录音（真实、Cartesia Sonic 3克隆、连续morph）给出124876个同/异判断，并定义四项人机对齐任务。评测11个模型发现：同说话人克隆对被听者判为不同人
- **关键技术点**：声纹验证系统几乎全部以"谁产生了录音"的元数据标签训练与评测，但说话人内变异与克隆引入的细微声学偏移都会改变听者感知到的身份，导致仅凭元数据训练的银行声纹验证会把"听上去不像本人"的克隆判为客户本人。此前语音域缺乏大规模感知标注：VoiceMorph仅21人，VCC系列最多约3万条相似度评分，且无同时覆盖真实/克隆/morph的感知基准。
- **主要指标**：- Task1：resemblyzer r=0.656（R²=0.430，达噪声上限61%）；监督组r=0.597~0.646，SSL组0.458~0.510，Whisper 0.226 - Task2：AUC最优resemblyzer 0.872、最弱Whisper 0.651；Platt校准后E
- **代码**：https://huggingface.co/datasets/sendfuze/vipbench | **Demo**：暂无

---
## [LiveFoley: Dynamic Real-Time Video-to-Audio Generation for Immersive Interactive Worlds](https://arxiv.org/abs/2611.05988)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-05
- **一句话贡献**：流式视频生成音频（V2A）是AR/VR与游戏沉浸交互的关键，但对齐与音质远落后离线模型。本文提出LiveFoley：Trailing Sliding Window免重训练将非因果Synchformer转为流式前端，Unified Varhop单模型支持三档延迟，History/Future-Warmup LocDiT加宽去噪窗口。0.08s预读下DeSync 0.48追平离线MMAudio-L（0
- **关键技术点**：前端存在预读-感受野两难，摧毁音画对齐（V-AURA 0.64s、SoundReactor的DeSync 1.03）；后端LocDiT逐patch孤立去噪，音质逊于离线双向扩散。实测感知阈值：动作音0.34s/语音0.49s/环境音0.85s，需按场景权衡延迟与算力。
- **主要指标**：- DeSync：LiveFoley-48k 0.48，追平离线MMAudio-L（0.47），优于最强流式WorldSonus（0.67，差0.19） - FDPANNs/FDPaSST：16k为9.56/92.48流式最优；PQ 6.26全场最高 - 主观评测：MOS-Q 3.23、MOS-A 
- **代码**：暂无 | **Demo**：https://dalision.github.io/livefoley-page/

---
## [VoxCanvas-41M: A Large-Scale Bilingual Dataset for Instruction-Based Speech Editing and Its Learning Dynamics](https://arxiv.org/abs/2611.08251)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-06
- **一句话贡献**：指令式语音编辑依赖大规模高质量配对数据，而现有开源资源仅 GigaEdit-L（约 2.1M 英文对/2.2k 小时）且受规则剪切拼接限制，缺少双语、多跨度、位置引用与副语言编辑。本文提出 VoxCanvas-41M：约 4100 万条中英各半的编辑对，覆盖单词级插入/删除/替换、2–6 处多跨度编辑、序号/时间/句边界位置引用，以及 39 类非语言事件（笑声、叹气、咳嗽）插删。基于该数据以 Lo
- **关键技术点**：infilling 类方法需推理时提供编辑转写与精确跨度，依赖外部 ASR 与强制对齐；指令式方法虽免对齐、可组合多类编辑，但其配对数据几乎全为闭源自采。真实录音难保证编辑区外韵律一致，规则拼接会引入边界断裂，合成配对又需精确定位与质检。
- **主要指标**：- SpeechEditBench 内容编辑 ACC：中文 93.66、英文 96.78、平均 95.22（AuK 基线 91.05，+4.17 点）；副语言 54.50 vs 53.25 - Ming-Freeform WER：Basic-ZH 4.40、Full-ZH 2.93、Basic-EN
- **代码**：https://github.com/ZhikangNiu/VoxCanvas | **Demo**：https://zhikangniu.github.io/voxcanvas/

---
## [M5-TTS: A Mini-Scale Multilingual and Multi-Dialect Text-to-Speech Language Model with Multi-Token Prediction](https://arxiv.org/abs/2611.10162)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-06
- **一句话贡献**：面向端侧语音交互，M5-TTS 用仅 50M 参数（不含 codec）的语言模型实现多语言+中国方言零样本音色克隆与 CPU 流式合成。架构为时序主干 Transformer 预测第 0 码本 + 局部 MTP 模块逐帧自回归生成第 1–15 码本（Qwen3-TTS 12.5Hz 16 码本 tokenizer），并采用 GRPO 后训练：说话人相似度与停顿奖励组内归一化加权，叠加 CER 引导
- **关键技术点**：现有 LM-based TTS（CosyVoice 2、Qwen3-TTS 等）模型规模与推理成本难以在 CPU 端侧做低延迟流式；轻量模型（MOSS-TTS-Nano 等）又难以兼顾多语言、方言覆盖与音色克隆质量。
- **主要指标**：- Seed-ZH CER：1.37%（MOSS-TTS-Nano 3.62%，相对降 62.2%）；Seed-EN WER：2.91%（vs 4.50%，相对降 35.3%） - Seed SIM：0.65/0.53 vs 0.64/0.50；Seed-Hard 上仍逊于 MOSS（CER 17.
- **代码**：https://github.com/ASLP-lab/M5-TTS | **Demo**：https://aslp-lab.github.io/M5-TTS-Demo-Page

---
## [Guidance at Pure Noise Erodes Speaker Similarity in Few-Step Token-Conditioned Flow-Matching TTS](https://arxiv.org/abs/2611.11179)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-08
- **一句话贡献**：零样本 TTS 的 flow-matching 解码器在生产中常被压到 2–4 步 Euler，此时 WER 不变但说话人相似度（SIM）掉 1–6 分。本文证明损失主要来自首步 CFG：纯噪声点网络只能输出条件均值，制导演化使全部轨迹平移同一矢量，步长越长损失越大，后续步骤无法消除。据此提出免训练的 FSU（首步不去guidance）与 FSU-Mid（中点步），仅 3 次网络评估即在 Cosy
- **关键技术点**：蒸馏/少步解码器普遍报告 SIM 下降但无文献解释成因；图像域 guidance 调度工作均在 5–250 步规模、以模式丢失/范数增长解释，未隔离单步作用，也不涉及语音。
- **主要指标**：- FSU-Mid（NFE 3）：CosyVoice 2 SIM 74.87/81.27（两步官方 68.86/76.63，teacher 74.70/80.93），恢复 103%/108%；GLM-TTS 全 null 分支恢复 145%/135% - 8 个已发表规则平均恢复率对比：FSU-Mi
- **代码**：https://github.com/16jhlee/FSU | **Demo**：暂无

---
## [Emilia2: A Large-Scale Dataset for Controllable Long-Form Speech Generation](https://arxiv.org/abs/2611.13614)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-10
- **一句话贡献**：开源语音语料多为数十秒短切片，长文本基准最多 2 说话人且缺每说话人参考音频，导致长时程、可控 TTS 缺乏训练与评测基础。本文用 Emilia2-Pipe 从 in-the-wild 音频构建 229K 小时、41 语言数据集，统一短句、单人长语音、多人对话三视图（>5 分钟样本占长语音时长 50.0%、对话 66.8%），并附 477 万条自然语言指令与 93.3 万条非言语（NV）标签，同时
- **关键技术点**：零-shot TTS 拼接短片段生成长语音有音色漂移、停顿不自然、韵律断裂问题；现有长语音模型（HALL-E、MOSS-TTSD 等）缺大规模含表现力标注的长时训练语料，公开长时基准又在说话人数与参考音频覆盖上不足。
- **主要指标**：- TTSD-Eval：NAR 中文 CER 5.27%、英文 WER 9.93%，低于最强基线 8B MOSS-TTSD（6.08%/11.09%）约 0.8/1.2 点，ACC 95.30/94.89 几乎持平（MOSS 95.36/95.00） - InstructTTSEval：AR 均值 
- **代码**：暂无 | **Demo**：https://charlesnii.github.io/Emilia2-demo/

---
## [Rethinking Post-Training for Expressive Zero-Shot Text-to-Speech](https://arxiv.org/abs/2611.19787)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-15
- **一句话贡献**：本文提出"文本自适应韵律合成"问题：零样本声音克隆中，参考音频应只提供"谁在说"的音色证据，而"怎么说"应由目标文本决定，但现有克隆模型会过度模仿参考的单调风格导致平淡出声。作者在不改架构、不加显式风格控制的条件下，用三阶段后训练把 Qwen3-TTS（1.7B、12Hz codec token）从"参考条件模仿"改造为"文本条件表达"：DPO 冷启动表达对齐、GSPO 多目标强化（韵律表现力+声
- **关键技术点**：零样本 TTS 的核心卖点是复刻参考说话人，但参考的表现力天花板直接锁死合成质量；现有可控方法需显式情感/风格标签或接口，与"只给文本和参考"的克隆范式冲突。如何靠后训练而非重训架构获得文本自适应表达能力，以及各后训练范式贡献几何，此前缺乏系统研究。
- **主要指标**：- Emotion 总分：18.5 → 81.2（Out-Set 4.9 → 72.4） - Paralinguistics 总分：38.4 → 73.9 - 客观：EN WER 1.23→1.55、UTMOS 3.35→3.36（基本持平），表达力提升不牺牲可懂度 - 主观：NMOS 4.00、P
- **代码**：暂无 | **Demo**：https://hujingbin1.github.io/TTS-Post-Train/

---
## [Joint Language Modeling for In-the-Wild Speech-Scene Generation with Distinct Token Representations](https://arxiv.org/abs/2611.25503)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-20
- **一句话贡献**：论文针对语音-场景生成中"语音与环境声被压进单一混合表征、且训练依赖独立源仿真混叠"两大痛点，提出基于 LLM 的联合语言建模框架：用源感知神经音频编解码器从混合音频直接抽取时间对齐的语音流与环境流双 token 序列，由预训练 Qwen3-0.6B 以交错自回归方式联合生成两路 token，并支持在无隔离音源的真实录音上微调。在 AC-filtered AudioCaps 评测集上，模型 Mix
- **关键技术点**：现有语音-场景生成（VoiceLDM、ImmersiveTTS、VoiceDiT 等）多基于文本到音频扩散模型，将语音与环境声建模为单一混合潜变量，两路异质信号互相干扰；而按独立录音相加构造的仿真场景又缺失真实声景中共享混响与录音条件的语音-环境依赖，难以直接利用野外数据训练。
- **主要指标**：- Mix WER：6.43%（仿真预训练，ImmersiveTTS 7.91%、VoiceLDM-M 8.44%） - 真实适配后：CLAP 0.293、FAD 3.71（CFG 1/5），对比预训练 CLAP 0.255/FAD 4.76，基线最好 CLAP 仅 0.247 - MOS-SN /
- **代码**：暂无 | **Demo**：暂无

---
## [Tenlai-TTS 2.0: Continuous-Representation LLM-Based TTS System with End-to-End Training](https://arxiv.org/abs/2611.29226)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-24
- **一句话贡献**：连续表征可规避离散词元TTS的量化信息损失，但现有方法先单独学习隐空间再在LLM训练前冻结，难以兼顾高保真重建与自回归可预测性。腾讯元宝提出Tenlai-TTS 2.0：能量归一化加固定方差噪声的容量控制高斯瓶颈，将编码器、LLM+AR-DiT头、流匹配解码器与多任务识别模型端到端联合训练，并以可微重建/识别反馈优化隐变量预测，再经DiffusionNFT强化学习。最终模型在Seed-TTS-ev
- **关键技术点**：主流配方先用VAE学表征并在LLM训练前冻结，LLM无法影响表征的语义-声学平衡，回归/扩散损失不区分解码后改变字词或说话人与几乎无感的预测误差，且误差在长序列生成中累积。
- **主要指标**：- test-zh：CER 0.77%、SIM 0.811；test-en：WER 1.08%、SIM 0.766（18系统最低WER、最高中文SIM）；test-hard CER 6.29% - 反馈阶段消融：zh CER 0.82%→0.74%、en WER 1.32%→1.27%、hard 8
- **代码**：暂无 | **Demo**：https://tenlai-tts.github.io/Tenlai-TTS-2.0/

---
## [SpeechSplice: Pronunciation Control in Encoder-Decoder LLM-based TTS by Replacing Encoder Hidden States](https://arxiv.org/abs/2611.30927)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-24
- **一句话贡献**：LLM-TTS把文本前端并入端到端序列模型，失去了G2P词典逐条修正发音的接口，常读错专有名词、同形异音词与数字。本文提出免训练的SpeechSplice：用同一冻结编码器分别编码原句与目标读音句，把实体token段的编码器隐状态直接拼回原序列，零权重改动即可推理时局部纠音。在10个系统、17个模型-语言条件上母语听者判定目标读音达98.6%-100.0%，MOS与原始合成无显著差异；并发现仅当解
- **关键技术点**：VALL-E、CosyVoice2等单序列LLM-TTS取消了可编辑的G2P接口；已有补救（参考音频纠音、语音编辑、LoRA微调、权重编辑）或需目标词录音与优化，或离线进行且被报告引发音质退化乃至语音崩塌。
- **主要指标**：- 听者选择注入版达目标读音：EN 99.4%、JA 98.6%、ZH 100.0%；日语基准45处基线误读全部纠正 - MOS：三语言均与基线无显著差异（p=0.45/0.74/0.96） - 关键对比：英语96.33% vs VoiceCraft 90.00%（+6.33）、EdiTTS 86.
- **代码**：https://github.com/Kuri-san-jp/speechsplice | **Demo**：https://kuri-san-jp.github.io/speechsplice/

---
## [Synthetic Twins: Closing the Gap Between TTS Test Sets and Real Recordings in Turkish ASR Evaluation](https://arxiv.org/abs/2611.30694)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-24
- **一句话贡献**：现成TTS引擎合成的ASR测试集信息价值很低，但既有研究只证明差距存在、未分解来源。本文为507条土耳其语Common Voice录音构建"合成孪生"阶梯R0-R4，逐级叠加说话人音高、克隆、真实录音通道与语速四个因子，并用预测驱动推断把保真度折算为等效真实录音条数。跨三引擎与6/19识别器面板，说话人克隆显著提升句级难度一致性（Spearman ρ .41→.55），最佳孪生体价值相当于70至1
- **关键技术点**：已有工作确认合成语音与真实语音存在评测鸿沟——合成品触发21%至34%不存在的失败，但既没有分解缺口成因，也没有回答"合成测试集到底抵多少条真实录音"这一实操问题。
- **主要指标**：- 句级难度一致性ρ：Chatterbox .41→.55、VoxCPM2 .50→.62（克隆vs现成音色） - 合成集价值：最佳孪生122条（6识别器）/70条（19识别器）vs现成音色9-10条；真实录音上限251/309条 - 误差水平：通道使|Δ|从5.8点缩小到1.9点 - MUSAN+
- **代码**：https://huggingface.co/datasets/yagmurtuncer/turkasr-bench-twins | **Demo**：暂无

---
## [TigerTTS: Draft-Guided Multi-Frame Parallel Speech-Token Language Model for Fast and Robust Text-to-Speech](https://arxiv.org/abs/2611.34241)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-26
- **一句话贡献**：针对自回归语音token语言模型TTS延迟随序列增长、缺显式对齐致丢字重复、离散codebook限制保真度三大瓶颈，提出TigerTTS：轻量NAR模型显式对齐全句draft，0.15B紧凑AR LLM逐帧精修，每步并行预测3帧×4组共12 token。RTX 4090上CUDA-Graph解码RTF 0.05（约20倍实时），比VoxCPM2快5倍、CosyVoice 2快16倍；SEED上CE
- **关键技术点**：NAR声学模型快但L1/L2回归只恢复条件均值致过平滑；token LM建模好一对多映射却逐token慢，长句、罕见词、数字串因无对齐而丢词、重复、提前停或跑过末尾。需同时拿到速度与对齐鲁棒性。
- **主要指标**：- SEED：test-zh CER 1.09（CosyVoice2 1.45）、test-en WER 1.67（2.57） - LibriSpeech test-clean：WER 2.22、N-MOS 4.36、SIM 0.820（CosyVoice2为2.47/3.96/0.745） - R
- **代码**：暂无 | **Demo**：暂无

---
## [Quantifying and Bridging the Spoken–Written Vocabulary Gap in Japanese TTS with Large-Scale Ruby-Guided Speech Synthesis](https://arxiv.org/abs/2611.37197)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-30
- **一句话贡献**：日语TTS从转录语音中学发音，但阅读书面文本时所需的汉字词汇大量在口语语料中从未出现，导致系统性误读。本文先在247k小时播客文本与190.6B token书面文本上量化这一口语-书面词汇鸿沟，再以"ruby引导的教师模型+声学验证"流水线构建139k小时的HTR数据集（5900万条验证合成语音、覆盖126k个难读词-读音对），训练仅接受纯文本的学生模型。在自建SpeechFreq-Yomi基准（
- **关键技术点**：TTS发音能力受限于语音-文本对分布，而书面语汉字词在口语中严重欠采样：等规模下书面文本不同汉字词约为播客的1.9倍，51.1%的高频书面汉字词在播客中完全缺席，68.8%出现不足十次，且播客数据加倍仅新增12%词表，说明单纯扩大真实语音数据无法弥合该缺口。
- **主要指标**：- SpeechFreq-Yomi总体准确率：基座82.6%→播客微调86.8%→+HTR 95.6% - 目标句准确率：52.9%→92.3%（+39.4分）；未见词50.0%→88.7%，追平ruby教师（89.3%） - 与商业基线对比（目标句）：优于Sarashina2.2-TTS（72.9
- **代码**：暂无 | **Demo**：暂无

---
## [Codec training with implicit bandwidth extension for high fidelity speech synthesis](https://arxiv.org/abs/2611.36094)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-30
- **一句话贡献**：高保真TTS长期面临两难：codec在低采样率训练则输出带宽不足，加独立带宽扩展（BWE）后处理则链路冗余且未联合优化。本文基于X-Codec提出隐式BWE训练：编码器以16kHz或8kHz低采样率语音输入量化，声学解码器直接输出48kHz波形，解码器在上采样路径中自行学会补全高频，无需任何额外损失或推理组件。两阶段方案主观自然度58.4，远超48kHz原生codec的42.9；LSD 1.69与
- **关键技术点**：语音codec通常在16/24kHz低保真数据上训练；直接改用48kHz训练需同时学会既可重建又可被下游LM预测的编码，难度显著增大。外挂经典频谱折叠或扩散式BWE模块则引入推理复杂度，且与codec各自独立训练、并非互益。
- **主要指标**：- 分析合成LSD（16→48kHz，8kHz截断）：proposed直接训练1.69（高频带1.86），优于AP-BWE 1.72、持平UDM+ 1.68；主观自然度两阶段58.41，接近带后处理的UDM+ 59.11。 - 关键对比：48kHz原生X-Codec的LSD最优（1.53）但主观仅4
- **代码**：暂无 | **Demo**：暂无

---
## [UTMOST: A Multi-Task Model for Assessing Emotional Speech Synthesis](https://arxiv.org/abs/2612.00824)

- **方向**：语音大模型（情感 TTS 评估） | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-02
- **一句话贡献**：情感 TTS 的主观评估需要同时刻画音质、情绪相似度与情绪感知，而现有 MOS 预测器多为单任务、难建模听者差异。本文提出 UTMOST，将 qMOS、eMOS、价-激-支配（VAD）与感知情绪类别共六项任务统一到单模型，骨干为微调 WavLM-Large 加 BiLSTM 共享表征，并引入听者嵌入码本。它由作者夺冠 VoiceMOS Challenge 2026 Track 2 的多模型系统 T
- **关键技术点**：情感 TTS 评估须同时预测质量与情绪相似度并对齐大量个体听者的评分；官方基线与 Gemini 大模型评委的 eMOS SRCC 仅 0.347，而多模型夺冠系统部署开销大。
- **主要指标**：- 评测集句级 SRCC：qMOS 0.783、eMOS 0.752、VAL 0.735、ARO 0.774、DOM 0.696，与多模型 T02（0.785/0.758）几乎持平 - 对比官方基线：qMOS +0.174、eMOS +0.405、VAL +0.375（基线 0.609/0.347/
- **代码**：https://github.com/sarulab-speech/UTMOST | **Demo**：暂无

---
## [VoXtream3: Efficient Streaming Multilingual TTS](https://arxiv.org/abs/2612.07804)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-07
- **一句话贡献**：VoXtream3是一个仅0.47B参数的80语言零样本流式TTS，针对现有多语言语音克隆模型依赖数B参数与数百万小时数据、且难以同时做到文本与音频全流式的问题。其核心是混合头（3步自回归+1步MoG生成Mimi全部32个码本）与IPA分解式音素词表（157词根+17声调+16发音符号），仅用103.3k小时训练。结果：英文test-en WER 1.52%，FLEURS 72语言平均CER 3.
- **关键技术点**：开源多语言零样本TTS要么规模与数据需求巨大（Fish Audio S2为4.6B/10M+小时），要么流式不完整（CosyVoice3仅9语言，OmniVoice非自回归、需完整文本），难以同时满足交互应用对增量文本输入与毫秒级首包延迟的要求。
- **主要指标**：- 英文：test-en WER 1.52%为全场最低（SIM 0.718），难例hard-en 5.84%亦最低；中文test-zh CER 1.52%。 - 多语言：MiniMax平均2.97%；CV3-Eval平均4.49%，与十倍规模的Fish Audio S2持平；跨语言平均5.42%，不
- **代码**：https://github.com/herimor/voxtream | **Demo**：暂无

---
## [Easy to Reconstruct, Hard to Generate: Measuring the Writability of Speech Generation Targets](https://arxiv.org/abs/2612.14317)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：论文指出现有语音生成目标的选择准则存在盲区：重建保真度高的表征未必是生成器容易"书写"的目标。作者提出"可写性"（writability）度量 Δ_R = e_R − c_R，即固定预算的 talker 生成误差与该表征自身重建参考 CER 之差，用同一个约 350M 参数的自回归 talker 和统一渲染器横向比较十种目标表征。结果显示重建参考均在 0.2–0.5 CER 内，但可写性差距悬殊：
- **关键技术点**：TTS/语音对话系统长期以重建质量（codec 或 tokenizer 的 round-trip 保真）选择生成目标，但生成误差同时混杂了渲染器质量与生成难度两个因素，无法回答"哪种表征对语言模型友好"。codec token 重建极佳却生成崩坏的矛盾缺乏受控度量与系统解释。
- **主要指标**：（Writability 阶梯，zh+en 平均 CER %）： - 最可写：u 回归 +0.44、Qwen2-Audio +0.38、Kimi-Audio +0.75；codec token +2.85、S3 token +1.92、Whisper +2.22 - 消融：codec 连续隐层差距降
- **代码**：暂无（权重以非商业研究许可发布，无公开仓库链接） | **Demo**：暂无

---
## [LongCat-AudioDiT2: Unified Post-Training for Autoregressive and Non-Autoregressive Diffusion TTS](https://arxiv.org/abs/2612.16022)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-10
- **一句话贡献**：美团发布 LongCat-AudioDiT2：面向扩散 TTS 的全无监督统一后训练框架，首次把强化学习（diffusionNFT）与少步蒸馏（D-DMD）融合为同一配方，同时适配 NAR 与 block-wise AR 两类骨干，并用 Self-Forcing 消除 AR 曝光偏差、时长奖励抑制 reward hacking。Seed 基准上 3.5B NAR 两步学生 ZH CER 1.29%
- **关键技术点**：扩散 TTS 后训练中 RL 与少步蒸馏长期被割裂研究，缺乏统一范式；block-wise AR 扩散的后训练尤其未被探索，直接套用 DMD 会加剧曝光偏差，且 AR 动态预测时长易诱发"拖长音频骗过 ASR"的 reward hacking。
- **主要指标**：- Seed-ZH CER：NAR-3.5B-NFT teacher 1.08%（SIM 0.822），2 步蒸馏学生 1.29%（SIM 0.793） - Seed-ZH-Hard CER：学生 4.72%，较最强基线 CosyVoice3.5（5.71%）低 0.99pp；EN WER 1.31
- **代码**：https://github.com/meituan-longcat/LongCat-AudioDiT2 | **Demo**：暂无

---
## [Hojo-TTS-Light V2 Technical Report](https://arxiv.org/abs/2612.20795)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-15
- **一句话贡献**：本文提出 Hojo-TTS-Light V2，一个基于自回归扩散建模（ARDM）的轻量流式零样本音色克隆 TTS 系统，针对离散语音 token 量化丢失声学细节、连续特征自回归易受曝光偏差与累积漂移影响的问题。模型以冻结 Audio-VAE 将 24kHz 音频编码为 12.5Hz、64 维连续 latent，由 80M 参数的 Qwen3 剪枝主干自回归建模，经 DiT 流匹配头生成 late
- **关键技术点**：离散 token 类 AR TTS（CosyVoice、IndexTTS）依赖 RVQ/FSQ 量化，训练复杂或码本容量受限，且离散采样阻断梯度，使 LLM 与声码器只能割裂优化；现有连续特征方法虽免量化，却受曝光偏差与表征漂移制约，在轻量模型上稳定性尤难保证。
- **主要指标**：- Seed-ZH CER 1.19%、Seed-EN WER 1.85%、LS-PC WER 1.96%、Seed-Hard CER 14.67%，克隆类全集最优（PocketTTS EN 1.86%、CuteTTS EN 2.36%） - SIM：Seed-ZH 0.754、Seed-EN 0.
- **代码**：https://github.com/HojoAI/Hojo-TTS-Light-V2 | **Demo**：暂无

---
## [AFTER: Intrinsic Alignment Feedback for Robust and Alignment-Aware Text-to-Speech](https://arxiv.org/abs/2612.21839)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-15
- **一句话贡献**：针对自回归TTS在全双工对话中的两大痛点——难文本/长文本下漏字、重复、提前终止，以及打断时系统不知已说到何处——本文提出AFTER框架：完全冻结预训练模型，为每个注意力头拟合三分量高斯混合隐马尔可夫模型（GMM-HMM），在线提取内在对齐反馈。ACI²用推断文本位置生成软掩码引导解码，轻量校准器复用同一状态映射物理时间戳。四个AR-TTS家族上，困难输入识别错误相对raw解码最多降25.7%（英
- **关键技术点**：ELLA-V、RALL-E等对齐监督训练需外部音素对齐且重训成本高，大规模TTS系统很少采用；ACI/LACI的硬注意力窗会抑制窗口外有用注意力，LACI回滚修复还需缓冲音频、损害流式低延迟；外部强制对齐器要求完整语音、额外部署开销，均无法兼顾鲁棒性与进度跟踪。
- **主要指标**：- 英文hard WER：VoxCPM2 9.56%→7.10%，Qwen3-TTS-1.7B 7.93%→6.87%（相对raw最高降25.7%） - 中文hard CER：VoxCPM2 6.58%→3.60%，CosyVoice3-RL 3.73%→2.69%（相对降最高45.2%）；普通集与
- **代码**：https://x-lance.github.io/AFTER/ | **Demo**：https://x-lance.github.io/AFTER/

---
## [SpeechScript: Text-to-Speech as Program Generation](https://arxiv.org/abs/2612.42632)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-26
- **一句话贡献**：本文提出 SpeechScript，将 TTS 重构为"程序生成"问题：让纯文本 LLM 不预测频谱或 codec token，而是输出人类可读、可执行的声学控制程序，再由可微源-滤波器渲染器合成波形。系统以 0.8B 文本 LLM 生成包含音素序列、时长-音高计划、声源电平与共振峰轨迹的结构化程序，配合约 1M 参数的 Klatt 式渲染器在 22.05kHz 合成。在 LJSpeech 上 W
- **关键技术点**：主流语音 LLM 依赖频谱或离散 codec token 作中间表征，可解释性与可控性差、编辑需重跑模型；作者探索"预测与计算解耦"：语言模型只负责预测高层声学意图，物理可解释的合成量由确定性渲染器计算。
- **主要指标**：- WER：1.34%（录音参考 1.59%）；SIM-o：0.810；UTMOS：4.47 - 关键对比：比最强基线 F5-TTS（WER 2.47%、UTMOS 4.16）WER 低 1.13 个百分点，UTMOS 高 0.31；比 VoiceCraft（WER 5.22%）低 3.88 个百分
- **代码**：暂无 | **Demo**：https://zhishengzheng.com/speechscript

---
## [PACT-TTS: Learning to Coordinate Parallel Decisions for One-Pass Speech Synthesis](https://arxiv.org/abs/2612.43749)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-27
- **一句话贡献**：一次性（one-pass）非自回归语音合成需在单次前向中协调数千个声学 token 的并行决策，但文本只规定词序不规定时序，且大规模并行预测使信用分配极为困难。PACT-TTS 基于 OmniVoice 的 Qwen3-0.6B 骨干，提出词对齐并行生成、经验证的局部蒸馏与多步到单步自蒸馏三项机制，让模型学会协调并行决策。最终系统在 19 个对比系统中延迟最低：单次前向合成 4-5 分钟语音不到 
- **关键技术点**：25fps、8 码本的 codec 下 10 秒语音需同时预测 2000 个 token；自回归模型靠历史 token 追踪进度、迭代模型多轮修订，长文本延迟都很大。并行生成时时序、音高、重音差异使大量 token 偏离参考录音，难判断哪个决策出错，信用分配是核心瓶颈。
- **主要指标**：- WER：1.47%（Seed 1.16 / Libri-S 1.93 / Libri-L 1.32 / Gutenberg 1.45） - NISQA：4.28（四基准 4.24-4.31） - 短句延迟：46.2ms；长文 0.63s，为 19 系统最低 - 关键对比：比 32 步 OmniV
- **代码**：暂无 | **Demo**：暂无

---
## [LongSpeak: Mitigating Error Accumulation in Continuous Autoregressive Models for Long-Form TTS](https://arxiv.org/abs/2612.42061)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-29
- **一句话贡献**：针对连续自回归 TTS（如 DiTAR 类架构）在长文本朗读中出现的"文字超前于语音"错位与自条件导致的音色漂移两类误差累积问题，本文提出 LongSpeak：以自适应交错（Adaptive Interleaving）让模型按自身节奏主动请求下一段文本，并用以真实续读为监督目标的在线策略续读训练（On-Policy Continuation Training）对齐训练与推理分布。在自建 Long-
- **关键技术点**：连续 AR TTS 依赖 LM 状态携带近期声学 patch 与文本进行自回归生成，长文本下出现漏读/错读与渐进式音色漂移两种退化。固定文本-语音调度无法响应停顿导致的节奏偏移，且训练只见真实语音历史、推理却以自生成历史为条件，造成分布失配放大误差。
- **主要指标**：- CER：LongSpeak 7.29%，VoxCPM2 7.57%，dots.tts-soar 58.35%，固定 2:1 交错 53.24% - 平均 SIM：0.7474（VoxCPM2 为 0.6219）；SIM Drop：0.0513（VoxCPM2 为 0.2413，缩小 79%） -
- **代码**：暂无 | **Demo**：https://glue-yqlu.github.io/LongSpeakDemo/

---
## [TideSVC: Disentangled Bilingual Singing Voice Conversion with Pitch-Aware Interaction and Unified Streaming](https://arxiv.org/abs/2612.45736)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-12-30
- **一句话贡献**：针对双语歌声转换中语音内容、旋律与歌手身份解耦不彻底导致的音色泄漏与跨音区旋律断裂问题，提出TideSVC：以59.98M参数mel谱条件扩散生成器为核心的中英双语单权重模型，统一支持离线与有界上下文流式推理。其通过仅保留内容码本的源接口、相对音高感知邻域交互与参考相对对齐加权重融合三项设计，在128条双语测试集上取得SECS 0.868、F0 RMSE 1.77Hz、RPA25 96.4%，全面
- **关键技术点**：双语SVC需在长音、大幅移调等极端人声韵律下同时解耦内容、旋律与音色。现有语义主导框架在逐帧F0条件下难以维持精细音高轨迹；聚合codec全部量化流会掩盖残差码本仍携带强源歌手身份的失效模式，造成约2秒局部音色泄漏；而跨音区连续性又依赖全句上下文，与流式所需的有界窗口相冲突。
- **主要指标**：- SECS：0.868（HQ-SVC 0.824、Seed-VC 0.852） - F0 RMSE：1.77Hz（HQ-SVC 2.68Hz、Vevo2 17.30Hz）；RPA25/RPA50：96.4%/98.5%；PER：3.43% - 跨音区音色泄漏率：26.38%（HQ-SVC 47.6
- **代码**：https://github.com/ABLingss/TideSvc | **Demo**：https://ablingss.github.io/TideSvc-Demo/

---
## [Staged Depth-Pruning Distillation of a Flow-Matching Text-to-Speech Teacher: A Compact Hindi Speech Synthesizer](https://arxiv.org/abs/2607.18662)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-19
- **一句话贡献**：本文提出一种实用的深度剪枝蒸馏配方，从大型flow-matching TTS teacher（IndicF5，337M参数）蒸馏出小型Hindi TTS模型。在严重数据预算（约17.6小时）约束下，通过逐阶段深度剪枝（22→16→12→8→6 blocks）实现。
- **关键技术点**：Teacher为flow-matching DiT（dim=1024, depth=22, heads=16），学生保留宽度不变仅剪枝深度。使用Vocos声码器。
- **主要指标**：- 190M参数学生在unseen句子达到WER 0.00 - FLEURS 50句benchmark：UTMOS 3.65 vs teacher 3.79（96%保留） - SI-SDR提升，RTF 3.13（MPS） - 102M参数出现明显capacity cliff
- **代码**：暂无 | **Demo**：https://huggingface.co/spaces/5ivatej/hindi-tts-190M

---
## [CS-ETS: Chaos-Inspired Samba-Based EMG-To-Speech Synthesis with Nonlinear Chaotic Losses](https://arxiv.org/abs/2607.18629)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-07-21
- **一句话贡献**：CS-ETS首次将混沌理论引入EMG-to-Speech合成，提出基于Samba的encoder结合两个混沌启发损失函数：Lyapunov Exponent Regularization（LER）和Multi-Scale Detrended Fluctuation Analysis（MSDFA）。
- **关键技术点**：修改版Samba架构（Mamba-SWA-MLP），Convolutional Feature Extraction (CFE) block，4层encoder，HiFi-GAN vocoder。
- **主要指标**：- 参数减少40.79%（32M vs 54.1M） - FLOPs减少13.33% - LSD: 1.07 vs 2.25 baseline（2.1x提升） - STOI: 0.61 vs 0.13（4.7x提升） - SI-SDR: -33.41 vs -41.96（1.25x提升） - MOS
- **代码**：暂无 | **Demo**：暂无

---
## [PromptTTSD: Controllable Text to Spoken Dialogue Synthesis with Open-Ended Text Descriptions](https://arxiv.org/abs/2611.27601)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：8/10 | **日期**：2026-11-20
- **一句话贡献**：针对现有对话语音合成缺乏细粒度风格控制、且prompt-TTS数据受预定义标签集封闭约束的问题，本文提出从多人配音有声书自动构造"语音-文本-开放式描述"三元组的可扩展流水线，发布中文8383小时、英文120小时、79%句对带描述的多说话人对话语料PromptDialog。基于SoulX-Podcast（Qwen3-1.7B骨干）以prompt感知微调得到开源对话合成模型PromptTTSD，句级
- **关键技术点**：对话中说话风格随语境动态变化，现有对话合成系统仅支持标签级控制；已有表达性数据集普遍"外部工具/人工打标签→LLM口头化"，无法覆盖表情、肢体动作、复合情绪、说话人特殊状态等工具难以标注的开放式风格，且缺少真实多人对话语音与叙述上下文的配对资源。
- **主要指标**：- 对齐质量：句匹配率94.13%、词匹配率94.38%，对LibriHeavy分别+22.74pt、+5.26pt - 说话人归因错误率：LLM 0.29–0.50%，对比pyannoteAI日志器8.70% - 风格控制：PromptTTSD Q-MOS 4.52±0.63、UTMOS 3.43
- **代码**：https://github.com/bigai-ai/PromptTTSD | **Demo**：https://huggingface.co/spaces/alphappp/PromptDialog-demo

---
## [UtterTune: LoRA-Based Target-Language Pronunciation Edit and Control in Multilingual Text-to-Speech](https://arxiv.org/abs/2508.09767)

- **方向**：语音前端 | **子方向**：TTS | **评分**：7/10 | **日期**：2025-08-13
- **一句话贡献**：本文提出UtterTune，一种基于大语言模型的轻量级多语言TTS系统目标语言发音控制方法。提高目标语言发音控制能力同时保持其他语言性能。LLM架构使TTS模型达到显著自然度，但准确建模字素到音素映射和韵律仍具挑战，尤其是当模型省略显式G2P模块直接处理最小编码文本时。UtterTune利用低秩适配在音素级别实现日语发音和音调重音控制，同时在零样本设置下保持自然度和说话人相似度。
- **关键技术点**：基于LLM的多语言TTS + LoRA发音控制适配器
- **主要指标**：客观和主观评估确认有效性。
- **代码**：暂无 | **Demo**：暂无

---
## [FNH-TTS: Mixture-of-Experts Duration Modeling for Robust Neural Speech Synthesis](https://arxiv.org/abs/2508.12001)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2025-08-16
- **一句话贡献**：针对NAR-TTS中音素时长预测不准确、难以刻画说话人个性化韵律，以及复杂韵律导致声码器合成谱不和谐的问题，提出FNH-TTS。核心是将MoE首次引入时长预测器（MoE-DP），并用VOCOS声码器配合CoMBD与SBD双判别器应对高复杂度韵律。在LJSpeech/VCTK上MOS达4.48/4.63，Libri460韵律预测准确率67.07%，CPU/GPU RTF较HiFiGAN快约7.6/1
- **关键技术点**：NAR依赖显式Duration Predictor对齐序列，现有DP无法捕捉上下文相关及说话人特有的时长变化，且MAS等对齐标签并非真值；同时实验发现韵律信息越多样，HiFiGAN在频谱上产生的"不和谐成分"越严重，成为合成质量瓶颈。
- **主要指标**：- MOS：LJSpeech 4.48、VCTK 4.63（VITS原版4.26/4.34、F5-TTS 3.87/4.49） - 韵律准确率（Libri460）：67.07%（F5-TTS仅11.17%） - RTF：CPU 0.046、GPU 0.0046（HiFiGAN为0.352/0.007
- **代码**：暂无 | **Demo**：暂无

---
## [CoSTA: Cognitive-State-Conditioned TTS Data Augmentation Using ASR Transcripts for Alzheimer's Disease Detection](https://arxiv.org/abs/2606.06170)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-06-04
- **一句话贡献**：CoSTA提出一种基于TTS的数据增强框架用于阿尔茨海默病(AD)检测。通过构建Cognitive-State-Conditioned (CS-Cond) TTS模型，合成为AD和健康对照特征的语音。使用CosyVoice2和F5-TTS进行适配，并研究文本来源(MT vs ASR转录本)对TTS增强的影响。在ADReSS数据集上，CoSTA相比基线获得4.16%提升，达到85.83%的音频单独准
- **关键技术点**：基于CosyVoice2和F5-TTS构建Cognitive-State-Conditional TTS模型。转录本池包括人工转录(MT)和36个ASR自动转录。
- **主要指标**：音频单独准确率85.83%，相比基线提升4.16%，优于先前方法。
- **代码**：暂无 | **Demo**：暂无

---
## [Precise Video-to-Audio Generation with Cross-Modal Alignment in Latent Space](https://arxiv.org/abs/2607.07985)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-07-09
- **一句话贡献**：视频到音频（V2A）生成旨在为无声视频合成语义一致且时间同步的逼真音频。现有方法依赖多阶段训练导致高计算成本和长推理时间，或将视觉输入转换为文本牺牲细粒度时间线索。提出Flowley，一种端到端单阶段训练架构，结合视觉特征和文本提示生成声轨。核心创新是Progressive Soft-masked Cross-Attention，将视听同步直接嵌入注意力机制且零额外计算成本。此外提出SoundCa
- **关键技术点**：端到单阶段V2A模型，Progressive Soft-masked Cross-Attention机制嵌入视听同步。
- **主要指标**：VGGSound上多指标SOTA，零样本设置下超越最强闭源方法音频质量。
- **代码**：暂无 | **Demo**：暂无

---
## [Data Augmentation for L2 English Speaking Assessment using TTS](https://arxiv.org/abs/2607.10790)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-07-12
- **一句话贡献**：本文探索使用TTS和语音克隆为二语（L2）英语口语评估生成合成训练数据。自动口语评估依赖大规模标注数据，但相比书面语料库严重不足。研究发现书面文本与口语存在结构差异，直接使用书面文本生成会导致严重不匹配。提出使用LLM将书面回答转换为口语风格转录（speechification），并探索不同说话人-文本配对策略。
- **关键技术点**：基于TTS/语音克隆的合成数据生成框架，结合LLM进行speechification。
- **主要指标**：Speechification显著缩小书面与口语差距，按熟练度匹配的合成语音评分性能最佳。
- **代码**：暂无 | **Demo**：暂无

---
## [AutoSIFT: Automatic Style Sifting for Controllable Speech Generation with Arbitrary Style Infilling](https://arxiv.org/abs/2607.12706)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-07-14
- **一句话贡献**：最先进的文本到语音（TTS）模型实现了令人印象深刻的自然度和表现力，但细粒度、解耦的风格控制仍然具有挑战性。在电影配音、游戏语音表演和视频内容生成等专业场景中，用户通常需要修改特定风格类别（如情感、年龄或性别），同时保留其他所有内容。
- **关键技术点**：AutoSIFT将说话风格分解为可文本描述的已知类别和捕获非语言韵律和说话人特定细微差别的未知残差风格。
- **主要指标**：在细粒度风格控制、自然度和表现力上取得显著改善，支持任意风格组合的灵活控制。
- **代码**：暂无 | **Demo**：暂无

---
## [Efficient Text-to-Audio Generation via Pruning](https://arxiv.org/abs/2607.13330)

- **方向**：语音前端 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-07-14
- **一句话贡献**：基于扩散的文本到音频生成模型如AudioLDM可实现高感知质量和强语义一致性，但实际部署面临高计算成本问题。本研究探索剪枝用于高效文本到音频生成，分析不同剪枝策略对模型性能和效率的影响。
- **关键技术点**：基于AudioLDM的扩散模型，采用结构化剪枝减少计算量。
- **主要指标**：在压缩模型大小的同时保持生成质量，实现效率提升。
- **代码**：暂无 | **Demo**：暂无

---
## [StellarTTS: Sparse Temporal Embedding for Low-Latency and Robust Speech Synthesis](https://arxiv.org/abs/2607.19859)

- **方向**：语音前端 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-07-22
- **一句话贡献**：本文介绍StellarTTS，一种基于稀疏时间嵌入策略的新型移动端优化非自回归TTS框架。延迟、鲁棒性和韵律之间的权衡是TTS系统的关键挑战。自回归模型虽保真度高但慢且易出错；非自回归模型虽快但通常牺牲韵律自然性。StellarTTS支持对音素持续时间、发音和韵律的细粒度控制。83M参数的轻量级掩码生成式Transformer在稀疏时间嵌入条件下达到0.08的实时因子。
- **关键技术点**：83M参数轻量级掩码生成式Transformer，稀疏时间嵌入策略。
- **主要指标**：RTF=0.08，更低延迟和更强鲁棒性，音频质量、韵律自然度和说话人相似度保持竞争性能。
- **代码**：暂无 | **Demo**：暂无

---
## [AudioNoisePrints: Model-free audio watermarking using spatial correlation in flow matching TTS](https://arxiv.org/abs/2608.22186)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-08-25
- **一句话贡献**：针对flow matching/扩散TTS水印的"事后"嵌入需额外算力、损伤音质且易遭覆盖攻击，"模型内"水印需重训生成模型的问题，本文提出 AudioNoisePrints，首次将图像领域 NoisePrints 思想迁移到语音合成：利用 FM/扩散模型中初始高斯噪声与生成输出间显著的余弦相关性，生成时仅替换初始噪声即完成"模型无关"打标，零推理开销、不重训TTS、不损音质。在 F5-TTS 与
- **关键技术点**：扩散/FM模型虽推动了高保真语音合成，但生成内容缺乏可靠溯源水印。post-hoc 水印（如 AudioSeal）带来额外计算与延迟，且存在"音质-鲁棒性"根本权衡，并易受覆盖攻击；in-model 水印需重训整个生成模型，训练昂贵且可能降低生成质量。图像领域已证明潜在扩散模型中生成图像与初始噪声存在显著空间相关（NoisePrints），但尚无工作将其应用于语音合成模型。
- **主要指标**：- F5-TTS，AAC压缩准确率：CosSim 0.987、检测器 0.9947、AudioSeal 1.0 - 强增强（裁剪、变速）：AudioNoisePrints 显著胜出，AudioSeal 在1%音速变化即完全失效 - 距离函数消融：余弦 0.988 > 点积 0.986 >> L2 0
- **代码**：暂无 | **Demo**：暂无

---
## [EmoTra-TTS: Smooth Intra-Utterance Emotion Transitions for Speech Synthesis](https://arxiv.org/abs/2608.23791)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-08-26
- **一句话贡献**：现有情感 TTS 系统往往忽视情感的时间演化特性，无法生成句内平滑情感转换。EmoTra-TTS 采用多遍流混合管道、双阶段 VAD 条件以及方向-幅度解耦注入三大设计，实现流畅的句内情感转换。实验表明其性能优于 SOTA 基线与商业系统，已被 EMNLP 2026 主会接收。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Visually-Guided Spatial Audio Generation for 360° In-the-Wild Speech Scenes](https://arxiv.org/abs/2608.24579)

- **方向**：语音前端 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-08-26
- **一句话贡献**：面向野外 360° 语音场景中空间音频采集设备受限、质量有限的问题，本文提出视觉引导的第一阶声场（FOA）语音空间化方法，并构建 YT-SPEECH 数据集。采用 Localizer-Renderer 框架，从视觉信息估计声源方向并重建定向 FOA 信号，实用地提升了音频相关性能。该工作已被 INTERSPEECH 2026 接收。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [CSAVocoder: A Causal Spatial Audio Vocoder Towards Real-Time Spatial Audio Generation](https://arxiv.org/abs/2608.25404)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-08-27
- **一句话贡献**：现有神经声码器扩展到空间音频时往往出现空间质量下降，且难以满足实时性要求。CSAVocoder 提出基于因果 GAN 的空间音频声码器，通过空间适配器与空间一致性判别器实现空间保真度与音频质量的联合优化，在大规模数据集上验证其同时具备高空间保真度、有竞争力的音频质量与实时推理性能。
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Diagnose, Then Refine: A Closed-Loop TTS System with AudioLLM-Guided Correction](https://arxiv.org/abs/2608.28970)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-08-29
- **一句话贡献**：当前TTS系统多为开环单次生成，易在局部产生错位重音、不自然停顿、语调扁平化等韵律缺陷，而语句级指标往往无法暴露此类问题。本文提出LoopTTS闭环TTS框架，采用Filter-Judge-Refiner流水线：由AudioLLM Judge对初版语音进行诊断并输出结构化修正指令，再由细粒度指令跟随TTS模型Refiner基于初版语音、目标文本与指令做受控重合成。为训练Refiner构建了42K条
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 恢复质量（人工主观评测）：LoopTTS修正后的音频显著优于原始生成音频 - 开环重生成对比：LoopTTS的恢复质量优于直接重生成基线 - 韵律指令跟随：Refiner在重音与停顿的目标韵律修改上指令跟随能力优于基线TTS
- **代码**：暂无 | **Demo**：暂无

---
## [Sequential Trajectories and Simultaneous Blending: Multi-Emotion Modeling for Instruction-Following TTS](https://arxiv.org/abs/2608.30325)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-08-31
- **一句话贡献**：现有情感TTS仅建模单一语句级情感，无法控制多情感。本文提出HybridEmo框架，针对两种互补任务——情感轨迹（有序情感阶段序列）和情感混合（多种情感共存于同一语句）——先SFT初始化再通过GRPO对齐语音token策略。轨迹分支使用分段对齐一致性（平均+最弱阶段证据）维护阶段完整性，混合分支使用基于GMM的奖励。在MultiEmo-Test上显著提升轨迹正确性和混合强度，人类评测优于CosyV
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- 轨迹正确性：HybridEmo显著优于基线 - 混合强度：HybridEmo显著优于基线 - 说话人相似度：无明显退化 - 人类偏好：优于CosyVoice 3 和 EmoVoice-0.5B，与Qwen3-TTS持平
- **代码**：暂无 | **Demo**：暂无

---
## [DiTAR+: Dual Optimization for Robust Autoregressive Diffusion Speech Synthesis](https://arxiv.org/abs/2609.13909)

- **方向**：语音大模型（语音合成 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-12
- **一句话贡献**：连续隐空间自回归扩散Transformer（AR-DiT）在零样本语音合成中展现巨大潜力，但在长句或复杂语言结构下解码稳定性不足。本文提出DiTAR+双优化框架：膨胀上下文采样（DCS）扩大历史感受野，分层声学掩码（HAM）抑制扩散解码器浅层的声学惯性捷径。在ZH-Hard硬句集上WER从12.478%降至9.893%，在25至35秒长句上SIM从0.741升至0.759且WER从2.778%降至
- **关键技术点**：连续latent AR-DiT保留更丰富的音色、韵律与频谱细节，但存在两大瓶颈：LocDiT感受野窄，长句生成时历史信息逐渐不可达引发累计误差与说话人漂移；迭代去噪中浅层网络过度依赖历史声学走"复制延续"捷径而弱化LM语义条件。
- **主要指标**：- Seed-EN WER/SIM：1.672%/0.735（WER最低） - Seed-ZH WER/SIM：0.985%/0.762（全场最优） - ZH-Hard WER/SIM：9.893%/0.695（比DiTAR的12.478%大幅降低） - ZH-Long WER/SIM：2.173%
- **代码**：暂无 | **Demo**：暂无

---
## [Modeling, Scaling, and Decoding: Optimizing Controllable Speech Generation with Nonverbal Vocalizations](https://arxiv.org/abs/2609.14231)

- **方向**：语音大模型（可控语音生成 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-13
- **一句话贡献**：可控地合成非语言发声（NVV）对自然且富有表现力的语音至关重要，但因其声学形态多样、语料分布极不均衡，仍是难题。本文提出NVV感知的DiTAR系统：以连续语音潜在表示建模，将16个NVV类别注册为专用特殊token，并改造停止预测以区分句中发声与真实句尾。系统先在10万小时双语语音上预训练，再在经定向合成增强与频率感知再均衡的数据上继续SFT。最终官方加权双语得分62.786，夺得ISCSLP 2
- **关键技术点**：传统TTS主要优化词法流畅性，NVV事件常在数据清洗中被滤除；现有零样本TTS仍无法在指定位置以令人信服的声学表现生成指定NVV。
- **主要指标**：- 官方最终分数（ZH/EN/双语）：61.775 / 63.797 / 62.786（总榜第一） - 相比官方基线（双语61.431）提升1.355分，中文提升2.075分 - 中文CER：5.012%（基线6.267%）| 英文WER：2.194%（基线3.159%） - DNSMOS：3.22
- **代码**：暂无 | **Demo**：暂无

---
## [GrainSpeech: Less Context, More Detail for Compact Speech Synthesis](https://arxiv.org/abs/2609.18856)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-17
- **一句话贡献**：针对紧凑型声学模型"质量-容量"权衡困境，本文从编码器上下文与Mel监督两个瓶颈入手。作者通过受控感受野实验发现自注意力超过约15个音素后收益消失，据此提出固定感受野卷积编码器，将基频、能量、时长预测误差分别降低36.0%、17.3%、3.4%；又针对图像域GVar损失直接迁移导致UTMOS降至2.769的问题，提出Mel适配的Mel-GVar损失。最终模型仅264.8K参数，UTMOS达4.08
- **关键技术点**：高质量声学模型动辄数百万参数，难以部署于资源受限设备；既有EfficientSpeech等紧凑模型仍受限于宽上下文自注意力编码器与逐点L1监督导致的Mel过平滑，且此前"架构vs上下文"对比未解耦、混淆变量。
- **主要指标**：- UTMOS：4.086 [4.020, 4.148]（GT 4.366） - WER：3.27%，MCD-DTW：6.314 dB - 相对同预算ES-Tiny：UTMOS +0.496（CI [0.431, 0.562]），其中Mel-GVar贡献+0.354、编码器贡献+0.141 - 关键
- **代码**：https://github.com/lab-emi/GrainSpeech | **Demo**：https://github.com/lab-emi/GrainSpeech

---
## [Decaf: A privacy preserving speech codec using speaker disentanglement and canonical voice conversion](https://arxiv.org/abs/2609.19304)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对语音上云传输中的说话人身份泄露问题，提出隐私保护神经语音编解码器 DECAF：把压缩本身作为混淆机制——发送端经 CTC 监督的信息瓶颈将语音剥离为无说话人内容嵌入，RVQ 量化后仅传内容流；接收端用两端预共享的 canonical 音色重建波形，实现确定性匿名。论文引入 CTC 辅助目标并发现 WavLM-base+ 优于 WavLM-large 且推理提速 3 倍。0.5 kbps 下对 
- **关键技术点**：语音上云需在保可懂度下隐藏说话人身份，现有信号处理、VC、对抗扰动及神经编解码匿名方法均把"先混淆、后编码"当作两个独立阶段，带宽成本付两次，且隐私-效用此消彼长，现有匿名系统即使高码率也带来数个百分点绝对 WER 退化。
- **主要指标**：- EER（ECAPA-TDNN 攻击）：DECAF-small@0.5 kbps 平均 43.5%，Encodec@24 kbps 仅 16.4 - 微调 WER：平均 5.49%（clean 2.85/other 8.13），与原始音频差距 ≤1.8 个百分点 - 音质：0.5 kbps PES
- **代码**：暂无 | **Demo**：暂无

---
## [Multi-Dimensional Prosody Judgment For Live Streaming Speech Synthesis](https://arxiv.org/abs/2609.20124)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-18
- **一句话贡献**：针对直播场景 TTS 需评估情感、语调、能量等高表现力韵律、而传统 MOS 模型失效且 Gemini 等闭源大模型成本过高的问题，提出从 Gemini 蒸馏到 Qwen3-Omni 的成对评审模型 LPJ，定义直播韵律七维准则。针对多维评审中所有维度盲目对齐整体偏好的"判定耦合"缺陷，进一步提出 D-LPJ：去除整体判定目标、按维度掩码不确定标签、并用 span-local GRPO 将各维度优势
- **关键技术点**：直播 TTS 需衡量流畅度、语调、情感、带货表现力等细粒度韵律，参考无关 MOS 回归模型无法捕获交互模式切换等复杂现象；现有 SpeechJudge、GSRM 评审不含直播域，直接调用 Gemini 无法承担大规模推理与 RL 反馈开销。
- **主要指标**：- 人类标签一致率（10 样本）：LPJ v1+GRPO 71.22–83.50%，全部超过单次 Gemini（58.00–73.33%） - D-LPJ 四维池化一致率 86.10%，比单次 Gemini 高 7.45 点 - 位置偏差：LPJ 二槽加分差仅 +0.012（SpeechJudge-
- **代码**：暂无 | **Demo**：暂无

---
## [Towards Zero-Shot Attribution of Synthetic Speech via Audio-Text Contrastive Retrieval](https://arxiv.org/abs/2609.21581)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-21
- **一句话贡献**：现有合成语音溯源多为闭集分类，无法点名训练中未出现的TTS系统。本文将其重构为跨模态检索：用自然语言描述每个生成系统，在音频-文本联合嵌入空间中检索最近邻描述完成归因，新增系统只需写描述、无需重训。其FLAME模型在MLAAD v9（140个TTS、51种语言）上对未见系统达模型级MRR 58.4%、全库Hit@1 44.3%，远超约0.3%随机水平；即使归因错误仍能恢复声码器、语系等属性，实现优
- **关键技术点**：音频深伪取证正从真假判定迈向来源归因。传统方法建模为多类分类或度量学习，只能覆盖训练时的系统；新TTS模型持续发布使闭集方案失效，而出域检测虽可标记未知样本，却无法提供任何来源线索。
- **主要指标**：- 闭集系统级Hit@1：86.2%，低于专用分类器93.4%；模型级93.3%（分类器98.4%） - 零样本全库unseen-full：模型级MRR 58.4%、Hit@1 44.3%；系统级MRR 50.0%、Hit@1 34.7% - 受限库unseen-restricted：模型级MRR 
- **代码**：https://github.com/neamtucristian26/flame | **Demo**：暂无

---
## [COT-TTS: Audio Context-Aware Text-to-Speech with Chain-of-Thought Reasoning](https://arxiv.org/abs/2609.22697)

- **方向**：语音大模型； | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：现有TTS的表现力依赖用户显式风格指令，而自然对话中的说话方式应由上下文推断。本文提出音频上下文感知的推理式TTS任务COT-TTS：给定历史多说话人对话音频、目标文本与参考音色，模型先生成带情绪标签的历史转写和显式说话方式推理（CoT），再合成目标语音。作者构建了9M样本双语训练集（含1M高质量子集）与800条人审源隔离测试基准，并训练0.6B/1.7B端到端自回归模型，以约1/30的参数量达到
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- Human MOS（英文）：4.15（0.6B），最强基线3.60，提升约0.55 - 时长误差：1.16s/1.10s（英/中），基线多在5.1–12.5s，优4倍以上 - 情绪一致性：约0.95，优于全部基线（0.91–0.95） - UTMOSv2：2.94（英文），低于Fish Audi
- **代码**：暂无（承诺发布数据构建管线、数据集、模型与训练代码） | **Demo**：https://luckybian.github.io/COT-TTS

---
## [Listen, Critique, and Refine: RL-Based Self-Refinement for Instruction-Following Speech Synthesis](https://arxiv.org/abs/2609.24163)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：指令跟随语音合成在需同时控制音高、语速、情感的复杂指令下，单遍生成常只实现部分属性。本文将自我反思推理范式首次扩展到音频token空间：单个大音频语言模型先生成语音草稿，"听"自己的输出并用文本 critiques 声学缺陷，再据此生成精炼版语音，形成生成-批评-精炼闭环。以GRPO强化学习训练，引入基于草稿改进量的refinement-aware奖励。InstructTTSEval上精炼输出相对
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- CLSP均值：0.538（零样本0.505、RL单跳0.527），弥合到真值差距64.7% - Gemini-2.5-Pro风格一致性：65.9%（零样本61.5%、单跳64.2%） - 人评指令遵循48.5、自然度54.7，较零样本相对提升24.4%、9.2% 关键对比：优于最强开源基线Vox
- **代码**：https://github.com/Chee-En-Yu/ReflectTTS | **Demo**：暂无

---
## [TTS-Guard: Black-Box Ownership Verification of Text-to-Speech Models via Adaptive Adversarial Speaker-Pair Fingerprints](https://arxiv.org/abs/2609.23729)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：零样本TTS使高保真声音克隆泛滥，专有模型被窃取后经微调、量化、蒸馏洗白转售的黑市兴起，而TTS模型级版权验证长期空白。本文提出TTS-Guard，首个面向TTS的黑箱所有权验证框架：模型属主在关键说话人对的参考音频上优化对抗扰动构成"说话人对指纹"，向疑似API提交该音频并检验合成结果是否被误判归属目标说话人，以此证明衍生关系。在五个主流TTS上平均指纹成功率FSR达96.4%、单查询误报率FP
- **关键技术点**：（仅标题，未精读）
- **主要指标**：- FSR（平均）：96.4% - 单查询FPR：5.8%；决策级FPR：4.7%（K=20）、≤0.5%（K=40） - STOI：0.822；NISQA-MOS：3.87，与干净参考差≤0.05 **关键对比**：对比跨域移植的IPGuard与指令指纹IF，基线干净FSR仅0.78/0.86，蒸
- **代码**：暂无 | **Demo**：暂无

---
## [StreamTN: A Low-Latency Streaming Chinese Text Normalization Model for Streaming TTS in Dialogue Systems](https://arxiv.org/abs/2609.24267)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-22
- **一句话贡献**：级联语音对话系统中，LLM生成的文本含大量非标词，送入流式TTS前必须完成文本规范化（TN）；规则方法泛化差，LLM提示方法首包延迟高且易幻觉。本文提出基于Qwen3-0.6B的轻量中文流式TN模型StreamTN，采用双流流式架构，用token延迟参数显式控制首包延迟。4帧配置下Micro-F1达0.8937、模型侧首包延迟仅213毫秒，并构建覆盖14类的对话TN基准（95793条训练、1262
- **关键技术点**：级联对话系统中上游LLM按token流式输出，下游流式TTS要求TN增量产出规范化文本。离线TN需等完整句子，推高端到端延迟；规则系统依赖人工工程且难以覆盖未见模式；提示式LLM不稳定、有幻觉，微调核心LLM又会损伤其推理能力。
- **主要指标**：- Micro-F1：0.8937±0.0009（4帧，FPD 213ms）；Micro-P：0.8931 - 非流式上限Micro-F1：0.9639；延迟1帧增至16帧，F1从0.7030升至0.9239，FPD从75ms增至756ms - 分类别：物理单位0.977最优，复杂数学公式0.750
- **代码**：暂无（承诺随论文发表释放模型与基准） | **Demo**：https://supernova-neko.github.io/Stream-TN/

---
## [Interactive TTS: Dynamic Speaking Style Adaptation for Expressive Speech Synthesis](https://arxiv.org/abs/2609.25707)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：针对现有上下文感知TTS将对话语境端到端隐式映射为语音、风格决策难以监督、风格与音色纠缠导致多轮音色漂移的问题，提出交互式TTS框架：用Context-to-Instruction模块把多模态对话语境显式解析为可执行风格指令，再经Iterative RSFT与CADPO多目标对齐指令条件生成器。VStyle综合3.82分超全部CTTS基线，共情维度3.55为TTS系统最佳；SpeechParali
- **关键技术点**：多轮多模态交互要求系统按用户意图动态调整语速、情绪、音量并维持说话人身份。现有CTTS三大瓶颈：风格决策被吸收进隐式声学映射、难以监督与解释；训练目标仅对齐真值语音、不校验表达是否合语境；风格与音色、内容纠缠，强风格变化引发跨轮音色漂移。
- **主要指标**：- VStyle综合：3.82，超最强CTTS基线HarnessTTS（3.47）0.35分，亦超商用Qwen-Audio-3.0-Realtime（3.64） - VStyle共情：3.55，全部参评系统TTS类最高 - SpeechParaling-Bench：总胜率49.8%，情境适应80.3
- **代码**：暂无 | **Demo**：https://wjtian-wonderful.github.io/InteractiveTTS/

---
## [Learnable Classifier-Free Guidance Null Embeddings for Enhanced Controllable Speech Synthesis](https://arxiv.org/abs/2609.25411)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：CFG 已广泛用于 LLM 类 TTS 以提升生成质量与条件保真度，但其无条件分支惯用固定零向量作"空表示"，既可能偏离训练分布引发数值与训练不稳定，也无法区分说话人与文本这两类正交条件。本文提出为每个条件模态学习一个专属空嵌入作为无条件基线，并据此解耦说话人与文本两路引导强度，推理时可用引导权重作旋钮，在音色相似度与稳定性、表达力与自然度之间精细权衡。客观与主观实验均验证可学习空嵌入优于固定零向
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：https://airtimemedia.github.io/IS2026-LearnableCFG/

---
## [SceneTTS-Bench: A Benchmark for Scene-Level TTS in Drama Dubbing](https://arxiv.org/abs/2609.26255)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：面向短剧配音的场景级TTS评测基准：现有评测停留在句级，无法暴露音色漂移、表演不足、语速不连续三类配音关键失效。SceneTTS-Bench沿音色一致性、情感表现力、节奏连贯性三维构建，语料含真实与生成剧本共160个中英双语场景、约10300句；以引擎无关的规范中间表示（Canonical IR）统一四类TTS后端输入，配套SCS/UAR/RDR三条自动管线输出逐句诊断。实验表明无系统在三维同时占
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：https://piedpiperg.github.io/scenetts-bench/ | **Demo**：https://piedpiperg.github.io/scenetts-bench/

---
## [From Reliable Text to Real Voices: Trust-Aware Progressive Adaptation for Low-Resource TTS](https://arxiv.org/abs/2609.25951)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-23
- **一句话贡献**：低资源语言缺乏文本-语音成对数据且人工转写昂贵，现成零样本TTS难以直接适配。该文发现监督顺序决定适配权衡：合成语音发音准但韵律平、音色单一，先以其训练可建立文本-语音对应、提升内容准确率却损伤说话人相似度；真实录音伪标签韵律自然、音色多样，但ASR转写带噪，反序（真实→合成）又会丢失相似度。据此提出信任感知渐进适配：先合成后真实的合成到真实两阶段训练，并以两个固定独立ASR转写的一致度作为伪标签
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：未明示公开（论文未给出代码仓库链接） | **Demo**：https://insiderx-pro.github.io/S2R-Adaptation-TTS/

---
## [EditVoice: Variable-Length Non-Autoregressive Zero-Shot TTS and Speech Editing with Edit Flows](https://arxiv.org/abs/2609.29889)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：本文提出 EditVoice，据作者所知首个变长非自回归零样本 TTS 模型。它基于 Edit Flows 离散流匹配框架，通过插入、删除、替换操作在采样时联合更新语音内容与序列长度，摆脱了传统 NAR 模型需预先指定目标长度的限制。模型采用随机区间语音填充训练，统一了零样本 TTS 与文本驱动的语音编辑，并支持前缀/后缀两种 prompt 位置。作者进一步提出互补 prompt 采样（CPS）融
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：https://dhy02.github.io/editvoice-demo/

---
## [AdaptDuplex: from static to adaptive full-duplex spoken dialogue](https://arxiv.org/abs/2609.29217)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：现有全双工语音对话模型（如 DuplexOmni、MiniCPM-o 4.5）在设计与训练期就把窗口时长和可用动作集合写死，打断、附和、静默监听等行为沦为静态操作点，无法随对话节奏与认知负荷逐时刻调整。AdaptDuplex 以 Qwen3-Omni 为底座，围绕"每个行为决策都是一个显式 token"这一原则进行三层协同设计：紧凑的规范化 token 序列协议、动态预测短/中/长三档窗长并可叠加
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：与Demo：暂无(仅公开附录语法页 https://adaptduplex.github.io/appendix) | **Demo**：暂无(仅公开附录语法页 https://adaptduplex.github.io/appendix)

---
## [ReaFlow-TTS: Realization-Conditioned Flow Matching for High-Quality and Controllable Speech Synthesis](https://arxiv.org/abs/2609.28906)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：针对流匹配TTS中同文本不同语音实现（realization）导致目标速度不一致、确定性网络只学到条件均值而抹平实现变化的问题，本文提出ReaFlow-TTS：引入话语级随机实现潜变量z并在整条流轨迹上条件化速度预测，同时用VAD（效价-唤醒-支配）语义结构化潜空间。推理时可直接从先验采样、无需目标语音，并沿VAD轴做分级属性操控。实验在音质上超越F5-TTS基线，且潜变量跨初始噪声可复现地影响音
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：暂无

---
## [Depth through recurrence: Looped transformers for flow-matching TTS](https://arxiv.org/abs/2609.29768)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-25
- **一句话贡献**：本文系统研究在 flow-matching TTS 的 velocity 网络中如何用"循环深度"（权重跨层复用、迭代加深）组织 Transformer，即以参数共享的若干 block 在同一网络前向内被多次执行，用更少独特参数保留等效执行深度。作者在统一目标、采样器与宽度下比较七种复用布局（全共享环、相邻序列重复、部分共享的前/中/后段），在 Seed-TTS 与 LibriSpeech-PC 
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 ｜ Demo：https://jiabaoai67.github.io/loop-f5/ | **Demo**：https://jiabaoai67.github.io/loop-f5/

---
## [A Comprehensive Study of Content Representations for Speech Synthesis](https://arxiv.org/abs/2609.30975)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-28
- **一句话贡献**：本文提出一个无参考的生成式统一评测框架，系统比较 SSL 特征、k-means/RVQ 令牌、监督令牌、后验图谱与神经音频编码器等语音内容表示。生成模型仅以表示为条件且不含说话人信息，生成音频在内容、说话人身份、韵律三轴上量化评估。结果揭示两种机制：接近完整重建音频的表示，与有效剥离说话人身份的表示。关键发现是解耦并非仅靠监督实现，而是训练目标与信息容量交互作用的结果。
- **关键技术点**：语音内容表示广泛用于语音转换、语音翻译与多模态大模型，但以往基准将声学令牌与内容令牌混排，且缺乏在统一生成框架下直接度量各表示保留何种属性的方法。
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：https://content-demo.diegotg2000.workers.dev/

---
## [InstCharVoice: Grounding Natural-Language Instructions for Character-Level Control in Text-to-Speech](https://arxiv.org/abs/2609.36287)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-09-30
- **一句话贡献**：现有指令驱动TTS对"哪几个字要变、怎么变"是隐式的，字级可控TTS又要求用户手动配置声学属性，两者之间存在接口与可解释性断层。本文提出InstCharVoice，将自然语言指令落地（grounding）到字级声学控制：先用Qwen3-Omni结合字级标注生成带定位标签的指令，再训练自回归模型在生成语音token前识别指令相关字符并预测其时长、边界、能量、音高、音调五维属性，实现可解释、可干预的细
- **关键技术点**：（仅标题，未精读）
- **主要指标**：（仅标题，未精读）
- **代码**：/Demo：Demo https://xxh333.github.io/instcharvoice-demo/ ，代码暂无 | **Demo**：Demo https://xxh333.github.io/instcharvoice-demo/ ，代码暂无

---
## [Region-Aware Masking for Accent-Robust Cross-Lingual Text-to-Speech](https://arxiv.org/abs/2610.07524)

- **方向**：语音大模型； | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-07
- **一句话贡献**：跨语言零样本TTS常出现口音泄漏：模型在保留参考音色的同时，把源语言发音习惯带入目标语言输出。在掩码重建式TTS中，训练用同语言上下文、推理却用跨语言上下文，该失配进一步放大问题。本文提出区域感知掩蔽：将两种语言语句拼接为一条训练样本，掩码相对语言边界放置，使训练复现推理的跨语言提示模式，无需语言ID、口音标签、平行语料或架构改动。母语听者评测将感知口音从4.3降至0.5（0-5分制），清晰度与自
- **关键技术点**：Voicebox、E2 TTS、F5-TTS等掩码重建范式训练时从同语言上下文复原被掩码区域，跨语言推理却须依赖外语声学上下文，模型倾向从参考音频复制语言相关属性（尤其中口音）。同说话人平行跨语言语料稀缺昂贵，语言ID、对抗口音抑制等显式解耦方案条件复杂。
- **主要指标**：（仅标题，未精读）
- **代码**：暂无 | **Demo**：https://doubleblindauthor.github.io/region-aware-masking-TTS-demo

---
## [11. Beyond Speech Captions: Speech-Rewarded Style Planning for Conversational Text-to-Speech](https://arxiv.org/abs/2610.11461)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-09
- **一句话贡献**：会话式TTS依赖自然语言风格描述衔接LLM推理与可控合成，但描述式伪标签监督与下游声学控制有效性脱节。本文提出SRSP框架，以冻结CosyVoice3 TTS对目标语音token的teacher-forced似然作为奖励，用GRPO训练Qwen3.5-9B风格规划器，无需目标风格caption。在ISCSLP 2026 CoT-TTS英文子集上，SRSP五项下游声学指标全面优于Base LLM与目
- **关键技术点**：现有工作（如Chain-Talker）以语音captioner（StyleCap/SECap/AlignCap）的描述文本作为伪标签训练风格规划器，但目标声学细节被压缩进文字而丢失；更关键的是预测目标描述与为特定合成器生成有效指令是两个不同目标，准确描述未必诱导最接近目标的声学实现。作者实证表明CLAPScore等语音-文本对齐分数与下游声学相似度近乎零相关，按T2S选指令与随机无异。
- **主要指标**：- S2S(ParaCLAP-C)：SRSP 0.3632/0.3627，Base LLM 0.3166/0.3220，AF-Next 0.2874/0.2982（test_in/test_out） - S2S(CLSP)：SRSP 0.8329/0.8296，Base LLM 0.8150/0.8
- **代码**：暂无 | **Demo**：暂无

---
## [Emo-BPO: Emotion Bidirectional Preference Optimization for Diffusion-based Emotional TTS](https://arxiv.org/abs/2610.12958)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-12
- **一句话贡献**：针对扩散情感TTS的偏好对齐只强化目标情绪、忽略竞争情绪建模，且在分类器自由引导（CFG）下形成非对称优化的缺陷，提出 Emo-BPO：把同一文本、不同情绪的音频样本重排序构造为偏好对，并行训练情绪对齐（EA）与情绪对比（EC）两个得分分支，推理时以 (1+ω)ε_EA − ω ε_EC 的对比引导配合后期步调度 ω(t)=1−t/T 联合控制。在 ESD 与 EmoVoiceDB 上，情绪相似度
- **关键技术点**：现有情感TTS偏好方法（Emo-DPO、EMORL-TTS、EASPO）只将条件轨迹推向"偏好"方向，未显式建模与非偏好情绪模式的分离；而扩散生成本质依赖 CFG 的对数似然比对比机制，这一对比通道被闲置，导致多情绪轨迹共存时情绪间判别力弱化、细粒度可控性受限。
- **主要指标**：- 情绪相似度 Emo SIM：99.23（最强基线 EmoVoice 98.59，提升 0.64） - 韵律相似度 Prosody SIM：3.85（CosyVoice2 3.78，提升 0.07） - 可懂度 WER：3.84（CosyVoice2 3.77，劣化 0.07，仍具竞争力） - 自
- **代码**：暂无 | **Demo**：https://jiachengqaq.github.io/emo-bpo/

---
## [E3-System: Expressive EmoData, Explicitly Controllable, Easy-to-Use TTS](https://arxiv.org/abs/2610.12993)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-12
- **一句话贡献**：现有零样本 TTS 中，文本描述缺乏声学锚定、语音风格提示词又把音色与风格耦合，导致语义意图到声学表现之间的鸿沟，无法兼顾表现力与可控性。论文提出 E3-System：用 EmoData（1012 小时、5681 说话人、6 语言 6 情感）、Style-RAG 检索、Dual-TTS 解耦合成形成完整控制环，双参考输入实现任意音色×风格迁移。零样本单参考下 WER 低至 2.33、SIM 74.
- **关键技术点**：零样本 TTS 复刻单参考时音色与韵律天然绑定，缺乏"任意音色×风格"的显式控制能力；GRL 类解耦方法存在音色/风格/内容泄漏，可控性与音质互相妥协。文本指令无声学锚定、语音提示需人工选样本，易用性与质量难两全。
- **主要指标**：- WER：双参考 Ours 2.51（无 RAG）／2.93（带 RAG），单参考 2.33 - SIM-Spk：70.15，超 Vevo-TTS 65.16、IndexTTS2 69.85、DisCo 63.68 - SIM-Style：89.22，优于 DisCo 87.25、IndexTTS
- **代码**：暂无 | **Demo**：暂无

---
## [Training a Compact, Strong, and Realistic Text-to-Speech Model（Audio8-TTS）](https://arxiv.org/abs/2610.14776)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-14
- **一句话贡献**：现有TTS以WER与说话人相似度(SIM)为优化目标，均无法刻画韵律自然度，导致"低WER高SIM仍像合成音"的真实感鸿沟。本文提出0.6B双自回归零声音克隆模型Audio8-TTS，并构造三阶段训练：多语SFT→WER/SIM奖励GRPO→以"参考锚定真实感评估器"为奖励的GRPO。评估器由6个开源TTS的盲听Elo质量阶梯加Praat停顿压缩退化链训练，并引入身份擦除与时长约束。最终CV3九语
- **关键技术点**：WER只管词是否被识别、SIM只约束说话人身份，节奏/停顿/演绎风格游离于优化目标之外；纯堆数据与大模型、或用WER/SIM做RL都无法直接优化感知自然度，且RL易被"长时长保停顿"捷径带偏。
- **主要指标**：- CV3九语错误率：5.41%(SFT)→5.01%(WER/SIM)→4.86%(真实感)；SIM 0.639→0.643→0.661 - 13个低资源语：错误率22.36→20.77，SIM 0.638→0.679（真实感阶段全部语言提升） - Seed-TTS en/zh：错误率1.25%，
- **代码**：https://github.com/Edge0-AI/Audio8_TTS | **Demo**：暂无

---
## [VoTSpeech: Decoupling Voice Design from Speech Generation in Instruction-Following TTS](https://arxiv.org/abs/2610.14694)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-14
- **一句话贡献**：指令式TTS常把语音描述当作文本上下文喂进模型，"造什么样的声音"与"说什么"耦合，缺乏显式目标音色表示。论文提出VoTSpeech，沿用dots.tts共享Causal LLM主干，引入Voice DiT（流匹配）先"想"出连续语音latent，再经双路条件注入LLM与Acoustic DiT；目标latent由CAM++说话人嵌入与时间池化音频VAE特征拼合。1543.52小时中文数据上，它在
- **关键技术点**：现有指令TTS把语音指令直接拼进文本，语音设计隐式混在话语生成里，无法显式控制"先定音色、再发声"；参考音频式说话人表示虽可靠，却不适用于纯文本驱动场景，且既有文本驱动latent多偏静态身份，缺少动态声学层次。
- **主要指标**：- DSD：78.5%（Qwen3-TTS-1.7B-VD 76.0，dots.tts-soar FT 75.0，+3.5pp） - RP：66.9%（次优dots.tts-soar 64.3，+2.6pp） - APS：84.8%（Qwen3-TTS 87.1为最高） - CER：2.58%（与最
- **代码**：https://github.com/ywbn/VoTSpeech | **Demo**：同代码仓库（含音频样例）

---
## [Beyond Fixed Targets: On-Policy One-Shot Speaker Personalization for Autoregressive Text-To-Speech Models](https://arxiv.org/abs/2610.17838)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-14
- **一句话贡献**：AR-TTS 用单条参考语音做 one-shot 个性化时，SFT 反复拟合固定目标会导致推理时紧跟参考序列输出 EOS、生成空白语音，WER 飙升。本文定位"固定离策略监督"为根因，提出两种在线策略方法：GRPO 直接以解码语音与参考语音的说话人嵌入余弦相似度为奖励做组相对优化；OPSD 让无参考上下文的学生在自己采样的轨迹上向"带参考特权上下文"的冻结教师做 token 级 KL 软蒸馏，含 
- **关键技术点**：单参考对 SFT 对 AR TTS 严重失效（全参 SFT WER 18.2%、LoRA 反而 35.0%），根因是 teacher-forcing 下反复最大化 r→EOS 似然；已有数据多样化手段能否解决、on-policy 是否才是关键，此前不明。
- **主要指标**：- SIM：GRPO 0.647 / OPSD-TA 0.609 / OPSD-RO 0.608（零样本 0.574） - WER：GRPO 3.0% / OPSD-TA 3.7%（零样本 3.7%，SFT 18.2%） - NMOS（93 人 120 评）：GRPO 3.87±0.15、OPSD-
- **代码**：暂无 | **Demo**：暂无

---
## [Speaking Longer Than Learned: Training-Free Long-Form Generation for Full-Stream Text-to-Speech](https://arxiv.org/abs/2610.19553)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-15
- **一句话贡献**：针对预训练全流式TTS模型VoXtream2在超出训练长度后无法稳定生成的长度外推问题，本文系统分析其基于attention sink的周期性KV缓存重置策略，发现50秒训练边界附近WER从首个10秒窗口的2.74%陡增至11.23%，说话人相似度由0.760渐降至0.695。论文进一步诊断出WER骤升源于训练末段的分布外位置而非缓存重置本身，且相似度衰减源于声学提示注意力被持续稀释。据此提出两项
- **关键技术点**：全流式TTS要求文本到达即低延迟合成，但长时配对语音语料稀缺，模型只能在有限长度（VoXtream2为50秒/625帧裁剪）上训练，推理超出后即退化。已有免训练长文本方案多不面向流式输入，流式长文本生成仍需额外训练；VoXtream2官方继承StreamingLLM的SinkAttention缓存重置并未被诊断其失效根因。
- **主要指标**：- WER（整体）：3.58%，较VoXtream2原型的8.63%降低5.05个百分点；180-210秒分段3.96%，原模型为9.79% - SPK-SIM（ECAPA-TDNN余弦相似度，整体）：0.759，较原0.659提升0.100；180-210秒0.754，原0.595，而长文本训练的
- **代码**：暂无 | **Demo**：https://voxtend.github.io

---
## [Long-Prompt Zero-Shot TTS: Benchmarking Prosody Reproduction Beyond Voice Cloning](https://arxiv.org/abs/2610.19774)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-15
- **一句话贡献**：零样本TTS通常以数秒短prompt为条件，只能传达音色，难以复现说话人语速、停顿、重音与语调等长期韵律习惯；逐说话人微调则有额外训练与管理成本。本文将推理时使用分钟级长prompt、不更新目标说话人参数以复现其特定韵律的任务形式化为Long-Prompt Zero-Shot TTS，构建中英双语LP-TTS-Bench（37位说话人、63.95小时prompt、2728条测试句）及九项客观指标加
- **关键技术点**：短prompt只能捕捉音色，韵律随语境与习惯变化仅暴露局部实现；说话人适配需逐人训练，多utterance prompt实现如Mega-TTS 2/PerTTS未公开；现有评测以可懂度与相似度为主，缺少韵律复现的对齐指标。
- **主要指标**：- 中文LPTTS：CER 1.03%（基线0.73%、SFT 1.78%），SRD 0.137、PD 0.067、PCC 0.410、IC 0.474、PRD 4.532半音、MPM-SIM 0.734、SIM-O 0.57 - 英文LPTTS：WER 1.64%、SRD 0.112、PD 0.0
- **代码**：暂无（声明录用后释出） | **Demo**：暂无

---
## [Noise-Aware Lombard Speech Synthesis via Flow-GRPO for Intelligibility Optimization](https://arxiv.org/abs/2610.20181)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-15
- **一句话贡献**：语音交互智能体普遍声学不敏感，难以复现人类听觉-发声反馈的Lombard效应。本文提出NIL-TTS：在F5-TTS流匹配骨干中引入FiLM环境条件注入，采用"Lombard配对语料监督微调+Flow-GRPO以可懂度为直接目标的强化后训练"两阶段范式。−6 dB噪声下Seed-TTS test-zh平均WER由基线0.378降至0.224，ESTOI从0.246升至0.298，主观识别正确率由0
- **关键技术点**：现有Lombard TTS依赖稀缺配对语料的监督微调、SNR反馈的响度启发式调节或静态风格嵌入，本质上优化与训练数据的L2声学相似度而非可懂度，且无法建模对环境噪声谱形与强度的依赖动态，泛化差、在恶劣噪声下可靠性退化。
- **主要指标**：- WER（test-zh，−6 dB四噪声均值）：0.224，基线F5-TTS为0.378，绝对降低0.154（95% CI [0.219,0.228]） - ESTOI（test-zh，−6 dB）：0.298，基线0.246，提升0.052 - WER（test-en，−6 dB）：0.434
- **代码**：暂无 | **Demo**：https://kalenon.github.io/NIL-TTS-demo/

---
## [DriftTTS: One-stage Single Step Text-to-Speech via Generative Drifting](https://arxiv.org/abs/2610.22960)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-19
- **一句话贡献**：基于score matching与flow matching的TTS需多步迭代调用解码器，合成慢，而现有少步方案要么从多步teacher蒸馏、要么在预训练模型上再叠加训练阶段。本文提出DriftTTS，首次将generative drifting引入语音生成：把迭代采样从推理移到训练，解码器单次调用即把先验分布推前到mel频谱分布，全程无需预训练TTS。针对语音变长问题提出segment drif
- **关键技术点**：Grad-TTS、Matcha-TTS等以10次以上NFE换取自然度，推理慢；IntMeanFlow与RapFlow-TTS虽能少步生成，但都依赖预训练TTS提供底层轨迹，带来多阶段训练复杂度与算力开销，"无预训练模型训练单步TTS"的问题此前无人探索。
- **主要指标**：- WER（whisper-large-v3-turbo转写）：1.80，对比GT 1.92、Matcha-TTS@10NFE 1.93、RapFlow-TTS@2NFE 1.82 - MOS（5分制，MTurk，153人290份响应）：4.43±0.08，为全部合成系统最高（Matcha-TTS 
- **代码**：暂无 | **Demo**：https://drifttts.github.io/

---
## [Beyond the Benchmark: Conditioning, Domains and Failure Modes of Qwen3-TTS](https://arxiv.org/abs/2610.23678)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-19
- **一句话贡献**：Qwen3-TTS宣称零样本语音克隆SOTA，但其技术报告未说明两种克隆接口如何选型、在朗读语音之外的域如何表现、以及如何失效。本文以朗读（LibriSpeech）、会议（AMI）、情感（IEMOCAP）、ATC无线电（ATCO2）四域，联合18项客观指标、LLM评审、AASIST反欺骗与2AFC听测四类证据，系统剖析Qwen3-TTS（ICL与X-Vector接口）对比Chatterbox、XT
- **关键技术点**：现有TTS评测依赖干净朗读语音上的WER、说话人相似度与预测MOS，在系统逼近人类质量后趋于饱和，且从未考察Qwen3-TTS的双接口、跨域行为与失效模式，单一证据族无法回答"哪个接口、哪个域、怎么坏"。
- **主要指标**：- AMI真人骗人率：Qwen3 X-Vec 35.6%、ICL 27.0%，基线最高仅Chatterbox 9.0%、XTTS-v2 6.0%、F5-TTS 1.0% - 综合分S均值：X-Vec 34.3 对 ICL 33.4 对 Chatterbox 31.9 对 XTTS-v2 28.2 对
- **代码**：https://beyond-the-benchmark.github.io | **Demo**：https://beyond-the-benchmark.github.io（项目页含生成音频）

---
## [LoCA: Local Credit Assignment for Reinforcement Learning of Autoregressive Flow-Matching TTS](https://arxiv.org/abs/2610.28035)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-21
- **一句话贡献**：自回归流匹配 TTS 的后训练多用句级奖励，无法指出错读、漏读、重复发生在哪一段，且带符号回归在负优势时会被推着扩大误差。LoCA 用 ASR 转写加强制对齐把内容错误定位到具体声学帧，再把句级优势在帧维度重分配，同时用参考相对的双侧阈值约束"继续拟合"与"继续排斥"。在 2B VoxCPM2 上，CV3 多语子集内容错误从 5.986% 降至 4.758%（相对 GROW 再降 14.3%），说
- **关键技术点**：现有基于生成语音反馈的后训练（Seed-TTS 多奖励、GLM-TTS 的 GRPO、DiffRO、TKTO）多在离散 token 或整句层面做策略更新；连续声学回归路线 GROW 直接把组相对句级优势乘到流匹配速度误差上。一个错词就让整句各帧共享同一系数，句内无区分度；负优势项本身无下界，参考锚点只能阻止漂移，不能分别规定"拟合到哪停""排斥到哪停"。
- **主要指标**：- CV3 全子集内容错误：4.758%（基线 5.986%，GROW 5.553%，相对基线降 20.5%） - CV3 全子集严重失败数：51（基线 61，GROW 60） - CV3 全子集 SIM：69.137（基线 67.168，GROW 67.562） - CV3 普通子集错误：4.67
- **代码**：暂无 | **Demo**：暂无

---
## [Character-Level Prosody Control for Mandarin Speech Synthesis:An Architecture-Preserving Approach](https://arxiv.org/abs/2610.29123)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：针对LLM-TTS只能做整句级风格控制、无法对配音与有声书场景中具体汉字做韵律微调的问题，本文提出数据驱动的字符级韵律控制框架：从原始音频自动提取音高、时长、能量、停顿四类标记，以词表外Unicode符号嵌入文本流，仅微调CosyVoice2的LLM使其学会解释标记，模型架构零改动。在215万条中文语句（5858小时）上，目标字时长拉伸62.9%、缩短17.4%，停顿与语速均按标记档位可靠复现，自
- **关键技术点**：现有LLM-TTS仅支持文本描述或参考音频的全局风格控制，无法指定哪个字升调、何处停顿；SSML/ToBI及词级标签依赖专家标注、规则或改声学模型，难以套用于预训练LLM-TTS。
- **主要指标**：- 字时长：拉伸240到391ms（+62.9%），缩短144到119ms（-17.4%），12说话人×11句均值 - 音高：升调标记F0偏移+6Hz到+11Hz，降调8Hz到12Hz（+50%） - 停顿：四档标记实测均值354/525/824/1109ms，全部落于训练目标区间[300,500)
- **代码**：暂无 | **Demo**：暂无

---
## [Decodability Is Not Controllability: Local and Anisotropic Speaker Control in Continuous-Latent TTS](https://arxiv.org/abs/2610.29345)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：论文针对连续潜变量TTS"探针准确度高是否等于可控制"的默认假设提出反例，区分可解码性、杠杆、特异性三种属性，在VoxCPM2八层RALM上做位置匹配探针与等范数激活干预：L7参考音频态探针准确率0.970却仅0/60 dyad目标主导，而L0配对对齐编辑带ΔSIM_B +0.326、60/60目标主导，并经独立说话人编码器检索与双盲听测确认听感即目标说话人。跨架构dots.tts实验进一步区分主
- **关键技术点**：现有表征分析以线性探针定位可控属性、激活patching类方法选干预站点，但探针精度只度量"可读性"，从未被因果验证为"可控制性"；编辑某状态既可能吸引目标说话人，也可能仅压制源或破坏可懂度，此前缺乏区分两者的实验框架。
- **主要指标**：- L0参考音频对齐编辑：ΔSIM_B +0.326 [0.298,0.353]，目标主导60/60 - L7同编辑：ΔSIM_B 0.000，0/60，但探针准确率0.970；L3为+0.227 [0.204,0.250]、52/60 - 细粒度六层扫描：控制区L0-L3，L5起0/25，参考音频
- **代码**：暂无 | **Demo**：暂无

---
## [Closed-Loop Dual-Reference Guidance for Accent Control in Cross-Lingual Voice Cloning](https://arxiv.org/abs/2610.29351)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-22
- **一句话贡献**：零样本跨语言语音克隆会把参考说话人的源语言口音带入目标语言。本文提出闭环双参考引导：注册时用Seed-VC为说话人构建一个可复用的母语锚点，与原始参考分别初始化两个语言模型状态，推理时经CFG-Zero*混合引导共享声学轨迹，生成补丁再回馈两状态以保持生成历史对齐；全程使用冻结TTS模型，无需逐句转换。在20名held-out法语说话人上，固定λ*=0.33使法语LID残留质量较直接克隆降73%，
- **关键技术点**：跨语言克隆的参考音频同时承载音色与发音习惯，口音泄漏难以在不重训的前提下抑制。现有方案依赖多语/多口音数据训练时解耦，或用TTS→VC级联逐句转换导致延迟高、重复/插入错误多（3.2%）；Activation Steering与标准CFG只作用于离线方向或速度场混合，无法处理自回归生成中双参考分支的历史不同步问题。
- **主要指标**：- 法语LID残留质量：0.093→0.025（-0.068，95% CI [-0.119,-0.027]，降73%） - WER：0.009（各组最低，较级联0.047降约81%）| GOP：4.750（最高，较级联+0.372） - ECAPA相似度：较直接克隆-0.042，较锚点克隆+0.15
- **代码**：暂无 | **Demo**：暂无

---
## [EmoFI-TTS: Face-Conditioned Expressive Voice Synthesis with Intensity Modulation](https://arxiv.org/abs/2610.30477)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-23
- **一句话贡献**：表达性TTS在精细的强度控制上仍很困难。本文提出EmoFI-TTS面部条件跨模态框架：单张人脸决定情绪类别与强度，参考音频决定音色，文本控制内容；模态表征融合后条件化预训练TTS主干，并用强度细化模块修正mel频谱，强度嵌入插值可实现连续控制。在speaker-disjoint MEAD上客观/主观强度准确率均值达64.4%/75.2%，高于用真值标签的EmoSpeech（39.1%），且WER仅
- **关键技术点**：现有表达性TTS依赖手工情绪标签或目标情绪参考音频，交互式场景难以满足；此前face-to-speech研究多把人脸当作音色代理，普遍不建模细粒度情绪强度，同属happy的轻度与狂喜被映射到同样声学实现，表现力与视觉线索失配。
- **主要指标**：- 客观强度准确率：64.4%（L1 76.4/L2 42.8/L3 74.1），主观75.2%（82.2/69.5/73.9） - 可懂度与自然度：WER 6.9%、UTMOS 3.14、MOS 3.25±0.26（95% CI）、说话人忠实度4.13 - 关键对比：较真值条件EmoSpeech客
- **代码**：https://github.com/luelhagos/Emofi | **Demo**：暂无

---
## [Uni-Stream: A Unified Streaming Speech Language Model for Speech Synthesis and Recognition](https://arxiv.org/abs/2610.32187)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-26
- **一句话贡献**：本文提出Uni-Stream，首个在单一共享权重decoder-only主干上同时支持流式语音识别与流式语音合成的语音大模型。方法基于VibeVoice-1.5B家族，采用词级时间对齐的语音-文本交错序列与两阶段训练（任务专属流式适应+合成锚定/识别蒸馏联合训练），并构建约4万小时带词级时间戳的Emilia-EN标注管线。最终ASR WER为3.63%/10.74%（LibriSpeech cle
- **关键技术点**：已有统一语音模型多为离线，流式系统则按任务分开训练；仅Speech-T以transducer做到双向流式但局限于单说话人。此前无单一decoder-only主干能同时流式运行ASR与TTS且不牺牲任务性能。
- **主要指标**：- ASR：WER 3.63%（clean）/10.74%（other），词发射延迟0.66s、RTF 0.17（较原VibeVoice-ASR-Streaming延迟1.68s大幅下降） - TTS：WER 3.20%、SIM 0.714、UTMOS 3.994，首包延迟129ms、RTF 0.6
- **代码**：暂无 | **Demo**：暂无

---
## [LeanTTS: Efficient Full-Stack Bilingual TTS for Zero-Shot Cloning and Voice Customization](https://arxiv.org/abs/2610.34408)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：现有零样本 TTS 音质与灵活度高，但参数动辄数亿至十亿级，难以部署在车机与嵌入式设备；轻量 TTS 又多为单语固定音色，且通常只压缩声学模型而忽略前端与声码器。作者提出 LeanTTS，将普通话多音字前端、流匹配声学模型与波形解码器作为整体协同压缩，得到 18.9M 可学习参数的双语全栈系统，同时支持参考音频零样本克隆与说话人 token 定制音色。在 Seed-TTS-Eval 上，四步推理零
- **关键技术点**：零样本 TTS 追求音质与灵活度，参数膨胀到十亿级，端侧内存与延迟不可接受；轻量系统则多为单语、固定或多说话人，且往往只压缩声学模型，忽视发音前端与声码器，导致真实部署成本被低估。
- **主要指标**：- 零样本中文：2.02 CER / 62.3 SIM / 2.41 UTMOS（4 NFE） - 零样本英文：2.32 WER / 48.3 SIM / 3.12 UTMOS - 定制音色中文：1.57 CER / 77.2 SIM；英文 1.93 WER / 76.6 SIM - 参数量：18.
- **代码**：https://github.com/notlu/leantts | **Demo**：https://github.com/notlu/leantts

---
## [Heard Enough to Act: Early Tool Calling in Spoken Dialogue Systems](https://arxiv.org/abs/2610.34653)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-27
- **一句话贡献**：现有语音智能体必须等用户说完才决定调用哪个工具，即使请求在中途已可执行，延迟仍层层累积。论文把"提前工具调用"定义为逐音频块的决策问题，首次给出"最早可执行点"的监督定义与配套语料。作者构建 48 领域、26,694 段对话、786 小时的合成语音流水线，并用 LoRA 微调 Qwen3-Omni-30B-A3B，在 0.6 秒块粒度上输出 wait/unsure/ready/hold 状态。域内
- **关键技术点**：级联与端到端语音智能体都把"解析意图、确定工具与参数、发起调用"串在轮末执行，延迟叠加而非重叠。已有流式检索与双工 SLA 方法用代理标签或 LLM 判定偏移学习时机，但均未定义调用最早可判定的时刻，也未按时刻打分。
- **主要指标**：- 工具状态宏 F1：域内 0.484，外部基准 0.474 - 事件 F1：域内 0.414，外部 0.480 - 部分转写 WER：域内 0.11-0.12，外部升至 0.478-0.551 - 轮级触发 F1：0.482，逼近轮末级联金标文本 0.500 - 正确调用平均提前量：域内 1.83
- **代码**：暂无 | **Demo**：暂无

---
## [Discovering Interpretable Acoustic Features in Autoregressive Voice-Cloning TTS Models](https://arxiv.org/abs/2610.40505)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-30
- **一句话贡献**：零样本语音克隆TTS能用几秒参考音频合成未见说话人声音，但其内部表征并利用了哪些声学属性尚不清楚。本文提出基于特征的机械可解释性框架：将Qwen3-TTS等自回归克隆模型残差流激活经TopK SAE、PCA、随机方向转换为话语级特征，用稀疏探测、生成时操控与定量自动可解释性三条管线评估。实验表明模型编码音高、能量、噪声、口音、情感等概念但仅部分可被少数特征稀疏预测，且强探测不一定转化为强操控；SA
- **关键技术点**：既有语音SAE可解释性工作聚焦编码器而非生成模型，既有TTS可解释性研究只考察非克隆模型中的预定义概念；SAE相对PCA等简单基线在语音克隆生成模型中是否更优、表征可预测性能否因果转化为生成控制，均缺乏系统回答。
- **主要指标**：- 稀疏探测：6模型上SAE对人类标注概念的top-特征nF1均高于PCA；而PCA与随机方向的全特征提取器概念可恢复性超过SAE，SAE仅在Qwen3-TTS稀疏提取器预测领先 - 层间趋势：提取器概念早层即可恢复、稀疏可恢复性后期最强；耳语概念在所有模型均强稀疏可恢复 - 操控：Qwen3-TT
- **代码**：https://github.com/ajd12342/voice-cloning-interp（计划释出） | **Demo**：https://anonymous.4open.science/w/tts_interp_demo/

---
## [EmpDPO: Enabling Emphasis Control in TTS via Direct Preference Optimization](https://arxiv.org/abs/2610.39427)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-30
- **一句话贡献**：针对从未见过重音标注的预训练TTS模型如何事后获得词级重音控制的问题，本文提出EmpDPO：先用现成多语种重音检测器给真实语音打伪标签做SFT，再用同一检测器对SFT模型采样输出打分构造偏好对，以Diffusion-DPO强化重音跟随能力，全程无需人工标注或定制奖励模型。在210句×8音色、6语种的评测中，DPO将目标词重音增益从SFT的0.069提到0.136，超过最强公开系统Fish-S2（0
- **关键技术点**：词级重音传达文本无法表达的对比重心。现有方法或依赖昂贵的词级重音标注，或局限于音高/能量/时长等少数声学参数且语言依赖；线上RL类方法（GRPO）需定制奖励与在线采样，落地成本高。
- **主要指标**：- 目标词重音增益：Ours-DPO 0.136±0.005 vs Ours-SFT 0.069±0.003、Fish-S2 0.129±0.005、WordVoice 0.074±0.008、Qwen3-TTS 0.017±0.003 - 主观重音强度：DPO 3.56±0.07，显著高于Base
- **代码**：暂无 | **Demo**：https://chaonan99.github.io/empdpo-demo/

---
## [What Makes a Good Audio Prompt for Zero-Shot TTS? Learning Prompt Selection from Synthesis Outcomes](https://arxiv.org/abs/2610.40372)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-10-30
- **一句话贡献**：零样本TTS需从说话人长录音中截取短prompt，但选哪段、怎么选缺乏量化依据。本文在1500余条YODAS YouTube录音（每条19个候选prompt）上用Qwen3-TTS 0.6B/1.7B、F5-TTS、Chatterbox四个模型合成数十万条输出，发现prompt选择实质且稳定地影响可懂度、自然度与说话人相似度，而常规按UTMOS/DNSMOS预测质量选优只恢复自然度收益、错过大部分
- **关键技术点**：实践中prompt须由用户从长录音截取，选段直接决定克隆质量；常用做法是取非侵入式质量分最高的候选，但"听起来干净"不等于"模型说得清楚"，且同一预测器既选择又评判会高估规则收益，缺乏以真实合成结局度量的系统性研究。
- **主要指标**：- ΔWER：1.36pp（相对随机prompt降32%，Qwen3-TTS 0.6B held-out 400条），比UTMOS规则多0.54pp、与probe selection（1.35pp、228次合成/录音）持平；失败率Δ0.87pp - ΔWER：F5-TTS相对降43%，超最强基线DN
- **代码**：暂无 | **Demo**：暂无

---
## [Detector-Guided Vocoder Training for Adversarial Text-to-Speech Synthesis](https://arxiv.org/abs/2611.04511)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-04
- **一句话贡献**：针对语音deepfake检测器面临的反取证威胁，本文提出"检测器引导"的对抗TTS框架：冻结声学模型，将冻结的deepfake检测器损失直接并入BigVGAN声码器的微调目标（L_total = L_V + λL_D，λ=0.05），使合成波形天生具备对抗性、推理时无需任何后处理。单目标微调使RawNet2的EER从5.8%升至39.05%，多检测器联合微调推至43.87%（逼近随机猜测上限），未
- **关键技术点**：音频域对抗攻击长期依赖"生成后"处理（加性噪声、LTI滤波、Hammerstein注入等），对抗环节与合成管线割裂，引入额外计算并可能残留可被更鲁棒取证方法利用的伪影；把规避能力内嵌进合成过程、零后处理产生对抗语音是现有空白。
- **主要指标**：- 基线检测（对V）：RawNet2/TSSD/AASIST EER为5.8%/3.40%/0.85% - 单目标V^R：RawNet2 EER 39.05%（AUC 64.58%），TSSD 38.33%，AASIST 21.09% - 多目标V^RT：RawNet2 EER 43.87%、TSS
- **代码**：https://github.com/polimi-ispl/adversarial-tts/ | **Demo**：https://github.com/polimi-ispl/adversarial-tts/（含生成音频样本）

---
## [Alania-2: Turkish text-to-speech with instant and fine-tuned voice cloning](https://arxiv.org/abs/2611.13845)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-10
- **一句话贡献**：针对土耳其语等中资源语言 TTS 数字/缩写/外来词朗读不可靠、零样本克隆丢字的问题，提出 488M 参数的 Alania-2：采用 VoxCPM 架构（LM 骨干+扩散头生成连续音频潜变量），从零用 18,195 小时土耳其语语音（90% 为教师模型合成并自动过滤）训练，配合含 134 条读音规则的文本正则化器。Freya-TR-Eval 上 WER 达 1.44%（前代 5.99%），内置音色
- **关键技术点**：主流零样本 TTS 以英中数据为主，开源土耳其语系统可懂度相差一个数量级；土耳其语数字/日期带须随读音一致变化的格后缀，大小写转换易破坏点 i/免点 i；前代 3.3B SNAC codec-LM 在基准上约 17 词错 1 词。
- **主要指标**：- Freya-TR-Eval WER：1.44%（Alania-1 为 5.99%，降约 4 倍；CER 0.28% vs 1.81%；UTMOS 3.67 vs 3.19；RTF 0.151 vs 2.49） - 正则化消融：150 句含数字测试，原始文本 WER 66.7% vs 正则化 6.
- **代码**：https://huggingface.co/datasets/cloud0day3/alania-synthetic-speech-tr（数据集与评测 harness，权重不开源） | **Demo**：https://speech.patientdesk.ai

---
## [Antalia-2 Mini: A 7.6-million-parameter Turkish text-to-speech model trained entirely on synthetic speech](https://arxiv.org/abs/2611.13811)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-10
- **一句话贡献**：面向端侧 CPU 可运行的土耳其语单音色 TTS，本文提出 7.62M 参数的 Antalia-2 Mini，全部训练音频由约 300 倍大的 VoxCPM2（约 2.29B）克隆一条 9.88 秒合成参考音频生成，经自动质检保留约 1790 小时。模型为字符输入、无音素化器，采用 flow matching + shortcut 自一致生成器（8 步采样）与 Vocos 式 iSTFT 声码器，
- **关键技术点**：小模型可在本地设备运行、无需 GPU 与上云，但已有的小型土耳其语系统（Piper 16M、MMS-TTS 36M）WER 达 3.41%/6.38%，远低于 2.38B 的 Trendyol-TTS（1.16%）；同时高质量真人语料在低资源语言上昂贵稀缺。本文验证纯合成蒸馏能否让小模型逼近大系统可读性。
- **主要指标**：- Mini 1.0.1（公开 harness）：WER 1.09%，CER 0.220%，clean 句占比 92.9%，全带 UTMOS 3.18 - vs EMA Lightning 1.0.1（8.6M）：WER 差 +0.05 [−0.22,+0.32]、CER 差 −0.005，配对 b
- **代码**：https://huggingface.co/cloud0day3/antalia-mini（权重+推理，Apache-2.0） | **Demo**：https://huggingface.co/spaces/cloud0day3/antalia-mini

---
## [DialInstruct-TTS: Interactive Expressive Speech Generation via Multi-Turn Dialogue with Fine-Grained Temporal Control](https://arxiv.org/abs/2611.13875)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-10
- **一句话贡献**：现有指令式 TTS 仅支持整句一次性风格控制，微调需重述指令并重生成全句，无法保留已满意片段。本文提出 DialInstruct-TTS 交互式多轮表现力 TTS 框架：冻结的 Qwen3-8B 作为对话修订规划器，将上下文反馈解析为结构化 TemporalPlan；时间声学控制模块在 Irodori-TTS 骨干上实现情感/语速/音量/气声的 span 级局部控制；参考潜变量修订机制跨轮锁定非目
- **关键技术点**：指令式 TTS（PromptStyle、CosyVoice3、Qwen3-TTS 等）为句子级一次性控制，迭代精修代价高且会破坏已接受区域；现有语音编辑（VoiceCraft、VoxEditor）多为一次性，缺上下文化的多轮增量修订与非目标保留。
- **主要指标**：- 全局风格：Overall Match 4.283 / MOS 3.930（基线 Irodori 2.792/3.935、Qwen3-TTS 3.077/3.186、CosyVoice3 2.911/2.688），Match 较最强基线高 1.21 - 局部控制盲测：偏好率 92.1% vs Qw
- **代码**：暂无 | **Demo**：https://anonymous.4open.science/w/eacl-demo-17C5/

---
## [An LLM Is All You Need: Data-Efficient Adaptation to Full-Duplex, Word-Level Spoken Dialogue](https://arxiv.org/abs/2611.14774)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：全双工语音对话通常靠数十万至上百万小时语音训练获得（如 Moshi 用 700 万小时），既昂贵又会改写承载知识的 LLM。本文将冻结的 Qwen3-Omni-30B-A3B 仅用 97M 可训练参数和约 30 GPU 小时的四阶段课程，改造成 80ms 帧时钟上逐词决策的全双工系统：停顿、让麦、接麦都是普通词表 token，由有限状态机在采样前屏蔽非法转移；talker 只读离散 token，两
- **关键技术点**：现有全双工模型（dGSLM、Moshi、SyncLLM）靠海量语音训练获得重叠/打断/附和行为，代价高且灾难性遗忘 LLM 知识；即便显式建模轮换的系统也只在粗粒度时间片或二态控制 token 上决策，无人做到"冻结 LLM + 逐词轮换"。
- **主要指标**：- 停顿误接麦 TOR：0.170（合成）/0.267（Candor），开源次优 0.584/0.662；附和 TOR 0.145 最低、频率 0.073 次/秒最高 - 打断停声/响应延迟（v1.5）：0.75/0.64s，全场景最低；但打断后响应率 0.42 低于 Freeze-Omni 0.7
- **代码**：暂无 | **Demo**：暂无

---
## [RSE-TTS: Compact Text-to-Speech through Shared Text-Aware Reference Encoding and Generation](https://arxiv.org/abs/2611.15464)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-13
- **一句话贡献**：紧凑型零样本TTS难在小容量下既说准新文本又保留参考说话人音色与说话方式：声学续写把生成绑定参考音频长度，传统参考编码器的定长嵌入又丢失表现力细节。本文提出RSE-TTS，用预训练自回归TTS主干兼作重建式说话人编码器（RSE），将参考音频与对应文本联合压缩为8个连续向量作为生成条件，编码与生成共享参数，编码器加生成器参数减少48%。最终118M生成器在三个英文基准上WER与相似度全面超越官方MO
- **关键技术点**：大模型与大数据显著提升零样本声音克隆，但紧凑生成器必须以小容量同时完成文本内容准确复现与参考音色/语气的保留，参考音频的高效利用成为核心设计问题。声学续写保留丰富语音线索却引入录音瑕疵、异常停顿并消耗生成上下文；说话人验证嵌入压缩过度，难以承载表达细节。
- **主要指标**：- Seed-TTS：RSE共享文本+音频 WER 1.33% / SIM 0.552（随机初始化仅0.400，独立预训练音频编码器0.530） - CV3-eval：2.63% / 0.499；MiniMax：0.64% / 0.615，共享方案在多数槽位领先五种消融配置 - 参考时长扩展：3→2
- **代码**：暂无 | **Demo**：https://voxnexusai.github.io/RSE-TTS/

---
## [ProTTS: End-to-End Prominence-aware Natural and Controllable Text-to-Speech via Automatic Word Stress Discovery](https://arxiv.org/abs/2611.19832)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-15
- **一句话贡献**：本文针对"知道该重读哪个词"与"把重读合成出来"两个能力在现有系统中彼此割裂的问题，提出 ProTTS：在 FastSpeech 2 的 variance adaptor 内嵌入聚类头，从模型自身预测的音高/能量/时长特征中无监督发现词级重音（word stress），发现结果再驱动强调方差预测器修改重读词的韵律，全程不需任何重音标注。同一架构在推理时支持三种模式：纯重音检测、自动重音感知合成、用
- **关键技术点**：SOTA TTS 仍无法可靠产出语境恰当的重音；重音检测研究（监督/无监督）与强调可控合成研究平行发展——后者依赖外部重音标签，假设"哪里该重读"已解决；级联"检测器+可控合成器"则因两模块优化目标不同，检测出的标签未必对应合成可用的韵律区分，且 TTS 内部已有的声学对比信号被浪费。
- **主要指标**：- 重音检测 F1（ISLE）：0.839（GER）/0.861（ITA），无监督基线约 0.70、有监督基线约 0.82 均被超过 - 零样本迁移：Tatoeba F1 0.933 - 主观：MOS 3.96 vs 基线 3.12，自然度偏好率 83.5%;VCTK 上 3.04→4.02、Lib
- **代码**：暂无 | **Demo**：暂无

---
## [VoxMel TTS Technical Report](https://arxiv.org/abs/2611.20254)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-15
- **一句话贡献**：零样本TTS普遍自回归建模学习式codec或潜变量，合成质量受限于声学分词器。VoxMel提出免分词器框架：用固定且精确可逆的双轴Haar小波变换分解mel频谱，语言模型主干仅对紧凑的Coarse-Mel自回归，时间/频率两级非自回归残差流按依赖顺序并行预测且均不回流历史，避免误差累积并降低对声学历史的依赖。0.6B参数、100K小时训练的模型在Seed-TTS test-en达1.51% WER
- **关键技术点**：直接对全带mel帧级自回归面临两大困难：帧间强时间冗余使模型在teacher forcing下倾向依赖声学历史而非文本条件；每帧采样（含细节误差）都回灌历史导致误差累积。帧patch、低帧率学习潜变量与token级coarse-to-fine方案仍将生成结果重新送入历史，问题未根除。
- **主要指标**：- Seed-TTS test-en：WER 1.51%、SIM 0.738（优于DiTAR 1.69%/0.735与ZipVoice 1.70%/0.697） - Seed-TTS test-zh：CER 1.29%、SIM 0.755；LibriSpeech：WER 1.98%、SIM 0.72
- **代码**：暂无 | **Demo**：暂无

---
## [CoTTAGE: An Explainable Judge for Text-to-Audio Generation](https://arxiv.org/abs/2611.17644)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-16
- **一句话贡献**：TTA生成快速迭代使可扩展且可解释的自动评估成为刚需，但现有指标只输出标量、与人类判断相关性有限，通用音频大模型打分又常产生幻觉。本文提出CoTTAGE，一个"先推理后预测"的可解释TTA评审模型，基于声学证据生成自然语言理由后再给出文本相关性（REL）与整体音质（OVL）分数。作者新采集10,362条音频的人类OVL标注填补训练数据空白，采用SFT蒸馏推理链加Thurstone成对偏好强化学习两
- **关键技术点**：人工MOS评测昂贵难扩展；CLAPScore/ELSA等嵌入指标与人类判断相关性有限，Audiobox-Aesthetics四维美学分与合成音频OVL相关LCC最高仅0.34，无法替代专用标注；闭源模型虽能解释但成本高不可复现。
- **主要指标**：- REL XACLE：LCC 0.685 / SRCC 0.652，对比Gemini-3.1 Pro 0.551、CLAPScore 0.472、Qwen2.5-Omni 0.162 - OVL PAM-Audio：LCC 0.611 / SRCC 0.614，优于专门模型PAM的0.587；Cl
- **代码**：https://github.com/YuXiangLin1234/CoTTAGE | **Demo**：暂无

---
## [Beyond Controllability: Speaker Diversity in Instruction-Guided Text-to-Speech](https://arxiv.org/abs/2611.19030)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-17
- **一句话贡献**：本文首次系统审计指令引导TTS（ITTS）的输出说话人多样性，指出只看可控性会遗漏"重复同一粗粒度描述却生成雷同音色"的坍缩问题。作者先对11个说话人编码器做校准、筛选出8个可靠编码器，再以Emilia真人语音为基线（Vendi 68.3）用Vendi Score/MPCD对比7个开源ITTS系统，并按性别、年龄、口音、情感做属性条件分析。结果显示所有系统多样性显著低于真人，女性提示下多样性塌陷（
- **关键技术点**：现有ITTS评测聚焦指令遵循（可控性），无人将输出说话人多样性与真人基线对比，也无人分析其随属性取值的变化。批量合成语料依赖同一粗粒度描述（如"女声"）反复产出不同音色，若儿童或少数口音仅能生成有限音色，下游语音模型将继承该偏差。
- **主要指标**：- Vendi（真人基线）：68.3，7个开源系统全部低于基线且八个编码器上一致成立 - 女性vs男性Vendi：Qwen3-TTS 16.6对28.1（仅59%），7系统中5系统女性池更小 - 性别可控性：6/7系统双性别召回>0.88，唯VoxInstruct男性召回0.776 - 口音可控性：
- **代码**：https://github.com/dlion168/ITTS-Speaker-Diversity | **Demo**：暂无

---
## [21Codec: Decoder-side Speaker Control for Text-to-Speech](https://arxiv.org/abs/2611.24094)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-19
- **一句话贡献**：现有音频编解码器把说话人身份隐含编进离散 token，流式 TTS 解码时每个短块只能从局部上下文重推身份，导致同一句话的音色在块间漂移到不同说话人。本文提出 21Codec：一个 800 bps、50 Hz 帧率的流式编解码器，用对抗说话人分类器与 NANSY 式共振峰移位增广主动压制 token 流中的可恢复身份信息，再在解码器端通过 DiT 风格自适应调制注入 ECAPA-TDNN 说话人 
- **关键技术点**：自回归 TTS 普遍在离散音频 token 上运行，codec 成为管线中间表示；现有 codec 的解码器靠全局上下文推断偏静态的说话人身份，流式部署时被迫用短 chunk，每块重推身份导致可闻的音色漂移，与实时合成所需的短窗口根本冲突。作者主张这是表示问题而非解码问题。
- **主要指标**：- 身份控制：SMOS 中改写语音被判与参考同一的评分接近真人同说话人对；跨语言参考时与源的相似度等同真人异说话人对，重复测量 ANOVA 主效应大且显著 - 探针可恢复性：无条件基线探针唯一正确 265 人 vs 本方法 154 人，token 流可恢复身份信息显著下降（配对 McNemar p<
- **代码**：https://github.com/dcze4/21Codec（论文声明将发布） | **Demo**：暂无

---
## [InstructTTS-OPD: On-Policy Distillation for Multi-Objective Instruction-Following TTS](https://arxiv.org/abs/2611.33937)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-26
- **一句话贡献**：指令TTS需同时满足指令遵循（IF）、发音可懂（CER）、自然度（MOS），单一标量奖励GRPO联合优化时目标竞争产生跷跷板。本文将图像生成的在线蒸馏OPD迁入语音：各轴先训三个单目标GRPO teacher，再在学生自身SDE rollout上按速度场匹配融合；奖励逐轴选型（Qwen-Omni蒸馏代理替代Gemini judge r=0.95、WER去方言数据、DNSMOS替代有语言偏差的UTM
- **关键技术点**：标量化合并三目标丢弃方向信息，两轴分歧时贡献抵消、更新漂向最易改进目标；重加权只移动平衡点不消除张力，缺在连续速度场上表达折衷的融合机制。
- **主要指标**：- IF（Gemini判）：81.1，较标量GRPO 77.0提升4.1pp，逼近IF teacher上限82.1 - CER 2.25（标量GRPO 2.34）、DNSMOS 3.28（2.81→显著超base）、归一化Avg 0.82 vs 0.75 - 盲听偏好：after-RL较base净胜
- **代码**：暂无 | **Demo**：https://cucl-2.github.io/InstructTTS-OPD

---
## [A Head-Level Investigative Study of Self-Supervised Backbones for Synthetic Speech Detection](https://arxiv.org/abs/2611.34426)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-26
- **一句话贡献**：SSL骨干深伪检测研究长期止步于层级探针，层内12个注意力头谁在计算伪声判决无人知。本文首次在ASVspoof 5上对冻结WavLM-base与WavLM/Wav2Vec2做头级因果分析：逐头消融发现判决集中在少数检测头、另有头主动干扰，直接置零干扰头无需重训即相对降EER 13%（5.66→4.92）与22%（6.85→5.31）；并找到免探针注意力熵签名——伪声注意力更聚焦，144维熵值逻辑回
- **关键技术点**：层级探针确认证据集中在SSL中间层，但层一直被视为不可分割原子；模型对未见攻击泛化失效被怀疑与部分头有关，此前无人在反欺骗场景做头级考察。
- **主要指标**：- 剔除干扰头（无重训）：WavLM EER 5.66%→4.92%、Wav2Vec2 6.85%→5.31% - 熵签名：WavLM train→dev 5.95%（LOAO均值2.98）、Wav2Vec2 9.69% - 单头独立检测最优仅11.3%（全层5.4%）；攻击身份全头可解码76-82
- **代码**：暂无 | **Demo**：暂无

---
## [Evaluating Cine and Tagged MRI-to-Speech Synthesis with Complementary Metrics and MRI-Free Controls](https://arxiv.org/abs/2611.33786)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-26
- **一句话贡献**：舌运动MRI转语音合成过去用Corr2D绝对值夸耀影像贡献，但从不对照"不用MRI也能得到多少"。本文在同一骨干固定下构造两个仅用训练集录音的MRI-free阴性对照——静态平均谱基线与时间对齐队列模板，44人留一人交叉：从未见过MRI的模板Corr2D达0.745/0.664，静态基线占其87-89%；八次确认族对比中七次所有训练配置显著低于模板，CEPSTRAL/ESTOI全败。核心结论：绝对
- **关键技术点**：受试只念"a souk""a geese"两句节拍器脚本，队列模板即可命中大部分共有结构；被用的0.665-0.820 Corr2D来自被试内共享框架，混入了表征、语料与静态谱偏置三个非影像成分而无校准。
- **主要指标**：- 模板Corr2D 0.7445(a souk)/0.6638(a geese)全表最优；静态基线0.6631/0.5743（87-89%） - 训练配置cine 0.7393与模板打平（p=0.36），换硬件重训即显著落后（p=0.021）；a geese四配置0.586-0.626全落后（p<
- **代码**：暂无 | **Demo**：暂无

---
## [TAPD: TTS-Guided Acoustic Policy Distillation for Paralinguistic Generation in Speech Language Models](https://arxiv.org/abs/2611.36091)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-30
- **一句话贡献**：语音大模型后训练中，TTS合成数据SFT只是离线模仿，学生自身生成轨迹得不到任何声学反馈，情绪、语速、音量等副语言属性随自回归解码漂移。本文提出TAPD：将冻结的可控TTS（CosyVoice2/3）作为on-policy声学教师，对学生rollout按音频chunk打分，取新增尾部teacher-forcing NLL作局部化反馈，配合熵引导选择蒸馏更新学生。在UltraVoice上，7B学生S
- **关键技术点**：现有做法把可控TTS仅当离线数据生成器。论文验证：句级TTS NLL区分匹配/冲突指令的pairwise准确率仅60-70%，而对局部扰动可达95%以上，说明反馈必须沿轨迹局部化，句级或全局奖励信号粒度不足。
- **主要指标**：- IFR（CosyVoice3教师）：TAPD 68.90% vs SFT基线63.37%，+5.53点；CosyVoice2设置68.75%，+5.06点；教师上限75.64-80.68%。 - MOS：4.235 vs 基线4.154（原学生3.668）。 - 维度增益：音量+5.67、复合+
- **代码**：https://github.com/youngjay2431/TAPD | **Demo**：暂无

---
## [An evaluation study of consonants in synthetic speech: fricatives stand out](https://arxiv.org/abs/2611.36516)

- **方向**：语音大模型（TTS 评估） | **子方向**：TTS | **评分**：7/10 | **日期**：2026-11-30
- **一句话贡献**：合成语音与真人语音的差异究竟集中在哪类音段，长期缺乏音素类别层面的系统证据。本文将 11 个 TTS 系统（16 种配置，含 CosyVoice 2、FishSpeech、Qwen3-TTS 三个零样本克隆系统）与 VCTK/LJSpeech 真人语音配对，按五类辅音提取类特定声学特征，用成对 Wilcoxon 检验与分类器定位最可分的类别。结果表明擦音是最具判别力的辅音类：六特征分类器 AUC 
- **关键技术点**：现有合成语音评估多停留在整句级 MOS 或全局嵌入层面，难以回答伪影具体落在哪类音段上；此前关于擦音可分性的初步工作仅覆盖单一说话人与四个旧系统，五类辅音在判别力上缺乏受控的量化对比。
- **主要指标**：- 类别特定特征分类 AUC：擦音 0.95（AP 0.93、EER 0.12）、塞擦音 0.85、塞音 0.83、近音 0.76、鼻音 0.71；共享单元配对比较中擦音领先塞擦音 0.09、塞音 0.11 - 类中性基线：LFCC 下擦音 0.98，高于塞音与鼻音（各 0.95）；MFCC 下擦音
- **代码**：暂无 | **Demo**：暂无

---
## [BA: Right Words, Wrong Dialect. Standard Metrics Pick the Wrong Model for Egyptian Arabic Voice Cloning](https://arxiv.org/abs/2612.01343)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-02
- **一句话贡献**：针对埃及阿拉伯语零样本语音克隆，发现 CER、说话人相似度、DNSMOS 三个标准指标对方言完全失明：按最低 CER 选出的 Chatterbox V3 方言份额仅 21%（真实口语校准值 90%），母语盲听埃及度只有 1.96/5。为此构建方言感知评测框架——两个方言分类器加"先下方言门槛再排序"的选择规则，并用 bootstrap 证明按任一标准指标选模型失败率达 72%-99%。进一步构建 
- **关键技术点**：埃及口语有独特音系（jiim 读 [g] 非 [dʒ]，qaaf 读声门塞音非 [q]），MSA 或黎凡特发音逐词正确却"听着就不对"。现有开源模型宣称支持埃及方言，但选型只依赖无方言维度的指标，且多数微调模型（NAMAA、lahgtna-chatterbox）训练数据无文档、不可审计。
- **主要指标**：- CER：BA 在 held-out 上 0.060→0.029（p=0.010），数字句 0.136→0.080 - ECAPA 相似度：0.710→0.768（p<0.001；同说话人天花板 0.870） - 方言份额：BA 91% vs Chatterbox V3 26%（分类器 1）；盲听
- **代码**：https://huggingface.co/mahmoudalyosify/BA | **Demo**：https://huggingface.co/spaces/mahmoudalyosify/BA

---
## [EduCS: A Mandarin-English Code-Switched Educational Corpus with IPA Annotations for Speech Generation](https://arxiv.org/abs/2612.05123)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-04
- **一句话贡献**：针对LLM式TTS缺乏高质量中英码切换训练数据的问题，科大讯飞从真实双语课堂长录音构建1456.65小时教育语料EduCS：306,055条语句、21位说话人、码切换占比83.55%，并首创IPA音标注释维度（29,029条含119,510个IPA片段）。配套EduCS-eval与EduCS-eval-IPA两套生成评测集。微调CosyVoice3与dots.tts-soar后，码切换测试集WER
- **关键技术点**：现有码切换语料（TALCS、CS-Dialogue）主要面向ASR，语句短、缺标点与音标注释；而双语教学要求单句内完成中文讲解、英文示例到IPA发音示范的自然切换，现有数据无法支撑生成模型学习过渡、停顿重音与准确音素发音。
- **主要指标**：- EduCS-eval WER：CosyVoice3官方3.632%，+TALCS 3.333%，+EduCS-sub 2.604%，全量2.461%；等时长对比优于TALCS 0.729个百分点 - SeedTTS-zh WER：1.222→1.105（全量EduCS），TALCS反而劣化至1.
- **代码**：暂无 | **Demo**：https://ryuclc.github.io/EduCS-demo/

---
## [Learning to Speak Before Learning to Read: Conversational Speech Pretraining for Text-to-Speech](https://arxiv.org/abs/2612.05410)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-04
- **一句话贡献**：针对传统TTS训练语料以朗读式语音为主、缺乏真实对话的填充词、停顿与韵律节奏的问题，本文提出Caesura：先在约96k小时无标注对话语音的codec token上自监督预训练515M循环transformer，再以零初始化方式接入文本分支，在7053小时转录语音上微调，使"读"延续"说"的时序先验。实验显示预训练版较同预算从零训练版降低codebook 1-7声学损失0.86 nats，UTMO
- **关键技术点**：朗读式语料使零样本TTS语调生硬、缺少对话节奏；现有语音预训练多面向理解任务或仍受文本监督约束，纯音频对话预训练能否直接惠及TTS生成此前缺乏受控验证。
- **主要指标**：- UTMOS：预训练版3.76/3.21 对从零版2.84/2.46（比较集/留出集），自然度约+0.9。 - Codebook 1-7交叉熵：3.80 对 4.66（−0.86 nats）。 - 与商用对比（30条文本）：best-of-5 WER 0.016，vs ElevenLabs ele
- **代码**：https://github.com/Manifestro/caesura | **Demo**：https://manifestro.io/models/caesura

---
## [EmoPilot: Label-Free Emotion Cue Prediction for Zero-Shot Text-to-Speech](https://arxiv.org/abs/2612.05671)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-04
- **一句话贡献**：零样本 TTS 可克隆音色，但情感控制仍需为每句话手工挑选参考语音提示，而离散情感标签或 VAD 数值会把声学上细腻有别的表达压进同一类别。本文提出 EmoPilot：一个凭目标文本单独或加说话人提示预测 TTS 后端嵌入空间中情感线索向量的前置模块，监督信号仅来自配对音频的情感嵌入，无需情感标注，支持检索真实提示与直接条件化两种推理模式。在 MSP-Podcast 与 IndexTTS2 上，最
- **关键技术点**：长文本合成的情感表达需逐句更换情感提示，人工选择成本高；现有自动方法将文本映射为符号标签或 VAD 维度再检索，类别抽象丢失细微韵律差异。论文指出 F5-TTS 对情感副语言细节控制有限，CosyVoice3 在文本与目标情感无关时准确率下降。
- **主要指标**：- Prompt-CoS：L0-RET-TTF 0.81±0.14，高于 VAD 条件 VTF 0.66、纯文本 FFN 0.45、LLM-VAD 0.40、随机 0.39 - Gen-CoS：L0-DIR-TTF 0.77、L0-RET-TTF 0.75，对比说话人仅提示基线 0.64 提升 0.
- **代码**：暂无 | **Demo**：https://emopilot-demo.pages.dev/

---
## [DAR-Dub: A Multi-Agent Director-Actor-Reviewer Framework for Scenario-level Emotionally Consistent Movie Dubbing](https://arxiv.org/abs/2612.06997)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-07
- **一句话贡献**：现有配音方法把剧情当作孤立句处理、以开环跨模态映射直接生成，难以在整个对话场景内保持情绪一致。本文提出DAR-Dub，将电影配音重构为Director-Actor-Reviewer闭环协作：Director用多模态大模型做全局情绪引导，Actor经EmotionGateformer生成情绪向量驱动合成，Reviewer以语音质量反馈迭代修正并将合格样本缓存进场景缓冲区。作者同步构建了100部动画电
- **关键技术点**：Neural Dubber、StyleDubber等方法聚焦句级对齐与音色情绪模仿，AuthenticDubber虽引入Director-Actor范式但仍为开环、缺少反馈修正；已有数据集（V2C-Animation、GRID）忽略剧本驱动的多说话人交互与场景动态，长对话中情绪轨迹易漂移。
- **主要指标**：- EMO-ACC：52.53%，较最强基线AuthenticDubber（47.37%）提升5.16个百分点 - SEACCC/SECT：0.752/0.023（基线最优0.692/0.039；去掉Reviewer降至0.714/0.027） - WER 24.31%、SECS 83.51、MCD
- **代码**：暂无 | **Demo**：暂无

---
## [Multiple Instance Learning for Interpretable Frame-Dependent Synthetic Speech Detection](https://arxiv.org/abs/2612.07309)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-07
- **一句话贡献**：现有合成语音检测器多为不透明的整句二分类，SHAP/Grad-CAM 等事后归因解释的并非决策真正依赖的量。本文将检测建模为多示例学习（MIL），在 bag 级最大、局部性、帧间独立三条假设下推导出参数自由的 noisy-OR 聚合，使逐帧伪造概率本身就是决策依据，实现"构造上可解释"。模型用冻结 XLS-R 加位置级帧头，配合拼接/乱序 locality 训练协议。ASVspoof 2019 L
- **关键技术点**：法证场景需要说明录音中哪些片段支撑判决。整句分类器+事后归因的解释与决策路径不一致，且不保证模型真的聚焦局部区域，故需让帧级分数直接构成决策。
- **主要指标**：- ASV19 LA eval EER：3.81%（original P），略逊 SSL-ASP 2.97% - ASV21 DF hidden EER：8.95%（shuffle E），较基线 12.12% 降 3.17 个百分点；LA hidden 12.28% 对 14.08% - 自然阈值 
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond Mel-Spectrograms: Continuous Codec Latents as Acoustic Targets for Alignment-Free Flow-Matching TTS](https://arxiv.org/abs/2612.12071)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-09
- **一句话贡献**：E2、F5-TTS、A-DMA 等流匹配 TTS 几乎都以 mel 谱作为声学生成目标。本文提出用 AudioDec 编解码器量化前的连续潜变量在 A-DMA 框架内替代 mel 目标，并经冻结的 codec 解码器重建波形。在 LibriSpeech-PC test-clean 上，该方法取得 WER 1.74%、UTMOS 4.16，优于 mel 基线的 2.24% 与 4.05；23 人主观
- **关键技术点**：现有 alignment-free 流匹配 TTS 的生成目标集中于 mel 谱，而 mel 并非为生成建模设计，还需外接声码器，存在目标与解码器失配问题。论文探讨为波形编码而学习的连续神经 codec 表征能否直接充当流匹配空间的声学目标。
- **主要指标**：- WER：1.74% vs mel 基线 2.24%；CER 0.54% vs 0.87%（Faster-Whisper large-v3） - UTMOS：4.16 vs 4.05；MOS：4.14±0.35 vs 3.90±0.29（23 人，t(22)=2.23） - SIM：0.564 v
- **代码**：暂无 | **Demo**：暂无

---
## [Beyond Hard Transcripts: A Continuous Interface to Pre-trained TTS for Dysarthric Speech Reconstruction](https://arxiv.org/abs/2612.12745)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-09
- **一句话贡献**：论文针对构音障碍（dysarthric）语音重建中 ASR-TTS 级联误差传播、直接 S2S 又要同时"猜词+自然生成"的两难，提出 CP-DSR 框架。其核心是以 CTC 对齐把 SSL 编码器特征按连续非空白标签 run 池化为内容锚定的压缩向量，经 adaptor 映射成预训练 TTS 的连续软前缀，再用 ASR 引导的 GRPO 精修可懂度。在 TORGO 上最优变体达 30.43% W
- **关键技术点**：病理语音构音不精确、时长异常，硬转录文本接口会把识别错误直接灌入合成端；而端到端 S2S 需同时从受损语音恢复目标词并重建韵律，负担过重。已有方法把语言对齐与声学渲染耦合在同一离散瓶颈上，难以兼顾内容忠实与自然度。
- **主要指标**：- TORGO WER：CP-DSR(CosyVoice2) 30.43%（0.3043），较最强基线 Fine-tuned ASR-TTS 40.51% 绝对降 10.08、相对降 24.9% - UASpeech WER：CP-DSR 57.38%，优于 EA-VAE 62.19%（绝对降 4.
- **代码**：暂无 | **Demo**：https://mors20.github.io/CP-DSR/

---
## [Irodori-TTS v5 Technical Report](https://arxiv.org/abs/2612.20156)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-15
- **一句话贡献**：本文提出开源日语TTS系统Irodori-TTS v5，针对现有开放模型汉字多音误读频发、日语表现力控制欠缺的问题。采用流匹配扩散Transformer生成32维语义对齐audio VAE的连续latent，单模型统一零样本音色克隆（≤120秒参考）、文本描述voice design、风格caption、文内标签与录音续写五种控制。训练数据约12.3万小时，caption/tag由微调的Qwen3
- **关键技术点**：当前开放TTS多为离散token自回归语言模型；日语汉字读音高度依赖上下文，模型不经phonemizer直读原文时多音误读成为特征性错误，且voice/style自然语言控制在日语上远落后于英中。
- **主要指标**：- 朗读准确率（无参考）：95.09%，超次优Fish Audio Drama 3的92.88%达2.21个百分点；有参考95.00% vs 94.03% - 特殊读法准确率：88.60%，显著高于全部基线（最高83.01%）；Text CER 3.96% - 音色克隆：参考1条至120秒，CAM+
- **代码**：https://github.com/Aratako/Irodori-TTS | **Demo**：暂无

---
## [Small Enough for One Core: Multilingual Streaming TTS with 4.6M Parameters](https://arxiv.org/abs/2612.24460)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-15
- **一句话贡献**：本文提出仅460万参数的多语言流式TTS系统，解决大模型克隆TTS需GPU、小模型仅支持单语言固定音色且必须整句输入的两难。架构含音素编码器、时长/韵律预测器、声学栈与可微软源-滤波器声码器，声音与语言以嵌入表行注入，123小时免费授权数据训练8语言88音色。平均WER 2.4%，单核CPU达16–69倍实时、首音频延迟13–32毫秒；5.0M克隆变体在零样本WER上优于XTTS-v2与OmniV
- **关键技术点**：XTTS-v2、OmniVoice等克隆系统需数亿参数与GPU；1–20M级CPU模型则单语言、固定音色、非流式。三大障碍：同一权重须容纳8语言发音与88音色而无双语数据；整句注意力在部分文本下输出不一致；无网络上采样时帧内数百参数须承载全部声学属性。
- **主要指标**：- 平均WER：2.37%（阿拉伯语最差5.1%，西班牙语最优0.8%） - 推理：单核16–69倍实时，首音频13–32ms - 对比Piper（≤16M）：WER低0.92点；对比MMS-TTS（36.3M）：低6.73点 - 零样本克隆：mean WER 2.5%/3.7% vs XTTS-v
- **代码**：https://github.com/andrijaster/small_tts | **Demo**：https://arxiv.org/audio/2612.24460

---
## [PromptDub: Multimodal Director Prompts for Expressive Dubbing Resynthesis](https://arxiv.org/abs/2612.29967)

- **方向**：语音大模型 | **子方向**：TTS | **评分**：7/10 | **日期**：2026-12-21
- **一句话贡献**：针对表现力配音重合成依赖静态情绪标签或纯文本提示、难以复现源表演情绪弧线的问题，本文提出 PromptDub：一个多模态"配音导演"流水线，将视频、源音频与剧本两阶段转换为简洁可编辑的自然语言导演提示，再条件化 LLM 基 TTS 进行表现力合成。在 MELD-ST 基准上，全局情绪相似度 EmoSim 升至 0.90（基线 0.87），情绪轨迹 DTW 距离最多降低 54%，人类 ABX 偏好率
- **关键技术点**：现有表现力 TTS 以离散标签、全局提示或话语级风格嵌入控制情感，存在三大缺口：缺乏多模态证据支撑、难建模句内情绪演化、控制信号不可解释/不可迁移；而人类配音正是依靠场景视觉与声音演绎线索完成表演。
- **主要指标**：- EmoSim：0.90（两基线均 0.87） - 情绪轨迹 DTW：15.75，较 EmoVoice 34.07 降 54%、较 ParlerTTS 30.12 降 48% - Valence DTW 1.32/MAE 0.18，Arousal DTW 1.39/MAE 0.14 - AutoP
- **代码**：暂无 | **Demo**：https://anonymousis23.github.io/demos/promptdub/

---
