Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382C8606A31A
	for <qemu-arm@archiver.kernel.org>; Sun, 20 Dec 2026 11:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Te5Sz4Ko
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfFTS-0004U2-Qr; Sun, 20 Dec 2026 06:53:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFTA-0004Oh-10
 for qemu-arm@nongnu.org; Sun, 20 Dec 2026 06:52:53 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFT7-000518-NM
 for qemu-arm@nongnu.org; Sun, 20 Dec 2026 06:52:51 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67db8985419so3043756d50.1
 for <qemu-arm@nongnu.org>; Sun, 20 Dec 2026 03:52:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797767567; cv=none;
 d=google.com; s=arc-20260327;
 b=Hk6hoRG3t6+GWDdHmq4JtT5iAKdQ8fjVOMuYfmyxPb1YvDhYHSpAVZSlpG7h1YusjG
 AflYcQvOGNZRB+9l1OoRWea7mEI7D4PI1BWDg7GbKn+etyvFNpLLIhxYrQjizmFy5kiL
 dNZFKKECm4/nZ62siHmHV++eHD3jPDjk4xShvmuQlIMjr/Aca1FvpQA+PN7VSBEYLFLH
 yOTCzsqGG+lvRG3ODNjVKQAs9y1fNORmur6+9J8/oavgDaDbMY0/8dtjr1XVz0WAh9Y8
 UhJBLsJXzNnBgGE+x58YaBcjEdb4GFLTfe4uitxu7bI+65d3NnRPqiv9u0l5rgXCP7P8
 KpUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=lHVBIr6IcTOmYVckOxYQbKLxdEunV8KWjcHWh0OlIP8=;
 fh=Yp06SzW0pZIspsoLQ5xsnC2OQA71HBM0dpxx/CbuAE0=;
 b=PogdpcmmC/QNcRxaYcuWwv09JEijtXKMXSsGztvZCbA5bbReSidU2PQQtDb8xO8SBf
 wz2728hEk8hHgG0lbLuKWqP3zUH0pRejpDL7F1LUaugdmlnmKhYIavrEORiDXXBVKZ9a
 yBaRPCF39/uGNYJa9YdxwvTrVQYcASdLbR+yuLVrgttKpOB6eNzSBMpW98M2E6owQTm+
 Qcvqi/ErXQj2GcTrANFQ/BEWxOjpZsvonQlyC+hsGw81Ar0KqzrUh4x0Tk3BHeTTRHkr
 i0+vwNT2kFQx/eK0TWyhR0K3SurqaU61PSrhQCY1EzYWp9ZPvX7OVxC2KY5lOwKcvxbn
 JmMA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797767567; x=1798372367; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lHVBIr6IcTOmYVckOxYQbKLxdEunV8KWjcHWh0OlIP8=;
 b=Te5Sz4Ko3DD2lh1ltluJzVCM+cLmN14ND7smabIqkSvaUaK4z0/t00XIS9EcJE5SKW
 CY4Lszb46Y5zUPZ1ng50/nwG1Is5wtoYEs5sIl5efO0Z2A1Luh30MlQEwu8PeSNcPe6R
 sDRs/kz6mbhDZa2eyGhDGYsA3z9rWIpimQrrqxgIzdndTOmqxBDdZCW9PkyPhDR6jVCP
 cKW5/pesWmpBTcD7qp5/A1UE08jJrt/qdCNyxKcfbNoh01qm5mDNGUNiat5dvGKK6p7j
 sbyj3ujaJdMRAeUkoJMboTJzAJg+41ZdOjAUYeSqEviZ9phiCg76WwyKQqTT15rxA/qL
 DjBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797767567; x=1798372367;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lHVBIr6IcTOmYVckOxYQbKLxdEunV8KWjcHWh0OlIP8=;
 b=nFZKWjRpdNeGfi5i4Ez6WsUs5WkqHLeTFfaWMMGMUO5F3lBQMPPvgLMqHtIcgH48Jz
 lRqKiCsrY8lI7uID4gwU8B7aYNGGPH8FV14OQdcSEQpDHBwpjcEki27uBbTOhiUSqKqE
 p66VaRKSR9EcU2C+Bdb9bsJHBjbfdqksmGIZqPt5GmGl9gVczZp0dSKhxcsY/+RLxAaN
 PClQo1ZKY3SYGVwx5qBUmQMlhqLu/hWX1wzgWFypPHi2hVKdwr71D6h9WZ5ooN8GPhdF
 ETt3A+a+UvrE9XsZWa/2R8eBh0X3bAKOHds+dk1OTV6ptzf7dStSn/BYdvhbepY7Ubjh
 zD1w==
