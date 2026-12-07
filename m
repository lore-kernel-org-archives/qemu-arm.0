Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2B3606A695
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 16:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Em68doJc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xabNa-0001bD-Nw; Mon, 07 Dec 2026 11:15:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabNZ-0001ao-Pp
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 11:15:53 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabNW-0005sY-NN
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 11:15:53 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b4c685c751so27838497b3.1
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 08:15:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660149; cv=none;
 d=google.com; s=arc-20260327;
 b=q7cYEU4gZ/qam2Xyo1gRWRPdQ+xOuUqlV1IDUJNXub6ugijaOT0VEAx9l6K7bJNrZL
 XF1LXwN0vaxfKWPu3TTSu2nQ0joxoPVGZGYvJROfmAR9ugBNRW4/ExdPGJO9WHJYE6WB
 teObXSV7/VyOEbMp8tRLyYCe4C6u/WP6yHSJsH58rXoP4KxLhZ2resI8peQu9+OYY/P8
 nxGhHPkPXEtOE/60p3iSKTc09UdkqhMQxAFh6/cg+BjGpbB542Wp3lva8dZ9qPjswUaa
 axmH44oVMkO7NtrR7CjIzK7vslcrvewHWaZMnJZUzVd3/8GRp3GU5ne9Kkvw+TgDL9+b
 MAig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=JzGv68KgymRDYxdESUcfeJJcW3Pb3P0atkFwq4NrEtQ=;
 fh=SCeDnpyzcNb6XfxMi+IRKFEf0zG5rAEn/fjFA/2Q3rg=;
 b=RIVEsG7bsB8xqyh34tqANyh8cpfU63Z8VYrywCrfqD9Yv5Iu17kDMse/3LLRCq5fc1
 z5rs9bIA0lI1Z2pi4rkZo+U3lV1YzNvzL3yai+Qh9W3NtR0xVErQNJHq7xFskiV8EZ6y
 CyPyggqAH5Gg0MPoy11ffI0NNdl9s/l8EWbPKi5MxQPjNUFaPr16Xr3zLmsGwrJ/V0XF
 3A6En+NfEggAJfiiOU9GvqUs1iDRjp+Of5F39LirtIoDzuwAcGO5yq2ne3sVfjyAMUGM
 Ckwhh9DX7qbyaNfexBPjmnZZnuI3rC9Mp9/6DkjQYM7iJR5whu9neQ/2fSVWbGoc0p5e
 i7ZA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796660149; x=1797264949; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JzGv68KgymRDYxdESUcfeJJcW3Pb3P0atkFwq4NrEtQ=;
 b=Em68doJclHL+HQgNhBieLwc/l3lbpZ5QRlQsrWr+dJvzDuQev1ksT4DYXVRAmmLx4E
 aW6pEH4YxtKEKBOiYzJDbanN0uZtJ9FZkwTEzCF7ikb8tMrbpUpSW7FJYEIVHhnPdbW8
 gBRbMCmkoRdVAjfVfjHDnwLzqgDs5wuGegi7OJ34jWDiODHYL2nuxuFa/J2KQUJRJuTo
 1in1SPunr6xV4q0vMNOGKiLNDbZcSfqkiooxS6D88pOUzlXNxfCPxec25PcGB971ee4r
 KDH21Zlrp7g9hQTasupi3WEHHROH73O+5tYJZmnryKSPj4X9htm0lTGvmlai1XSTSPG4
 dm1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660149; x=1797264949;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JzGv68KgymRDYxdESUcfeJJcW3Pb3P0atkFwq4NrEtQ=;
 b=wPu/5yC/sFP/BHRZ89bv4KTApwOR42M3/H0dFtLcPvc8dSOk5VgrVWLpKV+BlUktm1
 NKq05s7WHaMVyFXP9mMYqLu/qk5+lytMnk2voiRWzGnxMc9TYFs/wZCbl0jgaoc99xpI
 ptIspT4my2t988t0+88UiLNSyqtc9j8jxRXc/gQEO565L+QYjP8c8zQUm8XibK0LNN/m
 0Cj39hKsWOhg7sEqjkvsL+XF62EmGSBOtlxrY6PWIdsOWUC9gxB0c/y5OSta4adVSa4S
 nmf3qcd3yZGJyvgFg85Yx9u5+R+1la1orcGnGmaZfJx7UWJLNgd2VnOdhtuV85Rc/wKk
 gtRQ==
X-Gm-Message-State: AB4q+uH1OUpmlwPBugYDZg9g/4mISLr+nKONxEyLxmD2x2VkbNp2Q+Gq
 U3OP+mgxuC4NsWrcFiguFSsT7SZUw1vYYqUwqjvu/ZnuZO7pr0VYK/Gr5xP/Toysit28HbhtzoJ
 Ii5ScPb64TXOTcLlhkguuv+L1O71IVaVJ4Iabwoi+WFRFEj4Rhg4VhLQ=
