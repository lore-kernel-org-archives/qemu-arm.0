Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0C5606A32F
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 06:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OmpNxr6l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZMc1-0006sD-2y; Fri, 04 Dec 2026 01:17:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZMby-0006qV-Jh
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 01:17:38 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZMbw-0001Q1-Qr
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 01:17:38 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so2618015e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 22:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796365055; x=1796969855; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=857RCFKci8fFD6DL/dRyqKTLAIi4LjcZi0WIxqBN3xA=;
 b=OmpNxr6l6sJoH16n7Jj1ixfAN6lPHb0lSJ+tIZsqFtb7kyPDME93hmXOkSoI00kzky
 aVpngpagKQwrhs8blC8f2tbMOnkO86iiuQ2cBxLw10/E7k2MaoPbZV3dWfB2PP6wowMy
 LvkIL4ZLPkjdxA0Wi5i2WWgpIi9NraAWZbePvAgfkOYFSoFpm9zgoBShDnk8h8Uj+P6O
 +ZCd50tpa+t6kLHHSDNh84DMshkHV9905cWE3vAMW9fy2lP9UOaVdDgozq9vCPk5Km+F
 HqvZehdPKFjcf0inThAe1yaWbJdDF8cVXH4qTI7k/bXwVrMxvZ0O9HYOZHcdjus7RiDH
 d9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796365055; x=1796969855;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=857RCFKci8fFD6DL/dRyqKTLAIi4LjcZi0WIxqBN3xA=;
 b=W34WlkOpSnqDx96tEq+l4/bBmh6nxLMr1r7xL6W3xdRzFV8kAsLtvMDBaIzv5tFg5K
 ZTsNFu6icBZLBABCltv2u4eadmt6vZHwSyfAAQxkNE4zatWHmqDuOgDSBv5xibwKBHE6
 X0VhLgsovSXYrwfQELzTNgYPazaX/ULIrewwQBCevcTAr6h7vkSmuGCqwgWGZ3isdfbS
 7yW/784sM35/Xw8bNpvfgH6qrveEUImrdKmPEqsAGpm3pUI+DHcCsj5yW0XMn91ELiIb
 w1W7jOkIJfzJv1ke/ehtVS+yMWlxm+5aUUawhZu/Q97PEHMncU70spxKx9O8MBjhv6r3
 dIrA==
X-Forwarded-Encrypted: i=1;
 AL+hErGJHWVjk4NJ18zWpSfEOdosYwLLpUKgxoCJ6vz9yUH+thJhGZ1TN+73zTqb9NgFpb4YbKFqqOebDg==@nongnu.org
X-Gm-Message-State: APuU4Z8CY8BF9AryMO0AeCVf89uhY9oPwReSv4TDN6zW0Rk/p5S15fYV
 JyJLTo4UwlOBWRYdNw+Pk/c2k4+VIJtxm9WeepvKbaFv1FXpI2Vwsp2hTFq3rbk2FDA=
X-Gm-Gg: AZFdTZeFow+lM5O+PdvUCd0BN6X6/t7O2Ty7CeHJbvB30pZD5bycsuE/3Yc7HmlZi9s
 MvDnQAt2idfRmad0M9qn1xtHo6tw42p9Awi6jU2+x+aIYgZmRuD5E2u5s1BS5AorPRNaBVPkP8q
 QY91/DBL4EVzRKKBesafImmosg7z6D3u1R2LJ+knucUDzmv3gP1R/e4GYXHuPtsdgtBKvJgaG7V
 XNhhpT/hu9dDi58CtDizQFVjNTlLYzDcGPeSKcxev0ITc7Nz694a9K+IM7s+72Gh0/c0aoO9A+I
 4sMZLpbrlZ0Q+N/zLJqk+1pyWG5jLirDk5ADF87i2UavfQLlj0sAIejPzK03o3Ynddk2/5PdXlZ
 tWWOBZ9kHYkqeSyWVzh+0Hmu2tLjJ5oLUvc7t4Q32ZygJfyKMeiq+mzwG6LB18v1GWimPOrPxLb
 nEzXjiQS7HLPFzTfCJWnqydIo9Pg7+wgtYU+V9QtFL4tjAqx9BMWvNWWyCt4YKLdnxTI62hZ3Le
 AeN2WS0DwNRX2j99uYDtqVx372F2p/tM/LX80DnXUh/0GHgyBJkEvf0Dy9BwAu85zzMvfMhAX6I
 EdtOEAdJvH4HfKzswHaisi8jr2AUx5CpUhkGFs42DIP+YxHg6rr5rvhz5guxVxkA1MREWKeiyQ+
 ceCcR9Z+LyMQQFkXByfyxotYBeuwokuU8ah88P2RNsWwhYXhUlIYVJqCXlCFW60IUmfUB2ylg/a
 rF/q8BsylMgKYJIluaNQPWnGbKFpv4yX4bH7loUZ7FvEli8Z08f1cK1tpf4RzTe+iRsE/Rx5o75
 pTFHOSXuuztVmR7CA==
