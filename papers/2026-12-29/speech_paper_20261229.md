# 2026-12-29 语音论文速递

**共收录**: 23 篇 | **语音大模型**: 13 篇 | **语音前端**: 10 篇

> 目标日期 2026-12-29（北京时间）arXiv 语音相关论文共命中 23 篇。
> 以下是按评分排序的结果。

---

## 语音大模型

## [1] LLaDA3.0-Live: Listening, Speaking, and Delegating in Real-Time Full Duplex

**arXiv ID**：2612.44721 | **方向**：语音大模型

**作者**：Haoxing Chen, Kun Chen, Xueyi Chen, Zhiyu Cui, Jinjie Gu, Zhenzhong Lan, Jianguo Li, Pengcheng Zhu 等36人

**机构**：Inclusion AI、蚂蚁安服、Venus Team（蚂蚁集团）

**发布日期**：2026-12-29 | **论文**：https://arxiv.org/abs/2612.44721 | **PDF**：https://arxiv.org/pdf/2612.44721.pdf | **代码**：https://github.com/inclusionAI/LLaDA3.0-Live | **Demo**：https://huggingface.co/inclusionAI/LLaDA3.0-Live

### 📌 简介
针对现有语音智能体多为半双工、无法处理抢话/插话/附和等真实对话现象的问题，本文提出开源全双工语音到语音模型LLaDA3.0-Live：以流式编码器（0.6B）、7.9B MoE Thinker（激活1.3B，块扩散自投机解码）与Qwen3-TTS基底的流式Talker构成统一因果时间线上的听-说-委派框架。模型在Artificial Analysis对话动态指数达94.3、Full-Duplex-Bench v3达53.0%，打断延迟600ms、恢复延迟990ms，Talker首帧约10ms，MMAU音频理解78.90居首。

### 🔧 技术方案

**问题背景：** 主流语音智能体本质是轮流式半双工，难以容纳犹豫、重叠语音、backchannel与打断；已有全双工方案要么牺牲推理能力，要么依赖外部VAD级联导致延迟与状态不一致。

**模型架构：** 三件套：①流式音频编码器，由Qwen3-Omni的AuT初始化（0.6B），Fbank经8×Conv2D下采样至12.5Hz（80ms/token），MLP投影进LLM空间；②Thinker骨干为Ling3.0-tiny（7.9B总参/1.3B激活），24层按3:1交错KDA线性注意力与Gated MLA，MoE每层128路由专家+1共享专家、激活8个；③Talker基于Qwen3-TTS-12Hz-1.7B，28层骨干预测首码本，另加4层共享+15层码本专属的多码本预测（16码本@12.5Hz），因果codec解码器输出24kHz波形。推理侧客户端以400ms块流入，Thinker每块预测listen/silence/response/backchannel四态并输出至多5个语音token，委派内容包裹于`<delegation>`标签且不参与合成。

**核心创新：** (1) 统一因果时间线上的感知-生成-委派对齐：编码器、Thinker、Talker共享同一token时钟，每块音频仅编码一次，实现真正异步全双工而非VAD模拟。(2) 扩散驱动的自投机解码：共享骨干内并行BD起草路径（块内双向BiKDA）+AR验证路径，接受最长匹配前缀，无需独立草稿模型，TPF达2.63。(3) 表达式流式合成：指令可控音高/响度/语速/9类情绪/11类副语言/8种方言，首帧约10ms。

**训练策略：** AR与块扩散联合训练：ℒLM=ℒAR+0.3ℒBD，块大小B=8，L2R随机后缀掩码并对早期位置重加权。Thinker四阶段预训练：S0对齐10B token（仅训投影器）→S1多模态450B（300B文本+150B语音，seq 8192）→S2长上下文100B（seq 32768）→S3自投机100B；后训练含通用SFT、全双工交互SFT（多智能体角色扮演委派数据）与面向延迟/轮次/委派准确率的RL。Talker三阶段：约500万小时预训练→1.1万小时指令/方言中训→约100小时目标音色后训；数据用FireRedVAD切分、强制对齐与Qwen3.5-Omni-Plus情绪标注。

### 📊 实验结果
**数据集**：MMAU/MMSU/BBA音频理解、CoVoST2翻译、AISHELL-2/WenetSpeech/LibriSpeech等ASR、Seed-TTS-Eval/Long-TTS-Eval合成、Full-Duplex-Bench v1.0/1.5/v3与τ-Voice全双工委派。

**主要指标**：
- 对话动态指数：94.3（轮次0.97、backchannel 0.97、打断0.91）
- Full-Duplex-Bench v3 Pass@1：53.0%，工具选择F1 92.6–93.8%
- MMAU：78.90（最优）；BBA：98.10（较最强双工基线+31.0）
- 延迟：打断600ms/恢复990ms；Talker首帧约10ms；FDB v1.0响应0.73s
- ASR：LibriSpeech test-other WER 3.43%；Seed-TTS CER 1.10%/WER 1.56%
- 关键对比：文本基准16项中11项领先全双工模型，AIME-25超基线17.13分；吞吐426 TPS，较Step-Audio2-mini快5.21×

**是否开源**：是，模型权重与代码开源（CC BY 4.0）。

### ⭐ 评分：9/10
评分理由：首次将块扩散自投机解码引入全双工S2S系统并在统一因果时间线上同时解决听、说、委派三个问题，架构设计完整且工程细节透明。评测覆盖理解、生成、双工、委派四类基准、基线对比充分，关键指标（94.3对话动态、53.0% FDBv3）显著领先。千毫秒级延迟与10ms首帧具备直接落地价值，且已完整开源。扣分在于委派任务τ-Voice总体仅18.6%、方言指令跟随58.4%仍偏低，扩散-AR联合训练收益的消融覆盖不够全面。

---

## [2] LongSpeak: Mitigating Error Accumulation in Continuous Autoregressive Models for Long-Form TTS

**arXiv ID**：2612.42061 | **方向**：语音大模型

**作者**：Yiqing Lu, Jiaxin Li, Chen Ye, Ziqi Liang, Tao Zhang, Jinyan Chen, Guanjun Jiang

**机构**：阿里巴巴 Qwen 事业部

**发布日期**：2026-12-29 | **论文**：https://arxiv.org/abs/2612.42061 | **PDF**：https://arxiv.org/pdf/2612.42061.pdf | **代码**：暂无 | **Demo**：https://glue-yqlu.github.io/LongSpeakDemo/

### 📌 简介
针对连续自回归 TTS（如 DiTAR 类架构）在长文本朗读中出现的"文字超前于语音"错位与自条件导致的音色漂移两类误差累积问题，本文提出 LongSpeak：以自适应交错（Adaptive Interleaving）让模型按自身节奏主动请求下一段文本，并用以真实续读为监督目标的在线策略续读训练（On-Policy Continuation Training）对齐训练与推理分布。在自建 Long-VoiceClone-ZH 基准（750 对）上，LongSpeak CER 为 7.29%（VoxCPM2 为 7.57%），而说话人相似度衰减仅 0.0513，较 VoxCPM2 的 0.2413 缩小约 79%，速度分歧降低 78.9%。

### 🔧 技术方案

**问题背景：** 连续 AR TTS 依赖 LM 状态携带近期声学 patch 与文本进行自回归生成，长文本下出现漏读/错读与渐进式音色漂移两种退化。固定文本-语音调度无法响应停顿导致的节奏偏移，且训练只见真实语音历史、推理却以自生成历史为条件，造成分布失配放大误差。

**模型架构：** 沿用 DiTAR 的 patch 式设计：内部波形 VAE 在 24 kHz 下每 600 样本（25 ms）产出 32 维潜变量；四层 Llama 型聚合编码器把 8 帧 40 Hz 特征压缩为单个 200 ms patch 嵌入，并经残差 FiLM 层用 prompt 的 x-vector 调制音色；28 层 LM（由 Qwen3-1.7B 初始化）条件化六层 DiT 生成下一 patch。

**核心创新：** (1) Adaptive Interleaving：将文本按停顿/标点分块（约 2–10 token，不切词），训练时在估计文本超前 0.4–0.8 s 的随机边界插入文本块，LM 共享分类头以交叉熵预测"切换/继续"动作；推理无需时间戳或预设超前量，模型自行决定何时请求文本。(2) 误差的分解分析：给出文本超前量递推式，并将 flow-matching 损失分解为目标精度项与跨历史"分歧项"，指出只在真实历史上训练会纵容不同自历史下速度不一致。(3) On-Policy Continuation Training：取同一说话人相邻录音 A、B，模型以在线策略自由朗读 A（含采样 patch 与时序），去除衔接标记后以 B 的真实录音续读为固定监督目标计算声学损失，且梯度可回传至处理 A 的聚合编码器，使模型学会在自己造成的节奏偏移上继续稳定输出。

**训练策略：** 数据为 100 万小时中英短语音（≤30 s）加 6 万小时中文长录音（≤120 s）。AdamW，全局 batch size 64，序列长 11,520；三阶段：60,000 步初训（lr 1e-4→5e-5）、70,000 步加 KV 窗口（10 块）与 RoPE 距离上限 256（lr 5e-5→3e-5）、1,000 步后训练（lr 3e-5→1e-5）。总损失 L = L_diff + 0.25·L_text_action + L_audio_action；任务采样为 80% 续读、10% 标准 TTS、10% 长文本 TTS；A 段 30–100 s、B 段 ≥5 s、每音频块 rollout 上限 150 patch；推理 10 步扩散、每块最多 200 patch（40 s）。

### 📊 实验结果
**数据集**：自建 Long-VoiceClone-ZH：250 篇 Long-TTS-Eval 中文段落（154–2,438 字，六体裁、五长度组）× 3 条 prompt（取自 Emilia-ZH 与 DiDiSpeech-2，4–7 s，DNSMOS 与 CAM++ 筛选），共 750 对；短文本用 Seed-ZH。

**主要指标**：
- CER：LongSpeak 7.29%，VoxCPM2 7.57%，dots.tts-soar 58.35%，固定 2:1 交错 53.24%
- 平均 SIM：0.7474（VoxCPM2 为 0.6219）；SIM Drop：0.0513（VoxCPM2 为 0.2413，缩小 79%）
- CER≥20% 的朗读数：31/750（VoxCPM2 为 81；消融链 24.16%→16.06%→15.57%→7.29%）
- 文本超前中位数在 120 s 后仍保持约 0.55 s（固定 2:1 达 103.55 s）；在线策略使速度分歧降 78.9%（2.057→0.433×10⁻³）
- Seed-ZH 短文本：CER 1.04%、SIM 0.742；共生成 44.4 小时语音，均值 213.1 s

