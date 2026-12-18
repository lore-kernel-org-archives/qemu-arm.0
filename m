Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0229606A32E
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 10:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rz8sL8Xx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeV8a-0000Hv-EL; Fri, 18 Dec 2026 05:24:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeV8Y-0000Gj-Ka
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 05:24:30 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeV8X-0005uq-3f
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 05:24:30 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680b0717916so1817621d50.1
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 02:24:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797589468; cv=none;
 d=google.com; s=arc-20260327;
 b=IUGgUb6vEZRgQWO3p7RV31mtyRQ1imVAiTafwt/i5Sw4B/DyZ1e9KXJdyip2PgXBr2
 sYmJq8PpCVGbhNxL/PsWbKyfM/EGLcjqqTfUYxqjb5dXylNqS7VrOiQbqnTS/DBg3NZt
 Fp2nOp/6KQ9D5ex5SpfxqiB+fHm2Od7BL0uhg7m5MycjYtl3RGiy1Vw8t2wClgd6Pa1M
 KuSPTc9BJjSkgXePdZOxpkfz8grZ5GVnQBZMlfUSMlwXlJeowGBSEScUieYTqHHuEKHT
 stUFuAwLcaFb602XJ26F6cTvG6r+tZCtPhb+Tk8KhjI6SevyMzgUj9FDd1kdU7q5dbQA
 03kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IUqvDhCnDguAjkfvUbH4pEUzcuOIkXUrhJcUdLCbLGg=;
 fh=EMuT2hNw3TrHlA8zT84Iz16mlS5McTKfee++AegfSfQ=;
 b=Z6T3JQjBR4teTdAFq0PLUeXCOq6UQMSbc9ksTXA8d+18jtBE/PJFycEXFaOoPhDw7o
 r/Af4u8WLv+NKTAPmzXSb3TRlpT48JAUHMGdDZGAQs562x5MBXUfsVidhALZg5PJ6Pro
 DFQLo1ncuUlKloeqoPwQ+84QkNXD/Fy4hlmY0e/CqJWzncCCWE2Dj+nHL5JkUG1+7UiU
 S/XNjBp3HdIRwRJzERCbocAy5xpQMCuV39pddlvmBeC60J9AMxPYOyKXtAi/W9T5iUsJ
 JM3yCD9rHNbobGqd7a4fCWaQxK2pQUDywwnCMOV7vPmA94esgMZoiQacHPaclh69YeST
 1VtA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797589468; x=1798194268; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IUqvDhCnDguAjkfvUbH4pEUzcuOIkXUrhJcUdLCbLGg=;
 b=rz8sL8XxKao2o0ocycqM3zYUFEqSFHE0Om0TD1JhnroEXhCCVrVyKVOFQx3n5+zSAK
 niD+waH0WaLVXt37TSlpASZKorqRg2/YwQLvwH/QQQ+2F/+MHv/bFDBbju+WUR6K2yMy
 OXzMJgGDbCTQcqKldF0+SsleI9T9rkKZOEUD4IdQhAtEMPfmvGfRiQquaho9BAFscEdN
 eswatuCbvYIAMkAOCQFaAMZ/HbLMw17IShFmblWdDc0FWnGsrAK+xSRNI4P/ex+NQRdg
 CHJyURHeOU2nsp6zShgTD+hmvVYaIl9urWWE7ea+UD74rW3O04ShkAwIL1HHL+XoVWWq
 pYOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797589468; x=1798194268;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IUqvDhCnDguAjkfvUbH4pEUzcuOIkXUrhJcUdLCbLGg=;
 b=YTl8Sa1dbWCvw5WPXAACseEaHGknTCEpDLlfAYc2hl2gnUVUV2ysgA9VrAtkCYBHG8
 yZ8TlrLpQPvIM/Li5va8NYw6JkXK0CneSoiyGYAjXB2Bpsj0t8l4m9mVgjE2gNf2ceHk
 7CsWbiiqolJgW4H35T/mx/mKASe8rJ3kovxpN/XfDEzqIxeBMZo7VLPts48CsivjcJYb
 05NsOyuXC+insxi5veRycOXVozHVAH9zumCLAggyqp7qV7rAR1J2V+4Nj+0Z23C0l7LI
 j5TsWCq3fum1zp2a4o+t1YhTC40UDBbpn63+NNqtbRH1g0xfEeR0/ihhjd/f+ZzSlNEy
 dW2g==
X-Forwarded-Encrypted: i=1;
 AL+hErHqAkBZz0Q3QUPA8NFVwdgPXEFca2lrVhUmAxq6eEp3vqAqdY7VJWYvdpUda07rfv5BVtTSBynkeQ==@nongnu.org
X-Gm-Message-State: AB4q+uHVsEO2oFNaPYbidSHJtUKdyrXfmXbxWRe8wa587JPT+uUny3ua
 nHz9crdb5g6QsMrr14YmBXOVfGFB39XO9F90L4l4X4ubSx1K0gvXQkEec9cpFdysTLEGbUpVoIh
 QSWUGNXNc5Wg3YIxmGkKT0G13u/M8rGCZsqocPnzpYg==
X-Gm-Gg: AZFdTZcu7VkuA9aLzOoPiYpURN2kFJhU9iizTDLxPoL0fRcFT3vDMOadC/S3ywSVlit
 sS6hS8jNk/6zLb4BlFUdm+ijwAuLIWnJQ0rlZKyGCYYo3BbcRbmzAkHhgLNo7xW5AU0GnzCLkge
 Ek5vgcFwBLPibGI/59Xt4frSt6a7B1iz+U0Q7XYLXyR9uw2aXxVlImuopMgjtpFV1X1TKdIL106
 vfr5NzTq1e9WjTstf+6KXfENnYYx5E/yQJVlz1XPwfMnjQQfYbwYcGJIm5/fnO5BMUW4f0Uj0hx
 ExioNMqzUefQyM9msgWqKmz4+ijjl17L0OoDibDqee92yG5pPFzT2vZG5HdjWZdNfKa6ZwHBzQP
 kWoMCH83Q6ovNPOTJ1CAPcK+EjOvup7fLpO5eUS1kIy5bbmXvXy/czNl5onHLHQqQnd9xPeuwLJ
 8SY2Ofz6/ifTuVdgXw0tOKxL8rv3lCFIqi7q2Uuoq9bQ==
X-Received: by 2002:a05:690e:4808:b0:680:95af:7f87 with SMTP id
 956f58d0204a3-680bd37b363mr1056839d50.20.1797589467397; Fri, 18 Dec 2026
 02:24:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111046.3402059-1-boxzxd@gmail.com>
In-Reply-To: <20261203111046.3402059-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 10:24:16 +0000
X-Gm-Features: Aa3M54pXQTwaqKIENrfVoeCD0TT-62fYFtQg4V1HXk4yi8F9K3xKU70NFwUhd8E
Message-ID: <CAFEAcA9jiUs8ZczXrAmon35AfbVr_iFBFUErnRjmCuaHDpEg9w@mail.gmail.com>
Subject: Re: [PATCH] target/arm: propagate caller endianness on PSCI CPU_ON
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 11:10, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Sample the calling PE's effective data endianness via
> arm_cpu_data_is_big_endian(env) in arm_handle_psci_call() and apply it to
> SCTLR_ELx.EE (AArch64) or CPSR.E (AArch32) on the target PE per Arm PSCI
> (DEN 0022D.b) =C2=A76.4.3.2.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5092
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>

Big-endian Arm is very close to dead. Is this actually
a practical problem you've run into ?

-- PMM

