Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2729606A32F
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 11:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tbIejma1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeVsS-0006af-Mx; Fri, 18 Dec 2026 06:11:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVsP-0006FI-Sg
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:11:54 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVsN-0007Wl-KQ
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:11:52 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-680b7e35fc3so1585072d50.0
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 03:11:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592310; cv=none;
 d=google.com; s=arc-20260327;
 b=ZGZOlIwxEMsn83bpmFkl2mQEbWrm9Shmv4xM8AmwKsBS54QKD+fPipjkmSBW0Dr9Io
 hjU+bEn8LeXW0Oc1DoHb1E+wR4Avf5T7yo6ei+qQT1FmD+mQPKJ4IExTse6VXJIMX8Bc
 vSqe6i+LNEQuyvPuDHXPDadQqeg/wUGp0oJOpi7jC900L98xpeNX/5JgVTMuG8h9Z9Oc
 be6RgRy6Orgx4HRrOKzRG8T/yLsu/EhsHuUrDlFW3F5u5GSVmZLMazKYArHcH6oRhi6a
 HOT1Yyf2XFFAfHvF1vHcJYTBCcoua+zlIu8BlqPh6V3/AUyiLy4Yc+ZBEPpxVf1pOmsU
 y5lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=qpzSCDED54qDt/jBcmoEAAHjnWgh//1vTawZE/KtTBM=;
 fh=KogS1rEt/OAYW2/lv4Jhs8OI8gGvphGs/OQgJttBIG8=;
 b=WhVFn5I0OyEbVLRU61eskWrz6E18w0nmUGouGINzgWgpOkfdh17qP2jPM7nr9zdjYR
 bbHd4UCeWJcDZ+67AZ/wRUxjAADQeT4N0c3zgPfKHQJvQm24dO6JV2ELU1GfXyMevoCS
 y5pm9ur5vKn/1QyBOz5yWcCdVyuDPN1ZlytoNGAWteMG9zDiLjZxz5gVG2cZITOvAjY/
 rUUqelyFgjgYAOf64zaOC+1SQ1CC6Sgp1WBw4qCGswvx7mxz//UlyKnOERlZzbjK1czb
 cAUEGiwEbi0qm4DTyQlfGbPkxqdLs4F70BnVwmcx4ypnPRLdAJ28uarAF39EI+pncYVL
 7QnQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592310; x=1798197110; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qpzSCDED54qDt/jBcmoEAAHjnWgh//1vTawZE/KtTBM=;
 b=tbIejma1DQ1O4XW3r9CMuM0yRqiWW2BF7L9bb0kGpGX9V9baLsdbpZRlt+EmPLsZ/0
 LPwXjOWyDg9tkHeBPHD4eaFd1V+MzbE9WqsH5Np8ETh9pYGpXGlC8GvH8O8YhKmTtdVW
 Yvcqh+Sn0V6VA93r/MrP+FBcOBfepooCYq9tRDNwg1xHUoGpDejF1kdn56PN8gCP0dkR
 xIQed9inDf83sMKrPQnddodUJm91TyjyNW3A//NrToYBKXZ0lDgOzjYRMpU9qRILLazy
 T1ctjHh36PjD+Q5tgZ7yJxalIjsLjrRDN2Sv650zvPFSyDoPAt8IdU9Y3jqUZAGfUqfh
 M3mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592310; x=1798197110;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qpzSCDED54qDt/jBcmoEAAHjnWgh//1vTawZE/KtTBM=;
 b=UfPIAs6p120fzYPxNK7+Xe0hwbDv+9dxrfvfPjYXnsCxqc794TVhIicv4gBibPwaKT
 vetpgMWSV9BG0xeb9PHKrHhHjxffi3CBFllp4hFRJQ26qcgsChr3NOMTJ8yEODK7NzQH
 9TzbSzKZZiuQGNMieKfKHgNPk+orhSt/E2xVhA9ZJVwH+ZkCPQsbYRf932T4DTDOiuCv
 VDQOgBKxanutLse6WsfwlBJ4zq5pyqvd4RxPk87OqvvVyd/A62iUjxOEO9FZMh98wpJV
 bUol98W7IX9FDUDD/vUb3dGWSHcTQk9WvJCRwwbJVSFoHVhnNzZ70wwkrUk5RrmS1GF5
 lgzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGWOBR1abKQpzUKlCbs3m7OCLmRjR2NVu+g4Gs6MrQeXIiziRGVTO8yy3WR1UECtxgD4afwsMvGCA==@nongnu.org