**是否开源**：提供 Demo 页与基准索引文件 Long-VoiceClone-ZH.tsv，未给出模型代码仓库。

### ⭐ 评分：8/10
评分理由：首次把长文 TTS 退化系统归因为"时序错位 + 自条件分歧"两种独立机制并给出损失分解分析，理论动机扎实；Adaptive Interleaving 与 On-Policy 续读训练均是针对误差累积的实质性设计，消融链条完整、指标提升显著（CER 24.16%→7.29%、SIM Drop 降 79%）。局限在于基准为自建且仅中文、模型权重与代码未完全开源，与 VoxCPM2 的 CER 优势微弱。整体属长-form TTS 方向的高质量实用贡献。

---

## [3] OMNIVIA Technical Report

**arXiv ID**：2612.45296 | **方向**：语音大模型

**作者**：Alexander Kapitanov, Aleksei Minin, Ilya Borovik, Vitalii Farkhitdinov, Ruslan Kalimullin 等（RnD Wave Team）

**机构**：ai-forever / RnD Wave（论文按贡献分组署名，未列正式机构归属）

**发布日期**：2026-12-29 | **论文**：https://arxiv.org/abs/2612.45296 | **PDF**：https://arxiv.org/pdf/2612.45296.pdf | **代码**：https://github.com/ai-forever/russian-omni-duplex | **Demo**：https://mlrnd.ru/?technology=omnivia

### 📌 简介
针对俄语实时全双工语音对话中"边听边说、附和与插话区分、响应时机"三大难题，OMNIVIA 提出模块化 Thinker+Talker 串联架构：外部 LLM（Thinker）负责内容生成，约 3B 的 Talker 以 80ms 步长同步完成流式识别、语音合成与 8 类对话状态控制。配套自然对话标注与合成全双工两条数据管线，并用帧级奖励 GRPO 强化对话动态。在自建的俄语 Full-Duplex-Bench-v2 上平均回合得分 4.48/5，RL 后及时附和率从 1.6% 升至 37.5%，插话停说延迟降至 92.5ms，INT8 量化后可在 10GB 显存 RTX 3080 实时运行。

### 🔧 技术方案

**问题背景：** 半双工轮替系统无法处理重叠语音：附和误判为插话会打断自身输出，响应过早截断用户、过晚则延迟增大。现有全双工模型将内容与话轮控制耦合在同一 LLM 内，难以替换语言模型且缺乏俄语资源与低算力部署方案。

**模型架构：** 基于 SALM-Duplex 改造的 12.5Hz（80ms）步长网格。Thinker 为可热插拔 LLM/VLM，仅通过纯文本接口与 Talker 交互。Talker 由 Qwen2.5-Omni-3B 骨干初始化：前 33/36 层 Transformer 共享，控制头与声学头各独占末 3 层副本+归一化，实现解耦微调。控制头每 80ms 输出 8 个状态 token（等待/用户说话/BOS/助手说话/插话/EOS/助手附和/用户附和）；声学头并行预测 NanoCodec 4 组码本（12.5Hz）；流式 Conformer 编码器提前于 ASR 感知话轮时机，GigaAM v4 RNN-T 并行转写确认词送 Thinker；音色克隆用≤20s 参考音频的 codec 码前置上下文并以 TitaNet-L 说话人向量逐步注入防漂移；输入 16kHz、输出 22.05kHz。

**核心创新：** (1) 文本接口解耦 Thinker-Talker：话轮控制完全归 Talker，换语言模型无需重训语音模块，且原始音频不出本地（隐私+成本优势）。(2) 双数据管线：自然侧用 NVIDIA Sortformer/Nemotron 3 重说话人分离、MossFormer2 重叠语音分离、8 类交际事件词表标注约 3.8 万小时俄语双人对话；合成侧以 135 话题目录程序化拼装脚本、按 5 小时真实对话经验分布采样停顿，并将让位点对齐到可区分插话/附和的识别点（约 48.5 万条、1 万小时）。(3) 帧级奖励 GRPO：组内归一化优势按事件回溯加权到触发帧，配合固定解码控制器屏蔽非法动作、附和 logit 偏置与 BOS 时机奖励，直接优化对话动态而非文本质量。

**训练策略：** 阶段一：75% 对话+25% 转写录音联合训练，损失=4 码本交叉熵均值+加权控制 token 交叉熵。阶段二：加入合成数据、状态词表扩至 8 类，32×H100、BF16、AdamW（β1=0.9, β2=0.98），lr 预热 500 步至 1e-4 后余弦衰减，梯度裁剪 1，单卡每 batch≤120s 音频、4 步梯度累积，共 66.5k iter；codec 与 Conformer 冻结。阶段三A：冻结共享骨干独立微调各头（合成:自然=0.8:0.2）。阶段三B RL：400 片段单遍、24×H100，rollout 温度 1.25，G=8/4，50 次更新，骨干副本 lr 1e-6、KL 系数 0.02。部署：共享骨干线性层对称逐通道 INT8（省约 50% 显存）+CUDA Graphs，Thinker 置于独立服务器。

### 📊 实验结果
**数据集**：自建俄语 Full-Duplex-Bench-v2 改编版（152 场景、601 回合）；训练语料为约 3.8 万小时自然双人对话+48.5 万条合成全双工对话（约 1 万小时，24kHz 立体声）；RL 评估 96 通电话、192 对比续写对；人工一致性 510 段对话。

**主要指标**：
- 平均回合得分：4.48/5（适宜及时 4.61、指令遵循 4.35、安全 1.99/2）
- 平均响应延迟：1.00s；漏请求率 0.21%；83.06% 情形在用户说完后才开口
- 音质：NISQA 3.44，UTMOSv2 1.74；INT8 相对 BF16 无统计显著差异
- RL 消融：及时附和 1.6%→37.5%（+35.9pp）；插话后模型继续说话时长 222.5ms→92.5ms（−130ms）；用户停顿时抢话 10.9%→3.1%
- 关键对比：与 Moshi 等同类系统相比，唯一同时具备 80ms 步长、全模态、可换 LLM、对话动态 RL 与俄语支持的模型

**是否开源**：代码与模型开源（GitHub ai-forever/russian-omni-duplex，CC BY-NC-SA 4.0 非商用），提供在线 Demo，并开源俄语 FDB-v2 基准改编。

### ⭐ 评分：8/10
评分理由：工程与数据贡献扎实——双管线标注/合成体系、解耦头微调和帧级 GRPO 均为全双工语音的实质性创新，且 RL 前后消融数据（附和率+35.9pp）说服力强。低显存实时部署与完整开源显著提高实用价值。局限在于仅有单一 4.48/5 的自建基准、缺与 Moshi/dGPO 等外部系统的头对头定量对比，俄语限定和自动评委与人工感知相关性弱削弱了评测充分性。

---

## [4] Chronicle: A Unified Data, Post-Training, and Evaluation Framework for Real-Time Dual-Brain Voice Agents

**arXiv ID**：2612.41890 | **方向**：语音大模型

**作者**：Yangzhuo Li, Yifu Chen, Shengpeng Ji, Shangyue Jia, Liumeng Xue, Hongchen Pan, Haorong Ying, Changhao Pan, Jingyu Lu, Tianle Liang, Wenrui Liu, Fei Liu, Sitong Cheng, Lin Li, Qingyang Hong

**机构**：南京大学、厦门大学、浙江大学

**发布日期**：2026-12-25 | **论文**：https://arxiv.org/abs/2612.41890 | **PDF**：https://arxiv.org/pdf/2612.41890.pdf | **代码**：https://github.com/NARUTO-2024/Chronicle | **Demo**：https://naruto-2024.github.io/chronicle.github.io/

### 📌 简介
Chronicle 针对实时语音智能体"快思考前端+异步后端"双脑架构缺乏统一基准、数据构造方法与超越SFT的后训练手段三大瓶颈，提出覆盖数据合成、后训练与评测的一体化框架，并构建含1,007个实时沙箱实例的WavAgentBench。框架包含全双工前端、可插拔后端与协调harness，配合反事实在线RL（谓词图过程奖励+兄弟分支回放）。Chronicle-Gander达54.7%单任务E2E成功率，接近文本上限78.0%，远超基座Gander的38.5%；模拟后端实现73.85倍rollout加速。

### 🔧 技术方案

**问题背景：** 现有双脑语音智能体评测割裂、无法在真实沙箱中公平对比协调行为；缺乏系统化交互数据构造方法论；后训练基本止步于SFT，无法优化多轮委托-调解链条中的因果错误归因。

**模型架构：** 三组件架构：全双工多模态前端F（感知语音/视觉、维护本地工具集、负责对话/路由/调解）、冻结的可插拔通用智能体后端B（如Codex、Claude Code，在隔离沙箱异步执行）、协调层harness R（全局任务账本、并发控制、异步消息投递）。行为空间含层级路由（直聊/本地工具/异步委托）、13种委托后调解行为及Unary/Compound/Dual多任务拓扑。数据管线由离线用户行为规格、在线agentic用户模拟器（异构教师池+Qwen3-TTS语音合成，五步事件驱动循环）和五阶段活沙箱采集组成；模拟后端以真实环境锚点+8种违规状态替代容器，实现73.85倍加速。

**核心创新：** (1) WavAgentBench：首个统一双脑行为空间、在15个真实软件工程/通用环境中运行的活沙箱基准，1,007实例含749单轮快照与258端到端任务，以容器原生校验器判分而非LLM评审。(2) Agentic用户模拟器+零容器模拟后端：三层校验的事件驱动模拟用户与人工轨迹一致性达84%（静态LLM脚本仅18%），模拟后端E2E成功率58.7%反超真实管线54.7%，使RL rollout成本降低两个数量级。(3) 反事实在线RL：谓词图过程奖励将终端与节点级优势解耦（R=0.6·y+Σr），兄弟分支从首个错误委托快照注入教师修正动作回放，因果确认失败轮次，五通道独立归约配合Dual-Clip PPO。

**训练策略：** 三阶段：Stage 1 全双工omni交互SFT，1,905.9K样本（22,592.9小时），四类配比：流式视觉57.8%、全双工控制23.2%、口语知识9.4%、基础agentic 9.5%。Stage 2 多范式路由混合SFT，118,721条（双脑协作36,485、本地工具路由9,284、全双工流式46,552、通用口语QA 26,400），在1s因果帧流式范式与40,960-token轮次协作范式上联合训练。Stage 3 反事实在线RL：720任务组×G=4共2,880条rollout，90步，四类任务占比50%/16.7%×3；成功轨迹回报落于[0.6,1.0]、失败落于[0,0.4]零重叠。

