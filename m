Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF71606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 14:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dv9X3g+k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeCB7-00022v-L9; Thu, 17 Dec 2026 09:09:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCB0-00022B-8W
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:09:49 -0500
Received: from mail-yx1-xb12a.google.com ([2607:f8b0:4864:20::b12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCAy-0006XZ-3t
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:09:45 -0500
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-680c5f45206so230773d50.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 06:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797516583; cv=none;
 d=google.com; s=arc-20260327;
 b=nFHKDyybU3YUrsR3OhIUAiRjJp7xrAZWfCCU0ICvdmEbaU+iQS+CIzle9kDG8yQ08P
 ZF7hcrNGUpqi9c+OvwwgQfwSfwSli97uQ/PaaGJZHZ7biepC9OWmT3FiEmp5sxje4Phd
 dBYTWYuqI0/ItBp+Hd/twm2QUdUafzXbxMkQXH0E3dagP1MNQWM2KV8mi8u8HZC1+HJj
 WOVWP8nQg0ws4ce/qR9q9/q3Gq3zH0d7qpl2TiCWPyU3gX3QFpMkjhUPuIxFP3P4vEh8
 MBbd9k5jP+Twpd1kvblqm1zHO/JkRLKLRbMgnOZOd8pnrjA4s84qx+dVlp+K9olhIcXh
 FH/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9GUI5y5AHYRYnE/o4qDZ9yWg5Focjwy9NyDoZZWCAA0=;
 fh=22AZvnGyDYmSRN6ip57F10OCCxCowd7GVlhQRWsBvso=;
 b=O0iziF4+eolA7dX4hf2BZRQka2LjJ9brPwAIcX0rSuS8Nw7S4NWOBeSnQzyvS83qy2
 RY94AycRbZuOCyycVnCH4MIqMUmwq3sUs6yVX+NNsCoNwbQAJE1uA6gauDLX7zA3ObwM
 IM4LJiTWf909Dkmnx4mSvaL/03iewXJQtnxIYoJmQ5U2qfnaOTUmdQXGyZIEca0y2FE2
 BOc1n0pZ2DSfYGamtc1b9x5tVQ6MtnhsRiJ04VFq/UhTg7+5WYcelcJYqMS/BZUzaKPf
 QfL0AQ/7cPcmCb/8OvWvfixxy8fIdWB1RqTDWeijTWvBQ+glU797IAwWHcLKc4xpSOkS
 R2kg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797516583; x=1798121383; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9GUI5y5AHYRYnE/o4qDZ9yWg5Focjwy9NyDoZZWCAA0=;
 b=dv9X3g+kamzlfZjwVi9c0YbgU56LrckdwX4RaFXqVpkWI5z8x3OddYeM9csJv8uftL
 GzfJ5LT+BqWZbg24n/ORexiRDrkEUyjy071Gmit7w0RYaipnoEQVR0ewTT2RfTJIgGRQ
 aRsfRqvQagQPKWN5sSeAjfe11nud71DOGnA2rDkVTkKE2207mjC8z3VezcaRmpeTRwlO
 Y8ul85eoSaOXsHB8gJSq/5fPVe2hLbqVO5PrLaEXIWPuLYDipwJ6FmKHdjn5KdmtGPeJ
 TfYplPgsIjZEoPq14whxvIrs1mzQGbrBHUyEGUsMbnTIbNYDjGrv6sCj+GC+Nuf4iC+O
 mVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797516583; x=1798121383;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9GUI5y5AHYRYnE/o4qDZ9yWg5Focjwy9NyDoZZWCAA0=;
 b=c78iuQVKa/fcDSNkjC4ZV45loS8tbAjRkbgaoQhZdVWmlQaTHeZ5x0Yshcu4yF+GRQ
 Ft+QLEGeQw5HZy1O2/YUAJUYPHsYFw1zP9bqGENWsw3w6LDNiczNWTsq6rV1zXculfVf
 VDyu4wAnxw29Ef7rCWEHgItgj0Oe/SNWP549tdImIpjbqhfFPTJsDswLA4RDNMYs7ZeF
 QQFkqyOJVqD/9S3++4/JaQJQWUPEEFgQBgb4DdfDUq7p4rr3f2nGGx5QcPZyyymff9B/
 fHPpfnzoXkxv7RNwZ8acqgRjGfnPq9Avl0mKFIjgaS3HroiAEFoSHyEH+HXNtweq/xcZ
 L+nQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFOpIfgGJbzkdz5aj3EKX4L7T8Q2E6jWosx2b9kboDIbIHyetDNrCQW+s/CK09grYN6CWH+M5KZnA==@nongnu.org
X-Gm-Message-State: AB4q+uEW8vWV95OxebPWyEiRg/sI4SO6/9Gv3Au00zvqX0eJCSk7JrQY
 LwFREMMzvzcxfCFhJTPI/yHTTL1gZXfuxz6H/YbLBwufOECdikYnfN1hvNgINRujJGQqN4QXMkO
 5H+cf3LdHI79nJOeowsX1uTgmdCX7zux+tvaWcrelkg==
X-Gm-Gg: AZFdTZegOgu2Shv4BNKs6xlyiiABic+OqEJpXksuZIiaI2AXWRKWtOJwnn40CsihUSw
 STL0Ho1X2ttyDvEotRcTLaip77cwxd2Cv1lKxC1WzbGw80/kZKnRvJLBkX1Wd9E3yzEnb+DfNOs
 VD9aSYft0LVZXWOpeJHMwALejcl99LG6Z/icifCkwknjxmAfWA5OY2NSPAAFGO5PZ0N+HF/j6Ax
 xcfGTFvFNDuVAWGXCw/HI+RVqkcKcHBr7l1qdQPFQP24UfP/ofAb5PB3sUjGtHX1ciSIJc7nmu7
 STSDOu4w2CyBjnSRJ9wHNXV4UA/50RCQrrdQN1fBFaqsEWe+Ovt5qqWDPNGYDI8z9k+EWhyCHbt
 4WNZd3znCqWlRtXMekTqCxYDRLeMKXjdKRDtfqPNR8B3omVbwl2GZBF2MUAfsQX6mMpdzOMaKDA
 HkfrclbdRkfQ99QOB+Vdo2WcxCPSr+n2kp5YKytPyheA==
X-Received: by 2002:a05:690e:138b:b0:67a:3678:e323 with SMTP id
 956f58d0204a3-680bd5bf0d1mr687295d50.38.1797516582640; Thu, 17 Dec 2026
 06:09:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174525.185374-1-boxzxd@gmail.com>
In-Reply-To: <20261203174525.185374-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:09:30 +0000
X-Gm-Features: Aa3M54rO66feyq0-O4toikFr5qHT2v4oxF19SKj0NtSOWgyk4OENxxW1hwZxSWE
Message-ID: <CAFEAcA8rTxkgt-8M7KWpVGgu6M-NQoeUJ=m7cXZWCn-Q5s25YQ@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Fix AArch64 range TLBI granule check and
 32-bit length shift overflow
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12a.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:45, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Fix two `FEAT_TLBIRANGE` decoding defects in `tlbi_aa64_get_range()`

Please don't do two things in one commit.

> (`target/arm/tcg/tlb-insns.c`) per the Arm Architecture Reference Manual =
for
> A-profile architecture (Arm DDI 0487, =C2=A7C5.5.2 "TLBI RVAALE1IS, TLBI
> RVAALE1ISNXS" / "TLBI RVAE1IS, TLBI RVAE1ISNXS" and =C2=A7D8.10, formerly=
 =C2=A7D5.10.2,
> "TLB maintenance instructions"):
> 1. Stop rejecting AArch64 range TLBI operations when the operand `TG` dif=
fers
>    from the issuing PE's `TCR_ELx.TG` (reject only reserved `TG =3D=3D 0`=
 /
>    `GranInvalid`).

The spec says (R_XKMMX):
# For TLB instructions that apply to a range of addresses, if the translati=
ons
# use a different translation granule size than the one specified by the TG
# field, then the architecture does not require that the instruction invali=
date
# those entries.

We choose not to invalidate (and to note that the guest did something wrong=
).

> @@ -865,7 +869,7 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env=
, ARMMMUIdx mmuidx,
>      scale =3D extract64(value, 44, 2);
>      exponent =3D (5 * scale) + 1;
>
> -    ret.length =3D (num + 1) << (exponent + page_shift);
> +    ret.length =3D (uint64_t)(num + 1) << (exponent + page_shift);
>

This part looks like a correct fix.

-- PMM

