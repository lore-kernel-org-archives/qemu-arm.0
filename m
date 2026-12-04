Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38717606A32F
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 09:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n1UDAssR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZPjW-0006IF-Ew; Fri, 04 Dec 2026 04:37:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZPjQ-0006Hl-7U
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 04:37:32 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZPjN-0000ot-Vk
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 04:37:31 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b4c685c751so5845447b3.1
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 01:37:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796377048; cv=none;
 d=google.com; s=arc-20260327;
 b=MkBdxHgZT6IthRjelhQNNdT7ByFAkC+93PCNSc1odiFUGMfujj5d3Jm9a8ZiiFE4in
 Zv88ZZn96g1wbOoLcwhA15kB/hEqDJ8/IjDpUDuBc2Zen7WXjegHtBBdwJdfdADXK8Yt
 N6nREXf79TNjANfMFg/KuHjqp0+ZO7XEYCYHvpViWlZPopnw4rLRsNyQYrq1HRdbdVUc
 rxiABedRtMk8jZa5nancKn4cr3HZu7sTEDigUb8p8l/ny8KK89p3dj+hmoMHN5BEXlYm
 1Mne4TSoibu93BfHN/R93CXEkGAkw0bHn45Vp2HVIFIXIqVcpEteRU47hCRW99a4g0wQ
 XRqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=IuunvGRNPZeZnPR8Wvy+p727hhI5NC0/N3HDCZB9eTI=;
 fh=ffBjvKF/rVmMlO/lBFkYXw7ujNPbVIcUD313fdHmuGA=;
 b=EXI503DW+lNc9Ncc5hKP2Mk6tm3EFa1pped/ooz72d00BT6HhamrbOSHa3Y40WXgUj
 yF+sQ68voV3BephXsEgcr0Xf9HQQnguyu2wWfKQxUWb7q9yFTGKP+HeKKUdQGNGxXI20
 Yme78RU1KXTu7EixT1y+ziGQPp9opG2epH51dcermq5L+h026kQbhLrO7ZBSWkn5AQsg
 ZEZCE4e+hPvijJxsOffoABQFZdLitdMYViquZlg/Zbt7g3iWkB/7raNfy7xM8anAeJlN
 +uan2wvmBEJz++ICXLYv2ltgtXZupl+73OZwZ1kGt3lPTEfpY85sxiZXbwV+alnWqT+x
 PtSQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796377047; x=1796981847; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IuunvGRNPZeZnPR8Wvy+p727hhI5NC0/N3HDCZB9eTI=;
 b=n1UDAssRoY/3pNNzeMNsgV/nvnW3Djbm8v4m3GEuePZx0X0SQDxHb0qSAt2eoH7qI1
 quF89rg/+TIyb4wf+noCWLavmGuHilNY/Q8XtFE/UezOx3ID3AemL+lSJxvOv6JkrzyJ
 KpEsV3d5O2fIPblMSb4CuEUtTKO+oJ4T6Uvt4Ctg/OTHTP38+uc5L5QlSYbQ9PsDQv4H
 Pod8c3HBL1y7x/3JLTCN/eEZOGUHGe6yuTzwQT0N7avGVfwN4Fe7SWLrjoMRvg/XyZr2
 5Tl3/tMOaFAqRjYRXxopUZ9HIPJ227DaIpDRk86aaDPNqYiWk2DEs9NcS4xmka5h/IQI
 ScBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796377048; x=1796981848;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IuunvGRNPZeZnPR8Wvy+p727hhI5NC0/N3HDCZB9eTI=;
 b=k/CeDNuFNNYctHeApIy9tnDHeB+Km6lagFnDLLTbt0Pkufv7bg49im7pL/0S2+zVvH
 YWfd1w+xG2Qmwl2h2IL56G/TbpeHcHWSEwXbUg4a0iT8OPAGS6UcdYsU5XvTzUEp1mFn
 eweRXnPX2Nlwym5wzqBB+k7qkfAq2J5uluep8vdw1j/8U+t8WcdkxcUvzPlVgs+BDGdN
 LSm/yUyvHiX2Vos9d+WUjUMZE7xyNMV043o4EOgNCh0MP11O5A2CVFyILZ8XI48uMcA/
 bbvWEyw4tA3UfmwPhVz0FyHpmFSXB4FEK1ErbcW5FBFoAhLYIi34iZ/ZEiSTLCxUgmt1
 dRZw==
