Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA12E606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 14:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MdYutVJw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeC4f-0000HS-1W; Thu, 17 Dec 2026 09:03:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeC4O-0000BY-9K
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:03:02 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeC4K-0000Zd-D0
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:02:55 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-680c5f45206so220272d50.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 06:02:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797516166; cv=none;
 d=google.com; s=arc-20260327;
 b=QPI48QokvLfXZoYKTn60FPe27+iEDO+SWV24Xz9YSnRnu7rDZEOTGAaYbR2O/XNXc6
 ClhetHyNB/uYYi7Un4B3CKblO02ImPQ5PaesjML+DB0kJdyO4uSJltXESUrS3mnXHtym
 WZv1yQ573dX8ZG/xryHnvfP0iqzx3E9JdoSyxojNBWnmzrT/iUmWdY3/iWysOxI+YIBb
 AeSd+oJ6vE2S3kh5OQ13oTKNqlMK5BAaw/TQi09q9ionY0jBQL549SekgwQ45Iujj4HP
 rmK3qx7hqIlnJWfXuXGt5yqSX+PU+OK9NaHnJO5JrqhbQGxUfqxEF+9BDaOZFvbpEyNs
 0EwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=myW+JpQqncTcBA1Y3MfSEyQVEPwdxhZZ8sqSgJFq8eI=;
 fh=BoevlOIHxfUouyR/Gqy8YPVcUj2CB/AVBJPbI0h/bOY=;
 b=qFq1U43fdEgtcYUVjDphDLuNDtMch3DqDmMNH25NqzRs3w5ydHAFxERg4tM0cH+4xk
 eX9jzeI7t0gZ4Jgccer7Cdx8hrzs4eWwS0N3Vval79WDKhXThpMfnHfxIay6uV0UAtxD
 c1YyRpDakPli7Sa8sqbkapDb0kYT2ssG3sA4WnYmlr6tczzZ1Pfosq6wMZ1P318fxiwk
 3K3s9K31Q24fL1P5LbAKuFBfXHOOTUCQA3US4Bli1xoQAkVubFLNKDwx9hkGGUdxY/e0
 5xDCVgVQQSuzOmXanMF9TC47Vqowz6Jaq441J4xk9VeNz1+USQEHU0snu/JgSRn1ey0d
 SCCQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797516166; x=1798120966; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=myW+JpQqncTcBA1Y3MfSEyQVEPwdxhZZ8sqSgJFq8eI=;
 b=MdYutVJwq/4Fy8Ic2aC+Otq6uq+gfeJnHKEZZAxLLdnfcqXLwqVySJ9VL5DdevbQJ2
 BkbcubIR6vd+yZFqJ1wNkT2fQLxdNSEEWsdy59cprcJENAwX5OfKkmvlbTTATKvOlIHL
 lzOkj9nzUXjr7T5KyLxYed5jSisuvw3TDYwEV/BKUy9Mgoh7pWhlUBG21P6XDgKQrIjY
 ME/ci6SxfjUF0XostHfbLTYoedFDgc4OBi/oPUul4WqxRhobHt6uKT03W7JYk00IJFLc
 ngskEoSIEKkehz8up0TvA2fdL8SB8YLGByDfSwm9mc2QR6HN+TFALWQS3I8bq1n45IYC
 RLug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797516166; x=1798120966;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=myW+JpQqncTcBA1Y3MfSEyQVEPwdxhZZ8sqSgJFq8eI=;
 b=emLuLH1q6/tolgyZ6O02d6bPaHpHVprztUcX2sAYe0R8hM//sO3DG2dfl3P5+XPt3W
 J7rX9hjZTdC+/C7qsOw0FIpm2fmXVbHi5kBRIKQ4lbv0g/MgxXPOo618CS+jwZGRGY+1
 m0ISzjt/rAL2vQJkq8/D3kV/FTpy6kwLSYoYbRctN9KL5S/FLakZE31aaEyfh2Q8mTAt
 fBMDUP7a9xCbVDdSiXVIRktcpx2BUoqZgTOwDMdPtfUIYBdNz9umEsyq8moGr69b/C/o
 9cKV8OSaxC+EnbSAbRyh0ujnMXw9F9/VwjAcp9zL1BK6sgSLll6klto74k7ul6E5SCBh
 z8dQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGAXmA1WBxKHpllCJJSLToNoQV1uL9MMnZPluDb7kacPNFbmTW2agG3obtrizAuv3sSKZ1ieFCbGg==@nongnu.org