### 📊 实验结果
**数据集**：WavAgentBench（1,007个活沙箱实例：200单任务+58多任务端到端，749单轮；源自SWE-smith等8个软件工程套件与Agent World Model等7个通用环境）；外部基准VoiceBench、Full-Duplex-Bench v3、τ-Voice 2.0

**主要指标**：
- 单任务E2E成功率：Chronicle-Gander（RL）54.7%，vs 基座Gander 38.5%（+16.2pp），vs GPT-Realtime-2.1 54.3%，文本上限78.0%
- Turn级评分66.6%，UX 3.72（基座Gander仅2.38）
- RL消融：SFT基线42.6%→完整RL 54.7%；去兄弟分支−9.3pp；仅按轮奖励崩溃至20.4%
- 模拟后端：20.8s/组 vs 真实1,533.8s/组（73.85×），E2E 58.7% vs 54.7%
- 外部迁移：VoiceBench宏平均68.9→72.7；FDB v3工具选择F1 75.9%→92.7%，Pass@1 40.0%→57.0%；双harness训练将跨harness方差从53.7pp压至0.3pp
- 代价：FDB v3轮次接管率100.0%→93.0%

**是否开源**：代码与项目页均已开源（GitHub NARUTO-2024/Chronicle）

### ⭐ 评分：8/10
评分理由：首次将双脑语音智能体的数据合成、后训练与活沙箱评测统一为闭环框架，模拟后端73.85倍加速与反事实RL消融证据链完整，实验充分且外部基准迁移验证有力。WavAgentBench基于真实容器原生校验，弥补了该领域评测空白，实用价值高。局限在于前端基座模型规模未披露、评测仍用轮次分隔TTS音频而非真实连续重叠语音，且存在轮次接管率退化。

---

## [5] SpeechScript: Text-to-Speech as Program Generation

**arXiv ID**：2612.42632 | **方向**：语音大模型

**作者**：Zhisheng Zheng, Yi-Jen Shih, Puyuan Peng, Haohe Liu, Abdelrahman Mohamed, David Harwath

**机构**：UT Austin；FAIR（Meta Superintelligence Labs）

**发布日期**：2026-12-26 | **论文**：https://arxiv.org/abs/2612.42632 | **PDF**：https://arxiv.org/pdf/2612.42632.pdf | **代码**：暂无 | **Demo**：https://zhishengzheng.com/speechscript

### 📌 简介
本文提出 SpeechScript，将 TTS 重构为"程序生成"问题：让纯文本 LLM 不预测频谱或 codec token，而是输出人类可读、可执行的声学控制程序，再由可微源-滤波器渲染器合成波形。系统以 0.8B 文本 LLM 生成包含音素序列、时长-音高计划、声源电平与共振峰轨迹的结构化程序，配合约 1M 参数的 Klatt 式渲染器在 22.05kHz 合成。在 LJSpeech 上 WER 达 1.34%（优于 F5-TTS 的 2.47% 与 VoiceCraft 的 5.22%），SIM-o 0.810、UTMOS 4.47，且支持直接编辑任意声学参数后重新渲染。

### 🔧 技术方案

**问题背景：** 主流语音 LLM 依赖频谱或离散 codec token 作中间表征，可解释性与可控性差、编辑需重跑模型；作者探索"预测与计算解耦"：语言模型只负责预测高层声学意图，物理可解释的合成量由确定性渲染器计算。

**模型架构：** 主干为 0.8B 的 Qwen3.5-0.8B-Base（仅语言组件、沿用原词表），自回归输出五段式程序：phones（音素与停顿）、constants（11 个全句常量）、plan（每音素 40ms 间隔的时长与音高采样）、sources（voice/aspiration/frication 电平）、tract（F1–F3 20ms、F4–F5 80ms 共振峰与带宽、EQ 增益）。程序经稀疏多速率采样展开到 5ms 网格，得每帧 32 个时变控制量。渲染器分两级：公式合成器（9 个共振滤波+鼻极零点+8 段 EQ，LF 声门源+三噪声路径）与约 1M 参数的神经修正 CNN（单侧 70ms 上下文，预测非周期比例、幅度/相位修正、129 抽头滤波）。

**核心创新：** (1) 首次让纯文本 LLM 在"可执行、音素对齐的源-滤波程序"上训练，语法约束所有声学轨迹共享同一音素序列与时间轴，配合受限解码屏蔽非法 token。(2) 经典 Klatt 源-滤波合成器与轻量神经修正混合，既保留显式音高/共振峰控制又显著提升重建质量（消融显示神经修正使 SIM-o 从 0.501 升至 0.874）。(3) 原生可编辑性：直接改写程序中停顿、音高或共振峰后重渲染即可，全局 ±6 半音移调误差仅 0.01 半音，无需重跑 LLM。

**训练策略：** 程序拟合：MFA 对齐+SwiftF0/REAPER 音高固定，其余控制在 5ms 网格上做 1500 步 Adam（初始 LR 0.03 余弦衰减），损失含 6 分辨率 STFT、mel、comb、RMS、包络项及平滑正则。渲染器训练：1200 条录音、AdamW 6 万步、LR 2e-4、批 16 段×16384 样本，损失=10·STFT⁴+20·mel⁴+对抗/特征匹配；随后冻结渲染器以 300 步重拟合电平并量化到 1dB/1Hz/10Hz。LLM 训练：全线性层 LoRA rank 256、α=512、dropout 0.05，4 epoch，AdamW，LR 1e-4 余弦衰减；可选 DPO（3000 对，β=40，LR 5e-6，20 步）。

### 📊 实验结果
**数据集**：LJSpeech（单说话人英语，22.05kHz）

**主要指标**：
- WER：1.34%（录音参考 1.59%）；SIM-o：0.810；UTMOS：4.47
- 关键对比：比最强基线 F5-TTS（WER 2.47%、UTMOS 4.16）WER 低 1.13 个百分点，UTMOS 高 0.31；比 VoiceCraft（WER 5.22%）低 3.88 个百分点
- 重建口径：WER 1.65%、SIM-o 0.907；plan-first 生成优于逐音素生成；DPO 使音高跨度扩至 11.17 半音但 WER 升至 1.74%

**是否开源**：暂未发布代码仓库，仅提供项目页（论文采用 CC BY 4.0）

### ⭐ 评分：8/10
评分理由：将 TTS 转为可解释程序生成是概念性突破，Klatt 式渲染器+神经修正的混合设计兼顾物理可解释性与音质，编辑能力是 codec-token 方案难以企及的实用特性。实验在 LJSpeech 上全面超越 F5-TTS/VoiceCraft 且消融充分。扣分在于仅验证单说话人英语数据集，多说话人、跨语言与大数据规模的可扩展性尚未证实。

---

## [6] PACT-TTS: Learning to Coordinate Parallel Decisions for One-Pass Speech Synthesis

**arXiv ID**：2612.43749 | **方向**：语音大模型

**作者**：Wenxu Jia, Zihan Zhang, Dongjie Fu, Xize Cheng, Yonghe He, Yaocheng Tang, Linjun Li, Wenshi Chen, Tao Jin

**机构**：美团（Meituan）与浙江大学

**发布日期**：2026-12-27 | **论文**：https://arxiv.org/abs/2612.43749 | **PDF**：https://arxiv.org/pdf/2612.43749.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
一次性（one-pass）非自回归语音合成需在单次前向中协调数千个声学 token 的并行决策，但文本只规定词序不规定时序，且大规模并行预测使信用分配极为困难。PACT-TTS 基于 OmniVoice 的 Qwen3-0.6B 骨干，提出词对齐并行生成、经验证的局部蒸馏与多步到单步自蒸馏三项机制，让模型学会协调并行决策。最终系统在 19 个对比系统中延迟最低：单次前向合成 4-5 分钟语音不到 1 秒，比自回归基线快至 412 倍，同时 WER 达 1.47%、NISQA 达 4.28，接近 32 步迭代基线质量。

### 🔧 技术方案

**问题背景：** 25fps、8 码本的 codec 下 10 秒语音需同时预测 2000 个 token；自回归模型靠历史 token 追踪进度、迭代模型多轮修订，长文本延迟都很大。并行生成时时序、音高、重音差异使大量 token 偏离参考录音，难判断哪个决策出错，信用分配是核心瓶颈。

**模型架构：** 以 OmniVoice 双向 Qwen3-0.6B 骨干加 codec 预测头初始化。共享时间轴上，由时长估计器预测总帧数 T，音素先验求和得词级时长先验，双向 GRU 预测对数时长残差，softmax 归一化后切分词与音素边界；帧查询融合词嵌入、16 维高斯噪声嵌入与音素嵌入，一次前向预测全部 8 码本 token，经 Higgs Audio V2 解码为 24kHz 波形。

**核心创新：** (1) 词对齐并行生成：词与音素先验结合双向 GRU 残差构建共享时间轴，所有码本复用同一帧-词分配，使并行解码具备显式进度表示；消融显示去掉词与音素线索 WER 从 2.28% 恶化到 79.27%。(2) 基于干预验证的细粒度信用分配：两个独立 ASR（CTC 与 QwenASR）定位替换/删除错误词，冻结教师在被限制窗口内采样 6 个修正方案，按匹配干预的恢复效果归因（C_i(V)=a_i(V)−a_i(P\V)），损失为 margin 1、α=0.15 的 softplus 间隔加交叉熵。(3) 多步到单步自蒸馏：以局部修正后的学生为冻结自教师做 S=12 步置信度 Bottom-K 迭代精炼，按块做序列级交叉熵蒸馏（λ=0.12），把迭代收益压缩进单次前向。

**训练策略：** 训练池为 LJSpeech 与 LibriTTS 共 22,014 条录音；LoRA rank-16 注入注意力 Q/V/O 与 FFN down 投影，codec 头用 rank-64；AdamW 峰值学习率 1.8e-5，35 步 warmup，权重衰减 0.005，梯度裁剪范数 1，每步 12 条人工录音；经验证局部蒸馏 450 步加 12 步自蒸馏 150 步，消融线另训 2400 步对齐 SFT；词边界由 wav2vec2-base-960h CTC 强制对齐获得，长文按 64 音素分块。

