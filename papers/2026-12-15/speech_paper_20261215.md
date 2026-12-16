# 2026-12-15 语音论文速递

**共收录**: 33 篇 | **语音大模型**: 18 篇 | **语音前端**: 15 篇

> 目标日期 2026-12-15（北京时间）arXiv 语音相关论文共命中 33 篇。
> 以下是按评分排序的结果，前 15 篇为完整精读，其余见文末快速浏览。

---

## 语音大模型

## [1] Fish Audio Realtime1-Mini Technical Report

**arXiv ID**：2612.21664 | **方向**：语音大模型

**作者**：Fish Audio Team（核心贡献者：Yifan Cheng, Shijia Liao, Jiahua Liu, Qingzheng Wang, Chang Zeng, Haoyang Zhang, Xiangyu Zhang 等18人）

**机构**：Fish Audio

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.21664 | **PDF**：https://arxiv.org/pdf/2612.21664.pdf | **代码**：https://github.com/fishaudio/fish-realtime | **Demo**：https://fish.audio

### 📌 简介
Fish Audio 发布 Realtime1-Mini，为其全双工语音客服智能体背后的语音输入-文本输出推理模型，旨在解决级联 ASR 丢失音频信息、双向音频编码器无法满足实时低延迟的痛点。它将预训练非因果编码器改造为因果流式编码器，接入 35B-A3B 混合线性注意力 MoE 语言模型 Thinker，经中训练、两阶段 SFT 与三阶段 RL（末阶段在含打断的噪声模拟通话上以单一结果奖励训练）而成。全双工智能体在 Artificial Analysis S2S 指数得 84.9（23 系统第 5），Big Bench Audio 99.7 居首，Audio MultiChallenge 通过率 63.6%，模型已完全开源。

### 🔧 技术方案

**问题背景：** ASR 级联会丢失转录遗漏的信息，听错一个号码即可毁掉整通电话；而现有音频大模型编码器多需观察未来帧（整句或数秒分块），必须等语音结束或随音频到达重复编码，难以支撑持续倾听、随时被打断的全双工实时交互。

**模型架构：** 智能体由 ATD 轮次检测（每 320ms 判停）、Realtime1-Mini 与 Fish Audio TTS 三部分组成。Thinker 初始化自 Qwen3.5-35B-A3B：40 层、宽 2048，总参 35B/每 token 激活 3B，上下文 262,144；按"[3 层 Gated DeltaNet 线性注意力+1 层门控全注意力]×10"堆叠，每层 256 路由专家 top-8 加共享专家；1 个 MTP 层投机解码草拟 3 token。音频以 16kHz 非中心化 128 bin log-mel（25ms 窗/10ms hop）输入，3 层 stride-2 卷积干每秒产出 13 token，32 层 Transformer（宽 1280）每 token 仅回看 255 token（约 20 秒），两层投影器以连续特征（无离散音频 token）并入文本嵌入空间。

**核心创新：** (1) 因果编码器改造：源于 Qwen3-Omni 编码器，对比多种低延迟设计后选定"非中心化 mel+全局 RoPE（至 32K 位置）+仅历史滑窗"，卷积干按时序分块独立下采样，每块音频只编码一次且 token 永不改变，可在对方说话时即 prefill。(2) 冻结式对齐与训练解耦：先在小 2B 模型内因果化，再两阶段对齐至冻结的 Thinker（521/525 个编码器张量最终与对齐末位相同），后续所有阶段复用同一音频表征；推理用 SGLang 会话缓存使 TTFT 从 250-300ms 降至 77-85ms。(3) 音频入上下文的 agentic RL：单一结果奖励同时训练"听、想、做"——转写在级联中是阻断梯度的离散决策，而此处音频证据始终在上下文内可被策略优化；奖励含口语风格惩罚与按回合思考预算（回复/只读 512、写操作 1024，超 2500 部分双倍计，权重 0→0.6 爬坡），训练后每回合思考均值缩短 21%。

**训练策略：** 损失仅算于文本 token；监督阶段 Muon 优化器、32K token 打包、BF16+FP32 主权重、裁剪 1.0。对齐两阶段 lr 1e-3/1e-4、各 6,800/20,400 步（16 packs×8×16K）；中训练约 97K 步×128×32K 序列、lr 2e-5→2e-6 余弦、文本音频混合；SFT 1.8K/0.8K 步、lr 2e-5/1e-5；三阶段 RL 均 GRPO：Adam 常数 lr 1e-6、无 KL、每 prompt 8 样本、clip 0.2、组均值优势不做 std 归一。

### 📊 实验结果
**数据集**：MMAU test-mini（1000）、MMSU（5000）、MMAR（1000）、Audio MultiChallenge（452 段多轮对话/1712 项 rubric）；实时评测走 Artificial Analysis S2S v2.1（BBA 1000 题、Voice 2.0 450 通、Arena）及自跑 Voice 1.0（278 任务×3）。

**主要指标**：
- AA S2S 指数 84.9：23 系统第 5、大厂旗舰实时系统第 3（落后 Gemini 4 Live High 86.6 达 1.7 分、Grok Voice 3.0 85.5 达 0.6 分）
- Big Bench Audio 99.7（对比表最高，超 Gemini 4 Live 1.8）；Voice 2.0 80.7（电信 95.3 超次名 9.3 分）；Voice 1.0 68.7
- Audio MultiChallenge APR 63.6%（95% CI 60.0-67.3），仅次于 Gemini 4；MMSU 84.3、MMAR 72.0 领先同规模开源模型
- 短板：Arena 任务成功率 82.6 为表内最低；TTFA 1.448s（41 系统第 29）

**是否开源**：代码与权重已开源 @ https://github.com/fishaudio/fish-realtime 及 HuggingFace collections/fishaudio/fish-audio-realtime1-mini；https://fish.audio 可体验实时智能体。

### ⭐ 评分：8/10
评分理由：工程完成度与开放程度俱佳：因果化改造、冻结对齐、单一结果奖励联合优化听-想-做均具可直接迁移的实用价值，实时榜单成绩配合 bootstrap 置信区间报告严谨。主要不足是 Arena 工具调用成功率显著落后最强对手、训练语料规模未披露、Audio MultiChallenge 为自测且更换了评审模型，理论贡献有限，但作为开源语音智能体基座其实质价值明确。

---

## [2] cohere-transcribe-2.0: Robust speech recognition with timestamps

**arXiv ID**：2612.19230 | **方向**：语音大模型

**作者**：Julian Mack, Ekagra Ranjan, Shaun Cassini, Bharat Venkitesh, Dhruti Joshi, Pierre Richemond, Acyr Locatelli

**机构**：Cohere

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.19230 | **PDF**：https://arxiv.org/pdf/2612.19230.pdf | **代码**：https://huggingface.co/CohereLabs/cohere-transcribe-2.0 （权重，Apache 2.0；另见 -nano） | **Demo**：暂无

### 📌 简介
开源ASR长期需要在转写、词级时间戳与强制对齐三者间拼凑不同模型，且时间戳在噪声/混响下急剧退化。本文提出cohere-transcribe-2.0家族（2B与0.5B参数，支持14语言，Apache 2.0），基于FastConformer编码器+轻量AED解码器重设计，在同一次encoder前向中以80ms CTC粗对齐+10ms边界头细化输出词级时间戳，编码器还可独立充当强制对齐器。2B模型在Open ASR Leaderboard居开源第一（总榜第三，9集平均WER 4.97%），FA-Bench时间戳双赛道第一，vLLM带时间戳吞吐达最强竞品的4.3/6.6倍。

### 🔧 技术方案

**问题背景：** 此前开源ASR、时间戳、强制对齐三个任务的SOTA分属不同模型；WhisperX、Qwen3-ASR等需外挂独立对齐器，Nemotron-3.5的CTC头无精化机制。80ms encoder帧限制时间戳分辨率，且现有对齐器在强噪声/混响下词边界误差可达0.3-2.7秒，同时精度-吞吐难以兼顾。

**模型架构：** FastConformer编码器（2B版48层、nano版24层，权重bf16约4.3GB/0.9GB）将10ms log-mel帧下采样至80ms，接轻量AED解码器；改造包括相对位置改RoPE（启用FlashAttention）、SwiGLU、QK-norm、RMSNorm、解码器GQA。时间戳双头共享encoder前向：CTC头（词表14,964+blank，取第8层特征）+约2M参数边界头（取第24/18层输出上采样至10ms并与log-mel卷积相加，4个dilation=1/2/4/8的空洞卷积残差块，感受野650ms，输出词起/止logit）。

**核心创新：** (1) 两阶段时间戳法：CTC头对AED转写做Viterbi强制对齐得80ms粗位置，边界头再以CTC边界为锚点、480ms窗口、每10ms帧0.05罚分、最短词长60ms的动态规划单调细化到10ms网格；Buckeye上词边界误差从32.7ms降至19.7ms。(2) Bayes-risk CTC训练CTC头：按对齐路径与目标词边界的帧距离加权路径，专治plain CTC的peaky对齐；边界头用σ=10ms高斯软目标做BCE，使encoder零额外成本兼任强制对齐器。(3) 全栈推理优化：packed有效帧encoder配合变长FlashAttention消除padding算力；CTC log-prob按fp16经第二CUDA流异步传输（吞吐+67%）；Numba nogil单核Viterbi（+29%）。

**训练策略：** 从零两阶段训练。阶段一在多语言大规模监督语音（规模未披露）上以交叉熵+辅助CTC损失训ASR，以10%概率把语言token替换为loss-masked `<unklang>` 训练自动语种识别，并混合带/不带犹豫词的文本训练clean/verbatim双模式；阶段二冻结encoder与decoder，仅用ASR数据中15k小时的词级时间戳标注分别训两个头，CTC头只用Bayes-risk损失。架构重设计提升了训练稳定性以支持更高学习率（具体值未披露）。明确未在TIMIT/Buckeye/FluencyBank/DoReCo/IFA上训练或调参。

### 📊 实验结果
**数据集**：Open ASR Leaderboard（9集）、EdAcc/CHiME-6/VITW/FFASR远场榜、FLEURS（14语）、SwitchLingua、TIMIT/Buckeye/FluencyBank等时间戳集（FA-Bench与Nyra基准）、HushBench、Earnings-22（41.2小时长音频吞吐）

**主要指标**：
- 短-form英文WER：9集平均4.97%，开源第一、总榜第三（nano 5.77%仅0.5B）
- 时间戳：FA-Bench ASR+TS词级F1@20ms平均68.5%（TIMIT clean 73.8%），开源第一且强于多数商用API；最难噪声/混响下仍达46.8-68.6%，远超竞品（<37%）
- 关键对比：带时间戳吞吐2B为3,969 RTFx、nano 6,115，是Qwen3-ASR+ForcedAligner管线（926）的4.3/6.6倍；HushBench非语音幻觉率0.00%（上代为48.71%）

**是否开源**：2B与0.5B权重均以Apache 2.0发布于HuggingFace（CohereLabs），官方vLLM镜像与fast-gpu-asr集成可用

### ⭐ 评分：8/10
评分理由：以极简两阶段配方在ASR、ASR+TS、FA三条线同时拿下开源SOTA，并给出带具体增益数字的工程优化链路，评测覆盖公开榜、独立验证榜与人工偏好，充分性突出。Bayes-risk CTC+边界头的组合虽有前例，但统一进单次前向且鲁棒性断崖式领先是实质贡献。扣分在于训练数据总量、学习率等关键配方未披露，复现受限；且不支持流式解码、代码切换与商用API仍有明显差距。

