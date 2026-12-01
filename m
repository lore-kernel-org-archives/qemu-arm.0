Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB44606A327
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HOS7ebe5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNn0-0003Xc-Ao; Tue, 01 Dec 2026 08:20:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYNmv-0003XC-7Y
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:20:53 -0500
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYNmt-00013F-Mo
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:20:52 -0500
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c5127c7abd5so1801193166b.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796131250; x=1796736050; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QFmJ5M8Fb1lcOQ2Fi+/snnxCl/3Xxp9pIb8SU1p7w5k=;
 b=HOS7ebe5cGNmgoijPs7f/Vj79NTGwyx9vqLl/3/ihCREhqy5RBv8IMOMGZP8tamn3x
 9zPzaVtnIrQT4qx38mZKX/4lxrd+jl5yZd3umb9FLQVhowjBum0oDB3bLuR2lBHXzY9S
 q60G4EcLRQgic3yRT4NLeYsXujbmIXKmiLrHMn0gmKHubSmn8sEhSoombNeVM3D0fVDC
 8i/uwb/VgUEye8F0bCRk5J73mbQgx7fwQYfMEO0DsgDaUo4ZiGbc3TkN3+JCCmGsMb76
 Sc8H3Q4jJ7Lei+lwPi3BL+AMmQTRmZwen8T7WK8ieBhpsbwOOScXjZUzJ7uVNq3p4I89
 Y7Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796131250; x=1796736050;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QFmJ5M8Fb1lcOQ2Fi+/snnxCl/3Xxp9pIb8SU1p7w5k=;
 b=rHUxyWBQGSGQnOabfaQhFz2b4R7cY+tSbxCo09IC0xsM+xudSHpvf0n2YzoXRdWj1b
 SQUp5L8WKdXIyb8ym17fYq5SGqNWZIeNXGIL2LXMKCtwR8YX4igzL3Ru9R3CzBnWDDHT
 5TiwtbMaWWdeTpXOCEq1h1o8I+VJsT0h5UoqGOv/05tSrzAMfSlmXD6yq+rIdau3bPOy
 MucrsBgqJop/lSwLbPJlxs9FK89KUEwyQ82/72TyEW7kKKuNC807YUgwLchUYmL6veKP
 GyVfhPr6m75NtO5+sS7L9j+Kvls2d6PzSg8BQzc/uo/OWGEI9k5BtrTzqpFgBvecvRl7
 ke2g==
X-Forwarded-Encrypted: i=1;
 AL+hErEuMZzd3KvUpvrzbM+ndbU4OsO7nFaYsS3XD2kW2cvukJbpvffr2qKevABFHs2Ed61XTfgGOesk0w==@nongnu.org
X-Gm-Message-State: APuU4Z/L0o/VTyaU97F4XKEKE4+Q5llGVdQAdEmCm1GknjMrAROm94A9
 6Ar6Mesci87utv3xdaAtYqyl89cSjikEXZDnDYvnGlFzzFXTyokaOl7gEIm2Jyn0HRo=
X-Gm-Gg: AZFdTZdUTtW52Pxe+PueGnEGt3O2zEZcuMnvdavc9UytYCKv8yAInZqesx+FaWpU8au
 MVh4fCHQmQRDNPZIVtMvG0SKVqN0SQD6GTa8V/jM47e/asnRrZ6TmSzu2lkTbhL8oPEX1I0Y10n
 q1KGKuJ9CklOa5tA5rD9qLP+aWhgM8sl30WlQZBZU6E2/QCzvDE0RbRn8L1LXdi64oC4AMpL6Ui
 qyqqWZK3ss1+mjLRv60U4RnJpbJzz7B6T4gR28jZ4QVHAy4tE5hlDOH4XovskFyw57IPd74RSpb
 ni907v8nNHrCezEaBwijGDfAwYwFLy7J2V4Bk+6QULuoUCW3GWDEf8+xQX6c9mowDsHVSfNbunV
 9RuLePB3Q6XD5BDG1LIkzr+1V/mL8uD/DhnvNJ0IbcEw+pe+RAJWotAgl3ndtdZfRKG7gy+xA8B
 CYV3batDBtNxmEl9V8y7PGyiXNYp2vMEeq9p5vBnzf8foismo+cBtlQO5cRAK5Rtaso4WnrH0YQ
 iuQMRZFlnCjyUCuiToATot9C9wh8ymkuKT0z0Ck8bnuC6sXOqLJJbqGstx7FgcXdLZaMYXchukG
 L8jJskWVXN3eOHT+Adc+hslI1uV57gjGvJnw12llV0vL/OiU+DMl
X-Received: by 2002:a17:907:9283:b0:c51:b3bf:14da with SMTP id
 a640c23a62f3a-c51b3bf1f93mr1615703966b.39.1796131250032; 
 Tue, 01 Dec 2026 05:20:50 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:98ce:7668:4de0:ee9c])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae688f8sm1290205266b.25.2026.12.01.05.20.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:20:48 -0800 (PST)
Date: Tue, 1 Dec 2026 13:20:46 +0000
From: Jim MacArthur <jim.macarthur@linaro.org>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>
Subject: Re: [PATCH v6 18/35] hw/arm/smmuv3: Fix VMID tagging for Secure
 stage 1
Message-ID: <aw7Jri5ACRuVJpHq@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=jim.macarthur@linaro.org; helo=mail-ej1-x633.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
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

Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>