### 📊 实验结果
**数据集**：Seed-TTS-Eval 英文 1,088 条 prompt；LibriTTS test-clean 4,837 句（短句）；66 段连续长文及 3 本 Gutenberg 书籍 18 段（均 824 词）；指标为 Whisper-large-v3 WER、NISQA-TTS、A100 中位延迟。

**主要指标**：
- WER：1.47%（Seed 1.16 / Libri-S 1.93 / Libri-L 1.32 / Gutenberg 1.45）
- NISQA：4.28（四基准 4.24-4.31）
- 短句延迟：46.2ms；长文 0.63s，为 19 系统最低
- 关键对比：比 32 步 OmniVoice 快 25.3 倍、比 Qwen3-TTS 1.7B 快 411.7 倍；WER 仅逊 OmniVoice 0.06pp 而 NISQA 高 0.07；比对齐 SFT 降 WER 0.81pp；词恢复率 WERR 35.62%，回归率仅 0.30%

**是否开源**：未提供代码与 demo 链接，暂无开源承诺。

### ⭐ 评分：8/10
评分理由：将并行 TTS 的信用分配问题转化为可验证的干预实验，思路新颖且消融充分（帧级线索、验证策略、教师时机均有对照），延迟收益实打实达两个数量级。不足是一次性输出在短句 WER 上仍略逊最强迭代基线，无声音克隆与多语言支持，且未开源影响可复现性；整体属实验扎实的实质性贡献。

---

## [7] Diagnosing and Mitigating the Intonation Bottleneck in Semantic Audio Tokens

**arXiv ID**：2612.42612 | **方向**：语音大模型

**作者**：Akash Paswan, Abhishek Singh, Srinivasan Umesh

**机构**：SPRING Lab 与印度理工学院马德拉斯分校（IIT Madras）

**发布日期**：2026-12-29 | **论文**：https://arxiv.org/abs/2612.42612 | **PDF**：https://arxiv.org/pdf/2612.42612.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对语义音频token在离散化后超音段信息丢失的问题（Mimi第一码本5类核调探测仅37.23%，远低于连续表征85.20%），本文提出Hybrid MCST：在语义量化器前插入identity初始化残差适配器，用"调型相似与说话人相似相冲突"的受控三元组，联合连续域与软量化对比损失及帧级内容保持损失，仅训练3.3万–13.2万参数而不重训骨干。硬语义token5类调型准确率升至66.85%（Mimi）与66.04%（SpeechTokenizer），下游焦点检测分别提升6.77与13.82个百分点，WER仅退化0.068%。

### 🔧 技术方案

**问题背景：** 论文通过逐层logistic探针诊断发现，语调信息的丢失发生在"量化瞬间"而非编码阶段：Mimi连续latent的5类调型探测为73.68%，经语义码本CB0量化后骤降至37.23%；SpeechTokenizer RVQ-1前为77.69%、量化后仅40.04%。原因是大量连续向量映射到同一码字，区域内的语调差异在硬token中变得不可访问，而现有方法缺乏不重训codec的轻量修复手段。

**模型架构：** 冻结整个codec骨干，仅在语义量化器输入前插入瓶颈残差适配器 z̃=z+W_up·GELU(W_down·z+b_d)+b_u（Mimi为256–64–256共33,088个可训练参数；SpeechTokenizer为1,024–64–1,024共132,160个），上投影零初始化、逐帧共享、推理无需任何标签；Mimi声学分支CB1–7不动，SpeechTokenizer后续RVQ层级采用"残差一致性重算"传递修正。

**核心创新：** (1) 语调瓶颈的系统诊断框架：对WavLM、连续latent与全部8个码本分别做5/8类核调、边缘调、重音四任务探针，首次把信息损失精确归因于语义码本的量化可访问性缺口（5类差距37.65个百分点），区分了"未编码"与"不可访问"两种解释。(2) 受控三元组驱动的Hybrid MCST：anchor与positive同调型但换说话人和诱导线索，negative同说话人但换调型，迫使适配器只保留对比性韵律信息；连续域triplet损失（cosine距离、margin 0.2）叠加经冻结码字与冻结投影的softmax软量化triplet损失，使梯度直接作用于下游实际使用的硬token几何。(3) 帧级内容保持与质量保护：以stop-gradient余弦约束防止词汇信息漂移；消融显示去掉该约束虽使5类精度升至79.00%，但87.02%的帧码字改变、WER升至4.494%，说明该约束以少量精度换取声学保真。

**训练策略：** 数据为Nuclear Tunes自然录音3,661条（29说话人、3个句末目标词），按说话人不重叠划分2,517/502/642，构造5,700个三元组。总损失 ℒ=ℒ_MCST+0.25·ℒ_softQ+ℒ_content，软量化温度Mimi取0.5、SpeechTokenizer取2000。AdamW、学习率1e-3、无权重衰减、batch 64、梯度裁剪norm 5、20个epoch、5次随机种子，按dev总损失选checkpoint；整个适配器训练在CPU完成，全部最终系统合计仅5.77 CPU小时。

### 📊 实验结果
**数据集**：Nuclear Tunes（3,661条自然录音/29人）；English Prosody Dataset（564条焦点语音/6人）；LibriSpeech test-clean（2,620句）用于重建评测；codec为Mimi（24kHz、12.5帧/秒）与SpeechTokenizer（16kHz、50帧/秒）。

**主要指标**：
- 5类核调（Mimi CB0）：37.23%→66.85%（+29.62，95%CI 22.39–36.83），比监督微调基线高19.31个百分点
- 5类核调（SpeechTokenizer RVQ-1）：45.95%→66.04%（+20.09）；8类19.63%→44.74%；重音59.66%→84.42%
- 量化缺口（Mimi 5类）：由36.13缩至14.36个百分点；triplet几何分离度由−0.0355转为+0.0472
- 下游焦点检测：Mimi 69.39%→76.16%（+6.77）；SpeechTokenizer 73.82%→87.64%（+13.82，随机水平50%）
- 声学副作用：Mimi WER 3.715%→3.783%（+0.068），UTMOS 3.630→3.595

**是否开源**：论文未提供代码仓库与demo；所用Nuclear Tunes、English Prosody数据集经OSF公开。

### ⭐ 评分：8/10
评分理由：将"语义token丢失韵律"从模糊担忧精确量化为可诊断的量化可访问性缺口，概念贡献扎实；仅3万余参数、CPU级开销即换来20–30个百分点的语调提升且几乎不损重建质量，对以语义token为输入接口的情感/韵律感知语音大模型有直接工程价值。局限是三元组依赖调型标注语料、探测仅覆盖3个英文目标词、缺人工听测与多语种验证，距离顶会突破性工作尚有一步之遥。

---

## [8] Auditing Prosodic Faithfulness in Audio-LLM Speech Emotion Explanations

**arXiv ID**：2612.43503 | **方向**：语音大模型

**作者**：Hyunjung Byun, Gun Il Kim, Beakcheol Jang

**机构**：延世大学信息研究生院（韩国首尔）

**发布日期**：2026-12-27 | **论文**：https://arxiv.org/abs/2612.43503 | **PDF**：https://arxiv.org/pdf/2612.43503.pdf | **代码**：https://github.com/hjbyun25/prosodic-faithfulness-audit | **Demo**：暂无

### 📌 简介
音频大模型（Audio-LLM）在做语音情绪识别时常以"语调、重音"等韵律理由解释预测，但这些流畅的解释是否真实反映模型对韵律的依赖尚无验证。本文提出 T/A/R/F 四条件反事实审计协议：对同一语音构造文本-only、原始音频、保留韵律的重合成（R）与音高能量扁平化（F）四种输入，以 JS 散度度量韵律依赖 mPR 并用 A–R 差扣除声码器伪影，得到校正边际 Δ。审计 6 个 5.6B–13B 模型后发现严重解离：Kimi-Audio 真实依赖韵律（IEMOCAP Δ=+0.110，p<10⁻¹⁵）却仅 3–5% 解释提及声音；Qwen2-Audio 依赖为零（Δ=−0.005）却有 63–81% 的"声音引用"，过度归因率高达 0.47。

### 🔧 技术方案

**问题背景：** Audio-LLM 的情绪解释常声称"说话方式传达愤怒"，但缺乏因果证据证明韵律确实驱动了预测。已有工作只测准确率或表面一致性，无法区分真实韵律利用与模板化话术，也无法排除重合成声码器伪影的干扰。

**模型架构：** 审计协议为每句话构造四个匹配条件：T（仅转录文本）、A（原始录音）、R（WORLD 系声码器韵律保持重合成）、F（同声码器下音高与能量扁平化）。F 条件将音高替换为浊音帧几何均值、能量向句均值归一（增益钳制在 1/3–3 倍）。R–F 差隔离扁平化效应，A–R 差扣除声码器伪影，得 Δ=mPR−AS。被审计模型为 Qwen2.5-Omni、Qwen2-Audio、Kimi-Audio、Phi-4-Multimodal、WavLLM、SALMONN（5.6B–13B），另补测 DeSTA2.5、Qwen3-Omni、EmotionThinker。

**核心创新：** (1) 首次提出"韵律忠实度"因果审计：用韵律保持重合成作对照锚点，将真实韵律依赖与声码器伪影敏感性解耦，Δ 带 95% 置信区间与配对检验。(2) 提出解释—行为双重归因指标 UA/OA（欠归因/过度归因），把自由文本解释的引用对象与反事实测得的依赖做逐样本比对，量化"说了没用"与"用了没说"。(3) 揭示三重解离：听见≠使用（Qwen2-Audio 同文本准确率 0.92 但 Δ≈0）、使用≠说出（Kimi-Audio 依赖韵律却几乎不引用）、说出≠使用，且引用与 mPR 相关性全模型 |r|≤0.12。

**训练策略：** 本文为纯评测论文。数据构建：IEMOCAP 600 句（每情绪 150，200 句子集做解释审计）、RAVDESS 288 句（24 演员，词面受控）、CREMA-D 3261 句（91 演员），统一映射 angry/happy/sad/neutral 四类。协议：组件消融（N=120）分离 pitch-only 与 energy-only 贡献；cue-specific 分析对 40 条显式音高/响度声明与 85 条泛化"语气"声明逐一核对扁平化后是否仍成立。统计：bootstrap 95% CI、配对检验，跨 IEMOCAP/CREMA-D 复现依赖审计。

### 📊 实验结果
**数据集**：IEMOCAP（600 句自由对话）、RAVDESS（288 句）、CREMA-D（3261 句），四情绪标签

