Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EFF606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 21:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MyLQI+xJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZE4U-0001ne-Oc; Thu, 03 Dec 2026 16:10:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZE4R-0001mW-8r
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 16:10:27 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZE4P-0001N1-GH
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 16:10:26 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb845433b8so17205e9.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 13:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796332223; x=1796937023; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=n3MyvBuJ29kCZlx8aKfV/jcWMxYwZ+FdMTWxvEdqU/c=;
 b=MyLQI+xJI4+qKgAU4RbuWa9Jfo0udrXO4Ow7e5IYILTpU/jysGQpW0qYzYTE7oKa9n
 1wcLvSYfUqD8PSPP1/Kqw4x4ciCUga7kNpqMvZmm2CCZztszQ1tHE+FOA9fH3H8JOX6K
 Qg4HUXcxPWdlUPZBw72X04pZD6wFQsY8X5FyxpPDI3rS/ci2MlMe7cWlXnkcHSjumNLp
 msLhZYVVoGjHOb68WyW/HpvgKvN10I7hX0Etpy2m986Kfnc2Lp3h5sZc/IWaLW93vCYg
 KbjmiY97oCoG6JG9K61c1rB2VLbAcL2rYYwEMYRJri/KZJi3G6/ynsJrkt3PJz5e1sO9
 FD6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796332223; x=1796937023;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=n3MyvBuJ29kCZlx8aKfV/jcWMxYwZ+FdMTWxvEdqU/c=;
 b=2hJld+vxClMy+ryvefRJoQyohcbg18PezLdgx8Czp+g2Jth2UyVf0I3NAQMmTwx4Kp
 TUG0lNPDymvdZ6O3TgRKeXV8SUSgJhKPDH3p/ARPO8VFKO/MaAqqYWtTg4r8PkydzQAL
 4zjYrAXNgllSRz3oPtz9ApPVb+GC4T0SMcOzq/g2dXMW5NkUsEy2Pya6oHksT0drf8GC
 r85Pp4EnHHVCt6VzLdzlJk1TOUxb5Eo1m7KCRXjg9S+etBayrgDZQM4B31D0U4eRdEPx
 tZkL/y+P4cXPq2pK3iLhJwieK1/KTq5Zszf/ADix7HR7aHa2co1LUHkyx30Zt3MN+Nl9
 Kr4w==
X-Forwarded-Encrypted: i=1;
 AL+hErEbZkdCIG0LhO/J9dbIAgG9as6N1VOcCuou9rzYS30eAT6iPr0miZRSSlfXLxMMRBAKQ9rUy3tYSA==@nongnu.org
X-Gm-Message-State: APuU4Z+4cfoHdcx+XPFL/kf6BH9Cd3kYvs+sUlQUL6R+o3jRdNyOjYNn
 FeqSr3uKtt8dOzHzTTkEqhFYbu+PjlivYApu2bQYhjYvo82RU+cpd4gQy6pTeZarjQ==
X-Gm-Gg: AZFdTZc7IPRMJQ9XR4o4SQDHaeon/ODizsHWe85FQOSaKOTvDHLvMs48T/ZJyuyGnrD
 dw6NvwsZnkryNZ5IiBJ1PX/KUjKBvdamdBOf6zifxGRkFh8Iw5HNFGPZ5ujmBFHof3c/BhIdZiL
 EDHvT0Zm+ZoF1PawgbdN6N/cC7fJgRcxjzVU42TS0I0v3znVNo4JFu5EFdR7YYLknCXFxbadZjg
 hvrxH+suuDqLzCUmSzsxUQFruATxw3NaNblOw+aUxlOhWMICK8+q5AateIU8AJAcHWHUSa2Q2qz
 /srqbc4kxYzt/Mo3i9SHe7qkyECTOgLDzJ0sFmmdL2wf717Jp83DqThjzcHxUG48Zmx3sTwkVvb
 5CDXE6cyQpQ/wHYQvC+T74YRvf3ZKMRR+Rx+OuK8miF6CKfw2NJOoRDDXMHqc86ZKutYmEfp7sW
 TeTisXBgLBRog6qtgT9BJXY2jPN7mT1QxjimcvzSpesAoYASQftEDoLDs2bx3W5NA79T/erPKtj
 IRCWaGy/FIjzzO14lzC9X07EQUxyd1MIduDMCSvUpl/64A6jw5ngvl7cF+K3bJqgTmyXDa+5ZuS
 Ex4sCyqJJlTpX3unWQM6e9j+g4wSrxyNGSp0aIotMQQHCy1vPitIwr/gFS5kWg27bCi6qA==
