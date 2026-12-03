Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10EF606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 15:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=beni/az5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ9Ah-0003Ln-FI; Thu, 03 Dec 2026 10:56:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9Af-0003JC-Vy
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:56:34 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9Ae-0000bl-7M
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:56:33 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4a018493d57so75955e9.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 07:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313391; x=1796918191; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ao/g9pktilKlE2H/OASvq6QVuRhD/5fkfl+VFE2PvCg=;
 b=beni/az5aVd4+NLj1U8FlhrMLozH1vG9/wZs9PeXlQ2Tms8cWaeBOOdO2Y6iG4Vn33
 rJORv+Ckxn9YQpBDXrsskcPSeSh7qJJWClVfR8tGBh4eu6cz2SQj6CU/omvPUDEmJyCl
 GUfsFcobIfE8nPmnv7gBtVD829fZjn7Qr5HYeYjjt5Ip+7tUVG9N/ydsFMNB9WUzltft
 hETCYNdJ7IkIW58qo2pd+agUP3YhCOJWL0JnYB2ZLjkA9/eqnrLZzIkwwQ3EVy+aYocJ
 1R93woo0ghffmqaAAWVkG+KKXXY+MTOYaus1gpFxgf5ZrxfP+cEBoXYOslAPc++Nv31F
 DDJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313391; x=1796918191;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ao/g9pktilKlE2H/OASvq6QVuRhD/5fkfl+VFE2PvCg=;
 b=2ysEjtCxg2qO64ITAbAhHK0hsWZ5eqyhs/xOX/nLW0xXbbg7TNAEAbI0u8/RLXG3rp
 m5fSkwVHpqZPn5HXpvKnPd6wSXRDHAQt00Cf27Mn/GOCLSsWzk1t+O/1TpfwUcvuOWkC
 fQmpVcRhHX2t2w+MfdTIc981Jg0IsoI9TlV1kg4QuZfCGO8J8szS7TRHHLum3KW37FAd
 Pi43nLsHeq1PNuz4rYg04Oiv1rR+C0jFE87hxE3iTEGie4WkL6FnpnELdVBXU1ToZBkr
 91wEXTKPOENVR4D8eQDZ17cKFReZIv2u9SsvK6mnqiyZgPwI46IfA+vGtm3v3xZjsOMh
 k0VQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFUBKKVN6TaDphmyeGVKMA9cAIpm8CDGrop4jMDCQ1o/rsVZATJF/6zrmB73ghMva38nikV8x7d3w==@nongnu.org
X-Gm-Message-State: APuU4Z+TBlBD8XZVtsFBdU3dpmyuZWvKJYFWTonvnuFL1BQQB/WbhazI
 wBLEfVg/akqzieM8ekKkENKHDLBc1d1noA1QzUE5Met6HDdCvyHjm+eUCvZx2kUcvw==
X-Gm-Gg: AZFdTZfi6A53jfdzhOPRg9kuewaloCgr5SBDl/CfAJPOkvdhxSiHgybRAkNe/5SzehA
 /2zM+9l23yHCu6nGYef7R7bYD+edjaDQR2g30qUEq9n9UTGX77ZsaO3t63u/W2Mfc0m6z2Qi+ra
 TaKI1knpIIaKcu4tliFncSi872S9SvRVL6oRckcjg0xJBux+CJ70FC7F359mA8WQDwuD7hgy7TU
 or4Z1/AEUdTJelxEbr2kKBL6y9Qa0+fwWfRsIJC1Xr4D1sE/OWJ11R/Ac4HTUY9pMIFrdFnsx9O
 0GFBpaZw7z+eYuc/9GtrXV1cFRYNGwbWDthHrW6FqN+fH0GctbfL6AGosUPeAK9kaO1P1HP6V3P
 b1gP69xIqHI88yRUapnphDWqFBml5OKBV9f66hh4C+RsCGYI08QsnAqcTpGPEbCsXKbznVINjB+
 2MF9ygDEEfn+g+GzbT94UsVOobAF3i8Ps6mf/oqNrnBfLWXylsaRdweC3CTPZV3xuhzrqtoBwtk
 XLIx5x0hMArz015x5Cp+l6xeUHhNfHg52yKJceZRlum4gqxSTkuP7HuOZdSKJ8XufvluEqMVHnf
 wPvGbnjsdhAB/tt9EaMALFvxfG1Ie0HMrY1cyPRaOdQj1Y9qzD/vXGjrUk8Cfosj1nz6OQ==
X-Received: by 2002:a05:600c:4854:b0:4b5:bc5b:c5f0 with SMTP id
 5b1f17b1804b1-4bbe254f39amr652465e9.9.1796313390281; 
 Thu, 03 Dec 2026 07:56:30 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989b3sm84606999f8f.51.2026.12.03.07.56.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:56:29 -0800 (PST)
Date: Thu, 3 Dec 2026 15:56:26 +0000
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
Subject: Re: [PATCH v6 18/35] hw/arm/smmuv3: Fix VMID tagging for Secure
 stage 1
Message-ID: <axGRKk85_XPudBrt@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=smostafa@google.com; helo=mail-wm1-x332.google.com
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
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:17:52AM +0800, Tao Tang wrote:
> With Non-secure S2P set and Secure SEL2 clear, decode_ste() tags Secure
> stage-1 entries with STE.S2VMID, while CMD_TLBI_NH_ASID matches -1.
> The mismatch can leave stale translations cached in the IOTLB.
> 
> Use the internal no-VMID value -1 for Secure stage-1 entries, keeping
> Non-secure VMID handling unchanged.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>


It doesn't make sense to have fixes for code introduced in the same
series, I believe this could be squashed with the previous patch.

Thanks,
Mostafa

> ---
>  hw/arm/smmuv3.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index fc5cd46d1a8..93d5b900806 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -643,11 +643,11 @@ static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>          goto bad_ste;
>      }
>  
> -    if (STAGE2_SUPPORTED(s)) {
> -        /* VMID is considered even if s2 is disabled. */
> +    if (STAGE2_SUPPORTED(s) && !smmu_sec_sid_is_secure(sec_sid)) {
> +        /* VMID is considered even if Non-secure stage 2 is disabled. */
>          cfg->s2cfg.vmid = STE_S2VMID(ste);
>      } else {
> -        /* Default to -1 */
> +        /* No VMID tagging without stage 2 in this Security state. */
>          cfg->s2cfg.vmid = -1;
>      }
>  
> -- 
> 2.34.1
> 