**主要指标**：
- 声学敏感度（同文本准确率）：Qwen2-Audio RAVDESS 0.92 / CREMA-D 0.77；Kimi-Audio 0.67 / 0.43
- 韵律依赖边际 Δ：Kimi-Audio IEMOCAP +0.110 [0.088, 0.131]、CREMA-D +0.088（p<10⁻¹¹），Qwen2-Audio −0.005、Qwen2.5-Omni −0.010（均不显著或为负）
- 文本牵引 TR：仅 Kimi-Audio 显著 +0.063 [0.041, 0.084]
- 过度归因 OA：Qwen2-Audio 0.47 [0.40, 0.54]、Qwen2.5-Omni 0.32；Kimi-Audio 欠归因 UA 0.28
- 组件消融：Kimi-Audio pitch-only 0.128 vs energy-only 0.063，配对差 +0.065（p<10⁻³）
- 关键对比：最强依赖模型 Kimi-Audio 与零依赖基线 Qwen2-Audio 的 Δ 相差约 0.115，但引用—依赖相关系数仅 r=0.01–0.13，解释信噪比接近随机

**是否开源**：代码与补充材料已开源（GitHub: hjbyun25/prosodic-faithfulness-audit）

### ⭐ 评分：8/10
评分理由：将因果反事实审计与解释归因分析结合，首次系统量化 Audio-LLM 情绪解释的"忠实度缺口"，三重解离结论对可解释性社区有实质警示价值，方法设计（R 对照扣除声码器伪影）严谨且统计充分。局限在于仅干预音高与能量、无法覆盖节奏与音质依赖，模型规模覆盖偏小，且 Kimi-Audio 可能在 IEMOCAP 上存在记忆污染。已被 AAAI-27 接收，协议可直接复用于其他 Audio-LLM 审计，实用价值高。

---

## [9] Diversity-aware Sequential Speaker Enumeration for Efficient Hypothesis Clustering and Merging in Multi-talker ASR

**arXiv ID**：2612.41905 | **方向**：语音大模型

**作者**：Osamu Take, Yosuke Kashiwagi, Alkis Koudounas, Emiru Tsunoo, Sichen Jin, Shinji Watanabe

**机构**：Sony Group Corporation（日本）；Carnegie Mellon University（美国）

**发布日期**：2026-12-29 | **论文**：https://arxiv.org/abs/2612.41905 | **PDF**：https://arxiv.org/pdf/2612.41905.pdf | **代码**：暂无（沿用 ESPnet LibriMix SOT 配方） | **Demo**：暂无

### 📌 简介
针对多说话人 ASR 中假设聚类合并（HCM）方法需大量解码通道（通常 20-32 条）导致开销过高的问题，本文提出免训练的 HCM-SSE：将独立 top-k 采样替换为"顺序说话人枚举"，利用解码器说话人后验与基于离线 k-means 质心的多样性惩罚项进行贪心重排序（GDR），使少量假设覆盖不同说话人。在 LibriMix + Whisper-medium 上，仅 4 次解码即将 noisy 三说话人混合 WER 从 HCM 的 34.9% 降至 30.8%，相对 N_hyp=20 实现约 4.8 倍解码加速。

### 🔧 技术方案

**问题背景：** HCM 通过过完备说话人条件假设集解码再聚类合并，规避 PIT 的阶乘复杂度与 SOT 的解码串增长/说话人计数退化问题，但盲目减少假设数会因独立采样无法促进说话人多样性而显著掉点，效率与精度难以兼得。

**模型架构：** 骨干为全量微调的 Whisper-medium（消融用 small），解码器以序列 [c, t] 做下一 token 预测，说话人条件 c 来自在 VoxCeleb1 训练集上以 k-means 聚出的 1024 个说话人质心（嵌入由目标说话人 ASR 任务微调的 TitaNet-Large 提供）。HCM-SSE 从 p_dec(c|x) 取前 20 候选池，按 GDR 分数 q_i* = q_i + γ·(1/|R|)Σ d(item_i, item_j) 不放回地顺序选出 N_hyp 条假设；质心两两距离可预计算缓存，每步仅 O(K_cand×N_hyp) 开销。随后以归一化编辑距离做 AHC 聚类（阈值 0.5），簇内 ROVER 合并输出。

**核心创新：** (1) 免训练的顺序说话人枚举机制：在重打分中同时融合解码器说话人后验与已选集合的多样性项，等价于"声学先验+覆盖度"联合准则，无需改动模型或训练即可替换 top-k 采样。(2) 三种质心距离多样性项 d_logcos、d_L2、d_cos 的系统对比，对数化的 d_logcos 抑制相似假设的无穷惩罚，γ≥2 时最稳最优。(3) 候选预筛 + 距离缓存的低成本设计，γ=8.0 在验证集网格搜索确定，整体推理开销可忽略。

**训练策略：** LibriMix 一/二/三说话人 clean 与 noisy 混合训练（重叠起始偏移均匀采样 1.0-1.5 秒，AMI 切分为 ≤30 秒块），标准交叉熵下一 token 预测；Adam，峰值学习率 5.0×10⁻⁶，线性预热+余弦衰减，batch bins 4.0×10⁷ 样本，10 epochs，取验证 token 准确率 top-5 checkpoint 平均。推理单卡 RTX 3080 Ti。

### 📊 实验结果
**数据集**：LibriMix（1/2/3 说话人 clean/noisy 混合）；AMI-SDM（真实会议，2/3/4 说话人段落消融）

**主要指标**：
- noisy 3-mix，N_hyp=4：WER 30.8% vs HCM 34.9%（降 4.1 个百分点）；clean 3-mix：19.2% vs 23.8%（降 4.6）
- N_hyp=20 时与 HCM 完全持平（noisy 3-mix 均 30.2%），RTF 0.18 vs 0.87，约 4.8 倍加速
- AMI（N_hyp=4）：2/3/4-mix WER 23.8/37.0/57.1，较 HCM 降 3.6/5.0/2.2；三说话人子集说话人计数精度在 N_hyp=4、8 时高于 HCM

**是否开源**：论文未提供代码仓库，暂无开源承诺

### ⭐ 评分：7/10
评分理由：免训练重排序思路简洁优雅，以极低复杂度直击 HCM 的推理成本痛点，N_hyp=4 即恢复 20 通道精度并获 4.8 倍加速，实用价值突出。实验覆盖 LibriMix 与真实 AMI、两种模型规模及多种距离/γ 消融，验证较充分。局限在于说话人计数仅有曲线无数值、依赖离线质心聚类与固定 γ、未探 streaming 场景，增量性质明显但工程质量高，属会议级实质贡献。

---

## 语音前端

## [10] ASPEN: Verified-Latency Speech Enhancement from Zero to Eight Milliseconds

**arXiv ID**：2612.44109 | **方向**：语音前端

**作者**：Adam S. Rowell

**机构**：Analog Devices, Inc.

**发布日期**：2026-12-29 | **论文**：https://arxiv.org/abs/2612.44109 | **PDF**：https://arxiv.org/pdf/2612.44109.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
助听器与透传耳机要求语音增强延迟仅几毫秒以避免梳状滤波失真，而现有帧式系统（DeepFilterNet3 40ms、aTENNuate 46.5ms、GTCRN 32ms）远超该范围，根源在于分析与合成共用同一窗、缩短延迟必牺牲频率分辨率。ASPEN 采用 WOLA 结构并解耦分析与合成窗：长分析窗（A=512）保证细分辨率，短合成窗单独决定延迟，实现 0/3.875/7.875/15.875ms 四档并以扰动未来输入做逐样本比特级校验。7.875ms 的 1.40M 参数模型在 VoiceBank-DEMAND 上 PESQ-WB 达 2.893，全面超越 32ms 基线；0ms 因果 FIR 变体亦胜过 SlowFast-SSM。

### 🔧 技术方案

**问题背景：** 低延迟语音增强中帧式分析-合成共用窗导致延迟与频率分辨率强耦合，无法在几毫秒内兼顾；且多数论文声称的流式延迟缺少严格可验证性，跨块状态泄漏难以排除。

**模型架构：** WOLA 前端：512 点长分析窗（16kHz，257 频点）+ 独立短合成窗 S∈{2,64,128,256}、hop H∈{1,16,32,64}；S=2,H=1 时结构退化为纯因果 FIR 滤波器（真正 0ms）。估计器两种布局：(a) per-bin TCN——257 频点逐 bin 的因果膨胀时序卷积，深度可分离块膨胀率循环 1→128，参数量 39k–8.85M；(b) band-shared SSM——ERB 滤波器组将 257 bin 压至 32 带，对角状态空间层（S4D）共享一套权重再插值回全 bin（53k/452k 参数）。

**核心创新：** (1) 分析/合成窗解耦使延迟公式 latency=(S−2)/f_s 与长分析窗、hop 完全无关，首次把频率分辨率与延迟解耦，0ms 档仍可保留 512 点分辨率。(2) "可验证延迟"机制：向未来输入注入扰动，在 1333 个切分点要求更早输出比特级不变，7.875ms 导出模型在第 126 样本处零差异，精确钉死延迟上界，且同法复测了已发表基线。(3) 带宽共享 SSM 以约 1/26 参数量逼近 per-bin TCN 性能，为 MCU 部署提供极致轻量路径。

**训练策略：** 损失 = 多分辨率 STFT 幅度项 + 复数项 + 小权重 SI-SDR 项 + 随训练衰减的 oracle gain 正则。数据：VoiceBank-DEMAND 训练集（11,572 句、28 说话人）+ 12,000 条 LibriSpeech；噪声 8,911 条（DNS Challenge、MUSAN、DEMAND、ESC-50），35% 混合叠加合成噪声；SNR −12~20 dB、电平 −8~+4 dB。AdamW 单周期调度，batch=24、每段 2 秒；主对比 400k 步、消融 200k 步；域外变体用 7.5× 噪声语料训 600k 步。

### 📊 实验结果
**数据集**：VoiceBank-DEMAND（824 测试文件，16kHz）、DNS2020（去混响子集）、EARS-WHAM v2，均为域内/域外流式对比。

