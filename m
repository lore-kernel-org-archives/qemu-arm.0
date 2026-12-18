Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7CC606A32D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 21:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ffAJ+uJm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xefbl-0001I1-UH; Fri, 18 Dec 2026 16:35:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xefbh-0001Bp-J8
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 16:35:17 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xefbe-0007Ke-8u
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 16:35:16 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b955c296b6so1319779a91.1
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 13:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797629711; x=1798234511; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xIcdyoB4jSaIxNkN3f/LeN65fjfiDzsqzS45ONHB/XA=;
 b=ffAJ+uJmkrhpl4G6bm5KQVn4of9J319qVlL4zRYOamMu5ueHHk1wCfwnDgzjWUENHv
 nLlQfEWOzKfxEjj1RohOoQmDCbkgH4YDAO15o6nm+HUsoZIbX88jKEY6cUY8lC6kENXc
 Wxu9cbeLcGAbGZA5SD68jA7WjiM5d0gPfA4rDx7986R8SdCqpYJ5tJhiG+ry68CHC78A
 VfF0Kcjlfl+Af9+kscPXCS7QzP/DXT7n+WL8M0SZuYFj67aiYx1iOSYZtXJq1iL9srBJ
 JHZsM/MovmcnzmGNv8IYdHNojo1F34H6mlxXc5FSEzplfiN4fiEqyXyZ/vT5/cp5hczO
 /ItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629711; x=1798234511;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xIcdyoB4jSaIxNkN3f/LeN65fjfiDzsqzS45ONHB/XA=;
 b=G8uL3hSWc+auK5vvxctXYczsvvg3mtlTOAgu3Jr0rmB/kboJQFlkhVyAfAH/hbYX1T
 TW3xr0UBDvhn1ge51byY6fNOSIIv3C4nNjZhNyEUhlIvFOFCFu0B6SpAN1097FxPphnL
 LPpy73puxBkd1i83/sQMlcys0tVhsiGc7JH3lh2mQw4YuwiPyu/byJIK3wBcyytNDyv7
 PEFSPilx7iI73twhZWhjF4Wenj8SsLd/ealdh7xsKOu/T13vfWq9OGxCIw6p3zuwmOsy
 oyPyooPjMJlZAaDM4SsN6Pl036HmWIkrBunsMbdgXJmRaunrxDEbLiQ7nKlQM3ZBMLXD
 yE+w==
X-Forwarded-Encrypted: i=1;
 AL+hErHlJak1+LX0eHtd+++MUWzkgHY30uqnSMVpn8EUMAMKbKscgVtw523PS0XHEXJv56NsjD6BG4fCpg==@nongnu.org
X-Gm-Message-State: AB4q+uG+SknU1WssJjh6WmAr/sFMZpnWM2nnpv5ci36f00MYyxyN0ekS
 VgKza2NF1J8MQ4DqqNIA7mqN53XIkrzHWLFDblVniIIj5M8WSrgkoot3Y5DN4RZwMks=
X-Gm-Gg: AZFdTZfGQZt6/tntlLqjesLuQ5UoF2SnblLy6LcxpUbsfsflZuL/r4etpWatpeqkAII
 sMoHe/yTYuRCUUtvnJb3hkBzSALCdF0hw55DrxELQZAYhR2cQQmL8VAXUmYWuex7gYyFtB9wv7v
 F8tgGZK7CzFnK9QJp7ITVHjt0tr0oWeNQd6CPFKImfN4feJlv/bDY+LrGDU8VdJsAoQnpuOUbGu
 ok5k4ctwydRX0u/RuzxCcCQN5FmfraB9jTgTxmPQxKRIWzvOk1XL9ZXvDLU4zAhXtASjReWVtnp
 yXnT7Dzqaj7WOAq2hC2ftfxOZ3FJLBbWF4qL0b/A4xJqNLEA404rQ2IsEPsw79LTpsHuNHvHSpI
 e3wnoFwpTbnByQuT1CB3iuyzq/NUjxewA4CVOTrXKTxzUI2tdP6Ji9mlLSUh1upeo547/kZIKxY
 EKxBAhPA5IsyRaEflGS3Cu05OGLkHvn1GM2SslZGyUzY1ernfOok14FjNapOh1X2nJezoFT3gkq
 aJB3gOxhAH3CxX5VFobsE/EH6dUDZCb3aTth/ksXGQscMPUfr5N+5zQ1TlF4V9TeGRFnIV6HA9S
 hiutymwNecjUeMEzP0MplqZr11ongX4WOzTGZr5EORRriI+BX25oGSzaxNlYVgS4cbvNfap6pHb
 Uqx7OzwJcU5Xq6ycttw==
X-Received: by 2002:a17:90b:4f8d:b0:3b0:9162:948e with SMTP id
 98e67ed59e1d1-3b98f685598mr2766005a91.27.1797629710871; 
 Fri, 18 Dec 2026 13:35:10 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79be2f7dsm11999573b3a.29.2026.12.18.13.35.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 13:35:10 -0800 (PST)
Message-ID: <3827b0aa-f058-418d-a28c-fe29983acfbb@linaro.org>
Date: Sat, 19 Dec 2026 08:34:58 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] accel/tcg: introduce STORE_GUARD and use in cputlb
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Karl Mehltretter <kmehltretter@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 David Hildenbrand <david@kernel.org>, Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>, =?UTF-8?Q?Ole_Andr=C3=A9_Vadla_Ravn=C3=A5s?=
 <oleavr@frida.re>, Song Gao <17746591750@163.com>,
 Alistair Francis <alistair.francis@wdc.com>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261217232203.679653-6-alex.bennee@linaro.org>
 <20261218025650.52198-1-kmehltretter@gmail.com>
 <87cxqy9xg9.fsf@draig.linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <87cxqy9xg9.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1033.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 06:54, Alex Bennée wrote:
> Karl Mehltretter <kmehltretter@gmail.com> writes:
> 
>> On Thu, 17 Dec 2026 at 23:21, Alex Bennée <alex.bennee@linaro.org> wrote:
>>> + * Mark the scope of a helper which stores to guest memory, whether via
>>> + * cpu_st*, atomics, or through a host address from a probe for
>>> + * MMU_DATA_STORE. Any code pages invalidated by those stores stay
>>> + * locked against new translations until the guard goes out of scope,
>>> + * so a stale TB can't be generated before the stores have landed.
>>
>> The guard in this patch can deadlock QEMU because the page lock and
>> the BQL can be taken in opposite orders:
>>
>> - On a vCPU: a store crosses from a RAM page with TBs into MMIO. The
>>    guard keeps the page lock from the RAM part, then do_st_mmio_leN()
>>    takes the BQL for the MMIO part.
>> - On a device: its I/O handler holds the BQL and does DMA into the
>>    same RAM page. tb_invalidate_phys_range() then waits for the page
>>    lock.
> 
> When it gets hard to handle these weird cases we can always use step
> atomic:

These weird cases do not require atomicity.  Atomicity is only ever 
architecturally guaranteed at the cacheline level, never across pages.

We could perform the stores to the RAM pages first, unlock the page 
locks, then perform the stores to MMIO with the BQL.  There is no race 
here because we never cache TBs that come from MMIO, nor consider them 
for clean/dirty.


r~

