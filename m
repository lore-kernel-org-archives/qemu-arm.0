Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31799606A68E
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CmByq1K5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ5i1-0006Js-2x; Thu, 03 Dec 2026 07:14:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ5hz-0006JH-3D
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 07:14:43 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ5hx-0003TV-GP
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 07:14:42 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so13769727b3.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 04:14:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796300080; cv=none;
 d=google.com; s=arc-20260327;
 b=UJLRXQqgAUZ49iJWNuMsoM72rqF4p0qMVi3cHmLxm7iow/xMehdg3piU07Aq4v+69L
 bcR2qRyxUigfci52Oq8qvUdghHxd+jhfVWTALmOgkqGAImWH5LOxlLHUENvzxJYGZ/rq
 rwdaomlRbG+vDn5mHggJx2BlglmW655Rn8N3cWHsyRi0C6GmjWJyxuX3K5m7z1FOZLTX
 wyz/+g1mvUcqpMG1QXK0QpkE2+tDIcttzmPeWqH1neU/LNT2e+AV2lX1X9Cv0FC2Z722
 TMh267Bkh9mXFOixu1n/+JrJEhqs3VY16bsqokHxDmYnIpCFAYc6ua4HUVgBxv++LLW8
 e67A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=arGtMbuUmi7Jm1b4f9ZQEimt7bIoumwXn5VIeH2GXP4=;
 fh=ffBjvKF/rVmMlO/lBFkYXw7ujNPbVIcUD313fdHmuGA=;
 b=LIykpB3CeAzhZqGTUC26wAobacQmfqcLJ09gzExcZy2GF08Ac0vjyttAfsXTnoX3LZ
 GGA7EP1IuBS9yUlOD3KpUlCscyfAL/dY/i3bQfB3nr2hzIJ/V2zMjR3S4fOhIyEg8Naw
 /p9LCmNskwFTXEkqgUsjHKlTnYrytiCN5cN1tfiTODSholM2WBQTiMDYdxtF6S6BQHov
 NjJO+poNfMwEr2b4CFmUQTXA9XRB8PNxugr5BBzgglHvkHrmIzclBoDD6laa7zKtMQfl
 EAMPp/sMH5Ofhb7N7aIGIxkctsGeyuf/G0VeeGMToAgrn7Io2sRBi8uQcegjl8ZVFHs+
 wlnQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796300080; x=1796904880; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=arGtMbuUmi7Jm1b4f9ZQEimt7bIoumwXn5VIeH2GXP4=;
 b=CmByq1K5Um9b+C1wL97Ie4h7M2fB1Il39zEcYZdKu3+uPS7fv86wBVf57znE2PJ8Oz
 o7lxfT/WraK5R+mUbAakrc0SW7BOqPhI4Egp97v0fjRC3Grztb7hJh1XPFPlgmIeLynJ
 sz/zGFSNmN+FmgE7mfVccRERTl+Cpg1CBbCErZkYTEZp2fIbB32+5458gWYXzfhm/yjP
 093fw6+Mi1rOt4Kfc9LOYeRaqTgW8lFNvEa/CJIY6nbMldC/UQTd8XpB3c/yOunJFiGP
 NK9xo1R3Bcmnfzko5ATdjyV94j2AgZiirtD3o35/7teVH+Kdcw51eUWN7DBY6A4WKVkY
 RmhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796300080; x=1796904880;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=arGtMbuUmi7Jm1b4f9ZQEimt7bIoumwXn5VIeH2GXP4=;
 b=fLCfgxzNc3iDuorc9As71MivnCh9p+QVLGNazdAfqGCHFqIzZuh5wzelk7jvnIZaoY
 AEGEJ00uSrTUwy6eLur4Vum1jQAjKd8USJn5mobKal8sA3MXZ9I4FUuT7pXjVQQfqD3e
 xcy5ne95mFPFBp/ysvyq89wEGwqQi+ChuuA73r4N0AjEmtQrlWbTLxr3UYBHdGjm5AKT
 arkSEU/r7X6VuFhvQwg7mHqazy0kgCzfbViXgkIVmJNEAZgupeXCClj9Uu3VUOxwLQ04
 jpalNbxV0ELm1fU0jNR1i6V7DjniQUAoPkCeZOVDOxFa+CsHYJ0LHU84dsOPjuGvNXee
 HB+w==