**主要指标**（论文未报 STOI，主观质量用 SCOREQ）：
- VoiceBank-DEMAND PESQ-WB：ASPEN 8.85M@7.875ms 3.005，对比 GTCRN 2.429（+0.576）、DTLN 2.390（+0.615）；15.875ms 达 3.042
- SI-SDR：ASPEN 1.40M@7.875ms 18.52 dB，高于 GTCRN 15.49 dB（+3.03）；15.875ms 达 19.01 dB 居流式系统之首
- 0ms 档：1.40M 模型 PESQ-WB 2.440/SI-SDR 16.79 dB，四项指标全面超越 SlowFast-SSM（2.165/16.46）
- DNS2020：8.85M@7.875ms PESQ-WB 2.868/SI-SDR 17.88 dB，超过 aTENNuate（2.743/13.61）与 DeepFilterNet3（2.539/16.07）
- 部署：Alif Ensemble E8（Cortex-M55+Ethos-U85）上 4.47M@0ms 每 1ms hop 计算至多占 84%；定点量化（8bit 权重/16bit 激活）PESQ-NB 损失 ≤0.025

**是否开源**：论文以 CC BY-NC-SA 4.0 发布，未提供代码、模型或数据仓库链接。

### ⭐ 评分：8/10
评分理由：延迟-分辨率解耦的 WOLA 重构直击助听器场景的核心矛盾，且以比特级扰动测试给出业内罕见的"可验证延迟"证据，方法论严谨、动机扎实。实验覆盖域内外三个基准、四种延迟档位与 MCU 定点部署，7.875ms 模型全指标压过 32ms 基线，说服力较强。扣分在于单作者、无代码开源、未报 STOI 等常规指标且未做主观听测。对低功耗前端方向有很高参考价值。

---

## [11] StreamFlowTSE: Flow-Based Streaming Target Speaker Extraction with Role-Aware History Conditioning

**arXiv ID**：2612.42954 | **方向**：语音前端

**作者**：Jinming Zhang, Wei Rao, Eng Siong Chng, Haizhou Li

**机构**：香港中文大学（深圳）、深圳 loop 区研究院、新加坡南洋理工大学

**发布日期**：2026-12-26 | **论文**：https://arxiv.org/abs/2612.42954 | **PDF**：https://arxiv.org/pdf/2612.42954.pdf | **代码**：暂无 | **Demo**：https://jinming00.github.io/StreamFlowTSE/

### 📌 简介
流式目标说话人提取（TSE）要求因果、低延迟地从重叠语音中隔离注册说话人，但判别式方法缺少干净语音先验、扩散模型无法低延迟运行、codec 语言模型存在时序漂移，而已有的整流流方法仅限离线。本文提出 StreamFlowTSE：一个 403M 参数的块式流式整流流框架，在复数 STFT 域直接将混合谱精炼为目标谱，并以有界因果双历史（过去输出+混合残差）驱动角色感知身份自适应细化说话人条件，配合两阶段训练。在 Libri2Mix 上 512ms 块延迟下 noisy 集 PESQ 2.32、SI-SDR 12.90dB，即使在 64ms 极低延迟仍显著超越全部流式基线，RTF 低至 0.031–0.126。

### 🔧 技术方案

**问题背景：** 流式 TSE 需在因果分块下利用生成式先验，但短块独立处理会丢失跨边界声学上下文并削弱目标说话人一致性；将过去输出回喂作为条件又引入训练-推理不匹配。扩散/codec-LM 方案分别受限于多步采样与离散 token 的时长漂移。

**模型架构：** 双流结构：声学通道为 8 编码器块+中间块+8 解码器块的 U 型 Transformer 速度网络（隐藏维 1024、16 头，共 403.0M 参数），输入为 16kHz、510 点 Hann 窗、8ms 跳步的复数 STFT（每帧 512 维），块大小 64–1024ms 可调；条件分支为冻结 ECAPA-TDNN 192 维说话人嵌入，经 FiLM 与 AdaLN 注入各块。身份侧由角色感知自适应模块以 [注册嵌入; 历史输出; 历史残差; 内积] 578 维为输入，经共享 MLP 输出 Target/Interferer/Noise 三类角色分布与切空间投影残差（η=0.1、偏移≤45°），逐块更新说话人条件。推理用 Euler 步 N=8（64ms 档 N=2）。

**核心创新：** (1) 首个块式流式整流流 TSE：把因果分块提取表述为复数谱上混合→目标的线性传输速度场，配合因果 overlap-add 合成，保留生成先验且单/少步即可运行。(2) 角色感知历史条件：同时缓冲过去提取谱与混合残差，用角色概率判断历史可信度，干涉方向按上限扣减，历史不足 0.5s 时回退静态嵌入，抑制误差回传。(3) 两阶段流式训练：Stage 1 用按泄露/衰减/替换概率 0.45/0.45/0.10 合成腐蚀的历史高效学习；Stage 2 用模型自预测历史 rollout 微调，并叠加 HuBERT 内容、SI-SDR、说话人余弦、DNSMOS P.835/P.808 共五个波形辅助损失对齐感知质量。

**训练策略：** 整流流损失为自适应加权速度 MSE；Stage 1 权重 1.0(L_RF)+0.05(L_rec+L_role)+0.001(L_shift)，Stage 2 追加 0.01·(L_H+L_S+L_spk)+0.001·(L_O+L_P)。数据为 Libri2Mix（64,700 条 3 秒训练混合），BF16、AdamW（wd 0.01，裁剪 0.5）、有效 batch 128；Stage 1 训 2000 epochs（4×RTX 5090 约 9 天，lr 1e-4→1e-5 余弦），Stage 2 训 50 epochs（8×RTX 5090 约 3.5 天，lr 5e-6→1e-6）。

### 📊 实验结果
**数据集**：Libri2Mix Clean/Noisy（3000 测试句）、零样本 VCTK2Mix（107 说话人、DEMAND+CHiME-3 噪声）

**主要指标**：
- Noisy Libri2Mix @512ms：PESQ 2.32 / SI-SDR 12.90dB / WER 8.61% / WeSpk SIM 0.892，对比最强流式基线 MeanFlowTSE 滑窗版（1.74/5.84dB/11.32%）分别提升 +0.58、+7.06dB、−2.71pt
- Clean @64ms 极限延迟：PESQ 2.83 / SI-SDR 15.76dB，超 WeSep Causal（2.52/14.25dB）且 LauraTSE 64ms 已崩溃（PESQ 1.08）
- 效率：RTF 0.126@512ms（NFE=8）、0.031（NFE=1），首输出延迟最低 73.3ms；说话人混淆率 noisy 1.18%（基线 2.40–3.36%）
- 消融：去掉 Stage 2 辅助损失 PESQ 降 0.16，去掉角色自适应+双历史+腐蚀的完整组合 SI-SDR 掉 1.43dB、SCR 升至 2.68%

**是否开源**：仅提供 demo 音频页面，模型代码暂无

### ⭐ 评分：8/10
评分理由：首次将整流流真正落地到块式因果流式 TSE，角色感知历史与两阶段训练针对性地解决了流式生成的一致性与训练-推理失配问题，创新扎实。实验覆盖 64–1024ms 全延迟谱、两种噪声条件与零样本泛化，消融充分且全部配置快于实时。不足是 403M 参数量偏重、未评估真实录音与混响场景，代码未开源，实用性略受影响。

---

## [12] CoReSep: Input Composition for Unifying Speech Separation and Target Speaker Extraction with a Pretrained Speech Foundation Model

**arXiv ID**：2612.43705 | **方向**：语音前端

**作者**：Jun Gao, Xiaobin Rong, Dahan Wang, Yushi Wang, Wentao Hua, Yifei Yang, Chengwei Liu, Jing Lu

**机构**：南京大学现代声学重点实验室、NJU-Horizon智能音频实验室（地平线机器人）、阿里巴巴Qwen事业部

**发布日期**：2026-12-27 | **论文**：https://arxiv.org/abs/2612.43705 | **PDF**：https://arxiv.org/pdf/2612.43705.pdf | **代码**：https://github.com/Toujours777/CoReSep | **Demo**：暂无

### 📌 简介
语音分离（SS）与目标说话人提取（TSE）长期依赖声学驱动骨干或需级联多次推理的语言模型方案，易出现干扰泄漏、目标遗漏与说话人交换等归因错误。CoReSep提出直接由预训练语音基础模型WavLM执行分离，并以"输入组合"机制完全通过输入构造区分任务：SS将混合信号表征复制K份拼接，TSE将注册语音表征与混合表征拼接，单次前向即统一两种任务。在Libri2Mix上，SS的dWER达0.85%/3.65%（Mix-Clean/Mix-Both），TSE达1.22%/3.93%，均优于最强基线，且在Libri3/4Mix与混响EchoSet上一致领先。

### 🔧 技术方案

**问题背景：** 现有统一模型或在声学分离骨干上外挂说话人选择机制，易受源归因错误影响；或用单流LM逐说话人级联生成，多说话人SS需重复推理、错误累积。预训练语音基础模型（SFM）通常仅被当作特征提取器，其上下文先验未参与分离过程。

**模型架构：** 由分离器与重建模块组成。分离器基于WavLM-Large（315.44M参数，CNN编码器+18k上下文Transformer），混合与注册语音经共享CNN编码器后按任务规则拼接成序列送入Transformer，位置信息由WavLM卷积式相对位置嵌入承载，输出按拼接结构切片读出。重建模块为16层DiT条件流匹配（248.26M参数），以分离表征+混合Mel谱为条件生成目标Mel谱，再接12层Vocos声码器（113.73M），推理共677.43M参数、SS(K=2)约286 GMACs/s。

**核心创新：** (1) 让预训练SFM本体充当分离器，其上下文先验在声学证据之外约束源归因，显著抑制说话人交换与泄漏。(2) 输入组合机制：无需任何架构改动、独立说话人编码器或表征对齐，仅靠"复制拼接"（SS）或"注册+混合拼接"（TSE）即在同一单流模型内统一两任务并实现多流联合解码。(3) 表征级PIT训练：以冻结WavLM末层表征为目标，全零波形通过冻结模型得到静音目标，K>N时多余流分配给静音。

**训练策略：** 两阶段训练，先训分离器再冻结训CFM。数据为LibriSpeech全量约1000小时，16kHz，每批段长U[4,8]秒，注册语音固定3秒；混合SIR~U[−5,5]dB，以0.5概率叠加WHAM!噪声（SNR~U[−5,10]dB），峰值缩放U[0.5,0.9]。分离器AdamW、峰值LR 5e-5、200k步、batch 8（2-speaker）/3（多说话人，N~U{2,3,4}）；CFM LR 2e-4、100k步、batch 16、Euler 8步、CFG 0.5；声码器独立训200k步；LR前10%线性预热+余弦退火至1e-6；4×RTX 5880 Ada。

### 📊 实验结果
**数据集**：Libri2Mix/3Mix/4Mix（mix-clean与mix-both，含噪含混响变体）、EchoSet混响集，均16kHz公开数据