---

## [3] Fish Audio Automatic Turn Detection Technical Report

**arXiv ID**：2612.21921 | **方向**：语音大模型

**作者**：Yifan Cheng, Shijia Liao, Jiahua Liu, Qingzheng Wang, Chang Zeng, Haoyang Zhang, Xiangyu Zhang

**机构**：Fish Audio

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.21921 | **PDF**：https://arxiv.org/pdf/2612.21921.pdf | **代码**：https://github.com/fishaudio/fish-realtime | **Demo**：https://fish.ai

### 📌 简介
Fish Audio 发布开源权重多语流式轮次检测器 ATD，解决现有 VAD 与转写分类方法无法依据语义、韵律与对话上下文决定何时说话、等待或让出话轮的问题。ATD 由 0.6B 因果音频编码器与 4B 混合语言模型骨干组成，以 320ms 分块读取用户音频与助手状态 token，单次非自回归前向输出 8 类轮次 token，支持可撤销的投机回复草拟、backchannel 与打断区分及第三方声音过滤。内部英文集 end-of-turn F1 达 92.5%，十语言 85.3%~92.8%，单张 H200 上 640 路并发 p99 延迟 53.3ms。

### 🔧 技术方案

**问题背景：** Silero VAD 类固定静音端点法只能在打断停顿与延迟应答间二选一；转写分类丢韵律且绑定 ASR；Smart Turn 仍受 VAD 停顿门控；端到端全双工模型替换整条管线，缺少只读流式音频、与 ASR/TTS 解耦的模块化轮次决策组件。

**模型架构：** 前端因果提取 16kHz、128 维 log-mel（25ms 窗/10ms 帧移）。0.6B 编码器=8 倍下采样卷积栈（80ms/帧）+32 层宽 1280 因果 Transformer+两层投影，每 320ms 块回看 3.0s、仅末 4 帧入骨干。骨干取自 Qwen3.5-4B（32 层/隐层 2560），每 block 堆 3 层 Gated DeltaNet+1 层门控全注意力。每块 8 token：轮次槽占位+音频控制 token+4 嵌入+助手状态 token，logits 在状态 token 位读出且首轮后不回喂。

**核心创新：** (1) 显式八类轮次 token：5 事件（turn taken/backchannel/eager end/resumed/end of turn）+3 背景（silent/speaking/third party），试探完成与最终 commit 独立监督，支撑可撤销的投机草稿-提交-回滚机制。(2) 用户单声道+二值助手状态 token：同一句播放中判 backchannel、空闲判 turn taken；DeltaNet 循环态恒定历史记忆。(3) 客户端双 chunk 概率聚合与状态机抑制重复触发；服务端 FP8 动态 KV 缓存+整轮 CUDA graph+融合 kernel。

**训练策略：** 阶段 1 仅训编码器两层输出投影做音频-文本对齐，编码器与骨干冻结；阶段 2 解冻编码器做语音理解，骨干仍冻结；阶段 3 在双声道真实对话数据上联合微调。损失为扩展词表交叉熵、仅监督每块状态位轮次 token；未披露训练数据量与超参。

### 📊 实验结果
**数据集**：内部英文集 13.7h、十语言集 85.8h；Full-Duplex-Bench v1.0/v1.5；Cekura turn-bench 六信道条件；鲁棒集混 CHiME-3、EigenScape、竞争说话人与音乐（SNR +20~-10dB）。

**主要指标**：
- end-of-turn F1 92.5%（较 raw argmax +5.7pp），backchannel 92.3%，eager end 90.7%
- FDB v1.5 打断 Respond 0.81、非打断 Resume 0.86~0.95；GPT-Realtime 2.1 third-person Respond 0.78 vs ATD 0.01
- Cekura 安静 overall 89.3%@1068ms，居第二（Synthesia Express-Live 94.1%）
- 单 H200 中位 7.5ms/块（7.4 倍速），640 并发 p99 53.3ms

**是否开源**：权重（HF: realtime1-mini-atd）、代码（github: fishaudio/fish-realtime）与演示 fish.ai 均公开。

### ⭐ 评分：8/10
评分理由：显式轮次 token 与投机草拟设计精准填补模块化语音管线的空白，单遍非自回归架构兼顾精度与实时性，覆盖延迟、并发、多语言、双公开基准与噪声的评测体系扎实，开源权重与代码社区价值突出。不足在于训练数据与超参不公开、关键测试集为内部数据难以复现，resumed F1 降至 80.3% 亦暴露状态机耦合缺陷；属系统级实质贡献，学术新颖性中等。

---

## [4] LISTEN: A General Listwise Speech Reward Model with Test-Time Position Debiasing

**arXiv ID**：2612.20609 | **方向**：语音大模型

**作者**：Songcheng Xu, Yunzhe Hao, Hao Gu, Jun Yuan, Zhengkun Tian, Xiaocheng Yang, Jinkun Chen, Ye Bai, Zhao You, Shidong Shang

**机构**：北京大学计算机学院、腾讯、中国科学院自动化研究所

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.20609 | **PDF**：https://arxiv.org/pdf/2612.20609.pdf | **代码**：承诺将 TTS GRPO 配方合入 ms-swift 开源，扩展版见 https://doi.org/10.5281/zenodo.25115395 | **Demo**：暂无

### 📌 简介
针对语音质量评估中现有点对点/成对判分的局部视角、输入基数固定与位置偏置三大缺陷，提出 LISTEN——基于 Qwen2.5-Omni 的列表式（listwise）语音质量奖励模型，输入文本 prompt 与任意数量（1-8 条）候选语音，一次输出可解释分析、逐条打分与全局排序。方法融合三要素：列表式判分、混合基数 SFT 加异构监督 GRPO（低基数用人标、高基数用 Gemini-3-Pro 教师标）、免训练的测试时位置去偏 TPD。在 800 条人标测试集上，TPD 后 ICC 距人类评分者一致性上限仅差 0.025，排序 Spearman 较 Gemini-3-Pro 提升 46%；作为 GRPO 奖励使 Qwen3-TTS 的 CER 从 1.11% 降至 0.86%。

### 🔧 技术方案

**问题背景：** TTS 的 WER/SpkSim 已趋饱和，瓶颈转向韵律、情感、自然度等高阶表现力评估。MOS 预测器（UTMOS、NISQA 等）只回传不可解释标量；专有多模态 LLM 昂贵、封闭且不可训练；现有专用语音奖励模型（SpeechJudge、WavReward、SQ-LLM）局限于 pointwise/pairwise，输入基数在设计期固定，且对候选顺序敏感，独立成对比较无法保证全局排序传递性。更现实的是，listwise 人标极难获取，专家标注几乎全是成对形式。

**模型架构：** 以原生支持文本-音频交错编码的 Qwen2.5-Omni 为骨干，输入 prompt 与 n∈{1,…,8} 条候选（上限 8：过小不利 GRPO，过大教师标注可靠性显著下降），自回归生成"分析→逐候选分数→全局排序"三元结构化输出。混合基数训练得到 LISTEN-General，将 pointwise/pairwise/listwise 统一为同一函数在不同 n 的特例；下游 RL 时同一 prompt 的 N 条 rollout 单前向联合打分并外包 TPD 推理。

**核心创新：** (1) 首个注入全局排序信息的列表式语音奖励模型：一次前向观察全部候选，带来分数全局校准、共享 prompt 下质量差异隔离、避免成对调用产生的循环偏好，且 n 个候选的全排序最多提供 log2(n!) 比特监督（成对仅 1 比特）。(2) 异构监督 GRPO：n=1,2 用人类标签、n≥3 用 Gemini-3-Pro 标签，奖励按基数自适应——n=1 为分数误差、n=2 为胜者匹配、n≥3 为 Kendall τ+Spearman ρ+ICC 与 top-1 命中项的组合，畸形输出记 0 分；使稀缺的低基数人标经 RL 传播到大候选集，纯人标 GRPO 会导致多候选能力遗忘。(3) 测试时位置去偏 TPD：对 K∈[4,6] 个均衡排列做蒙特卡洛平均，按偏差-方差分解，自反思 RSR 同预算下只降采样方差而保留系统性位置偏置，TPD 令偏置项收敛为可抵消的共享常数，且免训练、可黑盒应用于任意 judge。

**训练策略：** 自建 LISTEN-Data 共 160 万样本，音频来自跨系统（CosyVoice2/3、IndexTTS-2、FireRedTTS、StepAudio2、MinimaxTTS）与同系统多 seed rollout 两种互补难度源；Gemini-3-Pro 按基础质量（发音/韵律/音质）+高阶表现力双维度标注并随机打乱顺序。基于 ms-swift：SFT 全参微调 3 epoch、8×NVIDIA H20、AdamW（lr 1e-5、weight decay 0.1、余弦衰减+5% warm-up）；GRPO 训练 1 epoch、4-8×H20、同学习率调度，每 prompt 采样 N=8 条响应（temperature 1.0、top-p 0.99、top-k 50）；全程 bfloat16+DeepSpeed ZeRO-2。

### 📊 实验结果
**数据集**：自建人评测试集 800 条（每基数 100 条，10 名标注员含 5 名配音演员+5 名播音员，每样本至少 4 人取均值）；Seed-TTS-Eval（zh 与 zh-hard）。

**主要指标**：
- 分数一致性：LISTEN-General SFT+GRPO w/TPD 达 Pearson 0.397、ICC 0.397，与人类评分者一致性上限仅差 0.025。
- 排序一致性：无 TPD 时 Spearman 0.317，较 Gemini-3-Pro listwise（0.217）提升 46%；TPD 后升至 0.390，一致优于同预算 RSR。
- 样本选择：Best-of-5 上 LISTEN w/TPD 使 zh CER 0.95%→0.82%（对比随机选择），GPT-Eval 7.489→7.890，SpkSim 不降。
- TTS 对齐：Qwen3-TTS GRPO 后，LISTEN+FER+SpkSim 组合 zh CER 1.11%→0.86%、zh-hard CER 7.62%→5.82%，GPT-Eval 达 9.156/8.244，全面超过 CER/SpkSim/Gemini-3-Pro 单奖励。

**是否开源**：TTS-GRPO 训练配方承诺合入 ms-swift 开源，扩展材料已挂 Zenodo；模型权重与训练数据暂未发布。

### ⭐ 评分：8/10
评分理由：首次将通用语音质量奖励从局部判分推进到可变基数 listwise，"更强-更广-更公平"三层设计环环相扣，异构监督 GRPO 直面列表标注稀缺的现实约束，TPD 以偏差-方差分解给出简洁理论支撑并有消融验证。实验链条完整覆盖人评一致性、Best-of-N 选择与下游 TTS RL，数值充分。不足在于绝对一致性仍低于 oracle、测试集以中文为主、模型与数据未即时放出，复现依赖后续开源。

---

## [5] Hojo-TTS-Light V2 Technical Report

**arXiv ID**：2612.20795 | **方向**：语音大模型

**作者**：Feipeng Wang, Wanli Sun, Mingjie Jin, Haihai Ren, Guohui Cui, Dan Su