X-Forwarded-Encrypted: i=1;
 AL+hErHeEhS/vFPqkF2/myyTEWaC2sGalLT8HTHF8nC7XJMNF7VbrUQQRMuGKsHbhtWb3mEZBKiCh5XtIA==@nongnu.org
X-Gm-Message-State: AB4q+uFw5588h6bKszAwEv/53v6pxcykDoS0Qrgdzk1BQ4U19DaQL8et
 qtU+j+evgPVdbSiGDvxu1hUYweKQKDWCgPJ9+GClCOB/SRsKq5MYZcu3yrE+Hl/mpMqHUoJcXan
 MODYwv/LyuqbIFKwOX9PCqWif990HZeAda6K62IQZFjsVTACWKL0wZlo=
X-Gm-Gg: AZFdTZc2FA9yXf7dOh6sHw3c1/mbTXTUuqR7WjNVM0Pxg4PQdEy5QyOPqaIoinC8hRV
 N333RateUG3X3q5amIYuRkqIbqWY68mP3ANkAqY0YoAWekTTujEXwrRzf8iNrD9iGjsR97CVptx
 HrNgNqqnWLzN8OyoipZiBspUJq8H8tM0Yb1vdXFLpoMX1ZfvC96pH1oxxYgHj/eZ65+gCCahjLT
 5L2ODChKhPTLmDQQ0oniS9JSVytt16E0YZ57nerk5bKn8RzzbJxII5PbXkd8kPCq9270YfXzMom
 M/CiwcRGU+51HMJKpMTWYwUlD2xobKJqLzOJX4crpu2WltJTMAv+cGHiaH4NbBcp6qg3iEhQPso
 irhQNIa3cmrxbNSneMsA4/I/4UriX1Bgmh1f0t4EPWKilzu0BeseJf7xr9f56XIIunVFX98rmC6
 8vJsAafPLjoeq7gbSTKhpIjzTzYYeGO2Buf4Zm4TqL3pWphHVkn3z2xGGuwsh5hTI=
X-Received: by 2002:a05:690e:1508:b0:67d:a47a:599d with SMTP id
 956f58d0204a3-681da788262mr970472d50.27.1797767567571; Sun, 20 Dec 2026
 03:52:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207173529.4422-1-root@wjsota.com>
 <8fe58366-df69-44d4-8c3c-d7b6b89e8716@tls.msk.ru>
In-Reply-To: <8fe58366-df69-44d4-8c3c-d7b6b89e8716@tls.msk.ru>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Sun, 20 Dec 2026 11:52:36 +0000
X-Gm-Features: Aa3M54ohOZjBIoD5PKqGVOZ6GbX7m9-kQnWNbhRBAWAY8f_n_GoDPaaDAVc6OEM
Message-ID: <CAFEAcA945n6rZ0m_E_mZODXx_X0X4wKoK-pcSWD_TKSR=yB+4Q@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Make FMAXP,
 FMINP UNDEF when SVE2 is not implemented
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Solomon Tan <root@wjsota.com>, qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 QEMU Stable <qemu-stable@nongnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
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

On Sat, 19 Dec 2026 at 21:37, Michael Tokarev <mjt@tls.msk.ru> wrote:
>
> On 12/7/26 20:35, Solomon Tan wrote:
> > According to the Arm A-profile A64 Instruction Set Architecture,
> > the SVE2 FMAXP and FMINP instructions should be decoded as UNDEF if
> > neither FEAT_SVE2 nor FEAT_SME is implemented.
> >
> > The feature test for these two became aa64_sme_or_sve when
> > DO_ZPZZ_AH_FP was removed. FADDP, FMAXNMP and FMINNMP next to them
> > still use aa64_sme_or_sve2.
> >
> > Fixes: cc80ed3524824 ("target/arm: Remove DO_ZPZZ_AH_FP from translate-sme.c")
> > Signed-off-by: Solomon Tan <root@wjsota.com>
> > ---
> >   target/arm/tcg/translate-sve.c | 4 ++--
> >   1 file changed, 2 insertions(+), 2 deletions(-)
>
> Should this be picked up for stable 11.2.x perhaps?
>
> Doing it now, please let me know if I should not.

Yes, it should -- sorry, I forgot to add the stable tag when
queueing this one.

-- PMM

