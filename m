Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFED606A32E
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 11:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ud9G/rS9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeW2P-00057J-Mh; Fri, 18 Dec 2026 06:22:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeW2O-00056V-4c
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:22:12 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeW2M-00009z-AV
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:22:11 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-68081eb31cfso1444554d50.0
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 03:22:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592929; cv=none;
 d=google.com; s=arc-20260327;
 b=khAMWlKduEGcCN/NtWUsM/t6iktv+tRJgp4n7eSrMATo7hOQ6VZfRjRSMzv4R+Vnin
 bbdNi8X8OJ9iMac7Cdhn49XUdCp/VdyY9+1eEFqeB70WD8PBkkrbUGXYEGeEmtC2MOhc
 JANXnOLVgIPqZ04J80VJ5AVHcp9XGxc1WuZCMQPcUUSqLkZydaQGMM9sE3PyRFcI7U+i
 jp/rNh+Ih1y6e1xwT5nIbNcClOGl8LCHUWBlj3jj/RLXyTLHMhJ8XCwkNfKeTrNFk1U/
 oY1/VreQ31Rh50q9AdtgfUCsa3NqlwDjbSdssdNLXxBMufLOyNhEQPJrlojh8HDh4T47
 tpgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=pXH22H8Y+oyZ6OEhS0jFdUwQmPR2ZknnI3q5NqYdf5Q=;
 fh=F4nXjfo4Iv/Rxv8mXjl7AJ28TiD+Xto9DqDSroFfvrI=;
 b=q+VRjRELmddTpan9RIBpTmZM0Y46i2UU23+MJZNsiQAnEcgak8nZ/9VBSfwGgk/8xQ
 prHH32mJ5QR+JJpXMZDWBYMcVo6kZUi/18Cbki/XSDkag7Jg6oKpkKDurppuLedLbcoC
 po2HtBNSKWDqTm+vHv625722YGOKg3p8r5ET0DwbF6qj3GktyAbtNx6t2w6AzIwSNXh6
 kSEJB6FmrUBRVWFtfJoGUFGHKA586fxL94jwQDP9U20m3L9eOpzMGJ9oonMyDUctt4dS
 kOYFZ4N3ry1xnyVUiWlCgZp9OiOrIdxpD3QxcowgK/VISQD99P3JfrWzAcoiw0BqvLI4
 hpCw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592929; x=1798197729; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pXH22H8Y+oyZ6OEhS0jFdUwQmPR2ZknnI3q5NqYdf5Q=;
 b=Ud9G/rS9KXjshNQnu+exuzZG9uGbDR7dJ1jdQw5kQWUydkgOsIDVinubH6KbzcSTFL
 70J8CosqCtKdcjF9UnVmKDWT47fPpsQdLDIO7UtMRF2sP58cCpZ9M0bprmM52TodHVtx
 isdW/4+FDLxLRjFbcitgeEyiOQJJGYBXp8W5CQg+N+likogVrBADqrTPnjznePBSiRyr
 CGVQj5OnvmXwIRSAQwJ+hKLlYr0HH54RKURL6jbA1G2dE2wv2QHEbFM2idwpHw6oLrd7
 u/0HyVAz5+uccuQj11m5UkF0rNR+oFQLSBI0Z70+RkWKHEh0gr/YOAbZFHUD575jxZb+
 SQFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592929; x=1798197729;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pXH22H8Y+oyZ6OEhS0jFdUwQmPR2ZknnI3q5NqYdf5Q=;
 b=yHZVY/G6S11pfEqfFeH7Rf0uA99ySDPadTMHhtWJbmUPb5B5aNFQNfp4GLVh5s6dNb
 /wyAEnMmzkHdD3PCkMjfDMggIvzgmEW/nbT7G/xjxnFK+0ZdJKEhG12k6+mGCMGLz6j3
 D2fcrmSvMsGp4XyjdrJPuHaKWqBnZS4ntAy9WcNdzwGgI5Oi5VP+AZqFD1h4DRJrbFwI
 aQkbk/MK+P0+CQaYNm2YNaKc6jgdXI6mRukm7irblTXfIq49T69auFfzTGp6zBCWJ+aA
 Wu/cwSwFNkZRyf4OfcxnC6blthdc9R5w6YynCmkveXUe/tmIVzKDFCMe+yGOkDTq1Mzm
 WFog==
