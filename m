Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39E1606A333
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BZckYZo0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZD7y-0004Fy-5I; Thu, 03 Dec 2026 15:10:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZD7t-0004E8-CD
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 15:09:58 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZD7r-0001Uq-MA
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 15:09:57 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb5b33e2ffso8505e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 12:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796328592; x=1796933392; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2SGvdymkbRM7tAQGaLNvu9xNNnVK6KobO1loEsxicdI=;
 b=BZckYZo0mLrMMXQ5SKbPxEt3n5bpuGMHJIMX744IQce7tQHp50cMQlbtx56cVF2Wou
 rGXpo0qpTnp7VDqfbmocvGaeNWnyVbpotn3MwflMHS1bAzuR9oJeL27JXhzw9mz4l9ol
 sD26aciJszf99zvGLAWvtRyjQxHCiJoTdd1mtqNu2218oSXrgFnz6BfQLiNiOUM4S+WF
 jwo2ERoWbcLHq8pITrbaWbYnx0ZHSrUfa7Yqx8ngoYIdVUJ2F8tGYfPRG8vV4/877n+b
 d4+HmOfLPOKBQnH4cqD8IRXtbzzECE9RNbTC5tX6HHFvGgUFKzwJFdts2LuQ2NlBP4kh
 GSxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796328592; x=1796933392;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2SGvdymkbRM7tAQGaLNvu9xNNnVK6KobO1loEsxicdI=;
 b=PcyFNw3nU1loIZ9wsQ4Q59ZSL4T5hcozTDeW/X0bWT2ZBUc67jCMaLQZmVWDKN2wik
 AkLd06u2KuGkiBmsGbfbEuxazDPFH4HWK87VH3cYngcnLrrn4Qflewi2N2WrU/cGdAsS
 wGGFHaBkY3xGx6YH27ekgHEhXV0PO/mXO2io3wAvy+OysLTc5QWytaFGJ4gJcxf1ig1q
 ZCd1eDNybxbfNQPGIRkJTrO3d1M+3UFEKZuk/SBlldmAiI5dEzhVmEd44mt8Biu2NEsw
 cV8uR/MW+rAG6RAjxIOtD5o0JLpJu3DJB9nWED7r9OOyQeaqBb/ComX8PyMEldaWjanI
 3KBg==
X-Forwarded-Encrypted: i=1;
 AL+hErEItoU1DyIuJf3ztKAtXLKOehEskabwf/BT14L3ZMgL3uU71y67kkgR+xaSP5VicTdXqqR63w5Eqw==@nongnu.org
X-Gm-Message-State: APuU4Z9LHDfB+yH41FU9E6c0fZBOZ9dupMXefUgwp/GxPPgqV7jOFyTq
 J21FdYtzlQzqGZvo+npmOhpbOwt0d15o3bOilpOjLEWpmlHcePknFLwxTW8i1LyxRg==
X-Gm-Gg: AZFdTZdfbxJJFb4I+489fxK+9jeG74cavY50SCm4+45z6m96r6x+WA2VawWGQZaPMIB
 rXKQ8N4xlkPFDf/a6xE7s14m4fAPiALGgWA8bAEdT3w236WkeCZlxRJNyJSBf5vVm4cFeoCLU6U
 EM9UUKWwyjbxbfhy7Z3Jjh+3r38zYXHfk9myOaFTXZjHELDWNMc/vvW15pQLlvqjYvwG+7a8s4S
 hXIa4lqOF/HotG/gIQiD2Q8zWpiSGy3rw2oiAJWHQ5rfUn00SPFEbF8t2zpvHO7DNaIUe4gAl04
 K4eiGR5rgaWs7N7t0RIbNX8qbh4gFwg9RjCjSfFx4bKfg1zCL5IdA/LEy9hhBZQQwWwzZo+Kb/n
 tel4nbn/1rgSnwGXGGnS80D2DrI91f3r04yadJG6z5a07wLW491UPN35mfyinOrmC5u3XcFjWjN
 c9ZhH2M3r3k9ZOMD++o4ImenOFKvsOMJ6BmtIC2TLU6KEc/IIi9H9lPLprwZ8KU7kS+eDrTFfo9
 S6wJZKiLwtW1HcdQxIjIf3/3EpJXoZUybU6ErRRlcPLIgCkh7sTWcRGr6XwnRozACDJPB+EXi27
 VnXg8pMlF4KnTJ0LaL1xa242Eoo5RqjqWSkhwBzJmiK0qmZSm5VUHC59IR0HIqNdfpV8aQ==