**机构**：HojoAI

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.20795 | **PDF**：https://arxiv.org/pdf/2612.20795.pdf | **代码**：https://github.com/HojoAI/Hojo-TTS-Light-V2 | **Demo**：暂无

### 📌 简介
本文提出 Hojo-TTS-Light V2，一个基于自回归扩散建模（ARDM）的轻量流式零样本音色克隆 TTS 系统，针对离散语音 token 量化丢失声学细节、连续特征自回归易受曝光偏差与累积漂移影响的问题。模型以冻结 Audio-VAE 将 24kHz 音频编码为 12.5Hz、64 维连续 latent，由 80M 参数的 Qwen3 剪枝主干自回归建模，经 DiT 流匹配头生成 latent，并引入 Stop-Aware RL 后训练与 CFG 少步蒸馏。Seed-TTS 上达 1.19% CER 与 1.85% WER，为约 100M 量级最优；蒸馏后 RTX 4090 首包延迟 11.9ms、RTF 0.032，纯 CPU 亦可实时流式合成。

### 🔧 技术方案

**问题背景：** 离散 token 类 AR TTS（CosyVoice、IndexTTS）依赖 RVQ/FSQ 量化，训练复杂或码本容量受限，且离散采样阻断梯度，使 LLM 与声码器只能割裂优化；现有连续特征方法虽免量化，却受曝光偏差与表征漂移制约，在轻量模型上稳定性尤难保证。

**模型架构：** 冻结 codec + 自回归 LLM + 流匹配 DiT 头三模块。DAC 式 Audio-VAE 以 3/5/8/16 四级下采样把 24kHz 波形映射为 12.5Hz、64 维连续 latent（编码取后验均值 μ，不做重参数化采样）；冻结 ECAPA 编码器输出 256 维说话人嵌入作为专用 speaker token 注入统一因果序列；LM 主干为 Qwen3-0.6B 剪枝、由 CuteTTS 预训练权重初始化（7 层、d=1024、86.5M），输出帧级隐状态；4 层 DiT 头（70.5M）以隐状态、前一帧 latent、时间步与 speaker 嵌入（AdaLN-Zero）为条件预测速度场，经冻结 codec 解码波形；外挂 1024 维线性 stop predictor 控制生成终止。

**核心创新：** (1) 全连续 latent 的端到端 ARDM：绕开量化信息损失，使流匹配重建目标可跨生成头直接回传梯度至 LLM，实现主干与解码统一优化，且扩散头的迭代去噪天然容忍不完美的条件隐状态，抑制累积漂移。(2) Stop-Aware GROW RL：将 ASR intelligibility 奖励与说话人余弦相似度奖励组内归一化融合，另加尾部插入率、删除率与时长惩罚及 stop 头帧级监督，专治轻量模型的句尾多余音与延迟终止。(3) CFG 引导步蒸馏：学生模型回归教师 CFG 引导速度在时间区间上的平均速度，NFE 从 10 压至 1-4，智能度几乎无损。

**训练策略：** codec 在约 47k 小时多语数据（LEMAS/HiFiTTS-2/LibriTTS-R/FLEURS-R）上用 mel 重建 + HiFi-GAN 对抗/特征匹配 + 说话人相似度 + Whisper 语义损失四项目标训练；TTS 预训练用约 131k 小时中英数据（Emilia/MLS/LibriTTS-R），损失为 flow-matching 回归 + stop 交叉熵，codec 与 speaker 编码器全程冻结；SFT 用按 WER/SIM 过滤的约 25k 小时高质量公共数据；RL 阶段对每提示生成多候选 rollout 计算组相对权重。优化器 AdamW（lr 5e-5，β1=0.9，β2=0.95，weight decay 0.01），梯度裁剪 1.0，前 1% 步 warmup；推理 teacher NFE=10（CFG 1.0），学生 NFE 1/2/4（CFG 2.0）。

### 📊 实验结果
**数据集**：Seed-TTS eval（Seed-EN/Seed-ZH/Seed-Hard）与 LibriSpeech-PC；基线含 CuteTTS(200M)、PocketTTS(100M)、M5-TTS(50M)、MOSS-TTS-Nano(100M)、Audio8-TTS(170M)、Kokoro-TTS(82M)、F5-TTS(300M)、ZipVoice(100M)。

**主要指标**：
- Seed-ZH CER 1.19%、Seed-EN WER 1.85%、LS-PC WER 1.96%、Seed-Hard CER 14.67%，克隆类全集最优（PocketTTS EN 1.86%、CuteTTS EN 2.36%）
- SIM：Seed-ZH 0.754、Seed-EN 0.711，仅次于参数量近 2 倍的 CuteTTS（0.781/0.767）
- 阶段消融：SFT→Stop-Aware RL 使 Seed-EN WER 2.25→1.85、Seed-ZH CER 1.65→1.19、EN SIM 0.684→0.711
- 1 步蒸馏学生 EN WER 1.86%、ZH CER 1.13%，SIM 降至 0.688/0.725
- 效率：RTX 4090 首包均值 11.9ms、RTF 0.032；Xeon CPU（ONNX Runtime）105.1ms、RTF 0.71

**是否开源**：代码已开源 @ https://github.com/HojoAI/Hojo-TTS-Light-V2，模型权重发布于 HuggingFace（HojoAI/Hojo-TTS-Light-V2），全程仅用公共数据训练。

### ⭐ 评分：8/10
评分理由：将连续 latent ARDM、stop-aware RL 与 CFG 少步蒸馏整合为完整可复现的轻量流水线，仅用公共数据即在 100M 级实现 WER/CER 最优并接近大模型音色相似度，CPU 实时流式部署验证扎实，阶段消融充分。不足是 SIM 仍逊于 200M CuteTTS、缺主观 MOS 评测，batch size、数据配比与训练轮数披露不全，且架构组件承接 CuteTTS/DiTAR，创新更多体现为强工程整合而非范式突破。

---

## [6] AFTER: Intrinsic Alignment Feedback for Robust and Alignment-Aware Text-to-Speech

**arXiv ID**：2612.21839 | **方向**：语音大模型

**作者**：Hankun Wang, Borui Zhang, Bohan Li, Zhihan Li, Yiwei Guo, Kai Yu

**机构**：上海交通大学计算机学院 X-LANCE 实验室，MoE 人工智能重点实验室与江苏省语言计算重点实验室

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.21839 | **PDF**：https://arxiv.org/pdf/2612.21839.pdf | **代码**：https://x-lance.github.io/AFTER/ | **Demo**：https://x-lance.github.io/AFTER/

### 📌 简介
针对自回归TTS在全双工对话中的两大痛点——难文本/长文本下漏字、重复、提前终止，以及打断时系统不知已说到何处——本文提出AFTER框架：完全冻结预训练模型，为每个注意力头拟合三分量高斯混合隐马尔可夫模型（GMM-HMM），在线提取内在对齐反馈。ACI²用推断文本位置生成软掩码引导解码，轻量校准器复用同一状态映射物理时间戳。四个AR-TTS家族上，困难输入识别错误相对raw解码最多降25.7%（英）与45.2%（中），说话人相似度无损，对齐精度媲美专用强制对齐器。

### 🔧 技术方案

**问题背景：** ELLA-V、RALL-E等对齐监督训练需外部音素对齐且重训成本高，大规模TTS系统很少采用；ACI/LACI的硬注意力窗会抑制窗口外有用注意力，LACI回滚修复还需缓冲音频、损害流式低延迟；外部强制对齐器要求完整语音、额外部署开销，均无法兼顾鲁棒性与进度跟踪。

**模型架构：** 框架分三层。①注意力建模：对冻结骨干（Qwen3-TTS 0.6B/1.7B、CosyVoice3-0.5B、VoxCPM2、dots.tts，语音率6.25-25Hz）做teacher-forcing提取语音到文本注意力，每个头独立拟合GMM-HMM：潜状态为单调文本位置，观测为整行注意力分布，参考分布由移动分量加文本首尾两个注意力sink驻留分量构成，以反向KL作发射分数、Viterbi解码路径，验证集Hellinger距离排序筛选对齐头。②ACI²：在线因果Viterbi推断当前文本位置，将头专属参考分布转为软掩码（λ=0.99、τ=0.01）乘性重加权注意力行。③对齐校准：所选头输出投影至64维与多头HMM位置均值拼接，两层LSTM（<0.9M参数）预测连续对齐坐标的残差修正。

**核心创新：** (1) 头级GMM-HMM注意力建模：不同于ACI只用注意力加权均值位置，保留多峰与sink信息，无需任何对齐标签或模型更新即可刻画并筛选对齐头。(2) ACI²软掩码单遍解码：渐进抑制低概率位置同时保留高概率位置间相对权重，无回滚缓冲；并将控制融合进类FlashAttention分块核，免物化完整注意力矩阵，与未融合实现比特级一致、开销<1%。(3) 内在对齐校准：复用生成控制所用的同一状态信号，把token级潜状态映射到词/字物理时间戳，冻结模型即兼得离线强制对齐与0-2步lookahead的在线进度跟踪。

**训练策略：** GMM-HMM用中英各1000句（AISHELL-3/LibriTTS）拟合、200句验证，GEM优化20轮外层迭代、每轮3个M步epoch。校准器训练44,918句配对数据，L1校准损失，AdamW（lr 3e-4、权重衰减1e-4、梯度裁剪1），batch 16，50 epochs；TTS与GMM-HMM全程冻结。

### 📊 实验结果
**数据集**：Seed-TTS-Eval（中文hard集400句、自建英文hard集400句、普通集1,088/2,020句）、Long-TTS-Eval长文子集（68条英文300-600词、65条中文600-950字）、对齐测试1,672对（MFA参考边界）。

**主要指标**：
- 英文hard WER：VoxCPM2 9.56%→7.10%，Qwen3-TTS-1.7B 7.93%→6.87%（相对raw最高降25.7%）
- 中文hard CER：VoxCPM2 6.58%→3.60%，CosyVoice3-RL 3.73%→2.69%（相对降最高45.2%）；普通集与SIM（差≤0.1pp）无损
- 长文本：Qwen3-0.6B流式en WER 9.25%→5.81%、VoxCPM2 16.88%→9.64%，均优于ACI/LACI
- 强制对齐：CosyVoice3离线边界MAE 25.6ms（英）/39.0ms（中），优于MMS CTC与Qwen3-ForcedAligner；未校准基线126.5-195.3ms；在线零预视较绝对基线降11.5-25.4%
- 推理开销：融合核后LLM时间/合成时间/首音频延迟开销均<1%

**是否开源**：代码与Demo发布于项目页 https://x-lance.github.io/AFTER/，论文暂未见独立GitHub仓库链接。

### ⭐ 评分：8/10
评分理由：训练无关、改动冻结、开销<1%的设计直击全双工对话部署痛点，创新性与实用价值兼备；实验覆盖4个模型家族、中英双语、长文本与系统消融（共享头、硬掩码、KL方向），并统一头部集合排除选择偏差，证据链扎实。不足在于难例集部分自建、错误率依赖双ASR best-of口径、缺主观MOS，且对6.25Hz模型对齐粒度较粗；整体仍属机制分析与工程落地俱佳的实质性贡献。

---

## [7] Irodori-TTS v5 Technical Report

**arXiv ID**：2612.20156 | **方向**：语音大模型

**作者**：Chihiro Arata

