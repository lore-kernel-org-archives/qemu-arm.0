Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0B5606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 16:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sAToqdU+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY4dA-0008BX-3B; Mon, 30 Nov 2026 11:53:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY4d4-0008Aw-5M
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:53:30 -0500
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY4d2-00009x-2Y
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:53:25 -0500
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b360828905so98896447b3.2
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 08:53:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057602; cv=none;
 d=google.com; s=arc-20260327;
 b=MI3cwb56l6SGD1GYKj/2u5bl/9CCtGPZBWDcOhVvYQ5MvRfc7BizORg98T73Vz987s
 4uUz2M72wpgViPDwGRaDU6L2DgsP6yFOsBBa5442V+K9RO1llFFBLkcphDGudU3LXrB2
 HnWb73chH6oQeI4LffQ/v7k3f/D886nlCgVOvAZe3QcX8iZSCl5snFZNO7R9U5oZmQ41
 NP3qIrhcvNcyfzesP3K7VVBujU8MRii4m6uhKIJQz3yHMcTYtQwk515BVwvd+vGLsaBB
 81FSCK/Oeo6kYnyJkkfQxdvc+/rasR6kbob4e2cAWIweIRejgt8Uo8KJ6kWYKCe6AecT
 2CyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=XCLjSztpI8OYjJQAt4GekUMbB7a4aNYDat/ZwEGENl4=;
 fh=cbSEusA9ps4JrkdLs2vKVBFbeiOsKea77OJqinYfT4w=;
 b=UA1sUTAW7pIwoUYbxj3/iBgH/3KpCr+KMrP6bokk838LfejwHkU7mkK8DMfLHHjKHS
 wj5Qyd0UVMnQ8bI9dDj+uuNSN0x+voTWXF/RWY9BhmouPi0V319UwFTp7BcI4yl+P/mM
 16HKtc4Pia1yvukIpm6A/ffuhEfpsEqyDkSXVIT2qXmvoIixg5TukILNmlf6md6YAoin
 rIilIC5RfhxErK/nTJZwSm+3pMKj3EMWBFh9YFn7bJKh3AAE+IdKi2VQTaf3zSpxWZo4
 VW/q/YXzDsDEf0TYcyjCZTARvrdbzYLjSWOXhphb4gTMK/VwDCrbmKJeDO1n70i1ObVX
 PuuA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796057602; x=1796662402; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XCLjSztpI8OYjJQAt4GekUMbB7a4aNYDat/ZwEGENl4=;
 b=sAToqdU+YrhT4CeJFemCZFAIPE0SBzEd37LimQkxPMY97wMBIB45ZehlWDpBsq874T
 9hJ2kmQEwr33MDR2cHifD71WjWNQWxT5K+iv4eCkSt76LiHQqvU04+2DzXfjGfHmGmPV
 Im3j8Mxfsq5vYkENHBMocnoeUXaVbtHBGjEBhMHPWchca49UT2OHHMJ7OHE6BgodQ796
 lhoup2WuEno2MVgfin5GDBgMNlv9JFuJ0DHrXHQV59lk3ZUDpBNPNRiY+DmWcPt7lbV8
 ZMbT2zas3GlqGWzX8Otr5Wqnv7Gh8c9bw+9+SiN/sJRJTYs+EKPWMDAyIUgPI3EY1LNm
 XOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057602; x=1796662402;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XCLjSztpI8OYjJQAt4GekUMbB7a4aNYDat/ZwEGENl4=;
 b=kuNkJF5WuXl4Cwc3GqmKVaUPtjSNdbe1tLucZ0UdNBUXKTdytOHmUMFzKjuR8sb7uN
 eugT8zJiWuCAK91+iotuA5A5Dn7Jski/QjuW1wUR6fWboRrmHp1s87jza9al5QyVlQuh
 4D4Q/sA6vQtGxWhXJ29kihxwejH3/ePAA6OXUTPWvVIp9wqICc/Fh9oLYOWECO596MNm
 UMbCviMNqVCkP7RCCYjdrZ7xV0xAs8T++r2tL1FxczH0CW/VJinAw8Uhqyt/bMm/CHnX
 ZCQ/r3A++neunFp8b10fWIgwAsMpKjhTBgUq5eQWPZTOjBEuBAD/GRhwNEYvd7ZlOK1e
 Osqg==
X-Forwarded-Encrypted: i=1;
 AL+hErFQRyE2VcrypjbNURKlm3sT8Iox61OUeuJtI221S5A/pZwiSMTgFCZZofSwUsZB3qVB4ur4+k9VQA==@nongnu.org
X-Gm-Message-State: APuU4Z/jSzFwukSLiHbj/BZpGXmuiARS8ch0iVGLWICiOhQyjfxcocNn
 15n81/xBX2k1N73euq1BbHHZ5QC33i16y6p5IedXc2KB1+6KtcyOvgqPTYogOgwMep0A6UFJXiX
 jbzEUm9Jf2X3140Ruw56+Mi0mZkyMqoZQU5e26zjIBQ==
