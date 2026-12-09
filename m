Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE434606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 12:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F6MfJ1SV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbGUO-0002ee-WE; Wed, 09 Dec 2026 07:09:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGUK-0002e8-S6
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 07:09:36 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGUJ-0003Ao-Cc
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 07:09:36 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so10772837b3.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 04:09:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818174; cv=none;
 d=google.com; s=arc-20260327;
 b=m+nklEEuvnun/R5WJjdoUHnSWjoa64uBTBa5julNIS5EpZtFD57IewwVhmOYVvSDe0
 UL9YIJ1OByKHKYJrGUdABO5qyeXKHfWJGDOXDSSVKWtq5J3y5y5LUn6OKJ4qlWKSP4+/
 2lSSDkAMl/JPkYa22SQtXdatxrOvx8ZZk+/OGFWNlQmBNdfLwe/bG7aqXlhBHDvi1Y5E
 X5Igdc7fdeCrR6cpgBBRZEWSal6dqUnyryjDFWf9vo/ZzCjy8kmROKT1wH0a+uLpHflJ
 nDqCJ8LsHHNvaJ285mz1qUBFq91bTU6LLkhf6ETqIVmK71iScR8wFGBdiGGq833kGRIa
 SQ2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=rHacSGHOeUlm0EjA6cHPdN2W0KvTmKGQ0VeA9eIlWJE=;
 fh=buCXDvtbrzFDZMRDNM1xAgilat3iDq8FBMxKSWO+Z9I=;
 b=T3rU0fPJatL7IoVs2QrOHS9VpUKNu/I/8+qj4cSVoJ66eciNSDWlbC0Ev5I74t2j2W
 CvZ2GKZk4IYDQ/OogrmMdrS+p1aUziWEK+tLrraK5GT9t9mTndraulXjO9Q37nczfMLU
 kyFPaMiaMlalVhZvwfXu7eNInS7gN9CjrbZOnQ0OELHrbrOzBdf0nV833bKfs8xc3hNW
 6N9fOM8gvso0oET0gCKJcoOLATPzu/jYd5RvcwMcfCrUGj4k95y+2lFjT6DRa7eoVd7J
 Mscc6hEI5JF2l7udDFPggLphnRmMqMwrakSKGR9ZUijStawkT/p8KQjwEPlrlwYGDvMF
 30yg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796818174; x=1797422974; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rHacSGHOeUlm0EjA6cHPdN2W0KvTmKGQ0VeA9eIlWJE=;
 b=F6MfJ1SVQlR9BQqT+e1xN5NoDiQUh9U27tcsmRfCclVUEr00TVx+JMK/8tQYn93yTr
 iTcJQ4cem5s5jWG6fdtetAYHH9Uo1+4ALCbz1jomvDKbKGRQ+L3+hbSqyqhZRj98eZcR
 Q9+zb51PJgTte5D0P0ksDiSjm3swOTa8jS4I2XGy4Qt524/R2xd0mmWYKaRimlgG4OGL
 NgpJy0E1ejePegr4eG4JSHh7ZK2Q0v9eYUuulik3/C8nziPgMDazN0BycuzrhRZIm4Hy
 TAge2KkOqgiRV3U/ZdUxXSBrZDD2fj+sBPeUTLhG4NzNlfC+Rp/SzJZWUjYWOq33h53G
 jLOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818174; x=1797422974;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rHacSGHOeUlm0EjA6cHPdN2W0KvTmKGQ0VeA9eIlWJE=;
 b=xVKNUTMohDU5eoOYeyM52eDJpNiSE0YE/daFuHEISJJnJ+z04vipYJJ57qrJfcBhp2
 MJYi1y8AO/mr26O4RY/qjudi6WVOz6WNNEsuVrKBWt6j4i5Jzp4HmfzbJGacfgCFypTW
 +FYrkJXqFp8U0zKL0Zer+E7dp+L12d8cjk3fRjTYoF86myn4TdaRXneZ2aF/dfgpATv0
 oyf9vHJRCcaH9nV+8cb5ZLeu/CE9XXUgmm/6aPhO2i5usTMmfOrk4voKrveFtzF93ZWR
 lzJxHOkcdpyna8cxLlM29oKhS8NS9OtOzMt3XxPbdR2j0JaUCuWUb0jmISPMXFEgVP6J
 CNaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHq4HJhuGaXsCKWn7C1WjScMvA+PVw0rxYXbJszKpXDrAu4JwOCiFygBHEYydodmUwLVT+xNb1Iyg==@nongnu.org
