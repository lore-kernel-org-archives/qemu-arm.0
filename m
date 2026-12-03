Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F09F607CF17
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HsHhvzOV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ5Z5-0004s9-QA; Thu, 03 Dec 2026 07:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ5Z2-0004rS-My
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 07:05:29 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ5Z1-0001xi-0V
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 07:05:28 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-48e47347279so8791994f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 04:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796299525; x=1796904325; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/yHeBK7hoNd40SncSU8d0FtdqsAlCEjX14jWxCRaVnw=;
 b=HsHhvzOVn2vZvT2NpOS9SydYmVQSdD8785Xm5doSh9IbcpI8NR67kyMdQKj2pmGjSn
 29llRodhhlgQLIBpy4DpeG5Wi7lzroPwYV8+iRavPH0rZz7eVNkziuMWBqaW5NaZOIk0
 pKYHU9uKhhitcu3qq+VHZkispwO4b0X7KQ5nHuzZdr3xKbU7H2BR6FasF2kdD70MImjX
 3tjJ23UB+Laa+zQuf8JC5ol6mwgyQWrnH22jqd9vUZpDMvORJplw2lLYoBP+6xLpxDqZ
 WuFMIWaWIq8jhP+HT2CHil2Q8rDzNhLhnpQ5CtpITIawqnEQIrAKDQqvy2yn6u2oFQ1w
 /RAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796299525; x=1796904325;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/yHeBK7hoNd40SncSU8d0FtdqsAlCEjX14jWxCRaVnw=;
 b=z9y3DPOHZ2JvPbTWlSG62covsaGPDPyXczlEciKk8qYbbzhO0upAFzyY+F7y1Czu3n
 grB3DDMfV5+t3fVW/utciycslhf3uGmqKgGHE/W6QLEnsi9jXCWFB+/t/c7rLCQnw1d+
 m6astaoPfVko7+TrG2JOG83a3IYKM7BUY4vIn0c+N+xBHodJODzisDfYhK6Ke1SFBHy1
 wgUSyXwfUrXLnXy+kXNQQ/6LGUftvrteBd9+RzuFUS1fw55jZ1TdDcvDfTvueioWCIMu
 09cwWbMqVGdAfhBKMnk35lZ2cZZsbp8oJX858xvsp8Du2Etjcmjdic8DpbJunQ2cy82X
 aaEA==
X-Forwarded-Encrypted: i=1;
 AL+hErFAGRrm4nGhut73w2y8vIJFOaH8GlXBdr9sEyZy0XEzmdqXYJ977MXHQtWOHwRc8WZ6YmcsA29Czw==@nongnu.org
X-Gm-Message-State: APuU4Z+NZFDwIfBkiYGAmZ398TsRqu1v6XO6PnyUdcdnuYhopmY3UANs
 4y+hNzfLKME6lbYoia1NjqLVVco7R5+jbIyLk2tfLsvyx3LCB+Uxb/Ojb69PQzUz4z4=