**机构**：Independent Researcher（独立研究者）

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.20156 | **PDF**：https://arxiv.org/pdf/2612.20156.pdf | **代码**：https://github.com/Aratako/Irodori-TTS | **Demo**：暂无

### 📌 简介
本文提出开源日语TTS系统Irodori-TTS v5，针对现有开放模型汉字多音误读频发、日语表现力控制欠缺的问题。采用流匹配扩散Transformer生成32维语义对齐audio VAE的连续latent，单模型统一零样本音色克隆（≤120秒参考）、文本描述voice design、风格caption、文内标签与录音续写五种控制。训练数据约12.3万小时，caption/tag由微调的Qwen3-Omni音频标注器自动产出。JKYB-Parakeet基准无参考朗读准确率95.1%，居开放模型之首；MeanFlow蒸馏的4步模型基本保持准确率与说话人相似度。

### 🔧 技术方案

**问题背景：** 当前开放TTS多为离散token自回归语言模型；日语汉字读音高度依赖上下文，模型不经phonemizer直读原文时多音误读成为特征性错误，且voice/style自然语言控制在日语上远落后于英中。

**模型架构：** 总参数1.19B（v5 Small）。前端为Semantic-DACVAE：从SAM Audio的DAC-VAE派生，latent由128维降至32维、48kHz/25帧每秒，并用WavLM-Large第23层特征蒸馏对齐。生成器为12层、宽1280、20头的rectified flow DiT，joint attention令目标帧自注意力与对全部条件的交叉注意力合一：文本/caption各用ModernBERT-Ja骨干（314.6M，25层×768）加512维投影器，参考音频与前序音频用8层patch-4 transformer编码器；另设3层宽1024的Duration Predictor按文本逐token预测时长，采样前确定帧数。

**核心创新：** (1) 多控制统一条件机制：克隆、voice design、style caption、tag、续写共享同一DiT，各条件独立CFG scale与引导区间；文本进一步拆为含tag/去tag两个分支，使tag可脱离已说内容独立引导，代价仅一个额外分支。(2) 语义对齐紧凑latent加时长预测：32维对齐latent降低生成器预测难度；时长预测受说话人与caption调制并在tag上区分自由式（池化为单元）与作用域式（缩放语速），免除Echo-TTS的30秒零填充，单次覆盖60秒。(3) MeanFlow少步蒸馏：基于dots.tts的CFG感知方案，教师40步带引导积分出区间平均速度作回归目标，学生加√Δt缩放并以50%概率回退为瞬时速度锚定，实现4步无引导采样（不支持voice design）。

**训练策略：** 9.6万小时日语+2.7万小时英语，经FireRedVAD滤唱歌重叠、Mel-Band RoFormer去背景音、diarization构建同说话人参考；Qwen3-Omni标注器写caption/tag并报告问题用于过滤，caption经文本模型改写多变体随机采样。阶段一从v4.1 Small初始化，flow time取logit-normal(0,1)，逐句帧均值MSE；8×GPU bf16，100万步，全局batch 1280，非预训练矩阵用Muon（momentum 0.95）、骨干等用AdamW β=(0.9,0.999)，峰值lr 1e-4（骨干1e-5），wd 0.01，clip 1.0，warmup-stable-decay，末20万步切至5万日语+1千英语高质量子集，条件独立drop约0.1（含scoped tag时style drop 0.3）。阶段二仅训Duration Predictor，帧数对数域Huber（δ=0.1），20.9万步，batch 640。阶段三仅训DiT，5万步，batch 1024，lr 5e-5。

### 📊 实验结果
**数据集**：JKYB-Parakeet（13,536句汉字朗读基准）、JVS-Corpus（100说话人克隆评测）、JSUT BASIC5000；ASR用kana-whisper与Whisper large-v3-turbo，说话人嵌入用CAM++/ERes2Net。

**主要指标**：
- 朗读准确率（无参考）：95.09%，超次优Fish Audio Drama 3的92.88%达2.21个百分点；有参考95.00% vs 94.03%
- 特殊读法准确率：88.60%，显著高于全部基线（最高83.01%）；Text CER 3.96%
- 音色克隆：参考1条至120秒，CAM++余弦0.694→0.787、top-1识别93.96%→99.92%
- 少步生成：MeanFlow 4步朗读94.72%（较40步仅降0.37点）、30秒参考cosine 0.756 vs 0.771；朴素4步rectified flow崩溃（cosine<0.34、CER>60%）

**是否开源**：MIT许可全栈开源：代码含训练配置 @ https://github.com/Aratako/Irodori-TTS，权重与VAE发布于HuggingFace（Aratako/Irodori-TTS-v5-Small、v5-Small-MF、Semantic-DACVAE-Japanese-32dim）

### ⭐ 评分：7/10
评分理由：工程完成度很高的开源技术报告，多控制统一条件、tag拆分引导与CFG感知MeanFlow蒸馏具实用新意，12.3万小时自动标注管线和全部训练细节可复现，MIT开源对日语社区价值大。不足在于完全无人工主观评测，voice design/style/tag等核心卖点未做定量验证，仅评日语且无与自回归路线的消融对照；数据为内部集中规模可复现性受限。属窄领域内的强系统贡献。

---

## [8] SpaceSlot: Source-Aware Perception and Language Reasoning for Dynamic Binaural Scenes

**arXiv ID**：2612.22501 | **方向**：语音大模型

**作者**：Xiang Lin, Chong Feng, Jiu Sha, Ge Shi, Hang Lin, Chunji Lv, Jiawei Chen, Shuanghong Huang, Yanghao Zhou

**机构**：北京理工大学计算机学院、北京理工大学东南信息技术研究院（莆田）、福州大学机械学院

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.22501 | **PDF**：https://arxiv.org/pdf/2612.22501.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对动态双耳场景下多源运动重叠时语言模型难以获得源级空间对应、现有数据集缺乏完整三维轨迹与运动模式标注的问题，本文提出渲染数据集 BinaSpace（333K 条 10 秒双耳音频、610K QA 对、10 种受控运动模式、方位/俯仰/距离逐帧标注）与 SpaceSlot 框架：以竞争式时间源槽建立源对应，并将槽级隐式声学特征与显式预测 token 一并提供给 Qwen2.5-7B 语言模型。SpaceSlot 单/双源 DoA 误差达 9.88°/28.55°，BinaSpace-QA 准确率 82.25%（同预算全局 token 基线仅 76.37%，Gemini-3.1-Pro 零样本仅 40.67%），并在 STAR-Bench 零样本与 LOCATA/MRSAudio 实测校准上展现迁移能力。

### 🔧 技术方案

**问题背景：** 现有空间音频基准在双耳格式下很少同时提供源级三维轨迹、结构化运动模式标注、多源场景与语言监督；建模上，纯隐式时序特征使源对应关系保持隐式，而只喂显式预测又会丢弃残余声学证据并继承感知误差。

**模型架构：** 双耳波形按 1 秒分块，左右声道的 log-mel 谱与正余弦化 ITD 特征输入预训练 Spatial Audio Transformer，经可学习频率聚合、因果平滑与单向 GRU 得到时序记忆，并辅以 RMS 能量通路与轻量响度 GRU 用于测距。N=2 个可学习源查询通过竞争式交叉注意力（按槽归一化的 ownership 分数调制带符号注意力 logit）生成槽级特征，每帧预测存在性、声类、运动类型及方位/俯仰/距离（角度用正弦-余弦表示，距离在对数空间回归），预测槽与参考源以匈牙利匹配对齐。槽级 Q-Former 融合共享语义特征、隐式槽特征与显式预测 token，投影后前置于问题文本送入 Qwen2.5-7B-Instruct 自回归作答。

**核心创新：** (1) BinaSpace 数据集：以 AudioSet/ESC-50 分离声源经 MIT KEMAR HRTF 与 gpuRIR 混响渲染，覆盖静态+9 种动态共 10 类运动模式、±40°俯仰、0.5-10m 距离，并用模板+GLM-5 受限改写生成 1.9M caption（采样 500K）与 610K QA，14 种题型构成静态感知-动态感知-多源关系三级层次，答案由标注确定性导出。(2) 竞争源槽机制：所有权分布调制交叉注意力 logit，形成槽间特化偏置而非单调掩码，迫使两槽分化；消融显示竞争使双源 DoA 从 33.10°降至 28.55°，时间槽一致性从 83.39%升至 90.71%。(3) 双证据语言接口：隐式槽特征保留连续声学动态，显式预测 token 提供可访问的几何/运动/存在/语义结构，二者按共享槽索引对齐；去掉任一路 Overall 从 82.25%降至约 76%。

**训练策略：** 四阶段课程：E1 用 200K 单源片段训练单槽编码器；E2 从 E1 初始化、扩展为双槽，用 50K 单源+100K 多源混合训练（匈牙利匹配+单源回放防灾难遗忘）；编码器损失为加权几何（角度+log 距离 L1）、运动/类别交叉熵、存在性 BCE 与响度辅助项之和。L1 冻结编码器与 LLM、仅以 500K caption 训练 Q-Former 对齐；L2 以 570K QA 微调 Q-Former 与 LLM 的 LoRA 参数，均为标准自回归目标。源录音在渲染前划分防泄漏；学习率/批量/轮数标注于附录，HTML 版未含。

### 📊 实验结果
**数据集**：BinaSpace（333K 条 10s 双耳渲染音频，570K/40K 训练/评测 QA，14 题型）；域外评测 STAR-Bench、LOCATA、MRSAudio

**主要指标**：
- 单源/双源 DoA 误差：9.88°/28.55°；距离 MAE 0.67/1.36m，运动准确率 91.77%/76.43%
- BinaSpace-QA 总体准确率：82.25%，较同骨干无竞争槽 78.88%、全局 token 76.37%、BAT-Finetuned 39.90% 全面提升；Gemini-3.1-Pro、Qwen3-Omni 等零样本均低于 41%
- STAR-Bench 零样本：Localization 58.30%、Trajectory 53.77%、Range 42.82%，评测模型中最优；实测校准：LOCATA 方位 35.41°→12.65°（38 条校准），MRSAudio 28.10°→14.22°、距离 0.72→0.29m（500 条）

**是否开源**：论文与 arXiv 页未给出代码/数据发布链接，暂无

### ⭐ 评分：7/10
评分理由：数据集填补了双耳动态场景"轨迹+运动模式+语言监督"联合缺失的空白，且规模可观；竞争槽与双证据接口均有同预算受控消融支撑，82.25% 对比零样本基线 40% 量级的差距有说服力。局限在于场景仅模拟渲染、最多两源，单源 DoA 误差 9.88° 仍偏粗，实测验证规模极小（10/100 条测试），且未见代码开源承诺，复现与落地价值受限。

---

## [9] HOJO-ASR Technical Report

**arXiv ID**：2612.19049 | **方向**：语音大模型

**作者**：HojoAI Team（Hengyi Zhao, Weiyu Zhang, Jie Chen, Dan Su 等）

**机构**：HojoAI

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.19049 | **PDF**：https://arxiv.org/pdf/2612.19049.pdf | **代码**：https://github.com/HojoAI/Hojo-ASR | **Demo**：暂无

