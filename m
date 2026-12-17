Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595D8606A681
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 11:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qRi92bYn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xe9PK-0002jA-GU; Thu, 17 Dec 2026 06:12:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9PI-0002ib-3i
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 06:12:20 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9P4-0004bA-A4
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 06:12:07 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67dae7d3f7dso491590d50.2
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 03:12:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505925; cv=none;
 d=google.com; s=arc-20260327;
 b=ewihpVCrlbL5id062VOoNP2ZsXO2qFdV+y7PlPrNmV8ffZ775+yj8OzP3ChbDglDgp
 dJJyv2w2nJzQvkrrHSK5TmdxgnVIkJjrxcLg22E8izgt5+enMNzlV7gDTuO4LQ8ots7Y
 N7qHyy1bw9w+6WfhyxQmGJYuGCKMc0WniaOiVzdeO/4rNq7+r27iC6Puc9NEP6l/9UNx
 oVwEd11+mSECQGfA15HT9sbhrxFI5k2w18Rq+BwK5sY2EwHz/v9kC1ghFdIjFKZa86Ck
 1i3hJdnSRQXhKyYprx9JnxudOtPtj4Rn8R22D5wYKkFA9uMjh2Swmsenx9jvhHltXr4b
 4RoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=MV4D9BQxew4tMVzZ25XG9QXbCyCVnU2k/FigkYhy80I=;
 fh=CHNVrsQjfJCQhRqOjT/M+2mMEX8C+qEvcZDNgeqZ82M=;
 b=FIHwdMzGBbBQ1le+84m5WpdBen+34DUMln5mEG55iQlacvmPAGeRLb9duUDXarsGw3
 Aj5NrpJhKRhpUxp+nK6Caq3UuA62iu9L67IdYplDOWIoLC50QI1L7h+1LAU0YEyc2YWj
 itDaKNd1yfJk95LkTJN8nTSMcjo9D6JJhD7HFfe+kgcNQfgE0FWEEoPpOaRmbjS7G1i1
 Kcgi+2XHmAiqFijgnbvGWjMXRlsiYw+PC7HvK5z4oUsP6o7ceH4uhgK8KV08jAo99UFH
 IlLpMDRGPiH3JQNZPLnHEwBAak9qrxIBcGVRpaJtkVRjKL4L0/rlMxZEe3jlFOu2H2Xh
 LMZw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797505925; x=1798110725; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MV4D9BQxew4tMVzZ25XG9QXbCyCVnU2k/FigkYhy80I=;
 b=qRi92bYn5NbyuNOpt1T7Un+pbaG7EKk+S3l4yGcex4dGfvz/4FgXYKg3+oMbhkLPBb
 fBs86NfrYm/FZ9M5PYfiQdkgdxZc37w7V25tUws88emrgaN2wkGkp6Xp4lohw+Vgfhmm
 KSIB+pbcm+up7g62sRrQX+2TPqTiiqFiAyK6twxKyktFQOf1yNLQvi4ASsC9neP9jL2F
 DNM+pHOejDddJunLh74O0yiPPOyN+vprQj7HsIDdtTew0Xo8xw8qV6yl3fumw+vuNybX
 JPo32SDKGJawF3DRjEw5Hm7dyW4OPXZb+uVqs+HVyT2sWpBhtaEYTXC+iVLFg+JgP3zM
 mNgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797505925; x=1798110725;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MV4D9BQxew4tMVzZ25XG9QXbCyCVnU2k/FigkYhy80I=;
 b=CYirVBcMK/8IVinp2z5idmTZzyRcOMY0fZ3RKkxmYJviwJiSWHjDuHLfjRJrPkB5IK
 oAL4A14EgK27SAiHA+9aP+LzdXa0d4Drn/RYVgks6D73YKvzOez5+2jMV30SOgkDCjBw
 guebrWSdzefL5wPP3tIlojtsqKyFv7oitvuGynX8+oNNxifWZfDB12hhLhWq3VTkEgWs
 DsvXJ6RpA8VkdzQAutz2QndvFal46o1fb6/LpmRcrk7xl7DcJKjtyhNtnPHrjXDk+CIA
 U/v4ywCJWaj8UUPgSGexlfy15bOco60q3XXm4nakKz5pJOpJdDK0h0NPV8+wNXtWUu4V
 LBug==