X-Received: by 2002:a05:600c:6287:b0:4bb:ac7a:23f7 with SMTP id
 5b1f17b1804b1-4bbeb8f8a20mr13891515e9.26.1796365054754; 
 Thu, 03 Dec 2026 22:17:34 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea0b5e3csm28945565e9.0.2026.12.03.22.17.34
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 22:17:34 -0800 (PST)
Date: Fri, 04 Dec 2026 08:10:23 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 12/77] target/arm: GICv5 cpuif: Implement ICC_SRE_ELx
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-13-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-13-peter.maydell@linaro.org>
Message-ID: <tpic59.3mz0smxohs0tx@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x331.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>When FEAT_GCIE and FEAT_EL2 are implemented, the GICv5 specification
>requires that the old GICv3 ICC_SRE_EL1 and ICC_SRE_EL2 registers are
>present, with RAO/WI bits, even if FEAT_GCIE_LEGACY is not
>implemented or enabled.  ICC_SRE_EL3 is not present, but the CPU
>behaves as if its Enable and SRE bits are always set. (See R_SLVXV,
>R_MCTMX, R_HQBBN.)
>
>Implement the ICC_SRE_EL1 and ICC_SRE_EL2 registers.  For QEMU, this
>"all bits RAO" is identical to how we implemented it for GICv3,
>because we didn't implement the memory-map register interface, we
>didn't support IRQ or FIQ bypass and we took advantage of the IMPDEF
>option to make the ENABLE bit RAO so we didn't need to trap lower-EL
>accesses to ICC_SRE_ELx.  The RAO behaviours correspond to "do
>nothing" -- don't trap system register accesses, no IRQ/FIQ bypass
>handling -- so we don't need any special handling in any part of the
>CPU implementation, just as we didn't for GICv3.
>
>Because ICC_SRE_EL1 is EL1-visible but only present when FEAT_EL2
>is implemented, we need to put it in a cpreg array that we only
>register when ARM_FEATURE_EL2 is set, rather than being able to
>list it in the main gicv5_cpuif_reginfo array and relying on the
>access field as we do for other FEAT_EL2 GICv5 registers.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/tcg/gicv5-cpuif.c | 17 +++++++++++++++++
> 1 file changed, 17 insertions(+)
>
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 76c7e9f86e8..89b50cf1165 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -1017,6 +1017,11 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
>         .fieldoffset = offsetof(CPUARMState, cp15.fgt_read[FGTREG_ICH_HFGRTR]),
>         .resetvalue = ICH_HFGRTR_EL2_RES1_MASK,
>     },
>+    {   .name = "ICC_SRE_EL2", .state = ARM_CP_STATE_AA64,
>+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 9, .opc2 = 5,
>+        .access = PL2_RW, .type = ARM_CP_NO_RAW | ARM_CP_CONST,
>+        .resetvalue = 0xf,
>+    },
>     {   .name = "ICH_HFGWTR_EL2", .state = ARM_CP_STATE_AA64,
>         .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 9, .opc2 = 6,
>         .access = PL2_RW, .type = ARM_CP_NO_RAW,
>@@ -1116,6 +1121,14 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
>     },
> };
> 
>+static const ARMCPRegInfo gicv5_cpuif_el2_reginfo[] = {
>+    {   .name = "ICC_SRE_EL1", .state = ARM_CP_STATE_AA64,
>+        .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 12, .opc2 = 5,
>+        .access = PL1_RW, .type = ARM_CP_NO_RAW | ARM_CP_CONST,
>+        .resetvalue = 0x7,
>+    },
>+};
>+
> void define_gicv5_cpuif_regs(ARMCPU *cpu)
> {
>     if (cpu_isar_feature(aa64_gcie, cpu)) {
>@@ -1153,5 +1166,9 @@ void define_gicv5_cpuif_regs(ARMCPU *cpu)
>             };
>             define_one_arm_cp_reg(cpu, &ppi_prio);
>         }
>+
>+        if (arm_feature(&cpu->env, ARM_FEATURE_EL2)) {
>+            define_arm_cp_regs(cpu, gicv5_cpuif_el2_reginfo);
>+        }
>     }
> }
>-- 
>2.43.0
>