### 📌 简介
针对真实场景下多语种、多方言 ASR 在噪声、中英混说、儿化音与非标准发音上识别不稳的问题，HojoAI 提出 Hojo-ASR 系列模型（英文向 V1 与覆盖 10 外语+10 中文方言的 Multi-V1），采用 AuT 语音编码器（约0.6B）+ Conformer Adapter（约46M）+ Qwen3-4B 的 LLM-ASR 架构。核心是六阶段渐进解冻训练流水线，并引入基于 VERL 的 GRPO 强化学习后训练与桶级多目标优化（MOO）缓解跨语言梯度冲突。英文 OpenASR 榜单平均分 4.46 WER 居第二，GRPO 使英文平均 WER 从 4.89 降至 4.46，MOO 使多语均值从 3.66 降至 3.57；模型已开源。

### 🔧 技术方案

**问题背景：** 传统 encoder/transducer ASR 依赖自底向上声学匹配，在长录音、噪声、中英码切与世界知识类实体上乏力；而直接端到端联合训练 LLM-ASR 会因模态对齐不稳而优化失败，且 ASR 缺乏以转写质量为奖励的 RL 工具链，多语种微调中各语言梯度互相冲突导致单语言被"挤压"。

**模型架构：** 波形转频谱后由 Qwen3-Omni 的 AuT 声学 Transformer 编码器（约0.6B，多层堆叠）提取细粒度声学特征，经 Conformer Adapter 做维度变换与跨模态语义投影，语音嵌入与文本 prompt、BOS 拼接后输入 Qwen3-4B 自回归解码生成转写。数据侧构建声学前过滤、多模型交叉验证（句级 WER<25% 阈值）、多规则精筛、难例定向采样与 TTS 合成增强的语料流水线。

**核心创新：** (1) 六阶段模块化渐进解冻训练：先只训 Adapter 对齐声学-语义空间，再冻结其余单独强化编码器声学建模，然后解冻 LLM 适配口语句式与码切，之后按中:英:方言=1:1:1 注入方言，再逐语言分层扩展 9 种外语，最后基于误差归因分析做多语种 TTS 定向增强与长尾数据微调。(2) GRPO 强化学习后训练：按样本 WER 分桶（0% 锚定稳定、5-25% 主训练、25-50% 难例、>50% 剔除），对每条语音采样多假设，以 WER 构造句级奖励做组内均值减标准差归一化求相对优势，PPO-clip 更新并以对 SFT 模型的 KL 惩罚抑制重复/乱码退化。(3) 桶级 MOO 多语训练：每张 GPU 固定消费单一语言实现梯度解耦，禁用 DDP 默认梯度求和，在平均梯度信赖域内用 CAGrad（备选 PCGrad/MGDA）求解优先照顾最差语言的共享更新方向。

**训练策略：** 论文未给学习率、优化器与 batch 等数值；给出阶段化冻结配置与数据配方：中英混采起步，方言阶段 1:1:1，短音频限 30 秒，句级 WER<25% 过滤、文音时长比约束；RL 基于 VERL 框架在解码器上进行；流式模型由整句模型初始化，chunk 320ms、左侧 5 chunk 上下文，CTC 强制对齐构造分块标签。

### 📊 实验结果
**数据集**：OpenASR Leaderboard 英文 7 子集（AMI-Cleaned、Earnings22、Gigaspeech、LibriSpeech Clean/Other、SPGISpeech、Voxpopuli-AA）及德/法/意/西/葡等 10+ 语种子集。

**主要指标**：
- 英文平均 WER：4.46（榜上第二，仅次于 modulate/vfast 4.43，优于 Qwen3-ASR-1.7B 的 5.02）
- 多语言平均 WER：3.56（第六），法语 3.60 优于多数基线
- GRPO 消融：平均 WER 4.89→4.46（−0.43），AMI 8.51→7.53、Gigaspeech-Other 6.68→6.14
- MOO 消融：多语均值 3.66→3.57，德/意/西/葡均降，法语微升 3.65→3.60
- 语言识别：2.0s 延迟下中/英/粤 ACC 99.9%/98.1%/99.9%

**是否开源**：非流式模型代码与权重已开源（GitHub + HuggingFace HojoAI/Hojo-ASR-V1、Hojo-ASR-Multi-V1），流式与语种识别模型承诺后续发布。

### ⭐ 评分：6/10
评分理由：作为技术报告工程完整度高，GRPO+MOO 后训练组合在 LLM-ASR 上落地较系统，开源整包有实用价值；但架构完全复用 Qwen3-Omni/Qwen3-4B 组件无新意，GRPO 增益 0.43、MOO 仅 0.09 偏边际且法语回退暴露权衡代价，训练超参全缺亦削弱可复现性，英文榜亦未超越最强商业基线。

---

## [10] BED: Boundary and Expansion Driven Framework for Accelerating Speech Generation

**arXiv ID**：2612.21896 | **方向**：语音大模型

**作者**：Dongfu Song, Zhiyu Cui, Mingyu Zhao, Yixuan Zhou, Zijian Lin, Zhiyong Wu

**机构**：清华大学深圳国际研究生院、蚂蚁集团

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.21896 | **PDF**：https://arxiv.org/pdf/2612.21896.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
针对基于 flow matching 的 TTS 模型迭代采样导致的高延迟，以及 MeanFlow 类平均速度方法被迫学习推理时不用的瞬时速度、时间区间静态采样两大缺陷，提出 BED 框架：以边界条件驱动的目标重构（BTR）将教师瞬时速度解析组合为短区间平均速度目标，以动态时间尺度扩展（DTE）实现局部到全局的课程学习，完全绕开瞬时速度显式学习。该框架仅把模型时间输入由单时间改为双时间，兼容非自回归与自回归架构。在 F5-TTS 与 DiTAR-style FM 上实现 3 步采样，全面超越 SplitMeanFlow，RTF 从 0.170 降至 0.032。

### 🔧 技术方案

**问题背景：** 扩散/流匹配 TTS 的迭代采样在非自回归与自回归系统中均构成延迟瓶颈。现有 MeanFlow/SplitMeanFlow 类方法需高概率学习 u(z,t,t)=v(z,t)，而推理只用 r<t 的平均速度，瞬时速度目标纯属浪费参数与训练资源；固定区间采样又让模型在局部估计尚不可靠时即面对大时间跨度。

**模型架构：** BED 是叠加于预训练教师之上的平均速度蒸馏层。教师为 rectified flow 模型 v_θ(z_t,t,c)，x_t=(1−t)ε+tx_0。F5-TTS 分支保留文本/参考语音条件与全部骨干；DiTAR-style 分支保留因果 VAE 编码器、Qwen2.5 语言模型、聚合编码器与 LocDiT。学生 u_θ(z_t,r,t,c) 仅将单时间嵌入换成 (r,t) 双时间嵌入：两嵌入沿末维拼接后经线性投影 W=[D_diag, 0] 映射，对角初始化保证训练起点等价于原单时间条件 e(t)，实现无缝过渡。

**核心创新：** (1) BTR 边界条件目标重构：对区间分裂一致性恒等式 (r−t)u=(r−s)u+(s−t)u 取边界 r→t，将最小区间平均速度用教师瞬时速度显式重构为 (1−λ)v(z_s,s)+λv(z_t,t)，λ=(s−t)/(r−t)，Δt₀=0.1。与现有方法直接回归 v 不同，这一直监督推理真正需要的短区间平均速度，提供理论化初始化并加速收敛。(2) DTE 动态时间尺度扩展：区间上限 Δt_max(τ)=min(ατ+Δt₀, 1.0) 随训练步数增长，MeanFlow 自参照损失仅在当前课程一致的小区间上优化，先学稳局部动力学再外扩至全局，规避大跨度早期不可学问题。(3) 架构无关的两时间接口与均衡损失：总损失 L=0.5·L_distill+0.5·L_mf，等权抑制自监督目标漂移；学生推理免 CFG，教师生成目标时用固定 CFG 尺度，stop-gradient 处理 JVP 式自参照。

**训练策略：** 训练数据为 Emilia 过滤后约 95k 小时英中语音（剔除转写失败与含特殊符号片段，沿用 F5-TTS 过滤口径）。学生由教师权重初始化，第二阶段平均速度训练学习率固定 1e-4；BTR 阶段采样 0≤t≤r≤1 且 r−t≤Δt₀=0.1、λ~U(0,1)，DTE 阶段采样 Δt~U(0,Δt_max)。论文未披露优化器、batch size、训练轮数与混合精度设置。

### 📊 实验结果
**数据集**：训练用 Emilia（约95k小时，EN/ZH）；评测用 Seed-TTS-Eval（1000条英文 Common Voice + 2000条中文 DiDiSpeech，3-20秒参考音频）；指标含 WER（Whisper-large-v3/Paraformer-zh）、SIM（微调 WavLM-large）、UTMOS、RTF 与 10 人 5 分制 MOS。

**主要指标**：
- F5-TTS+BED（NFE=3）：EN WER 2.000、SIM 58.0%，ZH WER 1.640、SIM 68.0%，UTMOS 3.2000，RTF 0.032
- 对比同 3 步 SplitMeanFlow：EN WER 2.307→2.000（−0.307）、EN SIM 54.5→58.0（+3.5pt）、UTMOS 3.145→3.200；RTF 较 32 步教师（0.170）降约 5.3 倍
- DiTAR-style FM+BED（NFE=3）：EN WER 3.323（SMF 为 3.724，−0.401）、ZH WER 1.284（SMF 1.350）、UTMOS 2.82；消融显示去掉 BTR/DTE 后 EN WER 分别恶化至 3.581/3.542
- 主观评测：BED N-MOS 3.68/3.74（EN/ZH）、S-MOS 3.77/3.78，一致优于 SMF 的 3.63/3.54 与 3.65/3.68，逼近教师 3.80/3.77

**是否开源**：论文未提供代码、模型或 Demo 链接，暂无开源信息

### ⭐ 评分：6/10
评分理由：BTR 用边界条件解析构造短区间平均速度目标、DTE 做局部到全局课程，动机直指 MeanFlow 系方法学习冗余瞬时速度的浪费，理论依据清晰且改造成本极低（仅换时间接口）。在两类架构上一致超越 SplitMeanFlow 并有消融与人工评测佐证，实用价值明确。但创新属 MeanFlow 训练目标层面的增量优化，基线仅对比 SMF 而未涵盖 IntMeanFlow 等同期方法，关键训练细节（优化器、batch、轮数）缺失且未开源，3 步下与教师仍有可感知差距，削弱了说服力与可复现性。

---

## 语音前端

## [11] One Detector Can Catch Them All: Unified On-device AI Audio Detection

**arXiv ID**：2612.19189 | **方向**：语音前端

**作者**：Stanley Wu, Jean-Philippe Monteuuis, Cong Chen, Jonathan Petit

**机构**：University of Chicago（工作完成于 Qualcomm 实习期间）

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.19189 | **PDF**：https://arxiv.org/pdf/2612.19189.pdf | **代码**：暂无（承诺论文接收后开源复现脚本） | **Demo**：暂无

### 📌 简介
针对AI音频检测器类型割裂、对变换脆弱、资源开销大三大部署障碍，本文提出首个覆盖语音/音乐/音效的统一检测框架。作者聚合15个基准构建300万样本、230+生成器的统一数据集，测量发现现有架构AUROC虽达0.91，但0.5%FPR工作点下TPR仅约30%。为此提出模型无关、免数据的训练挂具Rubato，将采样率与codec元数据作为可学习输入并保留48kHz高频信号，使低FPR检测提升逾13%，让50万参数的LCNN在性能上追平5.8亿参数的Wav2Vec2-BERT，仅6MB存储、RTF 0.04，可纯端侧运行。