X-Gm-Gg: AZFdTZezirSMBT3wsRb4XAf+neR0OYGZ+i80uyofdvmEu/Acy7gd8vKU7pabpd8aejB
 pwBuFtneTcnVgOZ2SY6sbjTHtPR8vZWyO6UzTeyh/X6z8eCPh7ett9JJqZ3cTESXCowNnmxYcoh
 DDgbr5tPa11vHwMZg+7/kpSeTDy6HY2xtoRBlEekPfDCyAUlk5TdgmL26ezUjkBUGayrCCB0yX9
 GofKofPWaOiRPthQjXRRwmoVnPSeufWyIZoK9v7CSDTEowfsdmUhp6MkmGi5AQhUqQSVZ1Pjx1c
 9n91ODIwFFulMWeLw+dh269xID7yL+Iz6PuQGC1Nnl1ZRsFMfVDcs8srHCB8L9JtknNGbEgkzKv
 Ds//YAAPnHYYMEyV06Q5RFGO6ylaad+y/YbpAs8hJYRsEg7ZVjLqDif28ASXdnVPyfGPyUobIET
 r3VAdMZoO2B64jHL/3j7IW
X-Received: by 2002:a05:690c:d20:b0:8b5:5bd5:e772 with SMTP id
 00721157ae682-8b660627274mr39916047b3.35.1796660149230; Mon, 07 Dec 2026
 08:15:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206115429.60615-1-root@wjsota.com>
In-Reply-To: <20261206115429.60615-1-root@wjsota.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 16:15:37 +0000
X-Gm-Features: Aa3M54othjrnahoP7Ky2o_cjyeCdGZpI4riydlhh2ZKBCSz3bjMxowiqa7tg_70
Message-ID: <CAFEAcA-4je-OLJBcuwDpthv+bUip8JEY7Qnp0Shf28wbGtBhwg@mail.gmail.com>
Subject: Re: QEMU emulating A64FX and Neoverse V1 unexpectedly executes SVE2
 FMAXP/FMINP
To: Solomon Tan <root@wjsota.com>
Cc: qemu-arm@nongnu.org, QEMU Developers <qemu-devel@nongnu.org>, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112e.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 at 11:54, Solomon Tan <root@wjsota.com> wrote:
>
> Hi!
>
> Is QEMU supposed to execute the SVE2 FMAXP and FMINP instructions when
> emulating a CPU that has SVE but not SVE2, such as -cpu a64fx or
> -cpu neoverse-v1?
>
> On master (1774f2209b), with qemu-system-aarch64 -M virt, they execute.
> FADDP, from the same group, does UNDEF.
>
> I tested this with a small bare-metal program at EL1. It writes each
> instruction word into memory, executes it, and records what happened:
>
> ```
>     -cpu         encoding  instruction                   result
>     a64fx        64568000  fmaxp z0.h, p0/m, z0.h, z0.h  executed
>     a64fx        64578000  fminp z0.h, p0/m, z0.h, z0.h  executed
>     a64fx        64508000  faddp z0.h, p0/m, z0.h, z0.h  UNDEFINED
>     neoverse-v1  64568000  fmaxp z0.h, p0/m, z0.h, z0.h  executed
>     neoverse-v1  64578000  fminp z0.h, p0/m, z0.h, z0.h  executed
>     neoverse-v1  64508000  faddp z0.h, p0/m, z0.h, z0.h  UNDEFINED
> ```
>
>     result:
>       UNDEFINED  QEMU took an Undefined Instruction exception
>                  (ESR_EL1.EC == 0) at the instruction
>       executed   no exception was taken; the instruction ran
>
> In the Arm ARM (DDI 0487 M.d), C8.2.202 FMAXP and C8.2.212 FMINP are
> gated on (FEAT_SVE2 || FEAT_SME), the same as C8.2.158 FADDP, and
> their decode is UNDEFINED otherwise:
>
>   https://support.arm.com/documentation/ddi0487/md/-Part-C-The-AArch64-Instruction-Set/-Chapter-C8-SVE-Instruction-Descriptions/-C8-2-Alphabetical-list-of-SVE-instructions/-C8-2-202-FMAXP
>   https://support.arm.com/documentation/ddi0487/md/-Part-C-The-AArch64-Instruction-Set/-Chapter-C8-SVE-Instruction-Descriptions/-C8-2-Alphabetical-list-of-SVE-instructions/-C8-2-212-FMINP
>
> In target/arm/tcg/translate-sve.c, FMAXP and FMINP use aa64_sme_or_sve,
> while FADDP, FMAXNMP and FMINNMP use aa64_sme_or_sve2. They used
> aa64_sme_or_sve2 before cc80ed3524824 ("target/arm: Remove
> DO_ZPZZ_AH_FP from translate-sme.c").
>
> If this is a bug, I can send a patch for it.

Yes, it looks like that was a cut-and-paste error introduced
during that refactoring commit. Please do send a patch; our
notes on how to do that are here, if you haven't done it before:
https://www.qemu.org/docs/master/devel/submitting-a-patch.html

thanks
-- PMM