X-Gm-Message-State: APuU4Z8fG2PkD6rld2KpxKuhkxMKq5RdppW2n+8QpmDJ91R5Pz8G0vj6
 dvWTCqvfJGepHkG7JdaIhcetaPIa+oiT0gmojzhURwNFtFhiUjV8KT6Kdn+TCSv1DkabRXMLAnK
 yjGjInlMRjUtqtRMehNd6GHAyUGSvyTYqS9j2KGb0+w==
X-Gm-Gg: AZFdTZcKZWBhqSp3dAoQuF1YaRpnEqVBJSgNDpjZhAXrqxd7e8hBdxftbghSjRNbLfU
 Ltx0UpepLnqVO/f0N0G5gb0bdeYAf6yBdMcSikO0RlXoqAsu7/ARfeGbB9JMHdUipFBNyU4wN5T
 GBzFm8nEWOMP0LPJUBvO8v89BI+p5pP49CCmx8AB3CrliaACQo6AADIkdU0iZSrxsl3DC/m6yO6
 Bwcit+qaseb1aV3hQdv38xW02+xM/KCXnh41DCPOaLPP7Z7a0IGTly6Vmn8HclJQcB3mtJsZV3D
 vWI+4z39ox8Dd06zVP+zYnq2zcP0EVxRXaS5ZOrtfhfHLkxVleyObccVjXMgpQe8ziNHOexjJrH
 //ydlBGeDIPas11zUuHuSi/DWA4OmiTQpGSWFzapjuHlQK643TavoDIVklJk5OyVGQ3zfoNFKWJ
 GJhLCgZtB6A4QtgVJ9gBDO
X-Received: by 2002:a05:690c:78b:b0:8b3:8d86:3ecb with SMTP id
 00721157ae682-8b5f5ca7a18mr11098497b3.30.1796300079984; Thu, 03 Dec 2026
 04:14:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-8-peter.maydell@linaro.org>
 <tpgxgl.2h5cgo3e2q8r4@linaro.org>
In-Reply-To: <tpgxgl.2h5cgo3e2q8r4@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 3 Dec 2026 12:14:27 +0000
X-Gm-Features: Aa3M54oJW3neZJHHrJxsmkXpN2DomM2j8d7RD5uga4_Cilogw0jxeg3RcHMkUaI
Message-ID: <CAFEAcA-a0rnGvhUy6_42wvaiLZovG11kO66FbJ2A8fyD4_SU4Q@mail.gmail.com>
Subject: Re: [PATCH v2 07/77] target/arm: GICv5 cpuif: Implement
 ICH_PPI_DVIR<n>_EL2
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1130.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 12:02, Manos Pitsidianakis
<manos.pitsidianakis@linaro.org> wrote:
>
> On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
> >Implement ICH_PPI_DVIR<n>_EL2, which is the register that controls
> >whether pending physical PPIs are directly injected as virtual PPIs
> >to the virtual interrupt domain.
> >
> >Bits in this register are RAZ/WI from EL1 and EL2 if the PPI is
> >not assigned to the current interrupt domain, but since we don't
> >yet implement EL3 GICv5 support yet all PPIs are always assigned
> >to the current interrupt domain.
>
> I doubt you will forget, but maybe just in case you could add read fn
> stubs for the RAZ case check to go in when this needs to be implemented.

I think the todo comment is sufficient in this case:

> >+    /*
> >+     * Note that DVIR bits RAZ/WI when the PPI isn't assigned to the
> >+     * current domain, so we will need to mask them when we implement
> >+     * EL3 support and ICC_PPI_DOMAINR<n>_EL3
> >+     */

The "bits RAZ/WI for PPIs not assigned to current interrupt domain" will
apply to most of the PPI registers (ICC_PPI_ENABLER*, ICC_PPI_CACTIVER*,
etc, which all have per-PPI bits), so when I implement the EL3
handling I'll fix them all at once.

thanks
-- PMM