X-Gm-Message-State: AB4q+uHhahdtmwuwDJJFW5aUg9JNnMCh+a5LakUJFnmkUvaWc8n7BwBN
 aZ0YI60k1DxqkcLKAu6HkKP4PTZMupuAI/ZRrpCAeQ8N/9Cjdme4oLanDuYTW12OQ8R5UPXLOcF
 FtN5h+zUUib8HAmU78CxWl4Bfi6CVpKS8aKVZLa9TbE/+F6duMpfn
X-Gm-Gg: AZFdTZfg9FhAonJcte/l4gd2i6zccfDPo5lZGAfStOqjBi+AFyA7MWbmya/wRDzwFU5
 d0qbEpzzafamb1QmbLviozOsS/gJQB8XUFei1adOMNioPPcVzYfJQjR0onifTOhbcUNe0ODFz8E
 vTH5IdgD0rMtjuJnwxSXcmIda3dNo8dpUA/Pfy3NcFkxnnlDf+hhO0QH+ohwCZxQVPSeuAYygBq
 e89JbHYYWO/1avzwppaqZapDHDmFP0ijxAQjjrI9/CC9AaFZFC5vmjl3AWIWMGquUY7Y1s/XwRl
 IXbMiJjVHZvvvodqE9o60nXBlMrwFQHTprQ0pPj3S8YpAwyKtpRXTgFgD4jawUiCNuh84nCUIBC
 KFQNtu2Wo5JP+TX/Ks1uHMRcTQw3f5koZUtvbGLrZM120c+4M9L4xWObNUX9XT7aOa/vFVnvMc9
 jTmmZUrn042iDAFGmcclME
X-Received: by 2002:a05:690c:6d08:b0:8b1:3707:86a7 with SMTP id
 00721157ae682-8b660d7e35emr7722507b3.83.1796377047633; Fri, 04 Dec 2026
 01:37:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-28-peter.maydell@linaro.org>
 <tpigkg.349nt7rj43p29@linaro.org>
In-Reply-To: <tpigkg.349nt7rj43p29@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 09:37:16 +0000
X-Gm-Features: Aa3M54p2BTypGtqOugjTMRUyRAAfxAqwgz-cJB-aCS4bhIt6RHxwmIxo7JvkqH8
Message-ID: <CAFEAcA_aBOmSiTY1KHRuz+kLKVYSO70XZDKiv=y5KgqmSCWAnQ@mail.gmail.com>
Subject: Re: [PATCH v2 27/77] target/arm: GICv5 cpuif: ask the GIC for the
 virtual HPPI
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112a.google.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 07:53, Manos Pitsidianakis
<manos.pitsidianakis@linaro.org> wrote:
>
> On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
> >Now that we have an implementation of ICH_CONTEXTR_EL2 and the API to
> >the IRS provides a way to query the virtual HPPI candidate, we can
> >fix the TODO remark in gic_virt_hppi() by making the cpuif ask the
> >IRS for its virtual HPPI candidate.
> >
> >Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> >---
> > target/arm/tcg/gicv5-cpuif.c | 27 +++++++++++++++++++++------
> > 1 file changed, 21 insertions(+), 6 deletions(-)
> >
> >diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
> >index e862afa966f..6d90f3133c9 100644
> >--- a/target/arm/tcg/gicv5-cpuif.c
> >+++ b/target/arm/tcg/gicv5-cpuif.c
> >@@ -214,6 +214,19 @@ static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
> >     return best;
> > }
> >
> >+static bool gic_get_irs_virt_hppi(CPUARMState *env)
> >+{
> >+    /*
> >+     * Return true if we should ask the IRS for its candidate virtual
> >+     * HPPI. We do this only if we have a resident VPE and are not
> >+     * ignoring IRS candidate HPPIs because of IRICHPPIDIS.
> >+     */
>
> You could move the doc comment above the function instead of in the
> body.

This is part of a personal style quirk I have, where for
file-local functions I put the "what does this do" comment
inside the function, and as an informal description.
Functions with a wider scope get doc-comment-format comments
with their prototype. You'll find a lot of this style all
over the Arm parts of QEMU by now :-)

thanks
-- PMM

