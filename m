Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D499606A331
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 10:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nurh5anY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeVCo-0002MH-Uw; Fri, 18 Dec 2026 05:28:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVCj-0002JX-El
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 05:28:50 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVCg-0003Aw-TY
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 05:28:49 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-6804a308d57so1637813d50.3
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 02:28:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797589726; cv=none;
 d=google.com; s=arc-20260327;
 b=HDBmnSycZ2ke/nshdK+QlPY2GoOONxibuR8UH7Uy9enbWJmKOSBICD1455Aaqq649S
 n5ncwvRNeYR0plsDibumSn//fdu0Dhi4vT44VyYOoJ2pUuCwaFocryhK0FXUPiw5ER/y
 bjrMfHiI6HpZY9JYJyRZZ5PX5b6J8+oV06SR3nrhp6zyC+/Xgl5BodP3bKHSCuBrnymw
 ct2jMb9xHMwiaG2tUi3NtalSdDTunNIQv/ISS0t5xiK/NNm2bQtCMFoMlX5sm5017u82
 tKISk8iGPieCLLlWt6dcvorgr0hfBMBGuP4ri9vW0hFpgdn1joZELMChoO3epx82ufz9
 ufCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=UCZOuf813YE3LyXRje5kXzITbGGblgPNGDXeR9WlCJA=;
 fh=oH1nsHd/YUdJGnJsi2AS3HcN6BZnkbRyeA9zte8vIOg=;
 b=fZ3jJ4P3y7jtUKkTE8urz3ecV1Jo+htXVX7V0f1uTyUKooIV05gaJ9HrrwNAHFzlT1
 ydBSUGkx+qXJ8nOhVnKKbADE1TKI7CEaqcLKrwbXk2niOJaeb5bkOrNEn2+JzPFk+HwH
 WLShmF7q6Q7Df9ueKfi4CS0ZL+Iv2OQrlSFZLpeJTrWbrYtkdQxRO6D21cfvveDvaWh/
 w57pSDK0IPGx9bWXDt6zDeGwTAVb1TX7esKaWiW9YNI3oRSV5jiQynZLor9cKTDyJQRR
 xnZ+Pq3bceGuzzFc+/E8ANk3va+or5DG+4y4W7eg3k69QiRYFUNZ69oRSx4qRgj6I7+j
 lTiw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797589726; x=1798194526; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UCZOuf813YE3LyXRje5kXzITbGGblgPNGDXeR9WlCJA=;
 b=nurh5anYkMAyncRI18S+K4IzMHkJ0PJD/5zz0IpyAtZ4O+6w6o1GXUhnFa952oBrLV
 UAey04MQoEzcGsF62WgNWQ72DmwF3x5xDqPRqEvZ8kmlUWlFAYREtTuCrd4zuCKqkRFl
 NRUvFZSWa8DL2klW1ELsL5y+f6dTYsdLztNtm4Occ4tD3GT2FEpeqewbG5v49U+OM8vK
 o0VgiuaG0fvd1X+ewBPk5b/ULC4WNID7/ocUoY+8SUxw4FKjHZmAOKAtm5DstB90g3RK
 oXP0EZb0V7k+6ifkFRz/4w6jrtwmQQeeSVHhnPqkpyzfhc3pOYP4SZP6kwYUMGLKX5Ns
 En2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797589726; x=1798194526;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UCZOuf813YE3LyXRje5kXzITbGGblgPNGDXeR9WlCJA=;
 b=2cFtaT6LPt68MRXLz57QcuPR/zy0CYusSbadFGzb8loBYTRr64/6IcDEhBlLLpx2Fu
 bF/tzLKu5clc6kLVimVMYikWLRdCpsy2gLh27ZQoCFt/UnYkSB8WhRctHZJPRZFAnlbj
 3Onrx+L7zZBLj3FoErDH52w73g7i9TUy1yiK5ODGtdOHGD9HfoRjqzfHPhSQb555Yuzi
 vOfx8Yh33Pgxjw41COabVNzadLogOIb/8CRDX2cf6yYXiEYX0Ev0oxy2pU4x7ue1iEBr
 d8MtkiviltgiiRcGCZ64VhI5Rq/xXXYBM0Vf/sjBLZ2OsQlMlHh5JA8tGtAG1VeIP6bg
 UVNw==