X-Gm-Message-State: AB4q+uFPPCsYdrrAxRUeN7Q5+uCNrc2yz7CCIVfTHyFWYNSqWVl3UiKC
 p1U2T0ahqeGKmJj4Lv86OjSJ+DQ04tQxOzmsBzD51ybaL/6DEpCfzVAZnry5zwgvM+vTpsR+h6u
 xbgzZzqKZUTfwcBV38apnY3NFEOt5GotDr3v8kPRG4Q==
X-Gm-Gg: AZFdTZd3yDdhXim3JN+f/pRiY+sJHWEROy6B2qhMjCtjcgxRu1qvSrZPXZQXsFZyooc
 ZPVRR5kemyh2PklcXvp5++IMeR5eQEXss4Vl+arZEXX4CI2tlf9RlQSLmmxpjBxTX1gfdAUCIYr
 e3QdkUZP+xSwPaVIHfHvuHMqW6JVbAjim4EGVif23gKKeX5whg8yKofc2RJebC2pMVcpp76OcPm
 ufc/4F7JQdbz73+96HqdDlDfc1BQvjIzBsms94Vb61Wbjod2oaQhp7uN4/vxTOporAxxyb6hZVg
 xHyUqX8zxtuKUCgv0ACHcFNwlifLjGkExDwR6UZ/4+1APQK8r5vFM0Y+3XYxZloLX6BapID7NfO
 X0g0oFz8acN1BDFkujssFPfTOXNhEHRZGVeJGf4IXuvp+l+voJIGTN9fX9/wbLDj0LbkmrEcBpO
 jNB4PCdf/IpdZBisPxzMcaHDAWuzYqQZpfMsJ++pSsUQ==
X-Received: by 2002:a05:690e:408e:b0:677:d804:94b4 with SMTP id
 956f58d0204a3-680bd5bd114mr2131280d50.65.1797592309852; Fri, 18 Dec 2026
 03:11:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163233.393438-1-boxzxd@gmail.com>
In-Reply-To: <20261217163233.393438-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:11:37 +0000
X-Gm-Features: Aa3M54oKma1zD7E3C-bQ5jo-9TIza8YXdnEnBziGbOQo1DCC_2lwbXFhlVTLk2s
Message-ID: <CAFEAcA9jYL=2fC_1+xUPm=eCz+dzAcFzeWjysXyu_Tj5yaj24w@mail.gmail.com>
Subject: Re: [PATCH v2] hw/intc/arm_gic: Only clear current CPU's PPI pending
 bit in GICD_ICPENDR
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb129.google.com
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
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 16:32, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> In GICv1/GICv2, GICD_ICPENDR0 is banked per CPU for Private Peripheral
> Interrupts (PPIs, INTIDs 16..31), while writes to SGI bits (INTIDs 0..15)
> are ignored and Shared Peripheral Interrupts (SPIs, INTIDs 32+) are shared
> across all CPUs.
>
> Previously, gic_dist_writeb() passed ALL_CPU_MASK to GIC_DIST_CLEAR_PENDING()
> for all interrupts, so clearing a pending PPI on one CPU cleared it for
> every CPU. Use (1 << cpu) for internal interrupts and ALL_CPU_MASK for SPIs,
> matching the structure of the GICD_ISPENDR handling directly above it, and
> remove the now-obsolete comment.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5089
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
> Changes in v2:
> - Move the 'mask' variable declaration to the top of the 'if (value & (1 << i))'
>   block to comply with QEMU coding style (no mid-block declarations).
> - Restructure the loop to match GICD_ISPENDR (set-pending) directly above it
>   so the parallelism is obvious, and drop the obsolete '???' comment.



Applied to target-arm.next, thanks.

-- PMM

