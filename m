Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7DB606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 13:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wo0xMivh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY14V-0008No-66; Mon, 30 Nov 2026 08:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY14L-0008Kf-Lp
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 08:05:25 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY14H-0001mq-Fp
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 08:05:20 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67db8985419so12678937d50.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 05:05:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043915; cv=none;
 d=google.com; s=arc-20260327;
 b=OYxt34LUG272VQR6kdcLKXXbz6767OTIXx7DIv+oWI9Ga0Ec3KPmX63dBg9zgd4hR7
 TijHnLopFe6Uw92A5BpvwJKZ+J12Zo/6dkr7XpQXjsujSt7iZgL1uBHxTBDeB0c4ebKf
 WhuLeaDV4kqB2KqbYMFOAmtcxiR2Z6k57vMyzzxIO92bUPOHcldwPUawbygggYCNJ1e5
 MsGvMKCF+l2QZN4K+yS+hUUrsdR1Z3MEqIGZfT7Hz88gEik+JSJLWKQV8bwxpj09zswx
 Gx9uabZ4v6uRSdaiBqEOgkLN1FUwODLH+oELsdfMU+LDkw6XmyCkqGdnXR3lG/bOm8vz
 SoUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eGl62zrKg7YIrEtLTGLFRZ6O5fqISKKzcPtGTyvTACA=;
 fh=8B92YbI60a4yotqrudIzugLuY9l+GXUMLQiKzFMkeZo=;
 b=IfcFL8wUjQEGy19g2qPZmztRmBLJplizbta/0/bsHwnIHX3Yb+LE9koeMQ1C+q2lRW
 TMR0uhOHujWv7+8PZYimgPUhnCT76KUsAzldB6sxwPUZDwJheVfgD1RwhxBlVUJgSIeP
 SzIh/jDqYn6ZLJvFvYoq43McmW1RpIbuKP1BjA7/Ftzaf/SZbRKAgQE0RhMcea9Req9F
 vN1UIP+Lu6E2M4az8P3DImZDzzKdbiwdqZs+JSV9CtxJmTW09UAfvmDWX4DbtP+/F0z8
 65HhGolmc625Rr2JU8ELzxCBX6wxWXw1kNpd9cPTfDiExzXkpRYKUk7a9rsm6F3aQ9ws
 pjWA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796043915; x=1796648715; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eGl62zrKg7YIrEtLTGLFRZ6O5fqISKKzcPtGTyvTACA=;
 b=Wo0xMivhGzpvDfecawJd7ASvfVy6ZlZqsMx0Z5ir0SQZQTjXG+Oa1gp65kOR+8aovF
 Rhm2v//BsIotjAhJfZWDXv1UplDp5xkuxm2uFQFXfNf3UzjTvNdrodECbnh92s6FcmdT
 IoZhOhs+cY0V8Rlgxp2wQPVg0en1jOB7DM2JtKC/MSRFkBPitDoQbc6Zdpann6EwalXo
 p3UdlvYspWdddcMSQjA2toU3C2SEwcGvVy2meMRNLslsVNA/x4b18/4gCfi26amEZDp7
 E4usQNYaLvw9gpy+6Xhizw2bo6fWViKyYweOzpdzXMFkTkaC2U/H03+9M7SuM3P/PsAG
 VSGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796043915; x=1796648715;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eGl62zrKg7YIrEtLTGLFRZ6O5fqISKKzcPtGTyvTACA=;
 b=0dVX4tsH8KprNxsya5Fpj0RP9mjpiUR4yrE3rYRZEkjoyJ3f/QEme1ieOIclC7aZfu
 nHLIeDMIELi1Rr40kZH4+pefFRVbP2GSbWBudwYr1gcjHsoMDSnYYdoQ63/YfTlwSHq7
 h1boxLFbfAp0xdfnsWg9oY57Az1GVGYIRP3TITX25Aohepzyuy3nHW9UPGhWB1WQEjDM
 eOdH5N5SzpJp+TT4RoB0aAZeoX8HWA81Lmw0lCmtdqMKqVzW5jfdEy/IplQTfhaS5rvy
 Ph9xzn92VoOA8lnWSJtdZPPEWvBRtzBb496uE9mDsNWWMcc9i4FkhcHJBVa68crkDPB4
 5IoQ==