X-Gm-Gg: AZFdTZddJ8C6lpamGULbSccMdy8O6O4huP7itLcegXG1QkeawNCjOTT6gWMuDks5T+P
 lFXaMaeuUP6Xk7mLk5Fp9WnbshDXMruqCbOeLIluQTn1XquuyZf2vK1xaarKAAytmWnGCNW/vNd
 pfwNQy/ukUJk89LPsRiOYQdCdtGG0+K/NwM8Vx7hXjBzMYsNHeMPcK6eXa0VUwhjX1tznpi+UD0
 oNX4Qe5i9KFBIKPiF6cLfyrk0aSYGnmKTnEFGxFD057d0PI+LmB6zSMo1+QOXHw2BmeaN0sjXhH
 YS5xewJWiiirdbaiHsr6gHjCCxQjZdopqMbz1nmm8T4qhyjkA+ErZvl1eOMZvuULP3RTPCgWwOk
 mL4opEofujp+nRhOmG8Ka3aRsBAtIBICFoIAmF9mY48zGUilJxrdKdyl66U9g4ev3acNMtJmdSy
 8JrlAfkHa5tO9i6zyKShuBNyglXgxrV8yOBDB4Iy2FqQ8mIiDyofWaPTxrXcEWXitg6NWAe0kXx
 YD3z4QvF7i5y4PEwa9+5JD8ilF850616/PJiLm8wJDM0rkV+hjNwIg+etI93E2cmqgkyEn6HS5A
 9suHG5cXtxwDOKJNxj/BmnmG7VjH9KTxZ4Pb/sH6tylQIJceiUr16k50DZFsI/Btx62rMOdGsXY
 vLfJPApHRbxVrElZKlhKxnuqF36gsYl5W937ipau3D12OyrMOor3lWPrPXpWoAEeLX+Kc4GvQwg
 gB64026+i7DtfKU9WuYGL4ZVL9NlmlU0Z6c/CdDPZyYpRVvMCX8hzZ39EUBze+vWuRV+Ru
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id
 5b1f17b1804b1-4bb8893ab9cmr921012595e9.29.1796299525247; 
 Thu, 03 Dec 2026 04:05:25 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba6a0d65fsm697884375e9.3.2026.12.03.04.05.24
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 04:05:25 -0800 (PST)
Date: Thu, 03 Dec 2026 14:02:49 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 08/77] target/arm: GICv5 cpuif: Implement ICH_VCTLR_EL2
 and ICH_VCMR_EL2
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-9-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-9-peter.maydell@linaro.org>
Message-ID: <tpgxl0.1hkzl5w8ah44f@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>Implement the ICH_VCTLR_EL2 and ICH_VMCR_EL2 registers, which hold
>hypervisor state for controlling its guest's GICv5 virtual cpu
>interface.
>
>We give these write functions and mark them as ARM_CP_IO even though
>they currently don't do anything special on write, because later on
>we will need changes to fields in these registers to trigger a
>recalculation of whether the VIRQ and VFIQ interrupts are signalled.

+ And also toggle legacy operation for FEAT_GCIE_LEGACY in 
ICH_VCTLR_EL2.

>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/cpu.h             |  2 ++
> target/arm/tcg/gicv5-cpuif.c | 28 ++++++++++++++++++++++++++++
> 2 files changed, 30 insertions(+)
>
>diff --git a/target/arm/cpu.h b/target/arm/cpu.h
>index 384c15586eb..5e52d552a8a 100644
>--- a/target/arm/cpu.h
>+++ b/target/arm/cpu.h
>@@ -598,6 +598,8 @@ typedef struct CPUArchState {
>         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
> 
>         uint64_t ich_apr_el2;
>+        uint64_t ich_vctlr_el2;
>+        uint64_t ich_vmcr_el2;
>         uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
>         uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
>         uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 233adc42440..1a89f56b94c 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -493,6 +493,18 @@ static void gic_ich_ppi_dvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
>     raw_write(env, ri, value);
> }
> 
>+static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>+                                uint64_t value)
>+{
>+    raw_write(env, ri, value);
>+}
>+
>+static void gic_ich_vmcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>+                               uint64_t value)
>+{
>+    raw_write(env, ri, value);
>+}
>+
> /*
>  * ICC_APR_EL1 is banked and reads/writes as the version for the
>  * current logical interrupt domain.
>@@ -1034,6 +1046,22 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
>         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_active[1]),
>         .writefn = gic_ich_ppi_active_write,
>     },
>+    {   .name = "ICH_VCTLR_EL2", .state = ARM_CP_STATE_AA64,
>+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 4,
>+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
>+        .nv2_redirect_offset = 0xb28,
>+        .accessfn = access_gicv5_ich_reg,
>+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vctlr_el2),
>+        .writefn = gic_ich_vctlr_write,
>+    },
>+    {   .name = "ICH_VMCR_EL2", .state = ARM_CP_STATE_AA64,
>+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 7,
>+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
>+        .nv2_redirect_offset = 0x4c8,
>+        .accessfn = access_gicv5_ich_reg,
>+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vmcr_el2),
>+        .writefn = gic_ich_vmcr_write,
>+    },
> };
> 
> void define_gicv5_cpuif_regs(ARMCPU *cpu)
>-- 
>2.43.0
>