### 🔧 技术方案

**问题背景：** 现有检测器只针对语音deepfake或AI音乐单一类型，音效完全空白；真实音频到达用户前经历压缩、重采样、编辑等多轮变换，低误报约束下检测率骤降；而鲁棒的SSL基础模型需数GB显存，迫使数据上云，端侧部署不可行。

**模型架构：** 框架分两部分。(1)统一基准：聚合ASVspoof5/MLAAD/Fake-or-Real/SONAR等语音集、FMA/MTG-Jamendo真实音乐与Suno/Udio/Riffusion等AI音乐、AudioSet/ESC-50/FSD50K真实音效及自生成的Stable Audio Open/TangoFlux/WOOSH首批AI音效子集；测试集施加压缩/重采样/编辑三类16种变换及2-5次串联的multiple transcoding。(2)Rubato挂具：包裹LCNN/RawNet2/RawGAT-ST/AASIST等从零训练检测器——两张n=32可学习嵌入表（6采样率+7codec，含raw兜底行）在分类头前拼接至最终隐特征（仅+680参数）；同时取消16kHz降采样，输入放宽至48kHz，靠自适应池化或折叠线性层保持特征维度，输出真/假二分类。

**核心创新：** (1)首个统一基准与测量研究：首次纳入AI SFX并覆盖230+生成器（含ElevenLabs v3、OpenAI TTS-1等闭源系统），揭示核心瓶颈——模型不缺分类容量（AUROC 0.91-0.94）而在低FPR尾部崩塌（各架构TPR@0.5%FPR均值仅24%），音频编辑与多重转码使TPR再降11%-24.6%。(2)元数据条件化：与把重采样/压缩仅当增强的现有做法相反，Rubato把"音频经历了何种变换"作为显式输入，其正确性由播放链路强制保证；MDS与层次聚类显示嵌入自发按带宽及语音/通用codec族聚类，证明元数据携带真实判别信号。(3)高频保全的零成本改造：免新数据、几乎不动架构，LCNN+Rubato以1.6M参数达TPR 0.39，追平581.5M参数Wav2Vec2-BERT（0.394）。

**训练策略：** 二分类训练，沿用Li et al.(ASVspoof5)公开实现的默认超参；用平衡采样器消除类型/标签失衡；4秒随机裁剪，训练时70%概率施加随机codec压缩并从6档采样率随机重采样；音乐/SFX按70/20/10划分，语音复用原数据集切分；Rubato嵌入随机初始化后随主干端到端学习；LCNN以48kHz/4s为默认输入、低采样率零填充。

### 📊 实验结果
**数据集**：自建统一基准，约300万条音频（19个子集、230+生成器；如ASVspoof5含AI样本815,262条、Suno音乐464,209条、AI-SFX每生成器55,377条），测试覆盖原始音频与四类变换。

**主要指标**：
- 基线最优Wav2Vec2-BERT：平衡总体AUROC 0.94、EER 0.13，TPR@0.5%FPR仅0.39；语音子集TPR低至0.06
- LCNN+Rubato：总体TPR@0.5%FPR由0.26升至0.39（+13点），音乐0.45→0.58、音效0.46→0.61，AUROC/EER基本持平
- 消融：高频信号贡献+10%、采样率嵌入+8%、codec嵌入+8%；0.1%FPR下增益+10%，5%FPR下+3%
- 部署：LCNN+Rubato仅1,597,634参数、6MB、2.0 GFLOPS、RTF 0.04（Snapdragon X Elite），约为Wav2Vec2-BERT（5.8亿参数、2.17GB、232.7 GFLOPS）的1/363参数量

**是否开源**：暂无。承诺接收后发布基准复现与Rubato训练代码；因版权不重分发原始数据与AI-SFX子集。

### ⭐ 评分：7/10
评分理由：选题切中端侧AI音频鉴伪的真实痛点，"统一+低FPR+可部署"三重约束下的测量研究与首批AI-SFX数据具有独立社区价值；元数据条件化思路简洁但洞察新颖，嵌入聚类分析佐证了机理。不足在于无新架构贡献，语音子集增益为负（TPR 0.10→0.08），且训练细节大量引用外部实现默认值、代码未释出，可复现性与方法普适性尚待检验。

---

## [12] ReplayBench: Can Audio Large Language Models Detect Speech Deepfakes and Replay Attacks?

**arXiv ID**：2612.20888 | **方向**：语音前端

**作者**：Yuankun Xie, Xiaoxuan Guo, Shaole Li, Siqing Qin, Xiaopeng Wang, Kong Aik Lee

**机构**：香港理工大学、中国传媒大学、北京理工大学

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.20888 | **PDF**：https://arxiv.org/pdf/2612.20888.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
语音助手在全双工对话中需即时识别合成与重放攻击，但现有 ALLM 评测集中于音频深伪检测（ADD），几乎忽视重放攻击检测（RAD）：二分类"作弊"判定可能只靠合成线索得出，掩盖重放盲区。本文提出 ReplayBench 三级音频问答基准——L1 独立判断来源/呈现/真实性，L2 四分类联合识别，L3 度量跨任务一致性。评测五个 ALLM 零样本与 EchoFake 任务级 SFT：联合 macro-F1 在 EchoFake Open 从 13.52% 升至 69.33%，多数微调模型在两个跨库测试上超过最强 SSL 专用检测器。

### 🔧 技术方案

**问题背景：** 人声与合成语音均可被重放，物理重放会引入设备、麦克风与混响线索，同时遮蔽合成痕迹（ReplayDF 上 W2V2-AASIST EER 从 4.7% 升至 18.2%）。此前 ALLM 的 ADD 评测用单一真伪判定，无法回答模型是否真正"认出重放"，且跨库泛化能力未知。

**模型架构：** 基准本身不改模型，评测五个开源 ALLM：Qwen2.5-Omni-3B、Step-Audio-2-mini、Kimi-Audio-7B-Instruct、Gemma-4-12B-it、SALMONN-2-8B。数据流：整段波形转 16 kHz 单声道，配共享系统提示与四个任务提示（来源二选一、呈现二选一、真伪二选一、来源+呈现四选一 RD/RR/DD/DR），各题独立作答且互不可见；选项集跨语料固定以防类别泄露。评测时单次前向取首个答案位置 A/B/C/D 的 logits argmax，不解析自由文本。每个 ALLM 训练四个独立 LoRA adapter，L3 按音频 ID 比对 L1 答案与 L2 隐含标签的一致率。

**核心创新：** (1) 三级解耦评测框架：L1 分别暴露 ADD 与 RAD 短板，L2 强制在合成已明显的 DD/DR 间识别重放，二分类标签无法诱导该区分。(2) L3 一致性维度揭示"共同错误"：零样本 Step-Audio 一致率超 99% 但联合 macro-F1 仅 10.13%（恒选 A 即自洽），微调后 ReplayDF 上 Kimi 一致率 89.05% 却有超 69% 的片段双双漏检重放，证明一致不等于正确。(3) 跨库协议含中文 ReplayFake-CN（仅 DR 单类）与平衡 ReplayDF（RR/DR 各半），并给出单类集上 macro-F1 与恒预测基线的严格口径。

**训练策略：** 输入重采样 16 kHz 单声道，Step-Audio/Kimi 分别按 25 s/30 s 分块，Qwen/SALMONN 右补齐短片段。LoRA rank 64/alpha 16/dropout 0.05，施加于音频编码器、音频-语言接口与 LLM 的注意力及 FFN 线性层（Kimi 离散 tokenizer 冻结），每任务可训练参数 167.13M-262.56M。交叉熵仅算答案字母与回合结束 token；AdamW（weight decay 0.1）、线性 warmup 1%（16 步）后线性衰减、有效 batch 128、5 epochs、bfloat16、seed 42，共 20 次独立运行，按 dev 准确率取最高分的最早 epoch。训练仅用 EchoFake 39,926 条（dev 3,973）。

### 📊 实验结果
**数据集**：EchoFake（train/dev/Closed/Open = 39,926/3,973/5,991/25,600，四类各约 1/4，Open 含未见说话人、合成系统与重放配置）；ReplayDF（52,800，RR/DR 各 26,400）；ReplayFake-CN（104,959，全为 DR 中文）

**主要指标**：
- L2 联合 macro-F1（EchoFake Open）：SFT 后均值 69.33%（零样本 13.52%），Step-Audio-2-mini 最高 81.03%，较 ReplayFactor 高 4.59 点，增益几乎全部来自 RR 类
- 跨库联合识别：SALMONN-2 在 ReplayFake-CN 达 46.50%，高出 ReplayFactor 12.82 点；Step-Audio/Gemma/SALMONN-2 两个跨库集均超最强 SSL 基线 MMS-AASIST（16.34%/10.12%）
- L1 SFT 提升（Open）：Source 均值 35.05%→89.37%、Presentation 37.31%→77.85%；Closed→Open 重放降幅 21.14 点远大于来源 6.05 点
- 专用检测器 Closed 仍占优：XLSR-Linear 98.81%，Kimi 微调后 97.11% 为 ALLM 最佳

**是否开源**：论文未提供代码/基准发布链接，暂无

### ⭐ 评分：7/10
评分理由：首次系统评测 ALLM 的 RAD 能力，L1/L2/L3 解耦设计与"一致性≠正确性"的共同错误分析视角新颖且严谨，实验覆盖五个主流 ALLM、六个专用检测器和含中文的三语料协议，结论（重放泛化显著弱于合成）对语音安全落地有直接指导价值。不足在于纯基准无新方法、SFT 仅依赖 EchoFake 单源导致外部迁移不稳（Kimi 联合 F1 反降至 13.89%），且代码未开源影响可复现性。

---

## [13] EchoSeal: Robust Message-Conditioned Generative Speech Watermarking across Frozen Neural Vocoders

**arXiv ID**：2612.21367 | **方向**：语音前端

**作者**：Jihao Hou, Xue Ouyang, Sunwei Yan, Wenxuan Wei, Chaoxun Ma, Chunji Wang, Hao Li

**机构**：云南大学；京东探索研究院（JD Explore Academy）

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.21367 | **PDF**：https://arxiv.org/pdf/2612.21367.pdf | **代码**：暂无 | **Demo**：暂无

### 📌 简介
EchoSeal 针对冻结神经声码器难以在不重训的前提下扩展溯源水印能力的问题，提出轻量消息条件化生成水印框架：三层 MLP 将 16-bit 二进制消息编码为连续水印 token，经门控交叉注意力把消息条件化残差注入冻结声码器中间特征，配合时间广播与 logit 共识解码实现鲁棒恢复。在 BigVGAN/DiffWave/HiFi-GAN 上干净语音比特准确率达 100%/99.95%/99.68%，最优实现复合攻击下平均 97.78%，PESQ 最大降幅仅 0.101，可训练参数最少仅 1.22M。

### 🔧 技术方案

**问题背景：** 现有语音水印要么是 AudioSeal、WavMark 等波形级后处理，无法利用合成器内部声学表征；要么如 GROOT 与扩散生成机制深度绑定。预训练声码器被部署为固定合成器，全量微调代价高且会改变合成行为，缺乏跨异构冻结声码器的可复用生成内水印接口。