X-Forwarded-Encrypted: i=1;
 AL+hErGEJlhljwB3T57X1ac8KUW7/xAFkNPxRnr3G2gfshuCmpfzkUeAhTFDrsJ8wY/V/7MDZhXwBzqEeA==@nongnu.org
X-Gm-Message-State: AB4q+uEs4VBRUlriUS4oofrxhqlMeJvWuWHlzH1WXWIgK7J153+DRIg6
 ZLKQO7NBWpIl0a/C24ScxzDIjCPSk3vsls0FHzseP8YtgwBv/ywWJ4wTyzNudHR20qgf9gPioSL
 3QCh6JLrnf9bPotRz80oM26+5j1F8sPpN4nf7CSgYmPeof3XU7doBeJE=
X-Gm-Gg: AZFdTZeWo7FaGpEfcd+6WXMfX04yInEyKaOvy76106Oj8X1xkWhOMo5mGbVwZi82M3E
 SNtLSLwBKI3jU/SZHt+ddAV0s85PnNfFmTqgPN5LGmaGOFxLIa0MUrXzcQ8K7bZzCzbVzsHpKgw
 VqprxblRuoTw5FXuJhIM1zUbSteXyUw1mnT0qhvIsFxLzlcojuCmwPKivLWmdlFB40mRZCLPLph
 YErKYaSHBJ9h04hRbgVcMrnrWYVnKXRYoSbHNdhFSkhcbvqzg5cx5UD2feyiDmXwE87Aipdudh6
 ONArHMMkzDwhddGcGR5QjFUcZ2PQoJj02a7uYEunyMBzMCLGP57dPyXaktqDmiDD/zYwe/UP/cq
 /hcygnCH41fk17ddraOpP7EMa/lucv1oI+pm5QpWWg8nGYqmkO6zBVLW1zohTKVGTzSTpcFkA87
 mTP/zXO+APdknHN5OJdovmJi55l5dqnfppPo+UXwBX8Vc=
X-Received: by 2002:a05:690e:11cb:b0:676:8cc2:bee5 with SMTP id
 956f58d0204a3-680bd5ce8a0mr1883721d50.85.1797592928552; Fri, 18 Dec 2026
 03:22:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163247.393488-1-boxzxd@gmail.com>
In-Reply-To: <20261217163247.393488-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:21:56 +0000
X-Gm-Features: Aa3M54pt_lQCccNliuG1XPNPsKkNZCezC3bqdLPizLEyBnQXnW3Hp6APQFhAXuQ
Message-ID: <CAFEAcA89_MKqXBi1vo8-Va7OzFG3tAcA+9ztyOft6Gj59ATeKA@mail.gmail.com>
Subject: Re: [PATCH v2] hw/intc/arm_gicv3: Don't let NS Group 1 NMI override
 higher-priority Secure interrupts
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12b.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 16:32, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> When Two Security States are enabled (GICD_CTLR.DS == 0), a Non-secure
> Group 1 NMI has an effective priority of 0x80, which is lower priority
> than Secure Group 0 and Secure Group 1 interrupts with priority in
> 0x00..0x7f.
>
> Previously, icc_highest_active_prio() and icc_highest_active_group()
> returned early as soon as ICC_AP1R_EL1_NMI was set in GICV3_G1NS. If a
> Secure interrupt in 0x00..0x7f preempted an active Non-secure Group 1
> NMI, icc_highest_active_prio() wrongly reported 0x80 (breaking
> ICC_RPR_EL1 and preemption checks) and icc_highest_active_group()
> wrongly returned GICV3_G1NS (causing Secure EOI writes to be ignored
> or to drop the wrong active interrupt).
>
> In both functions, when GICD_CTLR.DS == 0 and a Non-secure Group 1 NMI
> is active, continue scanning the APR registers so any active Secure
> interrupt with priority < 0x80 takes precedence over the 0x80 NMI,
> while keeping the NMI higher priority than non-NMI interrupts at
> priority >= 0x80 (including ties at 0x80).
>
> Fixes: 28cca59c469b ("hw/intc/arm_gicv3: Add NMI handling CPU interface registers")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5102
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---



Applied to target-arm.next, thanks.

-- PMM

