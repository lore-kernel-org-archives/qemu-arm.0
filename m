Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC5B606A333
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 22:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YthX1Bkq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xg89B-0002VY-00; Tue, 22 Dec 2026 17:15:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg895-0002TA-ME
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 17:15:47 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg894-00073E-21
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 17:15:47 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8f23e273f34so603492b3a.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 14:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797977744; x=1798582544; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=M2dK5REcEgsemA65DJvktC+l7hz0TqVD/l6dySiz1dY=;
 b=YthX1Bkqr3fPdgd4zVslA4m6p8o0My4BVgvc2pkoAK0qDgxvqAbNUIwwilNE3voMFJ
 CQ18MDwGJFJVjPsrybyaHN3AZlYQoYL/5ec9ViVTNcnFnWlrYtad9sh4cQP2bznif5Li
 /bzhcptyK9FyI5XVubgA/atyCFvIjdAHtFXsPuohZtyYYYTZomnamiWYC4GvenHkgmY/
 9zi2QckuL4n86+J5fnYzyf4nG3Qwb8Y4HBNp4Z2kBzXvJaoC5/6Wl8w/E5gpz0OvJxG0
 GvyYXPXcvzj5gKFUmMzLPc8PAtRzpcqMgxXDeqYfxfHT/epRN7NqzFAHnuPb3ggzXP2D
 UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977744; x=1798582544;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M2dK5REcEgsemA65DJvktC+l7hz0TqVD/l6dySiz1dY=;
 b=eXH+/LnS152padQ4/jLtkrsq0i9MYY9u8iA1Ynh6Y73xuv6Id/ICKdPqOb3HzzYDCd
 qN+BpDL/teUqSMm3RDg5CXYv8JjRmfjzH6PEx1QMisxQ4SnCuBZjaLn51d/TguOkRypW
 OLGYteHqn+tSJe1gfTZv4Y3MtImf3AmDw6s3UwUrNQ85vEUqfi0c20FxxBhI6a/oc+YG
 eeXTgGmRU0N9DxJxoK+05vSh6imDuMqv8R+jhrpoO197z14ovnxq8q4JAClP7aROWa81
 n4vz13RoqJwB9d51HBCg9QX+bQsldCP1Sh/syQvfUTfQ6uSn09Bqt+KSjxuf8qx++A89
 nR4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHEDqUnEDW07P+gXY7jJXQx+yv+Uj/gQPO8JyrRLEddp6dYfInKJcwNjIH+O7efa0FnqgVb3QD/Hw==@nongnu.org
X-Gm-Message-State: AB4q+uFQJcXNYzLeGEOKeaPaWYnh+XmyrZXO8qzxWdiAXoX7TmZYnvHB
 IoCuDIyi2XHg4rEmLpGodxVIhcg6t4p1O8dxediDsjuB802J7ydP8R67gU0HGgSHhGo=
X-Gm-Gg: AZFdTZe94PRvGNAE2YF5sTiCNPYNl/T/JqW+t6Za1TFDBzFt056UU1xZb76QKVuLK4M
 ryHUDu5vTJD5vQLSYuCCt09ofqYxlxDBifrlvHO1Uqo50MDt/CgpcEEFEDgbK0fFleabZsfKBC+
 7jeJ142SuegpFxBBR5hKZCiTdsbqvqWVFdq4+19jAalbdfaR2IGTkkxSJ1XK9fb9IvQV2cGGP/7
 mcHvbpTxDiciFj1fkh/TzOgoy7M/cd+dqSI5p+uXpNeymSM2ShvmQml8iCsJy0rtMKKKNlPa7VK
 EX+8d1oRIJlTG6/kxycBP+q04cSQ9hmm6NKYWiozsQ7oqWS9rsewimrMseJtYDfC3EPOnFTtb+K
 2tH3++w9EfZHqxOZAQmlpsuTWuT4tWqd2BLOQSoBF6MxIFRwzlL0wDY6Rn3/ixi3Pt2Wf4W5c99
 gVFZCitjHsg/JeMMN9Vkb4mqjDVM+QUBiI3v6F2/h0v6OPsoAEnl6+f8uIxq12Er+EV2yGHt0Sd
 OhW/+PdPkI5A5J+KHx9dmfCR/mI75kZEMyl1DkQ5AEazjt6vi/ZOsSDkxba+koLsMHSnIlyYu/C
 nxa7YP3n1B9ZXtgAIRwRVq089GrxL4MFge9B93pRULq9V/zmzCg44/bGBQsENSWBQ+UWnUH14aZ
 wr1lQoCQE5JMmaWU=
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr3277499a91.38.1797977744058; 
 Tue, 22 Dec 2026 14:15:44 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b086e607sm18701990a91.7.2026.12.22.14.15.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 14:15:43 -0800 (PST)
Message-ID: <83dc388b-a1e7-49fc-bd05-bede8a4555a9@linaro.org>
Date: Wed, 23 Dec 2026 09:15:37 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/24] accel/tcg: Widen TranslationBlock::flags to 64 bits
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-s390x@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261126233604.67722-1-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261126233604.67722-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x435.google.com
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

On 11/27/26 10:35, Philippe Mathieu-Daudé wrote:
> Wanting to support another MIPS ISA I realized all the target
> flags are occupied. When that happen we use @cs_base as extra
> jocker, but then I remembered we aren't restricted to 32-bits
> anymore and can convert TranslationBlock::flags to uint64.
> Hence this series. Doing so I noticed RISCV MISA handling
> could be a bit simplified using full cs_base jocker card.
> Notes taken while auditing uses also committed.
> 
> Philippe Mathieu-Daudé (24):
>    target/arm: Widen CPUARMTBFlags::flags to 64 bits
>    accel/tcg: Update stale TranslationBlock::jmp_lock comment
>    accel/tcg: Widen TranslationBlock::flags to 64 bits
>    target/arm: Update TB flags split comment for 64-bit tb->flags
>    target/alpha: Use 64-bit TB flags
>    target/avr: Use 64-bit TB flags
>    target/hexagon: Use 64-bit TB flags
>    target/hppa: Use 64-bit TB flags
>    target/i386: Use 64-bit TB flags
>    target/loongarch: Use 64-bit TB flags
>    target/m68k: Use 64-bit TB flags
>    target/microblaze: Use 64-bit TB flags
>    target/mips: Use 64-bit TB flags
>    target/or1k: Use 64-bit TB flags
>    target/ppc: Use 64-bit TB flags
>    target/riscv: Use 64-bit TB flags
>    target/riscv: Partially revert use of tb->cs_base
>    target/rx: Use 64-bit TB flags
>    target/s390x: Use 64-bit TB flags
>    target/sh4: Use 64-bit TB flags
>    target/sparc: Use 64-bit TB flags
>    target/tricore: Use 64-bit TB flags
>    target/xtensa: Use 64-bit TB flags
>    accel/tcg: Update TranslationBlock::cs_base description

This patch set now has conflicts with master.
Would you refresh please?


r~