X-Gm-Message-State: APuU4Z8hk+26k5RSN5XLaEqqqkUV5gnFQQ6Rdy+/Al5hFstDFFOSKvCB
 9LecRR1y/lr9Mv4rv+dRf5FEEVOl6vZUkayijrrefylqwSptJ5lb3aHtRMBH095yfivH5YfB5Jh
 9IQ8z9IJE9m5j16J1nHYomwu738kxp//DWIoCIkfIGQ==
X-Gm-Gg: AZFdTZeScp2f3nxzXr6PClXDMBJIz3Mg3eVkWRJJTsz/V+0O0TIyOmSJqMFAhpbL0zU
 EhcFEr/ZY9FufZa9suOOLBK+y4hNe7YIfYl/pLNPNIBD2Yt8vnarnLUKVVU+Gf8NjmQt6jY60Fh
 I2zm+0r++PcAAxksYy5FMPft4ZdruRz5xCG9DCO3gh4tbwOYRSDsczAwxCDMH8ukdxGUeFvlx79
 0k0c01PAhGgggEsuzIyl1H+gI4O1ckFsrAY9nlU4aiDbVXKBoUhvJEj602LHWCdYEoFyt4ulJfp
 P97FSSFHYD+0fn5HdGOovDwP6yh8VzFWwOGAClkddTq/RuefVzMiQ0OMNjJfllPSt3lEQ0a4U+1
 zZj0McZ42AHbinZ8nWnZb3X7zYhe5NT/2e9D80o6A4qPine9a5dwdn7xPhTN9yEbjyn6bTv1GAv
 nks33mVYC6XR3h2RR+oAipHF9nFWup+mgzSzp51+yA+7E=
X-Received: by 2002:a05:690e:4842:b0:67a:2a79:deb3 with SMTP id
 956f58d0204a3-67df44dca0cmr9863986d50.90.1796043914365; Mon, 30 Nov 2026
 05:05:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179598212256.40590.12329204514708436028@burd.me>
In-Reply-To: <179598212256.40590.12329204514708436028@burd.me>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 13:05:02 +0000
X-Gm-Features: Aa3M54rdEAwPaXN04rbDfWtIAf6lIufaYJ6WnSIu86TUOBRWl-uRQWqILtE67MY
Message-ID: <CAFEAcA_JOFf6_O6=w1DJOw_JCHSogzX0mhQKbnJFnV75Ziv1CQ@mail.gmail.com>
Subject: Re: [PATCH] hw/arm/boot: add NUMA memory nodes to the DTB in
 ascending order
To: Greg Burd <greg@burd.me>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb131.google.com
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

On Mon, 30 Nov 2026 at 12:26, Greg Burd <greg@burd.me> wrote:
>
> arm_load_dtb() adds one /memory@<base> node per non-empty NUMA node,
> in ascending address order, through fdt_add_memory_node() and
> qemu_fdt_add_subnode().  libfdt's fdt_add_subnode() places each new
> subnode right after its parent's properties, i.e., ahead of the subnodes
> already there, so the finished device tree lists the memory nodes
> highest address first.  For example, with two 1 GB nodes on virt:
>
>     memory@80000000 { numa-node-id = <0x01>; ... };
>     memory@40000000 { numa-node-id = <0x00>; ... };
>
> The devicetree specification does not require any order, and Linux
> reads every memory node whatever the order.  A guest that takes the
> first memory node as the RAM that holds its image does depend on it,
> though: the OSv unikernel looks up "/memory", gets memory@80000000
> while it was loaded at 0x40000000, and hangs at boot whenever -numa
> splits RAM into two or more nodes.  Without -numa there is a single
> memory node and nothing changes.

How do we know that changing this isn't going to break something
else that relies on what we currently do?

If the spec doesn't mandate ordering here then the obvious
place to fix this would seem to be in the guest software that
is incorrectly assuming ordering.

thanks
-- PMM

