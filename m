Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E438606A32F
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 22:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CgroWzvp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xegfW-00048p-QC; Fri, 18 Dec 2026 17:43:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xegfV-00047w-3z
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 17:43:17 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xegfS-0000zc-BA
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 17:43:16 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1202047f8f.2
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 14:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797633792; x=1798238592; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=z6i05au7LmBEtnfEPSAK/3RvTeBOJylq5FiT7SMHPjE=;
 b=CgroWzvp8l6/yW0NOAm3/7dqDue6319n3wUR5bdw00y1hxG4SFpy0bnb7u1QZIYnJ0
 eInfKbgWsamJ8W9XfJVM1iawrjtUDUgx++7I/0SifyaXzLyD6B7vwh2WtB3zXStfCdZo
 Y8QkbBbtSPGsU7SMjfOKVcwdD3heN0xKL0Ko5LSdTyQrNlRXkN9F/U9pdQ5cBe5Oo/8+
 5HpmXEW/XrMPUqNoxDb/1W/tPQ508fXoNoQ6Nv/E0z3V0Qp+NPiUXPbFhtR+uPL5TzWj
 6SVrSm0ovGXpchbPo50tdONgep2GqVdGCFbAChJ0G7Xh3RZ8TWAbDMt2okd63E2SCbwI
 9U3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797633792; x=1798238592;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z6i05au7LmBEtnfEPSAK/3RvTeBOJylq5FiT7SMHPjE=;
 b=s1lNT3eR6dNY3lAfMR/K4TUi0xS3OC1bXzrhSBD2p4z/eY1XU93TTalTYOUBwXx3ZH
 f3O8OzXYiIYF2ilHeYvz17lXUTwls0P7up/Vwt8t9NCgFcMxYlKGFH4aw7IqYlZPZmwa
 x8wvPRmMqn+iL7EKeYFVzKSfcSUOZ7MUJJZvJenYHshQK4iLx5UiXFBCCCRyh95G+7qt
 7ineMeUqjCW2xmxuxXFsbZqn6emfmxjNflNK803tMoEJh9nCoYHX4XfWILuBwpUmVMHV
 8VAA2Im4M6fKVxaivVEC3M366XYtR0msALk/pMdVb16gT/ILXV+ufR8zbUICv8nOeUwH
 C1wA==
X-Forwarded-Encrypted: i=1;
 AL+hErEx5JJuY94PaVdJgR8MRUkZTI3AW0jH0BpN8RSh3gnlq47/Y1BabHDIKe1+QpVEC6gCLw4rfAA1lg==@nongnu.org
X-Gm-Message-State: AB4q+uEkUwilsdDrZmo5LqHIPXbWBtZbGyy5048ViX0bjklu9R3i40y6
 bw2zNRdIPcZWucefVGQH020V4/zbNZ7A0JAWtMIqhIkF4RIBfyYAh2NdZV4XLF+Nm/4=
X-Gm-Gg: AZFdTZcMqkPuB0xzFrkfRuSxSn5DAqUbsswCV+mgP3XMZb+wQUAVSqi0DREtDIR858f
 hihACy1UtZ8Da3xWwExzK9FxXuUAaG2vYDhw9nbMrSHFPeGlolu8OCP5ygzfZh4ft1l7Ta+tsVN
 oH3LeG0q5rHYrB+/SaG8aBb4UZdQDFJ6WyEimK98TTD/Dp8CH9VbppenJoak+Shqda9rspB+5D9
 ssCHnBdjW6/O8IwGG17BqLJE6yE8yJfZVLHSzmuABSR7dN68VsN3qEoBgaLzN0PMOVwRIzuOvyB
 RuLM0pIJoEyd8wGFFeVU0o9u/RHJyHlReVWUuViqkCDGstwPuKayIneYKD/nc1GXYsSMOsTwnDc
 LzgFd3K872Rvxc5kQVo3OTypwZRSzfOKE4iYkfEhs32SW/OCB3+wUQuWmeVg+mjdWZvmEE9vAQA
 v/ITdHBU5p+4eegnqxGvySiEh9Nk1u73X6OAPpyCDr+FhcJTw3gEFAKT2w+s1DsXlD+xDoWoCCS
 rM0hvcUvVnY1jXh9RS1vMl4lFi9D491pW+E2ITOWp6Y/HSYumClnTTPEjQwwPeKXhHjsocxk67n
 lL7E0z+5euB+wtNwBqZuCKRz2C/o2mq9XpYLASjo9zsiTPVM8w==