X-Received: by 2002:a05:600d:7:b0:4a2:1912:6687 with SMTP id
 5b1f17b1804b1-4bbeab4690emr505e9.2.1796328592028; 
 Thu, 03 Dec 2026 12:09:52 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e113sm1187146f8f.52.2026.12.03.12.09.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 12:09:50 -0800 (PST)
Date: Thu, 3 Dec 2026 20:09:46 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 23/35] hw/arm/smmuv3: Guard stream table register writes
Message-ID: <axHMiqD3cE-bAFf7@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161930.3647973-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161930.3647973-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=smostafa@google.com; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.099, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-arm@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-arm.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-arm>
List-Post: <mailto:qemu-arm@nongnu.org>
List-Help: <mailto:qemu-arm-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-arm>,
 <mailto:qemu-arm-request@nongnu.org?subject=subscribe>
Sender: qemu-arm-bounces+qemu-arm=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:19:30AM +0800, Tao Tang wrote:
> STRTAB_BASE and STRTAB_BASE_CFG can currently be modified while the SMMU
> is enabled. Ignore their writes until SMMUEN is clear. The model updates
> CR0ACK synchronously with CR0, so no separate transition check is needed.

According to the spec,
In SMMUv3.1 and earlier, a write while SMMU_CR0.SMMUEN == 1 is CONSTRAINED UNPREDICTABLE and
has one of the following behaviors:
- The register takes on any value, which might cause STEs to be fetched from an UNPREDICTABLE address.
- The write is ignored.
- A read following such a write will return an UNKNOWN value.

So the current behaviour is OK also.

I am fine with that change but I think it should be sent separately as
this series is already too large, and same for the next 2 patches, so
it may be sent a long the previous ones also a fixes.

> 
> Mask reserved bits in STRTAB_BASE for both 64-bit writes and writes to
> its 32-bit halves. Shift the mask when handling the high half.
> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> ---
>  hw/arm/smmuv3.c | 35 ++++++++++++++++++++++++++++++++++-
>  1 file changed, 34 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index bd680375b1b..127be4ac8e9 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1421,6 +1421,12 @@ smmu_cmdq_stage2_supported(SMMUv3State *s, SMMUSecSID sec_sid)
>      return true;
>  }
>  
> +/* Check if STRTAB_BASE register is writable */
> +static bool smmu_strtab_base_writable(SMMUv3State *s, SMMUSecSID sec_sid)
> +{
> +    return !smmu_enabled(s, sec_sid);
> +}


This condition never changes, you can just inline it.

Thanks,
Mostafa

> +
>  static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>  {
>      SMMUState *bs = ARM_SMMU(s);
> @@ -1746,7 +1752,14 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>      case A_GERROR_IRQ_CFG0:
>          return MEMTX_OK;
>      case A_STRTAB_BASE:
> -        bank->strtab_base = data;
> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "STRTAB_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        /* Clear reserved bits according to spec */
> +        bank->strtab_base = data & SMMU_STRTAB_BASE_RESERVED;
>          return MEMTX_OK;
>      case A_CMDQ_BASE:
>          bank->cmdq.base = data;
> @@ -1830,12 +1843,32 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          }
>          break;
>      case A_STRTAB_BASE: /* 64b */
> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "STRTAB_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_STRTAB_BASE_RESERVED;
>          bank->strtab_base = deposit64(bank->strtab_base, 0, 32, data);
>          break;
>      case A_STRTAB_BASE + 4:
> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "STRTAB_BASE + 4 write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_STRTAB_BASE_RESERVED >> 32;
>          bank->strtab_base = deposit64(bank->strtab_base, 32, 32, data);
>          break;
>      case A_STRTAB_BASE_CFG:
> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "STRTAB_BASE_CFG write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
>          bank->strtab_base_cfg = data;
>          if (FIELD_EX32(data, STRTAB_BASE_CFG, FMT) == 1) {
>              bank->sid_split = FIELD_EX32(data, STRTAB_BASE_CFG, SPLIT);
> -- 
> 2.34.1
> 