X-Gm-Message-State: AB4q+uF8cjPAou60SJzDeOl3l+/46XkvFvV2jSYR7i0MnEKJstEAF+IZ
 wsin7FZAJUiK8xLiYxjU0d8K1Ec/JBHM/WLmcKy0JjMpQZC5i6fx/XNHpotIMtrIrgANZRwyh1b
 85k/ogktuIwIWEqSX8lJnYYFmPCJktbgW+mOeiBxA0Q==
X-Gm-Gg: AZFdTZc1XKheNhajYbOjGjGkcL76Gm6+2Q9edJYCT+cSWDTgKwBn7YwW81/dAfbDysT
 fLSniQItGYSGvYFNHBl+gEpbREQPPZt3dYGPAI5EJ0YkbOZAhUfiLzejWdqtI6scB1L4R5wnQDM
 h1XOCrKX0XLS1/F/EDLaj8m2OPn1+ZvdEkbLQJjaXHavh1D1Cl/qGjLe2E19I1L9vlasT4Ma3lb
 yWjomE7lGgOg8YXk4J9l+xvGO64qvznqEGpylKJNEiY1vUKMYbc1myCYmpemynC7c8ilfhgav9h
 KUJIXJx1QfotsB8HwN+al7SqrfjIfPQG/2YXJiU0QyIJU+W/K/8nfKtywmi9F8h8y5vKaCvk802
 AZJqIfMPRz2/u21T5lLJR6SnJkYZF/HOk+Bt2lPL7G7GoNWWOhXBffeGaPwHht0+71ocl8eKbu7
 EqVHwevCnbJihzYIMQ1P5gZE3Vala64/+J/mJ3W6CjfQ==
X-Received: by 2002:a05:690e:144a:b0:680:bde5:cf7d with SMTP id
 956f58d0204a3-680bde5d128mr505042d50.92.1797516165906; Thu, 17 Dec 2026
 06:02:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174530.185388-1-boxzxd@gmail.com>
In-Reply-To: <20261203174530.185388-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:02:34 +0000
X-Gm-Features: Aa3M54rYGciYRDiS28ZbFkJ1BjMsLfCU47nSoKJaCK_FmkhDqC36Z3WlFXe1nR8
Message-ID: <CAFEAcA-j2MtCyoukSW=3ngynTmszu26s=wkSgGPWQT2mYSmOoA@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: compare Non-Secure NMI against active
 Secure priorities when `DS=0`
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:45, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Fix priority inversion and incorrect EOI group selection in the GICv3 CPU
> interface when a Secure interrupt in `0x00..0x7F` preempts an active Non-Secure
> Group 1 NMI (`0x80`) under `GICD_CTLR.DS == 0`.

> @@ -1403,21 +1408,32 @@ static int icc_highest_active_group(GICv3CPUState *cs)
>       * we're in UNPREDICTABLE territory.)
>       */
>      int i;
> +    int ns_nmi_prio = 0xff;
>
>      if (cs->nmi_support) {
>          if (cs->icc_apr[GICV3_G1][0] & ICC_AP1R_EL1_NMI) {
>              return GICV3_G1;
>          }
>          if (cs->icc_apr[GICV3_G1NS][0] & ICC_AP1R_EL1_NMI) {
> -            return GICV3_G1NS;
> +            if (cs->gic->gicd_ctlr & GICD_CTLR_DS) {
> +                return GICV3_G1NS;
> +            }
> +            ns_nmi_prio = 0x80;
>          }
>      }
>
> -    for (i = 0; i < ARRAY_SIZE(cs->icc_apr[0]); i++) {
> +    for (i = 0; i < icc_num_aprs(cs); i++) {

Why did you change the loop termination condition here ?

>          int g0ctz = ctz32(cs->icc_apr[GICV3_G0][i]);
>          int g1ctz = ctz32(cs->icc_apr[GICV3_G1][i]);
>          int g1nsctz = ctz32(cs->icc_apr[GICV3_G1NS][i]);
> +        int minctz = MIN(g0ctz, MIN(g1ctz, g1nsctz));
>
> +        if (minctz == 32) {
> +            continue;
> +        }
> +        if (ns_nmi_prio <= ((i * 32 + minctz) << (icc_min_bpr(cs) + 1))) {
> +            return GICV3_G1NS;
> +        }
>          if (g1nsctz < g0ctz && g1nsctz < g1ctz) {
>              return GICV3_G1NS;
>          }

-- PMM