X-Forwarded-Encrypted: i=1;
 AL+hErELQT/U+dImRq/2rsVJ2H07g/2G2yWH+oPJzQhbPblZQelZDEjAuBrZpCacT16scpeNx4NdESdT1A==@nongnu.org
X-Gm-Message-State: AB4q+uFhBJi5Ieqaev7TneRJg6a63P48z6T/RUGJcRNGZpbOLnusJoIK
 nbeEy6naCNcHN1cU77yIwNtJI5S2WlWZo/YbMUz4HHcn5O8YRNm3e1j4BnUoPGotXLJL5CuNI1S
 mZTgKbWjxODQU8hAVjvPo1fiEvPPe5gMHA1U0RRi3rA==
X-Gm-Gg: AZFdTZd15eBBmDsqWeMNKxVpGiwSPEWgcD0b/u7QVhzvSr9afYk3Ru99olfco8axpwM
 3uQAS3pK2nWpDGOp9V+oSwrF5R8Y0oAGdWpTgKJ5CU9cftgbW6cNsUP8K3XCNdC3A9HoBr2KcF0
 W8VMp7fq7kjVoKBdrC+RiBpI+pmfhw59lq3IeughL8apzC/eACm3u83I5skb0e9UhDrXkm3d8YH
 rUMUugtAml/go8YvyaBt8jfdKOCu+q/xCxeo1FpOpD6pgmuwyKqz3jxX0aSowFlkQBHemSj8puj
 0iLYfnIf1TEY/sjaJxBIUBiRzJ8gNkWsbHHONtJmrSlovtkMTfgADi8f5lIOjTGMW2lK8gVrrkz
 11ccd+ZbhyyagGT7Djp51Myh1KTW/Zt3tKlzsFTw04YOk2lgPFFO7oMKx/Cbo/0jVInBbpQ/Jhs
 eT15wZvHEOftwv7zXYEnVcTDWKVizLCJER3wrCOB9rgS9aZzmEXvTdH0903wer5T0L
X-Received: by 2002:a05:690e:444f:b0:67d:e7ca:d7dd with SMTP id
 956f58d0204a3-680bd5ad9efmr334200d50.26.1797505924932; Thu, 17 Dec 2026
 03:12:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207173529.4422-1-root@wjsota.com>
 <cc2df565-ea91-4cb5-a36c-a62a27ba73f9@linaro.org>
In-Reply-To: <cc2df565-ea91-4cb5-a36c-a62a27ba73f9@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 11:11:53 +0000
X-Gm-Features: Aa3M54p2iZsdvNzOzLI7BmitpAbKLxEK9Zu6NZaefXdIxrU2lqsBdRLh12u01Zk
Message-ID: <CAFEAcA-fRjT1aDO+_3OLQSo5GG5R-VZBWqZ2ZmBWcvTfngfs_g@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Make FMAXP,
 FMINP UNDEF when SVE2 is not implemented
To: Richard Henderson <richard.henderson@linaro.org>
Cc: Solomon Tan <root@wjsota.com>, qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb133.google.com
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 at 22:15, Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> On 12/8/26 04:35, Solomon Tan wrote:
> > According to the Arm A-profile A64 Instruction Set Architecture,
> > the SVE2 FMAXP and FMINP instructions should be decoded as UNDEF if
> > neither FEAT_SVE2 nor FEAT_SME is implemented.
> >
> > The feature test for these two became aa64_sme_or_sve when
> > DO_ZPZZ_AH_FP was removed. FADDP, FMAXNMP and FMINNMP next to them
> > still use aa64_sme_or_sve2.
> >
> > Fixes: cc80ed3524824 ("target/arm: Remove DO_ZPZZ_AH_FP from translate-sme.c")
> > Signed-off-by: Solomon Tan<root@wjsota.com>
> > ---
> >   target/arm/tcg/translate-sve.c | 4 ++--
> >   1 file changed, 2 insertions(+), 2 deletions(-)
>
> Oops,
>
> Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
>
> r~



Applied to target-arm.next, thanks.

-- PMM