**主要指标**：
- Libri2Mix SS dWER：0.85%（Mix-Clean）/3.65%（Mix-Both），较最优基线TF-GridNet（1.10%/4.99%）降低0.25/1.34个百分点
- Libri2Mix TSE dWER：1.22%/3.93%，优于MeanFlow-TSE（1.78%/5.47%），LM方案UniSE/LLaSE-G1高达15%–68%
- Libri4Mix SS dWER：18.17%/29.28%，较TF-GridNet（27.56%/43.19%）大幅领先
- EchoSet：UTMOS 3.90 vs TF-GridNet 1.81，全指标占优
- 消融：随机初始化训练dWER恶化约4倍；输入组合显著优于零填充与流隔离方案

**是否开源**：代码与音频样例已公开于GitHub，训练/评测数据均可公开获取

### ⭐ 评分：8/10
评分理由：将预训练SFM从特征提取器提升为分离器本体，输入组合机制优雅且零架构改动地统一SS与TSE，思路具有实质性创新。实验覆盖2/3/4Mix、混响EchoSet与充分消融，客观感知指标全面领先，且LM基线在鲁棒性上被大幅拉开差距。局限是未报SI-SDR类信号级指标、说话人相似度受重建模块制约、计算成本随说话人数增长；但整体属实验充分的扎实高水准工作。

---

## [13] Variational Bayesian Inference with Multi-Aspect Neural Guidance for Speech Dereverberation

**arXiv ID**：2612.44178 | **方向**：语音前端

**作者**：Pengyu Wang, Bing Yang, Xiaofei Li

**机构**：浙江大学、西湖大学、天津大学、西湖高等研究院

**发布日期**：2026-12-29 | **论文**：https://arxiv.org/abs/2612.44178 | **PDF**：https://arxiv.org/pdf/2612.44178.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对现有混合式去混响方法中神经网络仅提供单一先验引导、且CTF阶数固定导致混响强弱下算力浪费或不足的问题，本文提出VING：在卷积传递函数（CTF）概率信号模型下，由3.1M参数多任务DNN同时预测语音先验精度、后验均值初始化与CTF，再经变分EM推理（VEM）取MAP估计。REVERB测试集上取得PESQ 3.19、ESTOI 0.94、ASR WER 8.0%（tiny）/4.1%（medium），全面超越VINP、CMGAN与StoRM；在强混响SimData-hard（RT60最高1.8s）上PESQ较VINP提升0.62。

### 🔧 技术方案

**问题背景：** WPE等模型驱动方法可解释但难以利用语音先验；纯判别式/生成式DNN易引入损害ASR的伪影。混合式VINP虽将VBI引入任意判别DNN，但神经网络仅给出先验精度α，后验均值与CTF靠经验初始化，且CTF长度不随混响强度自适应，长混响欠拟合、短混响算力冗余。

**模型架构：** STFT域（Hann窗512点、75%重叠）下建CTF模型X≈H(f)S+W，语音先验与似然均为零均值复高斯。多任务DNN输入对数幅度+相位，C=96通道交替M₁=2个跨频带块与M₂=6个窄带时域Mamba块提取干净语音嵌入；嵌入与首段中间嵌入逐元素相加后经M₃=6个窄带块及帧聚合权重块估计时不变CTF，三头解码输出α、μ、H_fix。总计3.1M参数、62.2 GMACs/s，随后执行100次E/M步VEM迭代，MAP输出为μ。

**核心创新：** (1) 多方位神经引导：区别于VINP仅引导α，DNN同时输出神经先验、神经后验均值初始化与神经CTF初始化，将VBI五个参数中三个变为神经网络引导；消融显示CTF或μ退化为经验初始化时SimData-hard PESQ从2.86跌至2.39/1.74。(2) 混响感知CTF长度自适应：由H_fix经Schroeder积分估计RT₃₅，按L=⌈T̂₃₅·fs/hop⌉动态填充/截断CTF；SimData平均对数似然仅31.4阶（0.32 GMACs/s）即保持满阶60的性能。(3) 三任务联合损失：先验KL散度L_α、幅度与复数分量L1的L_μ、H_fix卷积重构X的L_H；仅用L_μ时退化为普通判别DNN，多任务共享显著提升鲁棒性与跨任务迁移。

**训练策略：** 16kHz仿真训练：DNS Challenge 200h+VCTK+EARS干净语音，gpuRIR生成10万条RIR（RT60均匀[0.4,1.5]s），NOISEX-92/REVERB噪声，SNR随机[5,20]dB。4秒语句、AdamW、lr=0.001×0.9^epoch、batch size 16。VEM以γ=10⁸高置信初始化，δ由M步公式计算，EMA平滑0.7/0.3。

### 📊 实验结果
**数据集**：REVERB官方测试集SimData（RT60 0.25/0.5/0.7s，SNR 20dB）与RealData（RT60 0.7s），自建SimData-hard（ACE/NaturalReverb，RT60均值1.1s/最大1.8s）

**主要指标**：
- SimData：PESQ 3.19（VINP 2.82，+0.37）、ESTOI 0.94、DNSMOS 3.93
- SimData ASR WER：8.0%（tiny Whisper）/4.1%（medium），均优于VINP的8.2%/4.2%
- SimData-hard：PESQ 2.86（VINP 2.24，+0.62）、WER(tiny) 8.2%（VINP 9.6%）
- RealData：DNSMOS 3.92、WER(tiny) 8.9%
- 关键对比：不做任何VEM迭代的VING(0 iter.)已全面超越VINP（PESQ 3.24 vs 2.82）

**是否开源**：论文未提供代码与Demo链接，暂无开源

### ⭐ 评分：8/10
评分理由：将VBI的神经引导从单一先验扩展为"先验+均值+CTF"三位一体并引入混响自适应CTF阶数，思路实质性强，CTF高斯模型与VEM推导严谨；消融覆盖初始化、损失、CTF长度三维度，且同时报告感知指标与ASR WER，实验充分。3.1M轻量模型兼顾性能与算力，对远场ASR前端实用价值高。不足在于SimData上VBI迭代反使PESQ微降0.05、真实数据验证有限、未开源代码。

---

## [14] FlaxSpeaker: An Open-Source Speaker Verification Framework in JAX and Flax

**arXiv ID**：2612.45261 | **方向**：语音前端

**作者**：Quan Wang

**机构**：arXiv未提供（独立开源开发者，代码托管于GitHub wq2012）

**发布日期**：2026-12-29 | **论文**：https://arxiv.org/abs/2612.45261 | **PDF**：https://arxiv.org/pdf/2612.45261.pdf | **代码**：https://github.com/wq2012/FlaxSpeaker | **Demo**：暂无

### 📌 简介
针对主流开源说话人验证工具链均为PyTorch实现、GE2E/Dr-Vectors/ATP/PFAS等方法缺乏统一公开参考实现的问题，本文提出FlaxSpeaker v0.9.0——完全基于JAX/Flax的Apache-2.0开源说话人验证与分离框架，统一多语料（含重叠扣除的会议音频）数据接入、7种掩码不变骨干、10种池化头、10项目标函数与4种打分器，并提出SimAM-ERes2Conformer、Hybrid-PFAS与两阶段分类器对齐持续自适应。旗舰模型64.4M参数在VoxCeleb1-O达EER 0.39%，逼近316.6M的WavLM+ECAPA（0.38%）；端到端会议分离DER均值2.12%，远优于ECAPA的8.94%。

### 🔧 技术方案

**问题背景：** 开源说话人验证生态由PyTorch主导，JAX/Flax侧缺少训练-校准-导出一体化的参考框架，大量已发表方法无公开实现、难以复现。同时，宽带朗读数据上训练的标准编码器在窄带电话与混响多人会议片段上性能显著退化，现有工具链对这类领域多样性缺乏统一支持。

**模型架构：** 六阶段流水线：音频前端（16kHz波形→峰值AGC→80维log-Mel，25ms窗/10ms帧移→自适应能量VAD→CMVN）；增强层（MUSAN、RIR、三路速度扰动、SpecAugment）；7种padding-mask不变骨干（SimAM-ERes2Conformer系列Base 7.25M至XL 77M、SE-ResNet、ECAPA-TDNN 14.86M、Conformer 22.01M、Transformer、Mamba、(Bi)LSTM）；10个时序池化头（mean/stats/SAP/ASP/ATP/Context-ATP/PFAS-SN/Hybrid-PFAS等）；10项训练目标（arcface、subcenter_arcface、cosface、ge2e_softmax/contrast、triplet等）配4种打分器（余弦、Dr-Vectors、PFAS、Hybrid-PFAS），内置AS-Norm与QMF校准；部署层支持动态长度ONNX、多窗TFLite/INT8。共发布61个检查点。

**核心创新：** (1) 提出SimAM-ERes2Conformer骨干与Hybrid-PFAS：将SimAM注意力融入ERes2Net-Conformer混合结构，XL版64M参数即达0.39% EER；Hybrid-PFAS把池化网络扩展为可学习打分器，在4语料会议试验上取得最优宏平均加权EER 3.93%。(2) 两阶段分类器对齐持续自适应与通用多语料训练：统一接入7个语料、对会议段做0.10s对称重叠扣环、域内采样概率p_within=0.75/1.0；Tier-1受控实验中通用训练在全部19/19配对对比中优于单域专家模型，EER低0.92-3.71个百分点。(3) 工程可复现性：100个单元测试保证各骨干padding-mask不变性（误差≤5×10⁻⁵），一条CLI复现训练/校准/导出；XL的INT8 TFLite多窗量化后EER仅从0.44%升至0.59%。

**训练策略：** 分两级：Tier-1消融（1,000-4,600步）用AdamW、LR 1.2-1.5×10⁻³、margin warmup 500步、子中心K=3、logit缩放s=30-32、margin 0.20-0.32；Tier-2终训（16,000-162,000步）用Nesterov SGD、LR 0.16-0.20、margin warmup 8,000-12,000步。批大小8-128说话人×4-10条语句，变长裁剪T~U(90,180)帧；MUSAN SNR离线0-20dB/在线12-20dB，SpecAugment概率0.5，窄带/倾斜增强概率0.20/0.25，随机种子42。全量训练池24,110说话人/248万条清洗语句。

### 📊 实验结果
**数据集**：训练：VoxCeleb1/2、CN-Celeb1/2、LibriSpeech、Fisher（8kHz电话）、AMI、ICSI、CallHome，合计24,110说话人/2,481,542条（严格零VoxCeleb1配置22,929人）；评测：VoxCeleb1-O/E/H、CN-Celeb1-E(multi)、82,000对4语料分离试验、59场16.83小时NIST会议。