X-Forwarded-Encrypted: i=1;
 AL+hErHnqjMgv793jOG5jUL2OsFfxLxHmWFCIxJG951RRJrenCtKIfegWwXT47tPmNh7ul1B92Tinidppg==@nongnu.org
X-Gm-Message-State: AB4q+uGNZZTSxMw/iqzCFMW3YMYUf7nPbR3sWTpl77vp27R4Tbnzq4WS
 3ppOLvzwKMf1oPc1aISA0ZjhFQVcydfuRchoRqpcNvYuhAb6DDnBO4PSPV0c/IvVJ68UNf5OBjq
 U8TToTJBd05nLiQk8PqSq8LmmIbCJh5LkEZzcE2QB6g==
X-Gm-Gg: AZFdTZe8aJtjzjbnU2HSU0pZmKHeRfhwPWJDCRcORYJJDUDO6p90LsBL14QdnZwga1H
 Tf9C8/QS7a+6hRMZCqnx8YJ9DDCg6qM4Gv76CmRSjjQWouQZ70nogjqg5T5Gbz1Mxk0p7v3aEwU
 Wq8VFD6nIM4xzqkA0lnEjk84KC+PkLGyEiwJXrq2IdOHYdFHXAVMiJzz2l2SetghWOzQE+a2Mf2
 s5KCfeveEqSs8crAuJdl2UKmiUiD/v/owOkNdQZyJV+nkc9aBU0GvKMs2kWxH04XbW0VdMGSze8
 n64gLs+sqGth+psohv1AI3tkLKFiUeEyrsYyYJDA2b/bQS4+NsznLj4Fks0Q4Skl6lH536wH5JQ
 lJGkDtaKqJi4PLkOKvX8CIDfIuv9sm8mix4qkeM/nUbAZ88iQUt7FKzaqwhHuUZaXBOrpeVKkJQ
 pALouKjNUDm+QrBjnSRbEvpt+NIG/KBeHsJu+bqOFCtw==
X-Received: by 2002:a53:ac95:0:b0:680:94fe:fc39 with SMTP id
 956f58d0204a3-680bd4a4625mr2163320d50.18.1797589725582; Fri, 18 Dec 2026
 02:28:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205174729.193108-1-bin.meng@processmission.com>
 <20261205174729.193108-3-bin.meng@processmission.com>
In-Reply-To: <20261205174729.193108-3-bin.meng@processmission.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 10:28:34 +0000
X-Gm-Features: Aa3M54pIudh6Aod000AwiM25Go3TauYlJdSLSrzRBQCtmjMtTJrI8dur8jh2QL0
Message-ID: <CAFEAcA_oG1PwrXSoyUmjAhBYf4AdKRd8-d_2hfDd7fjFS64_bw@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/net: cadence: Support write-one-to-clear interrupt
 status
To: Bin Meng <bin.meng@processmission.com>
Cc: QEMU <qemu-devel@nongnu.org>, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb131.google.com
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

On Sat, 5 Dec 2026 at 17:47, Bin Meng <bin.meng@processmission.com> wrote:
>
> The GEM model clears interrupt status on every read. On hardware
> configured for write-one-to-clear, a status read leaves the interrupt
> pending until the driver writes back the bits it handled. Clearing
> those bits on read hides missing acknowledgements in guest drivers.
>
> Use write-one-to-clear by default for Zynq-7000, ZynqMP, Versal,
> SiFive FU540 and PolarFire SoC. Add an irq-read-clear property for
> integrations that clear status on read, and report its value in
> DESCONF. Apply the selected mode to the main and priority queue
> interrupt status registers and update the IRQ lines after a write.

This changes the behaviour for five different boards. The
people who know those boards are going to need to check what
the right behaviour there is...

-- PMM

