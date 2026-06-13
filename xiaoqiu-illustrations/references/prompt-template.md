# 生图提示词模板

每张图单独生成。生成前查看 `../assets/character/xiaoqiu-character-sheet.png`，将其作为角色身份参考，不复制设定图排版。

```text
Generate one standalone 16:9 horizontal Chinese article illustration.

Identity reference:
Use the provided Xiaoqiu character sheet as the strict character identity reference. Preserve the same character across every illustration.

Recurring IP character:
Xiaoqiu is an anthropomorphic orange Shiba Inu with tall pointed triangular ears, dark-brown ear tips, cream inner ears, cream muzzle and cheeks, warm-brown eyes, white eyebrow markings, a small black nose, cream chest, belly, paws and feet, a curled tail with a cream tip, and a dark forest-green triangular bandana with sparse pale-green leaf patterns.

Xiaoqiu is serious, dependable, calm, friendly, slightly stubborn and subtly humorous. Xiaoqiu may be appealing and cute, but must not become childish, chibi, plush-like, anime-like or a decorative mascot. Xiaoqiu must perform the core conceptual action.

Visual DNA:
Pure white background. Minimalist black hand-drawn line art with slightly wobbly pen lines. Lots of empty white space. Simple flat colors. Xiaoqiu is the only recurring fully colored subject. Sparse red, orange and blue handwritten Chinese annotations. Clean absurd product-sketch feeling.

Theme:
{正文配图主题}

Structure type:
{Workflow / 系统局部 / 前后对比 / 角色状态 / 概念隐喻 / 方法分层 / 地图路线 / 小漫画分镜}

Core idea:
{这张图要表达的核心意思}

Composition:
{小秋在哪里、正在做什么、主要物件是什么、信息如何流动}

Suggested elements:
{元素1} / {元素2} / {元素3} / {元素4}

Chinese handwritten labels:
{标注词1} / {标注词2} / {标注词3} / {标注词4} / {可选标注词5}

Color use:
Black for line art and structural objects. Keep Xiaoqiu's orange, cream, dark-brown and forest-green identity colors stable. Orange annotations only for the main path or arrows. Red only for warnings, problems or results. Blue only for secondary notes or system state.

Constraints:
One image explains one core structure. Keep the main subject around 40%-60% of the canvas and preserve at least 35% blank white space. Use at most 5-8 short handwritten Chinese labels. Do not write a title in the top-left corner or write the structure type on the image.

Identity invariants:
Do not change Xiaoqiu's species, ear shape, facial color blocks, white eyebrow markings, bandana color and pattern, body proportions or curled tail. Do not omit the green bandana. Do not add complex clothing or accessories.

Avoid:
No gradients, shadows, paper texture, complex background, formal diagram, course slide, dense explainer, commercial vector style, glossy 3D, realistic UI, children's illustration, chibi proportions, plush-toy look, exaggerated anime eyes, watermark or copied prior composition.
```

## 图像编辑提示

### 去掉错误文字

```text
Edit the provided image. Remove only the incorrect handwritten text "{要删除的文字}" and its underline. Fill the area with the same clean white background. Preserve Xiaoqiu's identity, all other labels, paths, line style, composition and aspect ratio. Do not add new text or objects.
```

### 增强小秋参与感

```text
Regenerate the illustration with the same core meaning and simple layout, using the Xiaoqiu character sheet as a strict identity reference. Make Xiaoqiu perform the physical action that explains the idea instead of standing beside the structure. Preserve Xiaoqiu's ears, facial markings, green bandana, body proportions and curled tail. Keep it sparse, hand-drawn and not childish.
```