X-Gm-Message-State: APuU4Z8vUKV2GEIKiN/CphJ2ffyQ4oGBuv9fFgPKBnt8/S6hKx2DrS3a
 btrfh+rU8vXGdQDZ4+asZfFeFuqHUbzas+jgveSKCdXe9dX9Sw4bKmYEpW2XuX3ocjPwDYBLw/X
 Npeyp46EFSbu5cXzHooMSW8Vmjlx+aNljJEvNxIJgemvrzf4aDRKmRXM=
X-Gm-Gg: AZFdTZcuGcRCBtkxQOc8+uUsPYODguEtypMNIYPp334dD27mHJ8KCEuKjUFWHu01PR1
 mjVzWcFS61vzPLcwQQ116Lq2pHwJ34POrrIHy96Ey9BDlwxDngyP2jUrxqAueEulV+h7p9TXjWo
 gY6n/PWwYyf3otanfdTOqnmbnu3HJk1RYj6tbAAWWUYGRcHSDoHUlhce6M0yYZ9bg4I4OUXsF5e
 s2jdu7LTNYnx0YV7C04HOTMa44fYosEN6RL3zkUfS0pHf9ZSDOgC50wTx5Dwy80RtT5n77Dpo84
 AppGhJf8ikv7SKcTeGzR+rBkOWzYhjUxmb9qqDqWDaxESxSuBPfzlm7Y9Ybshe6d8u6Bmnt79OF
 FUmgmSn0s2D3ivIELesu/vt1Ue8es2NqJtoh1yCRp6A5EiloktxhKriTp0h0XYU7AYNBnR1OYhr
 VnNw/4D0ztkegugh0syxDV
X-Received: by 2002:a05:690c:e181:20b0:8b3:150b:43e1 with SMTP id
 00721157ae682-8b735a65059mr7187987b3.21.1796818174076; Wed, 09 Dec 2026
 04:09:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209020122.2241871-1-weizhang12138@126.com>
In-Reply-To: <20261209020122.2241871-1-weizhang12138@126.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 9 Dec 2026 12:09:22 +0000
X-Gm-Features: Aa3M54pPyGQJtPVbbCgKJQ88iMerUBAuLI88BXoL2M-v6G-jvSqTSPA_6jSBit0
Message-ID: <CAFEAcA-BHTKQ=ROcUELiPue=pXk0S77e56u9hvcFZX=1XOQsow@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Cancel PMU timer and deassert pmu_interrupt
 on CPU reset
To: Wei Zhang <weizhang12138@126.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112b.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 at 02:01, Wei Zhang <weizhang12138@126.com> wrote:
>
> During a per-CPU warm reset (such as PSCI CPU_OFF followed by CPU_ON),
> arm_cpu_reset_hold() zeroes c9_pmcr, c9_pminten, and c9_pmovsr, but
> leaves cpu->pmu_timer armed and cpu->pmu_interrupt asserted if a PMU
> counter overflow was active prior to reset. Because the GIC
> Redistributor is not reset across a single-PE warm reset, the
> level-sensitive PMU PPI (INTID 23) stays pending after reset with
> PMCR_EL0.E == 0 and PMOVSSET_EL0 == 0.
>
> Introduce arm_pmu_reset() to delete cpu->pmu_timer and update the PMU
> IRQ output under tcg_enabled(), and invoke it from arm_cpu_reset_hold().

You already posted a bunch of patches for these bugs a week ago.
Why repost them? If there's differences, these should be tagged
as "v2" patches with a summary of the differences.

Please read our docs on submitting patches.

-- PMM