X-Received: by 2002:a05:6000:26ce:b0:491:fd47:5df3 with SMTP id
 ffacd0b85a97d-4ec1b219a6bmr11833669f8f.7.1797633792311; 
 Fri, 18 Dec 2026 14:43:12 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c573sm22644626f8f.22.2026.12.18.14.43.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 14:43:10 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 6CCD05F7F1;
 Fri, 18 Dec 2026 22:43:09 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Richard Henderson <richard.henderson@linaro.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,  qemu-devel@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>,  Peter Maydell
 <peter.maydell@linaro.org>,  Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>,  David Hildenbrand <david@kernel.org>,  Eric
 Farman <farman@linux.ibm.com>,  LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Bibo Mao <maobibo@loongson.cn>,  Palmer Dabbelt <palmer@dabbelt.com>,
 Cornelia Huck <cohuck@redhat.com>,  Weiwei Li <liwei1518@gmail.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,  Chao Liu
 <chao.liu@processmission.com>,  qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org,  Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>,  qemu-arm@nongnu.org,  Daniel
 Henrique Barboza <daniel.barboza@oss.qualcomm.com>,  Xudong Zhang
 <boxzxd@gmail.com>,  Ole =?utf-8?Q?Andr=C3=A9?= Vadla =?utf-8?Q?Ravn?=
 =?utf-8?Q?=C3=A5s?= <oleavr@frida.re>,  Song Gao
 <17746591750@163.com>,  Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH 5/9] accel/tcg: introduce STORE_GUARD and use in cputlb
In-Reply-To: <3827b0aa-f058-418d-a28c-fe29983acfbb@linaro.org> (Richard
 Henderson's message of "Sat, 19 Dec 2026 08:34:58 +1100")
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261217232203.679653-6-alex.bennee@linaro.org>
 <20261218025650.52198-1-kmehltretter@gmail.com>
 <87cxqy9xg9.fsf@draig.linaro.org>
 <3827b0aa-f058-418d-a28c-fe29983acfbb@linaro.org>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Fri, 18 Dec 2026 22:43:09 +0000
Message-ID: <87h5gap5vm.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42c.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Richard Henderson <richard.henderson@linaro.org> writes:

> On 12/19/26 06:54, Alex Benn=C3=A9e wrote:
>> Karl Mehltretter <kmehltretter@gmail.com> writes:
>>=20
>>> On Thu, 17 Dec 2026 at 23:21, Alex Benn=C3=A9e <alex.bennee@linaro.org>=
 wrote:
>>>> + * Mark the scope of a helper which stores to guest memory, whether v=
ia
>>>> + * cpu_st*, atomics, or through a host address from a probe for
>>>> + * MMU_DATA_STORE. Any code pages invalidated by those stores stay
>>>> + * locked against new translations until the guard goes out of scope,
>>>> + * so a stale TB can't be generated before the stores have landed.
>>>
>>> The guard in this patch can deadlock QEMU because the page lock and
>>> the BQL can be taken in opposite orders:
>>>
>>> - On a vCPU: a store crosses from a RAM page with TBs into MMIO. The
>>>    guard keeps the page lock from the RAM part, then do_st_mmio_leN()
>>>    takes the BQL for the MMIO part.
>>> - On a device: its I/O handler holds the BQL and does DMA into the
>>>    same RAM page. tb_invalidate_phys_range() then waits for the page
>>>    lock.
>> When it gets hard to handle these weird cases we can always use step
>> atomic:
>
> These weird cases do not require atomicity.  Atomicity is only ever
> architecturally guaranteed at the cacheline level, never across pages.
>
> We could perform the stores to the RAM pages first, unlock the page
> locks, then perform the stores to MMIO with the BQL.  There is no race
> here because we never cache TBs that come from MMIO, nor consider them
> for clean/dirty.

I did some experimenting with using WITH_STORE_GUARD () and splitting up
the cross-page accesses but that broke the other tests and I wasn't sure
why. It didn't seem to me the would be triggering cross-page things
anyway.

>
>
> r~

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

