Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7DD606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 16:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IipPgQzk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdVYj-0006q2-RZ; Tue, 15 Dec 2026 11:39:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYV-0006n5-MS
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 11:39:12 -0500
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYU-0007Bf-1w
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 11:39:11 -0500
Received: by mail-dl1-x1232.google.com with SMTP id
 a92af1059eb24-1b5d5df1f13so834156c88.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 08:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797352748; x=1797957548; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=IipPgQzk61xG1j6K2nzeGjE5j1AXz+b2ub8tBEaR4xDzZ+unrfPcvqZCT88DihGgpN
 KconfCtCdCwp7dyfcEIui4UOs88Yk1+CxcmHfAzwoOrAwFqZUD5H2qdFuALyYxUwg8kQ
 Xwrt49wmKycztnu1L6fUqUUQLw6xs1q0u+RTULsayZAEbBCEcqFLRCR+O6beGF+4+FVW
 NgGjhtQyqInPJI6JyPlKftltyvprEfvmvq1TQ0Eit9f2ddrjv93QLTA+f0RmPnZmb3Av
 iatwh1a5Q1eVzA+fiWBQoVUN+vX5rHt63jYbQcHqmXGKwAesb1RvmaJRg6FmfJPe7fTK
 C98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352748; x=1797957548;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=lJqcnNA2juibER9vVx0nX+GU+tcAFOEnkENeXschv4bZdt8e/e6Fw8mn5PEsd4GwT/
 E2CRzdCNsGPXsjWMsig+hdV/01hsl80JuyXR0xvubt27gLqebFk6O0xbfEIq/HQZJz7x
 rAMYckRRCT4rb567lgDEmfHsJeJk02lYIFPTQxkW9s3xdeWtTaCPEBCHiCrXts+6RHi+
 AM0kKZY/rsXFbO10RzxeWhvhe/+WY55JKgYdULH2fUwnQAgT7jw6PLcC3MP/iCPlHQCn
 NNiFQnqfcpypL7/RWj4gXthd4y9Ojjis0cx2QV1RjqVQL0yn0rmNhkdk4eGQMG6ZBn9I
 5nUw==
X-Gm-Message-State: AB4q+uEPes8qOrH4kMZMNCMOe61eNb91Ka4tRMnxAx9hNSkYPBt/4wsP
 tlNLUhk1BxRGfHsGCwkQ/MjwAZ14xnf2WSxzu3Aw6XDe7Spy+P16JVSC
X-Gm-Gg: AZFdTZcavTRhiX7KM0w76yaRYsYqih/Vl4S0CUgdiBXX7my4ZoRrF8GllYH3YcS5xth
 TWjuGvJeoPHhXUWMB+V6v5f2Phq5J0RBKWZ3/yjermNTBlCmutI9RMa9tuauzcg7ltIW6GAo+8t
 WpskWR8tAhbYQxF5q/dfF2sGLj54Wb0/PJdJhP4k0O0I71uBoNOl0r3jGhA5ai8Spxx5J4NzTYw
 TEn1aPkZeaK+93bTO0ZYqQLsaj31+1d5qrkOeQU19AnYs+3nvO/yQxH0oxb7Vnt+Xkz2VXfisIX
 6Ri0SDGSn99TIMeMIUo9RMQuHoQ088TfBscnXN8Fzc4C8AOx030rfeXy/jBSImayjvNZm/E5dD2
 nMk4LsbAzcpJGzYFci8LbYLGisGZmyjhEltPGk90Q0dok4ZJapeJCjnK8rOsd83wczNZ/4BofZ8
 /xLSo1WYHJ6DayZaY3fklO1tEIJW78F5+diYNHpR48R2QFS/mMSo0TGNSNCuFeFVrj0miv4j+0K
 WPBGx4+1AQ9YMI/5Ga4+ZlHygNn9AdfxyfaTET9VcKp2n0KIXzWmkVIRXfNfpMCiOXRKV+jCNcZ
 f3dDxCFZm1EOtUpKknM3qSvq
X-Received: by 2002:a05:701b:4514:20b0:1b5:227:7d1f with SMTP id
 a92af1059eb24-1b85744d239mr57686c88.11.1797352747883; 
 Tue, 15 Dec 2026 08:39:07 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm4772788c88.6.2026.12.15.08.39.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:39:07 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH] hw/intc/arm_gic: scope GICD_ICPENDR0 PPI clearing to
 accessing CPU
Date: Wed, 16 Dec 2026 00:39:06 +0800
Message-ID: <179735274680.3405724.13583109702090750613@gmail.com>
In-Reply-To: <20261203111020.3402018-1-boxzxd@gmail.com>
References: <20261203111020.3402018-1-boxzxd@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1232;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Friendly ping for 12.0 when the freeze lifts -- happy to rebase if needed.

Thanks,
Xudong