**模型架构：** 四组件框架：冻结声码器主干（BigVGAN 24kHz/100 带 mel，HiFi-GAN 与 DiffWave 22.05kHz/80 带，hop 256）+ 消息条件化特征适配接口 + 检测恢复网络。消息编码器为三层 MLP（隐层 256），输出 16 个 128 维 token；以声码器特征为 query、token 为 key/value 做交叉注意力（维度 128、4 头），残差经可学习标量门（初始 0.02）加回，保持特征维度不变。BigVGAN/HiFi-GAN 在输入卷积与前两级上采样后挂适配模块，DiffWave 挂第 10、20 残差块并在最后两步反向扩散生效。恢复网络为四级 2D 卷积（通道 32/64/128/256，GroupNorm+LeakyReLU）加全局池化，并行输出存在性 logit 与比特 logit；关闭门控即精确还原原始合成路径。

**核心创新：** (1) 能力保持的消息条件化适配：区别于后处理与改主干方案，仅训练消息编码器、适配模块与检测器（1.22-1.98M 参数，较 GROOT 少 126-205 倍），同一 checkpoint 同时支持原始与水印生成，注入残差随局部声学上下文变化而非固定扰动。(2) 门控维度保持注入：交叉注意力将同一消息在不同时间分辨率特征上映射为上下文相关残差，多挂载点加独立门控使水印证据分布于合成层级，避免单一模式被噪声或滤波清除；消融显示替换为 FiLM 后 codec 攻击 ACC 从 0.9820 降至 0.8780。(3) 时间广播与共识解码：同一消息广播到多个不交叠窗口，窗口级与共识 logit 同时受监督，推理时平均窗口 logit 后阈值判决，使局部受损窗口的证据可互补。

**训练策略：** 损失为比特 CE、存在性 BCE、以原冻结输出为目标的 mel L1 与多分辨率 STFT 保真项，权重 λ_bit=10、λ_pres=2、λ_mel=0.5、λ_stft=0.05、λ_vote=10。LJSpeech-1.1（13,100 句、约 24 小时单说话人英文）训练；两阶段调度：先无失真建立可解码信道，再从该模型初始化加入攻击感知监督（训练用 20/15dB 高斯噪声等温和子集）。AdamW，lr 1e-4，β=(0.8,0.99)，wd 1e-4，梯度裁剪 100，3 张 RTX 3080 Ti，AMP 混合精度，每卡 batch 1，seed 1234。

### 📊 实验结果
**数据集**：LJSpeech-1.1（训练，24h）；域外零样本评测 LibriTTS（英文多说话人）与 AISHELL-3（中文）

**主要指标**：
- 干净比特 ACC：BigVGAN 100%、DiffWave 99.95%、HiFi-GAN 99.68%
- 鲁棒性平均 ACC：16 种声学攻击 0.9810-0.9912；14 种 codec（MP3/Opus/AAC/EnCodec）0.9703-0.9820；复合攻击 0.9525-0.9778
- 关键对比：复合攻击下最强基线 GROOT 仅 0.8850，AudioSeal/WavMark 声学均值 0.8596/0.8621；AAC 64kbps 时 AudioSeal 崩至 0.4700 而本文 ≥0.9986
- 保真度：相对冻结主干 PESQ 降幅 ≤0.101（BigVGAN 4.4089→4.3981），DNSMOS 基本不变；域外 ACC LibriTTS 0.9873、AISHELL-3 0.9710，FPR 域内为 0
- 效率：可训练参数 1.22-1.98M vs GROOT 250.28M；HiFi-GAN 版端到端延迟 20.72±1.69ms vs GROOT 123.89±4.14ms；64bps 载荷仍达 0.9772

**是否开源**：论文未给出代码或 Demo 链接，暂无

### ⭐ 评分：7/10
评分理由：将生成内水印抽象为冻结声码器的即插即用适配接口，跨 GAN 与扩散两类架构统一，思路有实质新意；评测覆盖声学、传统/神经 codec 与复合攻击并含完整消融与载荷扩展性分析，1.22M 参数与近零质量损失极具部署价值。不足在于训练仅用 24 小时单说话人语料、检测阈值行为部分依赖单一恢复网络，且未开源代码，DiffWave 上保真损失略大；整体为扎实的高完成度增量系统工作。

---

## [14] RepMAP: Representation-Space MAP Training for ASR-Oriented Speech Enhancement

**arXiv ID**：2612.20486 | **方向**：语音前端

**作者**：Jiadong Zhao, Leyu Yang, Xiaobin Rong, Jiancheng Tao, Jing Lu

**机构**：南京大学现代声学重点实验室；南京大学-地平线机器人智能音频实验室（Horizon Robotics）

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.20486 | **PDF**：https://arxiv.org/pdf/2612.20486.pdf | **代码**：暂无（承诺录用后开源） | **Demo**：暂无

### 📌 简介
针对语音增强处理伪影反而恶化ASR的问题，提出RepMAP：在冻结编码器表示空间中的最大后验训练目标，把常规表示MSE重释为ML估计，再以"部分含噪参考"表示为中心的条件先验与之组合，仅两个MSE项、推理零开销。TF-GridNet+DNS3下Whisper WER从4.43%降至3.69%（相对16.7%），未见后端收益更明显；机理上约94%-98.7%语句以轻微残余噪声换取伪影能量下降。

### 🔧 技术方案

**问题背景：** 传统增强目标侧重降噪与信号重建，与下游识别错位：非线性增强引入伪影、破坏识别线索，增强指标提升未必降低WER。联合训练与mimic loss又把增强耦合到训练期识别器；SSL表示MSE本质是干净参考的极大似然匹配，无先验约束，易为"绝对干净"引入新失真。

**模型架构：** SE主干取因果TF-GridNet变体（强判别）与CoFi-Lite变体（端侧），STFT为平方根Hann窗512/256/512；教师为冻结的ASR微调HuBERT-Large，取第24层T×D帧表示。数据流：带噪语音y=s+n→增强输出ŝ→表示H，与干净参考Hs、部分含噪参考Hz（z=s+ρn，ρ=10^(−Δ/20)）构成损失，仅更新θ。

**核心创新：** (1) 表示空间MAP目标：各向同性高斯假设下表示MSE即ML估计，叠加中心在Hz的条件高斯先验得L=‖H−Hs‖²+α‖H−Hz‖²；配方后等价于回归凸目标(Hs+αHz)/(1+α)，放松严格干净匹配。(2) 部分含噪参考先验：用Δ控制保留噪声量（默认+5dB信噪提升），构造"降噪但无SE伪影"的参考，把失真先验注入表示空间，区别于作用于波形/谱的信号域MAP。(3) 零推理开销的跨后端迁移：只改损失、不动识别器、推理无新增计算，增益对未见后端尤显、跨两种架构与噪声失配保持。

**训练策略：** DNS3约2000h训练，混合SNR均匀采样−5~15dB，不附加混响，16kHz。两阶段：一阶段TFhybrid（SI-SNR权重0.01，幅谱+复谱，复谱权重0.3）训200 epochs；二阶段各目标同起点微调100 epochs。Adam+线性warmup+余弦退火：一阶段1e-3→1e-6（10%warmup），二阶段1e-4→1e-6（5%）；RepMAP默认α=0.5、Δ=5dB（论文未披露batch size）。

### 📊 实验结果
**数据集**：LibriSpeech test-clean 1000条10s干净语音，分别混入DNS3与WHAM!（域外失配）噪声，SNR范围[-5,15]/[-15,5]dB；ASR后端为HuBERT-CTC、Parakeet-CTC 0.6B、Whisper large-v3。

**主要指标**：
- WER（TF-GridNet+DNS3，[-5,15]dB）：HuBERT 3.28%、Parakeet 3.19%、Whisper 3.69%
- WER（WHAM!失配）：HuBERT 6.97%、Whisper 5.90%；CoFi-Lite低SNR段Whisper由18.78%降至16.67%
- 关键对比：较RepMSE Whisper 4.43%→3.69%（相对降16.7%）；四种条件均优于TFhybrid-MAP、AB-SDR、DDC等（WHAM!HuBERT 8.92→6.97%）；先验项单独用Prior-RepMSE则显著变差（6.29%）
- 伪影分解：94.0%（DNS3）/98.7%（WHAM!）语句呈残余噪声升、伪影能量降

**是否开源**：暂无，文中承诺论文录用后公开源代码。

### ⭐ 评分：7/10
评分理由：以最小代价（仅一个附加MSE项）获得跨架构、跨后端、跨噪声的一致WER增益，理论重释清晰，且用噪声-伪影正交分解给出机理解释，α与Δ敏感性分析完整。不足是绝对增益多小于1pp、仅英文数据与单一教师验证、自适应参考策略未带来额外收益，属扎实的增量式贡献，但对前端损失设计有直接可复用的实用价值。

---

## [15] Better Data Is the Key to Winning the Real-TSE Challenge

**arXiv ID**：2612.20747 | **方向**：语音前端

**作者**：Dominik Klement, Yoshiki Masuyama, Christoph Boeddeker, Kohei Saijo, Julius Richter, Gordon Wichern, Jonathan Le Roux

**机构**：Mitsubishi Electric Research Laboratories（MERL）、布尔诺理工大学 Speech@FIT、三菱电机

**发布日期**：2026-12-15 | **论文**：https://arxiv.org/abs/2612.20747 | **PDF**：https://arxiv.org/pdf/2612.20747.pdf | **代码**：https://github.com/merlresearch/real-tse-training | **Demo**：暂无

### 📌 简介
针对目标说话人提取（TSE）模型在仿真数据上训练后难以泛化到真实远场会议录音的问题，本文提出 MERL 参加 Real-TSE Challenge 的完整方案：不改动架构，仅用扩大的 BSRNN 基线，靠四阶段课程学习（全重叠仿真→带噪仿真会话→真实单说话人远场混合→以近讲伪目标训练的真实远场混合）与严格数据清洗取胜。系统在 Real-T 评测集取得 46.2% TER、比第二名低 4.7 个百分点，获 Track 2 冠军；Dev 集 TER 从基线 0.70 降至 0.37。论文还通过对抗攻击实验揭示 spk-sim 与 DNSMOS OVRL 两项指标可被大幅刷高而主观质量不变。

### 🔧 技术方案

**问题背景：** 现有 TSE 模型在 Libri2Mix 等仿真数据上 SI-SDR 可提升 20 dB 以上，但因重叠模式与声学条件失配，在 CHiME-6、DipCo 等真实远场会话上严重退化；真实数据又缺乏干净的目标语音参考，直接训练困难。

**模型架构：** 以挑战基线 Band-split RNN（BSRNN）为骨架，采用多级说话人条件注入：将 BSRNN 块从 6 增至 10，说话人嵌入编码器由 ECAPA-TDNN-512 换成 ECAPA-TDNN-1024，16 kHz 时域波形输入输出。数据流核心是伪目标构造：从 CHiME-6/AMI/AISHELL-4/5 切取单/多说话人远场段，同段近讲录音经 ClearerVoice（MOSSFormer）增强后，做最大峰值互相关对齐（最大滞后 1 s），再用 10 ms 窗（160 抽头）因果 Wiener 滤波把近讲投影到远场通道，最后再做一次增强消除投影引入的噪声。

