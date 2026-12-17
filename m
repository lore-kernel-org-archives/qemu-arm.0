Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13328606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nUYAx3l5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeK6D-0005Cy-9x; Thu, 17 Dec 2026 17:37:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeEno-0004Zm-Vn
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:58:24 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeEaC-0005OY-70
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:44:03 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-680b4095ddaso1009413d50.0
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 08:43:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525821; cv=none;
 d=google.com; s=arc-20260327;
 b=hHJEk/xEao0MX0MK2oklm2an6CbXC7/y0Mi4FDhITbuZX+F1CQF0vMdUponhDtVoy4
 Iu8TCigTmNx4QDHMmXt7hKZ7ZVIN5w1z4yesvi+Ssjrf8D+l/AjaQVQK746KAJx+IUB5
 5AMXvfJCcN0N9XcquT6d27DU1NuKOLsx1zHP7dIU/Ge83DnhYM5Gp8NaiFiV2l45B037
 mY3PTP2wGbsG7AEwF+EAUgNnPJX4ldfYN3R52IeC85c/BsUtc8AnzfRD2Ts0du3MhL/p
 VaTwY5H9wcNlj5hBzEOlSxXIwfxDAjsvdPwYpXPf1odPV+3rN0+EY8Gqc7R1U4v68MLQ
 Ioag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=g/E3C6DkwKoPjaqgXMsZn1F25tLbIACfaiOH66wT1Hk=;
 fh=waLPYpyCvzE/SR30gn5TxU2f2XjAJBl29ETi3ZbfR9M=;
 b=fDGEzdvUKOqpWgXeE5WmcltqzPufXYkGzAzknA1WEHYHD4xxBfnmfharbay1MGmvdg
 3tYq9NUdEJjirts2dvxCLycliy/vDCMW1mW1bamKZzixVCrjq63I4fPQYoPINF+8gAQ2
 3kSCUi70yUGIVz/tNE7dba21RsqaW5s+1RX5+hsflXx/yqMvMgJwn8cKIjH7sKhrGK8W
 BNkYUf4MKBhruXzulW4B4gGQKqNvQd+vxNAvYRvlLkxnT56z0A7xjTppXLx1eAJrXduD
 fQ10nKH3XlJsjE9R/jqSLNyA3AGYyKBA+I19FUL4sycxdxRrvE1EBbTgFYO1d/yZSz+8
 NZgQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797525821; x=1798130621; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=g/E3C6DkwKoPjaqgXMsZn1F25tLbIACfaiOH66wT1Hk=;
 b=nUYAx3l5TBonnhGf2ewzEc/UlMgcdwge3RUMswOuLyfhs625RrTA0801up5gPy6bcW
 fQowV1t+Rf9t9Ow1ZwHB/uwv5lo7YovELKNkon9Fxn9E7TfW8r8DooNgArpC4CX7hNwu
 druChfVK9O/P3E48BA7ABaK96wcicaC5z7z3EmCa6mrgMPIYddzVwQG646zhnC+qgY4W
 yuFi+dyRzMti3OEoRamiut0JvgfJCnFxHR9/H0cAUyo4j6/u86Xgdf3kVihuClvYn3IO
 xseFsTCy6NQI0lqDlJ8H8UAlnNVN6Xn5SyFpH/oLfqE9Mp5c6M6gHQdt1tJvNwyYYET7
 dOkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525821; x=1798130621;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=g/E3C6DkwKoPjaqgXMsZn1F25tLbIACfaiOH66wT1Hk=;
 b=gZpvgFiyrEedlfGMO8qhqYuSQM1WD/9UIZZlFFR5A980GV7ua2HqBc3fdbeR9PBdZ4
 D+xM5Wx3fDcYKn5hKDFsoLpryzRFJIkO5KreyXFbaNXCWjvrGpA536Acv6uF+loMhud4
 84pFrmNSbd9ZDJBMEih3w3SiLnLryyoK8ftnuO8C1k7IDtanRiAGTpfE6NUQwj7JhBmZ
 Tv8anOWnfAzVL+XCsLJ65k2QtBiIUES4ylHVsicSRou35OSXRmpI67Z73odkgzbvJsSU
 PtT1XPWsFkE+ba7j4oMTrhcKpWAu8KvUfXxw1jN+er+jh5xi6LOKvcBrcuF68NDx3pXp
 LDTw==