X-Received: by 2002:a05:600c:4e93:b0:4bb:6040:3726 with SMTP id
 5b1f17b1804b1-4bbeb03cfc7mr3115e9.5.1796332217412; 
 Thu, 03 Dec 2026 13:10:17 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea0b5e3csm4727175e9.0.2026.12.03.13.10.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:10:16 -0800 (PST)
Date: Thu, 3 Dec 2026 21:10:13 +0000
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
Subject: Re: [PATCH v6 33/35] hw/arm/smmuv3: Initialize the Secure register
 bank
Message-ID: <axHatQzKVke9a3RF@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114162006.3648858-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114162006.3648858-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=smostafa@google.com; helo=mail-wm1-x330.google.com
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

On Sun, Nov 15, 2026 at 12:20:06AM +0800, Tao Tang wrote:
> Initialize the Secure register bank (SMMU_SEC_SID_S) with sane default
> values during the SMMU's reset sequence.
> 
> This change ensures that key fields, such as the Secure ID registers,
> GBPA reset value, and queue entry sizes, are set to a known-good state.
> The SECURE_IMPL attribute of the S_IDR1 register will be introduced
> later via device properties.
> 
> This is a necessary step to prevent undefined behavior when Secure SMMU
> features are subsequently enabled and used by software.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> ---
>  hw/arm/smmuv3.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 9ca52a10a37..b37b388c75e 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -297,6 +297,7 @@ void smmuv3_record_event(SMMUv3State *s, SMMUEventInfo *info)
>  static void smmuv3_init_id_regs(SMMUv3State *s)
>  {
>      SMMUv3RegBank *bank = smmuv3_bank(s, SMMU_SEC_SID_NS);
> +    SMMUv3RegBank *sbank = smmuv3_bank(s, SMMU_SEC_SID_S);
>  
>      /* Based on sys property, the stages supported in smmu will be advertised.*/
>      if (s->stage && !strcmp("2", s->stage)) {
> @@ -343,7 +344,16 @@ static void smmuv3_init_id_regs(SMMUv3State *s)
>      bank->idr[5] = FIELD_DP32(bank->idr[5], IDR5, GRAN4K, 1);
>      bank->idr[5] = FIELD_DP32(bank->idr[5], IDR5, GRAN16K, 1);
>      bank->idr[5] = FIELD_DP32(bank->idr[5], IDR5, GRAN64K, 1);
> +
>      s->aidr = 0x1;
> +
> +    /* Initialize Secure bank */
> +    memset(sbank->idr, 0, sizeof(sbank->idr));

Do we need this, I don't see an equivalent for NS bank?

> +    /* No stall */
> +    sbank->idr[0] = FIELD_DP32(sbank->idr[0], S_IDR0, STALL_MODEL, 1);
> +
> +    sbank->idr[1] = FIELD_DP32(sbank->idr[1], S_IDR1, S_SIDSIZE,
> +                               SMMU_IDR1_SIDSIZE);
>      smmuv3_accel_idr_override(s);
>  }
>  
> @@ -356,6 +366,7 @@ bool smmuv3_ats_enabled(SMMUv3State *s)
>  static void smmuv3_reset(SMMUv3State *s)
>  {
>      SMMUv3RegBank *bank = smmuv3_bank(s, SMMU_SEC_SID_NS);
> +    SMMUv3RegBank *sbank = smmuv3_bank(s, SMMU_SEC_SID_S);
>  
>      bank->cmdq.base = deposit64(bank->cmdq.base, 0, 5, SMMU_CMDQS);
>      bank->cmdq.prod = 0;
> @@ -375,6 +386,24 @@ static void smmuv3_reset(SMMUv3State *s)
>      bank->gerrorn = 0;
>      bank->gbpa = SMMU_GBPA_RESET_VAL;
>  
> +    sbank->cmdq.base = deposit64(sbank->cmdq.base, 0, 5, SMMU_CMDQS);
> +    sbank->cmdq.prod = 0;
> +    sbank->cmdq.cons = 0;
> +    sbank->cmdq.entry_size = sizeof(struct Cmd);
> +    sbank->eventq.base = deposit64(sbank->eventq.base, 0, 5, SMMU_EVENTQS);
> +    sbank->eventq.prod = 0;
> +    sbank->eventq.cons = 0;
> +    sbank->eventq.entry_size = sizeof(struct Evt);
> +
> +    sbank->features = 0;
> +    sbank->sid_split = 0;
> +    sbank->cr[0] = 0;
> +    sbank->cr0ack = 0;
> +    sbank->irq_ctrl = 0;
> +    sbank->gerror = 0;
> +    sbank->gerrorn = 0;
> +    sbank->gbpa = SMMU_GBPA_RESET_VAL;

That seems like a copy/past from the NS back. Can that be moved into a
helper that is called twice per-bank?

Otherwise,
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> +
>      s->statusr = 0;
>  }
>  
> -- 
> 2.34.1
> 