**主要指标**：
- VoxCeleb1-O EER：旗舰XL-Diar-Adapt（64.38M）0.39%，对比WavLM+ECAPA 316.6M的0.38%，参数少4.9倍仅差0.01点
- 严格零VoxCeleb1：XL-Vox2-Diar 0.74%、仅7.25M的Base-Diar 0.98%
- CN-Celeb1-E(multi)：旗舰6.82%，6路融合（298M）5.60%
- 4语料分离SV（82k试验）：XL-Diar-PFAS宏平均加权EER 3.93%
- 端到端分离DER：XL-Diar-Adapt四语料均值2.12%（CallHome 1.35%/Fisher 0.49%/AMI 1.48%/ICSI 5.14%），ECAPA-c1024为8.94%，绝对差6.82个百分点

**是否开源**：已完整开源：Apache-2.0许可证，GitHub代码库（PyPI包flaxspeaker）、Hugging Face发布6个核心模型与55个消融检查点，附带Gradio演示代码及论文复现仓库。

### ⭐ 评分：8/10
评分理由：作为框架/工具类论文，工程与可复现价值突出：填补JAX生态空白，以7骨干×10池化×10目标×4打分器的统一矩阵加61个检查点开放，掩码不变性单测与INT8/TFLite部署证据链完整。实验充分性远超一般工具论文，含两级训练协议、19/19通用对专家受控对比和严格零数据泄露评测；旗舰0.39% EER在纯监督从头训练下逼近SSL大模型SOTA。不足在于单作者、Tier-2为单种子运行、方法层面创新相对有限。

---

## [15] Learning Progressive Frame Compression in Speech Encoders

**arXiv ID**：2612.43485 | **方向**：语音前端

**作者**：Hosein Mohebbi, Grzegorz Chrupała, Willem Zuidema, Ivan Titov

**机构**：阿姆斯特丹大学 ILLC；蒂尔堡大学 CSAI；爱丁堡大学 ILCC

**发布日期**：2026-12-27 | **论文**：https://arxiv.org/abs/2612.43485 | **PDF**：https://arxiv.org/pdf/2612.43485.pdf | **代码**：暂无（论文声明"代码将公开"，未给链接） | **Demo**：暂无

### 📌 简介
预训练语音编码器需处理长帧序列（Whisper 用 1500 帧表示 30 秒音频），自注意力开销随长度二次增长，而相邻帧信息高度冗余。本文提出在编码器层间学习渐进式帧压缩：每层由可微门控决定"剪枝"单帧或"合并"相邻帧，与下游任务联合训练并施加稀疏惩罚。在 CoVoST 2 四语 ASR 与语音翻译上，Whisper-small 在 50% 稀疏度下 WER 从 16.68 降至 15.10、TTFT 从 396ms 降至 70ms，性能与延迟同时优于 A-ToMe、LayerDrop 和蒸馏基线。

### 🔧 技术方案

**问题背景：** 现有加速方法多靠层相似度合并（如 A-ToMe）或减少深度，但一帧是否冗余并不取决于其与邻居的相似度——其信息可能已散布在其他帧中；同时随机跳层（LayerDrop）会严重损害性能，需要在压缩帧序列上学习端到端最优的策略。

**模型架构：** 骨干为 Whisper-small（240M，12 层编码器，D=768）与 Qwen3-ASR（0.6B，18 层，D=896）。在每层自注意力之后、FFN 之前插入压缩策略：剪枝直接删除选定帧；合并以门控 α_t 分组，组表示为按累积存活权重的加权平均。门控分数取自注意力后残差的最后一维，经 Hard Concrete 分布（温度 0.3，偏移 c=4）采样。训练时张量保持定长，被删"幽灵帧"靠累积存活权重 Γ_j 处理，log Γ_j 作为偏置加入注意力 logits 实现等价屏蔽。

**核心创新：** (1) 将"剪枝"与"合并"两种可学习帧级压缩策略统一在逐层渐进框架中，序列长度逐层单调缩短，无需预定义压缩比。(2) 提出累积存活权重与注意力偏置机制，使固定形状张量内可微地模拟变长序列，剪枝真正降低后续层计算量而非仅遮蔽。(3) 稀疏系数 λ 训练中从 0 渐增至 2，单次训练即产出多个稀疏度的检查点，并揭示压缩层分布随目标稀疏度前移的涌现规律。

**训练策略：** 总损失为下游任务损失加逐层稀疏惩罚（非零门控概率和，按层数、批大小、平均非填充帧数归一）。数据为 CoVoST 2 英德法意四语子集。AdamW，学习率 5e-6 恒定，权重衰减 0.1，梯度裁剪 1，每卡 batch 128×2 GPU，训练 5 epoch，无数据增强，评测 ASR 与德/法/意→英翻译。

### 📊 实验结果
**数据集**：CoVoST 2 四语子集（英德法意 ASR；德/法/意→英 ST），指标 WER/BLEU/TTFT/RTFx

**主要指标**：
- Whisper-small（50% 稀疏）：合并 WER 15.10 / BLEU 29.91 / TTFT 69.7ms / RTFx 788，剪枝 WER 15.82 / TTFT 60.2ms / RTFx 902
- Qwen3-ASR（40% 稀疏）：剪枝 WER 13.74 / TTFT 107ms；合并 WER 11.71（原始 9.66）
- 关键对比：优于最强基线 A-ToMe（Whisper 50%：WER 16.24、BLEU 28.17；Qwen3-ASR 40%：WER 22.35，差距达 10.6 个 WER 点）；LayerDrop 崩溃（WER 48.91）；Whisper 上 50% 合并比原模型 WER 反降 1.58 且 TTFT 快 5.7 倍
- 语言学分析：静音帧压缩最强（60% 目标下 96.3% 被合并删除），辅音 53.4%、元音 24.9%

**是否开源**：承诺开源，暂未提供代码链接

### ⭐ 评分：7/10
评分理由：首次将可学习的帧级剪枝/合并与下游任务端到端联合训练并给出可微变长模拟机制，思路新颖且分析（层间稀疏涌现、音素偏好）有洞察。实验在两个异构骨干、两类任务、四个指标上充分，结论一致可靠。不足：数据规模未披露、Qwen3-ASR 上压缩仍牺牲约 2 个 WER 点、代码未实际释出，限制了复现与工程采纳；但综合质量达到实质贡献水准。

---

## 其他论文（未进入前 15，仅列标题与链接）

### [16] Hypothesis Clustering and Merging with Metadata Token for Recognizing Real Multi-talker Speech
**arXiv ID**：2612.41906 | **方向**：语音大模型 | **评分**：7/10 | **论文**：https://arxiv.org/abs/2612.41906 | **PDF**：https://arxiv.org/pdf/2612.41906.pdf | Sony/CMU，元数据 token 前缀将 HCM 扩展到真实多说话人会议数据，AMI SDM WER 40.0%→29.7%

### [17] Do Situational Severity Tiers for ASR Errors Match Human Judgment?: A Controlled Single-Error Study of Japanese Human-Robot Interaction
**arXiv ID**：2612.44355 | **方向**：语音大模型 | **评分**：7/10 | **论文**：https://arxiv.org/abs/2612.44355 | **PDF**：https://arxiv.org/pdf/2612.44355.pdf | Knowledge Work Inc.，112 条单错误日语句本受控人评，证伪 CER/BERTScore 与情境严重度的相关性，LLM 打分与人类 r=0.92

### [18] Lightweight Audio Deepfake Detection with Robust Cross-Dataset Generalization
**arXiv ID**：2612.41698 | **方向**：语音前端 | **评分**：7/10 | **论文**：https://arxiv.org/abs/2612.41698 | **PDF**：https://arxiv.org/pdf/2612.41698.pdf | 中山大学/兵库大学，AASIST+Wav2Vec2+Whisper 集成剪枝量化至 54MB，OOD 平均 EER 24.78% 优于 3.6GB 的 WavLM-Large

### [19] REFRAIN: Recognition-Guided Supervision Curation from Diverse Speech Enhancement Teachers
**arXiv ID**：2612.44976 | **方向**：语音前端 | **评分**：7/10 | **论文**：https://arxiv.org/abs/2612.44976 | **PDF**：https://arxiv.org/pdf/2612.44976.pdf | 碧桂园服务 AI Lab/同济/渥太华大学，识别引导的多教师监督筛选+on-policy 速度蒸馏，真实电话数据 PER 8.82%→8.50%

### [20] Separating Singer Initialization from Voice Matching in Few-Shot Singing Voice Conversion
**arXiv ID**：2612.45053 | **方向**：语音前端 | **评分**：7/10 | **论文**：https://arxiv.org/abs/2612.45053 | **PDF**：https://arxiv.org/pdf/2612.45053.pdf | FANSAI，137 歌手 RVC v2 受控实验，证明 donor 匹配增益 92% 来自预训练初始化而非配对本身

### [21] When CTC With Shallow N-Gram Fusion Outscores TDT: A Case Study in Vietnamese Speech Recognition
**arXiv ID**：2612.45150 | **方向**：语音大模型 | **评分**：6/10 | **论文**：https://arxiv.org/abs/2612.45150 | **PDF**：https://arxiv.org/pdf/2612.45150.pdf | OneByZero，融合 CTC（α=0.5, β=2.5）越南语 WER 10.38% 反超贪心 TDT 12.45%

### [22] CPUTalks: Implementing Speech and Language Pipelines on CPU --- A Practitioner's Guide to On-Device Inference Without a GPU
**arXiv ID**：2612.41603 | **方向**：语音大模型 | **评分**：6/10 | **论文**：https://arxiv.org/abs/2612.41603 | **PDF**：https://arxiv.org/pdf/2612.41603.pdf | 独立研究者，纯 CPU 端侧语音-语言管线实践指南，切块 WER 3.72%、峰值 RAM 484MB、0.2× 实时

### [23] Checkpoint Selection and Adaptation Dynamics in Singing Voice Conversion Banks
**arXiv ID**：2612.45054 | **方向**：语音前端 | **评分**：6/10 | **论文**：https://arxiv.org/abs/2612.45054 | **PDF**：https://arxiv.org/pdf/2612.45054.pdf | FANSAI，138 歌手 22-checkpoint 系统研究，按歌手挑选中间 checkpoint 较只留 E500 平均高 0.0736 分

---

*Generated on 2026-12-29*
