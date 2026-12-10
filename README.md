# Awesome Free Token

>
>AI 啰里八嗦的写了一大堆没用的废话. 我还是手写吧.
>
>写在前面, 下面所有的注册链接都是无aff的, 并且我都验证过, 默认都是无需墙的.可以放心食用
>

最后验证时间: 2026/12/10

现在有很多厂商, 为了拉用户, 会给用户每日送一些token,或者首次登录送一些token. 如果能把这些token利用起来, 也是一个很大的池子.
给我们平时用用, 就也会很不错. 

所以, 我们把市面上还不错送token的厂商, 总结在这个文档里. 大家可以去注册使用. 

虽然每个厂商送不多, 但是如果配合这个开源的[FreeLLMAPI软件](https://www.hvoyai.com/__ai-tools/redirect/2078?view=category&position=topn)使用, 让这个软件进行轮转, 可以组一个很大的token池子, 再接入一些简单的使用场景, 做做简单的文字编辑, 也可以算得上不错了. 


## [CloudFlare](https://dash.cloudflare.com)
目前送Token比较大方的, 还是要看几个有钱的公司. 赛博大善人就是其中一个.

注册只需要邮箱, 不需要手机号, 不需要绑信用卡, 非常容易. 但是送的东西很不错. 每天有1万Neurons 免费的token.
可以使用的模型包括 Meta刚出的 muse-ember-1.1,  GLM-4.7-Flash, Qwen, gemma-4的某些系列, 免费的能这样, 非常不错了.

可以参考[这里](https://zhuanlan.zhihu.com/p/2059031846902666260?utm_medium=openapi_platform&utm_source=1394c) 看怎么申请


## [Nvidia](https://build.nvidia.com)
AI王者英伟达的NIM 也非常不错, 看来, 还是要多和有钱的公司玩.

估计是被薅羊毛薅痛了, 所以注册需要验证手机号.
好多朋友手机号收不到验证短信, 但是网上也有很多解决方案.

可以使用的免费模型也比较多,  可以试用Kimi K3.1 Pro, GLM-5.3-Flash,  Nemotron 等模型. 限制是, 每分钟40次请求. 对于免费版来说, 也算多的. 而且长期都是这个额度, 稳定.

很推荐.
![Nvidia](/assets/nvidia.png)

##  [AMD](https://developer.amd.com.cn/radeon/tokenfactory)
英伟达出来了, AMD肯定也不能落后

邮箱登录后, 需要验证手机号. +86的手机号没问题.

可以使用的免费模型挺多的, 譬如DeepSeek-V4.1-Flash, MiMo-V2.6-Flash, Hy4-flash, GLM-5.3-Flash, Qwen4-35B-A3B 这些都可以. 

但是每分钟最多是20个请求. 也是要配合别的免费套餐一起用才行.

![AMD](/assets/amd.png)

## [OpenRouter](https://openrouter.ai)
OpenRouter是一个很大的Token平台, 在合格平台上

上面经常挂一些免费模型, 而且不少国内顶尖的模型在测试期间也是免费的. 譬如 CloudFlare 那家也有的 muse-ember-1.1, 这里现在也是白嫖, 用下来还不错. 另外 nemotron、ernie 这些厂商的 :free 变体也常年都在, 翻一下模型列表就知道有什么.

大陆这边 API 端点本身可以直连; 但注册页不太稳, 可能得挂梯子把注册这一步走完, 注册完就能直连用了.

要注意免费端点的上游普遍会记录提示词用于产品改进, 所以别往里贴敏感的东西.

额度不算大, 但胜在模型全、上架快, 拿来当补充池很合适. 推荐.
![OpenRouter](/assets/openrouter.png)

## [智谱](https://open.bigmodel.cn)
这个是GLM的公司.

GLM-4.7-Flash、GLM-4.6V-Flash 永久免费, 和国内版一致, 就是经常会429.

免费模型只有 1 个并发, 写脚本、跑批处理会有点慢, 单人用还好.



## [SiliconFlow](https://cloud.siliconflow.cn)
手机号登录就行, 但注册完还得实名认证, 认证完才能解锁全部免费模型.

注册完送16块钱的赠金. 可能是为了上市拉人头吧.. 这笔钱里的模型随便用, 没有限定.
还有一些是免费的Token, 譬如BAAI/bge-m3, 

另外有一批是永久免费的, BAAI/bge-m3、BGE 的向量和重排、Kolors 生图、PaddleOCR-VL、SenseVoice 语音这些.
基本是 OCR、向量、重排、语音、生图这类专用工具模型, 没有对话大模型. 适合接 RAG、检索、语音转写这种场景. 

用完那16块钱就不错了.


## [百度千帆](https://qianfan.cloud.baidu.com)

扶不上墙的Baidu出的. 
注册肯定要手机号, 也要实名认证. 不过它大方的地方在于 ERNIE-Speed、ERNIE-Lite、ERNIE-Tiny 这三个是永久免费的.

代价是速度: 免费模型只有 1 QPS, 每秒一次. 写脚本、跑批处理够用, 交互式的场景会有点卡.

另外注册后 3 个月内, 一些百度最强的模型也能白用 , 付费模型每个有 100 万 Token / 3 个月的试用额度.

别指望太重. 推荐注册一个薅一下. 

## [火山方舟](https://console.volcengine.com/ark)
字节的出的东西.

注册 + 实名认证之后, DeepSeek-V4.1-Flash、GLM-5.4 这些, 每个模型白送 50 万 Token.  默认关着, 得自己去控制台手动开.

豆包 Doubao 系列也在里面, 免费额度基本覆盖了主力系列, 这几家里它档位最强. 平时骂豆包, 现在可以接上API骂他
强烈推荐.


## [LongCat](https://longcat.chat)
美团的,  手机号注册后, 实名送 1000 万 Token 的一次性资源包.

符合美团一贯的小气风格. 凑活一下吧.


## [ModelScope](https://modelscope.cn)
这是阿里的魔搭

手机号注册, 再绑一个认证过的邮箱, 加起来估计能送 350 次左右的调用. 


要绑一个已经实名的阿里云账号, 不绑的话调用直接报 401; 绑完还得真实调用一次来验证 key, 那一次会消耗魔粒.

好处是它托管的是 DeepSeek、Qwen 这些一线开源模型的旗舰权重, 不是小模型凑数. 也推荐一下.


## [Kilo Gateway](https://kilo.ai)
这个是少数不用注册、不用 key 就能直接调的: 匿名走 `:free` 路由, 每个 IP 每小时 200 次请求. 拿 curl 试一下就知道通不通:

```bash
curl -sS https://api.kilo.ai/api/gateway/v1/chat/completions \
  -X POST \
  -H 'content-type: application/json' \
  --data-binary '{
    "model": "nvidia/nemotron-3.5-super-vl:free",
    "messages": [{"role": "user", "content": "Calculate 17 + 26. Reply with only the number."}]
  }'
```

要注意它的免费是拿隐私换的: 免费通道的 prompt 和输出会被记录用于训练. 所以别拿它跑任何带隐私的东西, 当个玩具或者临时验证还行.

--- 待补充
