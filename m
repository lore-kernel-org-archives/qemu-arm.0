Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910F1606A32C
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 07:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AHGzFYs1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZO6S-0008QI-Km; Fri, 04 Dec 2026 02:53:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZO6Q-0008Pt-OR
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 02:53:10 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZO6N-0006Px-DM
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 02:53:10 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso381419f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 23:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796370785; x=1796975585; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Z9+bp/4urCQRNvH12ylA/nfiqNFsQdcaIEcT1fcfvqE=;
 b=AHGzFYs1W5Q8+z61rULztLZMkDOn+ZwkTPQMhqMO+eQMNHN+q43cV3K5g6PUcJ1ZDC
 R3zeUnskj9qUBfW2JXHo2hBkS74Oj2uLYd1Hs1Lhv0QztTbGGE3zODLvoveJgAcM8DL+
 PwD+3Ty61sEVYGrOWh3DwkAlLixGbVzIbK8xYUjgZkwwRRY4L6ZnI5iKkEj0zlGz00j4
 4+mnG5fycqthNYFQU2ykTtv7g9B+EAid10B2ZzrBQYjvFW78kPr3F5saLznb0B/NAAzs
 S9Flx8UNMsH9CdNA6y77RmJAWPBD1FwfFOx/BMFZmy1WxH10/koy2Xx7thEBgWg952PN
 aTZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796370785; x=1796975585;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Z9+bp/4urCQRNvH12ylA/nfiqNFsQdcaIEcT1fcfvqE=;
 b=biU/xzuPSmM8hr+660IVwzMAu6fjNBx+up9FbESm1vHONA7QnKmgyD4E6ux+AOkeak
 YxPx7bk2/MHs7NRpHvsB9OEwLZqzLKlOFH0h939zvq4uPW8UzjpTWL6sy+P5VXQqtFup
 E6DH7vjbFRxjxgZmkuLLeroTvSa57J7r7dELnh1E7Utacy6WC0cvUxL94Atiowsh57gf
 acK+aOdjbmwP0Zz0wmgW9xdfHRGQYDznMdvrLRzs9IWyK+isZro7Iu3jtwMvjy70p6aR
 /fFjNvWSF64XGT7+ewRMhiNC+E8hIXkxLnnE5scmccLolPaC5cS1JQRaozb9mzerb9HY
 AIAA==
X-Forwarded-Encrypted: i=1;
 AL+hErHC0sVOdMfKxdsAQIpx8vqDcAqXDoyLdmUgO99IqzrFXBOfnLlDO21OS3nDQP1Pm6uu79kUNXWqhg==@nongnu.org
X-Gm-Message-State: APuU4Z8JnJTNw+D+CnlTSncOG12uWYxo7dgbp2gRvzHmFXSg+XDkXxXE
 BK/MmZZ1CWtKZQOw9TcIVuy5DC6M7FxFRQkbhpftR6cTL9xQTtSo6NbXg9cz3rPXLLo=
X-Gm-Gg: AZFdTZcn0onUJoT/jG7MJoet/NabeqonhqMOMZrTrTy6+eHQq7ZgO5TD1dcTWioXX6I
 rsszfoOgy9JYmKbIj4bJsodADU12znR1r3NYFR6k91Kd9HcmS9fViF2/W7BnMGPgkhKr8nX9aoz
 8Djj8ibV1PwdDoK690/xzZG6vEgHilh4ByckWbkJjDkXoEaE9lwqiT3X3vhwpcdtCaJr8WXTfIm
 Tq99tXgadph3uOE0IuP3ifcIsz5Rjj/ETQxcNyXfY56Nay9V2rsJssyv/drMdRmxf4nypPJdj6A
 hz8QKxrZArLVLkt/HRJLnKgrODlDvp0S12ulvRiMaVGokSYIwVZ4YBF8+1mn1V0IlsB6YIDNrGe
 jwhBYVCmkYnaUPVUkl7ibC3xefVIqS0+nmqMOB0K/m1YcwDghaONRyxQVeaqbZAmT8jwTqVg8P8
 3b6xneU08ADQxTfdmOi78SvI2PyCd4BMmAACuqY5P/o2UIRwTDkfNz8UDCpTJYbaNe9NKBwxUHC
 ljqwDQtyBHHCY+pZiZmS3Ffxeo7muyWXb9sb1ZlRTaOyP94CtEjAuJd9dVTB+9wlenieu7xBaqX
 o0KKBUFtrrvf92ye9FDI1heVOEgQ6HwQ2xZmjz9EpHO/h/dBvL4Oredsrq1Kt+yhY+NMlTLSl+S
 kNtbqu/IVQhNam3cKe/w9iw6oXw55jRB56cvwPGPSE6JqjSTRgfJ0NhOAqovsssO9v+Y9dyBt7X
 TB6SZ9KeIQY5ZrWwk6hPDpBYk+dJLaDe5PAf8W5NeC44TcfmNOgBJXk+IcNmE4yE6CKKhB