X-Gm-Gg: AZFdTZfGLx/1LsTCH3LpD0dkQsuiw4yL7H9Hc3NgzKF6MWr9RjozeQs2XZn4tTTp6KU
 lo+j4FQjeZgL2q8MchZfRUgSUxjV7bF8h2Z3wqia+IXasoO0pdCXe7wkrlESNlzi/NUjDbYG5gJ
 VreJS85+z5DOuo1RDrnKGzIwn0ufpjIZb2CmEROBh1TSY+oopZ+wnPiaeZ6Gjiz+4LA9sBvr8Ov
 ZlAiC56YQ9BrQWGI9SpN4FnmTyJ64oqzqb10gYqTln/iMO1razQmfqNZ2aJkHT9sms8fxWpDk8I
 +7JGk4C8d2zo4OoIskUe0FxO957XnK4+eH5j4OihIaMups32FZU2wueea6DvqP+/CFNoZS/f0VL
 +l4fpLNOi2sjzaAdXo6yXv4NKHUl+XhLF71869PGfvpuG1vEHnGxUvwuGlG9ZG+v3fKWtKeDLiS
 sOFdbKmmAB0xACEKrjqfyx
X-Received: by 2002:a05:690c:448c:b0:8b4:d84d:cb72 with SMTP id
 00721157ae682-8b52047e764mr120511317b3.54.1796057602397; Mon, 30 Nov 2026
 08:53:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126143258.1056688-1-frank.mehnert@kernkonzept.com>
 <87zeuq48pt.fsf@draig.linaro.org>
 <CAFEAcA8XCnHrhsFbdkQT_ta_YV37AAthVE6Cpc-E3GQhZPDWVw@mail.gmail.com>
 <MIzUIurzSSybFI90q-KDKw@gmail.com>
In-Reply-To: <MIzUIurzSSybFI90q-KDKw@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 16:53:09 +0000
X-Gm-Features: Aa3M54rX9hrumhpdhFoOVOhdKklFA6G4W06_qFUuWfc7eZxV7No8zLmBu9gMm1s
Message-ID: <CAFEAcA-Lwj_cgJ0vQhkyXs1WrrVCT-tZQRfByTvvCmVjjYc8YQ@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v2 1/2] target/arm: set the event register on a
 failed store-exclusive
To: Frank Mehnert <frank.mehnert@gmail.com>
Cc: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1129;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1129.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 16:36, Frank Mehnert <frank.mehnert@gmail.com> wrote:
>
> On Montag, 30. November 2026 17:23 Peter Maydell wrote:
> > Actually that makes me wonder; in the quoted lock sequence in the
> > commit message / Arm ARM K11.3.4.1:
> >
> >      sevl   // make sure first iteration wfe doesn't sleep
> >   1: wfe
> >      ldaxr  w1, [x0]
> >      cbnz   w1, 1b
> >      stxr   w2, w3, [x0]
> >      cbnz   w2, 1b
> >
> > and its corresponding lock-release:
> >      stlr wzr, [x1]
> >
> > aren't we missing this case?
> >
> > This patch sets the event register when the stxr fails, which
> > means we won't deadlock when we go round the loop from the
> > second cbnz. But there's also a branch back up to the WFE for
> > the "ldaxr load was not 0" case (i.e. where some other CPU already
> > holds the lock). Architecturally the thing that wakes us up from
> > that WFE is the fact that the ldaxr means our global monitor
> > state is "Exclusive Access" and the other CPU doing the STLR
> > into the lock address will push us out to Open Access, setting
> > the event register and waking up the WFE.
>
> That case is already covered by HELPER(wfe): after the ldaxr,
> exclusive_addr is still set when the cbnz branches back, and WFE
> returns immediately while the CPU is in an exclusive region (the check
> added in 01b223f895a7). So the waiter spins instead of sleeping, but
> it does not deadlock. Only the path from the failed stxr reaches WFE
> with exclusive_addr == -1, which is what this patch addresses.

Thanks; yes, I'd just found that bit of code after sending the mail.

> Regarding setting the event register unconditionally after done_label:
> I agree. The event register is local to the PE, so after a successful
> store-exclusive only the next WFE of this PE returns once without
> sleeping, and lock loops typically start with SEVL anyway.

I think we'll go with the version you have here. It's only
turning an unconditional branch into a conditional one,
rather than adding a branch where there was none before.

I've queued these patches to target-arm.next, with a slightly
beefed-up comment:

+    /*
+     * A failing store-exclusive means the global monitor for this CPU
+     * was cleared, which is a transition that sets the event register.
+     * Architecturally the transition and the wakeup event should have
+     * happened when the store by the other CPU occurred; because we
+     * don't model the local or global monitors we do it here, which is
+     * late but good enough for the usual "lock loop with a WFE" idiom.
+     */

thanks
-- PMM