**核心创新：** (1) 四阶段课程训练：先 200k 步全重叠数据预训练学会 enrollment-混合映射，再过渡到 FastMSS 改制的会话仿真、真实数据仿真远场混合，最后以 20% 合成+30% 第三阶段数据混采真实远场微调，逐级缩小域差距而非调架构。(2) 真实伪目标流水线：用前阶段最优 TSE 模型先消除近讲串扰，再以 Parakeet-V2 WER 阈值（AMI/CHiME-6 单说话人 30%，多说话人 50%/30%）过滤损坏样本，保证训练目标可信。(3) 指标感知损失与对抗鲁棒性分析：将 DNSMOS 用 PyTorch 重实现作为可微损失，并做测试时对抗扰动，量化评估指标可被操纵的程度。

**训练策略：** 前两阶段用对数时域 L1 损失（避免全静音目标下 SI-SNR 数值问题），AdamW，LR 5e-4、weight decay 1e-3，ReduceLROnPlateau，随机裁 8 s；后两阶段 2k 步线性 warmup 至峰值 LR 1e-4 后余弦退火，改用幅值型 MS-STFT 损失（窗长 100/200/400/800/1600 样本，hop=w/4）加 DNSMOS 回归损失与嵌入余弦相似度损失，总损失 L=10·L_stft+L_time+0.01·L_MOS+L_spk。预训练语料为 LibriSpeech、VoxCeleb2、Emilia-YODAS、VCTK、EARS，经 DNSMOS>3.0 筛选、MOSSFormer 增强、WeSpeaker ResNet34 相似度>0.85 过滤及 MFA 强制对齐；RIR 以 0.8 概率施加（DNS4:仿真=0.8:0.2，房间宽深 10-20 m、高 3-7 m），8 类噪声库加权采样（CHiME-3/WHAM!/风噪 0.15，其余 0.11），SNR∈[-5,15] dB，噪声以 0.8 概率独立加到混合与 enrollment。

### 📊 实验结果
**数据集**：Real-T DEV/EVAL（英中真实远场会话，含噪含混响，最长 1 分钟，多说话人重叠）；训练用 CHiME-6、AMI、AISHELL-4/5 真实数据及五大开源语料。

**主要指标**（Dev 集，基线→最终四阶段）：
- TER：0.70 → 0.37（绝对降 0.33，每阶段递减至 0.53/0.44/0.39）
- DNSMOS OVRL：1.50 → 2.84；P.808：2.72 → 3.33
- F1：0.84 → 0.88；spk-sim：0.52 → 0.55
- EVAL 集：46.2% TER，Track 2 第一，领先第二名 4.7 个百分点
- 对抗攻击：spk-sim 0.55→0.99、OVRL 2.84→4.07 而 TER/F1/P.808 几乎不变；去掉指标损失重训 TER/DNSMOS 持平

**是否开源**：数据准备与训练代码已开源 @ https://github.com/merlresearch/real-tse-training

### ⭐ 评分：6/10
评分理由：本文无新架构，创新集中在工程化的数据课程与伪目标构造，属增量式但执行力极强的工作；夺冠结果与逐阶段消融充分验证了"数据优先"论点，可复现性强。最有价值的是对抗实验对 spk-sim/DNSMOS OVRL 可被刷分的实证警示，对评测社区有独立贡献。不足是未报告 batch size、训练硬件与 BSRNN 具体参数量，且指标感知损失的实际收益存疑。综合其实用价值与挑战赛报告定位。

---

## 📋 其他论文（快速浏览）

> 以下为同批次收录但未做全文精读的论文，按摘要与公开信息评述，评分为初评。

### 语音大模型

## [16] Think Acoustically, Speak Expressively: Zero-Resource Agent-Driven Synthesis for Controllable Speech Dialogue
**arXiv ID**：2612.21454 | **评分**：7/10
**简介**：提出 EchoLoc 零资源数据生成范式，以多智能体协作先"声学思考"再合成，解决 LLM+TTS 管线中音色与情感纠缠、控制指令未必可声学实现的问题，面向可控高表现力对话合成。
**链接**：https://arxiv.org/abs/2612.21454

## [17] MovingListenerBench: Spatial Audio Reasoning When the Source, the Listener, or Both Move
**arXiv ID**：2612.19604 | **评分**：6/10
**简介**：评测大型音频语言模型在声源、听者或双方运动情形下的空间感知与推理，含 6 大任务族 22 子型，覆盖听者运动带来的声学后果这一既有基准盲区。
**链接**：https://arxiv.org/abs/2612.19604

## [18] Cited, but Not Heard: Counterfactual Self-Explanations for Interpretable Spoken Language Assessment
**arXiv ID**：2612.20992 | **评分**：6/10
**简介**：用反事实自解释审计口语评估模型的rationale：7B omni 评分器引用证据准确率 97-99%，但干预实验揭示解释与实际评分依据脱节，为高分场景的可解释评估敲响警钟。
**链接**：https://arxiv.org/abs/2612.20992

## [19] Can Text-LLMs Directly Read and Write Audio? A Cross-Domain Auditory Check-up for Frontier Models
**arXiv ID**：2612.22854 | **评分**：6/10
**简介**：AudioGram 基准（618 例、12 任务、语音/通用音频/音乐三域），让纯文本 LLM 读频谱图并写可执行程序合成声音，免训练评测前沿模型的声觉读写能力。
**链接**：https://arxiv.org/abs/2612.22854

## [20] Audio Event Retrieval using Latent Sparse Terms
**arXiv ID**：2612.20996 | **评分**：6/10
**简介**：事后法从冻结音频-文本编码器中用 top-k 稀疏自编码器提取潜在稀疏词表，以 BM25 倒排索引做文本到音频事件检索，仅用文本训练即在三个音频检索任务上追平稠密嵌入。
**链接**：https://arxiv.org/abs/2612.20996

## [21] BAMU: Bitstream-Aware Marginal-Utility Allocation for Frozen Pretrained Neural Speech Codecs
**arXiv ID**：2608.08432 | **评分**：6/10
**简介**：面向冻结预训练语音 codec 的比特流感知动态 RVQ 深度分配：轻量预测器估计帧-层边际失真收益，在精确串行化码率预算下选择前缀有效深度，EnCodec/DAC 上稳定增益。
**链接**：https://arxiv.org/abs/2608.08432

## [22] Future-Context Requirements for Streaming Accent Conversion: A Controlled Study Using Causal Phone Translation
**arXiv ID**：2612.19050 | **评分**：6/10
**简介**：以因果音素翻译为受控探针，密集扫描 0-640ms 共 21 档 lookahead 预算，分别报告算法与计算延迟，发现 PER 随 lookahead 每翻倍降 0.045 且无可定位拐点，为流式口音转换给出延迟预算依据。
**链接**：https://arxiv.org/abs/2612.19050

## [23] Where Pashto ASR errors come from: read versus unscripted speech, variety, orthography and script
**arXiv ID**：2612.20675 | **评分**：6/10
**简介**：在 11 个系统（4 多语模型+7 Pashto 微调）上分离朗读与无脚本自发语音、方言变体、正字法与文字系统的 ASR 误差来源，指出单一 WER 掩盖多种误差机制。
**链接**：https://arxiv.org/abs/2612.20675

### 语音前端

## [24] Distance-Selective Auditory Augmentation on Wireless Hearables
**arXiv ID**：2612.22680 | **评分**：7/10
**简介**：首个无线 hearable 上基于距离的选择性听觉增强系统，解决微型设备多麦克风近距排布无法分离同方向不同距离说话人的问题，面向噪声多人场景的目标听取。
**链接**：https://arxiv.org/abs/2612.22680

## [25] Open-Ear Active Noise Cancellation on Wireless Smart Glasses
**arXiv ID**：2612.22696 | **评分**：7/10
**简介**：首个完全运行在无线智能眼镜上的开放耳 ANC 系统，5 人 5 房间实测：开启 ANC 后眼镜播放语音的识别 WER 从 48% 降至 16%，语音可懂度与音乐质量全次提升。
**链接**：https://arxiv.org/abs/2612.22696

## [26] Bringing Wireless Lookahead to Open-Ear Active Noise Control
**arXiv ID**：2612.20022 | **评分**：7/10
**简介**：为无误差麦克风的开放耳设备引入无线参考麦克风前瞻：神经网络从眼镜侧麦克风估计耳处信号，把无线参考 ANC 的高频降噪增益带到智能眼镜形态。
**链接**：https://arxiv.org/abs/2612.20022

## [27] MELP: Multi-encoder fusion with linear projections for cross-lingual and gender-constrained face-voice association
**arXiv ID**：2612.21048 | **评分**：6/10
**简介**：FLAG 2027 挑战赛系统：冻结人脸与语音编码器经两条线性塔投影到共享 256 维空间，同性别对比损失与难采样聚焦说话人身份，应对未见语言与性别约束干扰。
**链接**：https://arxiv.org/abs/2612.21048

## [28] Budgeting Differential Privacy Across Disentangled Speech Components
**arXiv ID**：2612.21634 | **评分**：6/10
**简介**：对解耦后的说话人、音素、语调等语音分量以共享隐私预算施加差分隐私，提出无损、校准保护与非交互三性质框架，防止分量间互相泄露隐私。
**链接**：https://arxiv.org/abs/2612.21634

## [29] Comparative Study and Analysis of Language-Queried Audio Source Separation Methods and Metrics
**arXiv ID**：2612.22063 | **评分**：6/10
**简介**：系统比较判别式与生成式两类语言查询音频源分离（LASS）方法与失真/语义/分布/学习型指标同人类感知的一致性，指出指标选择依赖分离范式。
**链接**：https://arxiv.org/abs/2612.22063

## [30] Cinematic Source Separation with Dialogue-Driven Sidechain Ducking
**arXiv ID**：2612.22588 | **评分**：6/10
**简介**：面向影视对白/音乐/音效分轨：指出现有合成数据线性叠加缺副作用链闪避（ducking）导致训练-真实混音失配，提出对白驱动的侧链建模与相应分离评测方案。
**链接**：https://arxiv.org/abs/2612.22588

## [31] Embedding Propagation Physics in Neural Operators for Multi-Source Sound Localization Across Microphone Arrays
**arXiv ID**：2612.20261 | **评分**：6/10
**简介**：GKNO 将麦克风坐标的传播时延闭式知识嵌入神经算子核，实现单一模型跨未见阵列几何的多声源 DOA 估计，免于阵列变更重训。
**链接**：https://arxiv.org/abs/2612.20261

## [32] Efficient Layer Selection and Downstream Architecture Comparison for Frozen SSL-Based Cross-Corpus Speech Emotion Recognition
**arXiv ID**：2612.22057 | **评分**：5/10
**简介**：在四个英语情感语料构建的跨库场景中比较 WavLM/HuBERT/wav2vec2 冻结层选择与下游头结构，给出低成本 SER 迁移配方，属增量经验研究。
**链接**：https://arxiv.org/abs/2612.22057

## [33] How much ground truth does a zero-cost proxy need? A benchmark and specialization study for speech architectures
**arXiv ID**：2612.19202 | **评分**：5/10
**简介**：SC-ZCP-Bench：1,000 个训练好的 DS-CNN/TC-ResNet 架构的语音零成本代理评测基准，首次报告语音 NAS 的重测噪声天花板，并量化代理内域特化所需的真值量。
**链接**：https://arxiv.org/abs/2612.19202

---

*Generated on 2026-12-15*