X-Received: by 2002:a05:6000:290a:b0:48a:f4d4:e1f3 with SMTP id
 ffacd0b85a97d-4d1ea1d5cafmr2758749f8f.13.1796370785452; 
 Thu, 03 Dec 2026 23:53:05 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174ef2372sm3871476f8f.59.2026.12.03.23.53.05
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 23:53:05 -0800 (PST)
Date: Fri, 04 Dec 2026 09:52:10 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 27/77] target/arm: GICv5 cpuif: ask the GIC for the
 virtual HPPI
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-28-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-28-peter.maydell@linaro.org>
Message-ID: <tpigkg.349nt7rj43p29@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x435.google.com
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>Now that we have an implementation of ICH_CONTEXTR_EL2 and the API to
>the IRS provides a way to query the virtual HPPI candidate, we can
>fix the TODO remark in gic_virt_hppi() by making the cpuif ask the
>IRS for its virtual HPPI candidate.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---
> target/arm/tcg/gicv5-cpuif.c | 27 +++++++++++++++++++++------
> 1 file changed, 21 insertions(+), 6 deletions(-)
>
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index e862afa966f..6d90f3133c9 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -214,6 +214,19 @@ static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
>     return best;
> }
> 
>+static bool gic_get_irs_virt_hppi(CPUARMState *env)
>+{
>+    /*
>+     * Return true if we should ask the IRS for its candidate virtual
>+     * HPPI. We do this only if we have a resident VPE and are not
>+     * ignoring IRS candidate HPPIs because of IRICHPPIDIS.
>+     */

You could move the doc comment above the function instead of in the 
body.

Regardless:

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

>+    uint64_t ich_contextr_el2 = env->gicv5_cpuif.ich_contextr_el2;
>+
>+    return (ich_contextr_el2 & R_ICH_CONTEXTR_EL2_V_MASK) &&
>+        !(ich_contextr_el2 & R_ICH_CONTEXTR_EL2_IRICHPPIDIS_MASK);
>+}
>+
> static GICv5PendingIrq gic_virt_hppi(CPUARMState *env)
> {
>     /*
>@@ -236,12 +249,14 @@ static GICv5PendingIrq gic_virt_hppi(CPUARMState *env)
>         return GICV5_PENDING_IRQ_NONE;
>     }
> 
>-    /*
>-     * TODO: When we implement ICH_CONTEXTR_EL2, we need to check
>-     * IRICHPPIDS and if it is 0 get the IRS candidate HPPI.  For now,
>-     * set irs_hppi to "no candidate".
>-     */
>-    irs_hppi = GICV5_PENDING_IRQ_NONE;
>+    if (gic_get_irs_virt_hppi(env)) {
>+        GICv5Common *gic = gicv5_get_gic(env);
>+        GICv5Domain domain = gicv5_logical_domain(env);
>+
>+        irs_hppi = gicv5_get_hppi(gic, domain, true, env->gicv5.cpuidx);
>+    } else {
>+        irs_hppi = GICV5_PENDING_IRQ_NONE;
>+    }
> 
>     /*
>      * If the best PPI and the best interrupt from the IRS have the
>-- 
>2.43.0
>

