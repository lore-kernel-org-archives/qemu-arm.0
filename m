Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AAF606A323
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 14:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zjRJOS+j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeCnw-0006Tk-V4; Thu, 17 Dec 2026 09:50:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCnt-0006SS-9S
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:49:59 -0500
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCnr-0007PZ-GU
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:49:56 -0500
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b4e2fcc300so6700777b3.2
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 06:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518994; cv=none;
 d=google.com; s=arc-20260327;
 b=Kq5D0gc7+Vb0zSn8RqQINCSOYXtfMvzm/hZ7p03BsAiVkH1qdupDN/a8nwSkmNX3Ix
 6tNUn4KxonGCoGRbmwJABPou1pGf0JfXQu/274TGORBJs4kBo17igTrz1SXtUr0ymldS
 rBPWc8kGsRzNo73vkD0DSkGpXvunE9+qEsy6CcJnhkoJAPofQaAtTwOpRp/tXu2Gqk1o
 nyKtZ43qaq+5px9sYNrGLd7CQ1ZjeGBzn2WObXWoD+9u575zc/a5dHPVfrriMuPF1Tn/
 ufCn6JyCFLlYLy0cbRiSdiBBg40tZCzCT+gQO6/aIxgNK8fV/DgC78jzrjhXwFly47cC
 POfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=GyJxucFZ7DrPk8HpumBATS67hgibJ5v1grQp5kWzeYw=;
 fh=R0yZSlBJSiie6MaWox+3QKHu5rfPqH6dZYgA4E5igi0=;
 b=NjXlRJ1UszO6Igpw4fEo1PTV/3khtIleVSXXLpeoHxrBpi2XlIK7Reg0UMoTvnhXqA
 kMHdFFQVreo11Dmy/NcXTaMF6g0sjcbX7/ZpMYPQYU0rnIQl5Gc3V/EOh8c7fANC9yy/
 pBlKGkQNRXUj/2xUZ7TBU/FMtoOedtzEaxv10RTLaDL81Lk2Ca5wI9sX4wRdaOLizIu8
 EqiflWFcFCV+8tec71+GJX2K2FBeP3q2oFQmRRMP3OlqcnyHZilBXHXV/cfPGBPoYU3a
 gBBhP7EEu+RVWJQMcy3+LOHKab3+CBABpg+b6d3aXmpafNKjZ+5b6f98+MKPgaDGTwKt
 bvkw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797518994; x=1798123794; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GyJxucFZ7DrPk8HpumBATS67hgibJ5v1grQp5kWzeYw=;
 b=zjRJOS+j7Oca/PQqSLBuC2otmXfCfVpwHD7E5bwESRZbOh4rzU7kVNimAKb9x0sBfQ
 U46fpDRtNqfycIUPIzWnnM/WR35MRkKLhAZ8mIh10JcS8HQVq3Ec8cZxhQcXBddceZRF
 FFwr8h81bAk270gfgEDvxmcBfuRV0t1UI2X08wpzBGzFKlaFSSnuQqiJFsjcuKAAkJp+
 pjtMchL3RL3gQZiZw0O2ji+THOdVWupcXaMdkJ4w41p6dLgC3L+12cd+aA/7acZYEZbI
 sJn3skBVxoy3yBp5n7C/tbcobz60vMQV5mHFMwA33r3BRgYQ9rxsWX1dk3n0H6p9RL1D
 hCug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518994; x=1798123794;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GyJxucFZ7DrPk8HpumBATS67hgibJ5v1grQp5kWzeYw=;
 b=Ldmb8s7px2DZM2zi4dSWfqxzWEcc0mvbx9njNgqvzxlAqDHpBCaD3okOZGcPAZPg23
 WE2VNVbyRi/DfvriwnUlhI5ohRUt4AntzSJxRJztc1H8cDWT1vQRfxTkcP9USvwPIBUr
 G+RvlJtKOtKyZ0gsKNhJXaBO2C8fAomfaaK4m13bywgTL/FnaQOzKF58wVFQ2xoVPn2r
 DPUbwzBycMAUUFQ2or5o+6p9JfTB3V+KC2tKPLzRufATc+pu/qi3qvEyG1uANEkQvkBO
 Ax+ZV9xVe5E8x48CADW5TsaEWERw0/3hHzUz35jd9ysBB0XIznGqq/9P0IlQ5VEaIImg
 vHOA==
X-Forwarded-Encrypted: i=1;
 AL+hErGd1jylBNfAGCv0G7txKX85x9+/x+Dm4f2+72x1XKZw70atpr4w4awy98tZHnuVGNn+qYrI8NCGpw==@nongnu.org
X-Gm-Message-State: AB4q+uFmftfM4cXVZGWQAvqjlttAm7cHtlF6197IjE5WVLYVTgXEzWtY
 +38A94+kRrilItPn1te0pBnYWK8zKUc8oZ7KP+/RPawUpFUmS74W8XOxle1N7M3g4nUMy59ynNX
 YW4h4l3zi3M4fGEOQ/F6bOcrRg1ysqRYCPzNxOixW4A==
X-Gm-Gg: AZFdTZfUPADZBidUpXyMSy8TIoqBk3m3pEYpYUAYY/wLExbNsTQafX+PzuK7le43Yrs
 pYJsRJtXmr0FlNThxWTEsT4qZUmHCVg2PouMDfeHc/BB/jMgTf1+4awZqFVqFUNESCX0qQ4Rp+Q
 qptOB6zvGnFg1hqKlwpXCN2gndo7Wu+k5duyx1cTqPa7nDkkeaFoY2f+no+wrwKyfl2XIeVGOyY
 7ix6DC18R9OkhT12a5Jvu9KhznaykDJCxtGgYolitVrazGO0RtHbCvEDuLFSseNoIFdlYj+W622
 VaxZu3VvlcW67tiL5QMwd7AqfuaM1ZInOI30rFYxEzXzGWJkJV1mglsTZs3f1GWpGTssuAyHckh
 9YJeWHfMFTBvf0CrOIdYZACVGt2cD/4tGw/YU/1O0tzUZDeWKzmv7/d3Jm1y5VsUplSTRqukdcn
 xrPCFkoveTi18Ow3tARdWs3Iua6whfEzyFOrzzJzr63oM=
X-Received: by 2002:a05:690c:e1c9:20b0:8b5:6e9:2167 with SMTP id
 00721157ae682-8b7d89cfc02mr4547577b3.40.1797518994293; Thu, 17 Dec 2026
 06:49:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217100032.51736-1-mohamed.mediouni@linaro.org>
In-Reply-To: <20261217100032.51736-1-mohamed.mediouni@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:49:41 +0000
X-Gm-Features: Aa3M54qxxHZL-rLQX0wwhJ1Oodubpzt17r5kHTYeO6pWIFqa0A-v9AUgoNbamfo
Message-ID: <CAFEAcA_Vc=GFLtMzkezCJmH3FtaDXDYB=yx5tiOmEnPD2B30tQ@mail.gmail.com>
Subject: Re: [PATCH] target/arm: cpregs-gcs: fix GCSPR_EL3 definition
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112d.google.com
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
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 10:00, Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> Instead of targeting the EL3 copy of GSPR_ELx, GCSPR_EL3
> targeted the EL2 copy.
>
> This doesn't work when the EL3 monitor uses GCS, resulting
> in corruption of the EL2 state.
>
> Fixes: d8bf176 ("target/arm: Add GCS cpregs")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5172
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---

This one already has a fix on list:
https://patchew.org/QEMU/20261214062622.5172-1-q1969730106@gmail.com/

thanks
-- PMM