X-Forwarded-Encrypted: i=1;
 AL+hErE5QFvbdP7r9QxOoP4wajMt/sjRip+Z9envFynrTlzqOtemhk06aQ+S1gMp1tjoLucnnMGY8DGN5A==@nongnu.org
X-Gm-Message-State: AB4q+uGza2dlv2zY/dnFSvZt9hLbgLrt5VzoHmnwmM0MBpwYhsgHIEQC
 5du0lNxbvG6sCkd5OqnMSw6ir2uPqq4F0exGgUVjDGEegzRicGyAJhAZrUBKOueWDoqPUcqQtYD
 LGbwUwTxXM77tNcLGeSvMUJfPJXjR8H7HYTYpxV9mHw==
X-Gm-Gg: AZFdTZchqo0Q9gXLNiRedV41tnZDRnZMUSfeySO1cDOHR3+EHEQTANdONFcTCJDohxz
 F4HPcMlcF8TNwuBun2WcvTIRANQCowP7zPiUiTL1Kh5CXrnLSLrroyRO9ZSX4AJxIhNWDESVHWQ
 WcS14tfwqxnLwwBB57KUPDhqjpC6qPEoRsWY4ivkKXw41wXNuS635ytQxB0nRjTmN00yxLZdARq
 nWwva+IDB1ionp2YbJHPWvuHZT7cnOHBzvBYpApFt8Zh1rigdRyLshkEbnMupivWSr5hLhwJ1Sh
 0slWXpRmZfH/p5V5A2TXmBr9kXLUBOHVNO+lR+Xp5O253ZCypXEWgfa2yj6SZD8bwYzE/SU5AQv
 aRZ1TsdJRNEsqBMe1/+YLQ0HtHR3UaKd4zvPeAQz+Mg33WXEKeQRlcyN3InsHc9OIeCYW9xW7pG
 eJUetE0aoGmGwFfWGhqUHdGXPw32Qu0lxZ3NWhlTbw1Q==
X-Received: by 2002:a05:690e:128d:b0:680:956e:432 with SMTP id
 956f58d0204a3-680bd5e976dmr990943d50.76.1797525820977; Thu, 17 Dec 2026
 08:43:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214062604.5171-1-q1969730106@gmail.com>
In-Reply-To: <20261214062604.5171-1-q1969730106@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 16:43:29 +0000
X-Gm-Features: Aa3M54otRGv5mpCED7Qhn0QOzsjWgCJuitlBI29AjbeFnYQnjnsfxHK7o9tVbOo
Message-ID: <CAFEAcA_uZCYSOiDVJ1D8hXNTzuH=oYc9upGmcskvDh2O1FBFMw@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gic: Pass physical CPU id in
 gic_do_hyp_write()
To: Wei Zhang <q1969730106@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb136.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 06:26, Wei Zhang <q1969730106@gmail.com> wrote:
>
> gic_do_hyp_write() passes id + GIC_NCPU to gic_hyp_write(), even though
> gic_hyp_write() expects a physical CPU index (0 .. GIC_NCPU - 1),
> indexes s->h_hcr[cpu], s->h_apr[cpu], and s->h_lr[lr_idx][cpu] directly,
> and computes vcpu = cpu + GIC_NCPU internally.
>
> As a result, writes through processor-specific GICH windows offset into
> the next list register (GICH_LR<n> lands in GICH_LR<n+1>) and access
> other per-CPU GICH arrays out of bounds.
>
> Pass id directly, matching gic_do_hyp_read().
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5171
> Signed-off-by: Wei Zhang <q1969730106@gmail.com>
> ---
>  hw/intc/arm_gic.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)



Applied to target-arm.next, thanks.

-- PMM

