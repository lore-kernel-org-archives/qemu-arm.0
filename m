Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3309C606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 15:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VwUaj50y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ99u-0002fq-RY; Thu, 03 Dec 2026 10:55:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZ99a-0002XY-Hy
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:55:30 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZ99Y-0000QY-MA
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:55:26 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so13845ad.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 07:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796313323; x=1796918123; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LeDeJdwdKIXrZEpGT2T9IWCiFhHvlXgopBnukw73DmE=;
 b=VwUaj50yTLSX4k00jE6zj0CCrH2e8qFr4gsHGwj2JiiywScJBOCWZF35DwPlazUme9
 PUPvGshf7qWbW1kakGxOeWUKv6e8zZmMbMREM9WqkSDPRL6+mssat23D/Q6KeTZvyYQP
 2OF/q8XeyOByZwbsr8rxjs0qijvqEGmuYGQvxnOo6czdbzMfnpeDbl9Dm7SzxGe3yp8+
 JFKtp/vT6COZ1DCdTitjGOfwJMOF0oFQxVNr8xjITD/yOuQAO/oIABPBDpICgtGptCzZ
 DcYq6ckMc346x8XW9q+xKgJHsdCdoHNneIk9HUowM4IByGjOsAeI9SyNPXASi+AfvGGW
 cSDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313323; x=1796918123;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LeDeJdwdKIXrZEpGT2T9IWCiFhHvlXgopBnukw73DmE=;
 b=yV8uMGsOeoJRsDL4P0SEbL8c4QRzreak2RIQ+YtVpK7Y0nEpPqvO8cB2ax/TJDUqeM
 8om/SuICX2mKPVHqtpivtO6UU1Tlu9T7VLTI+NHQshnX4yt/PknvsHT7Pfc1wFQB+FRI
 j/qOKTHA1BGnYckTado5LAqEHTdmHHnauNsrab5eLtFWWoS1+fPg8WChZDCrS6itmzll
 ytCmWooBWhdIJgN6yZyhDGW2HZ6nW7CzNc5Nhj7pgwItnamxbq50Zgf8sR8BVF0gjeX4
 7OKOlHTkFasWw27KUqHeApHd4N1cJNv9wglQZXIPdwCbWUZVXrlIv7xho6vo+3BrSrpC
 rR7A==
X-Forwarded-Encrypted: i=1;
 AL+hErGhrvz/qPFzTdWbbswqJ6gIJgcyEDZcKr6fmKjK/nKrrBy5yX3u8lKeLakkDhUQYUJE6WQG5KxbSA==@nongnu.org
X-Gm-Message-State: APuU4Z/t3ytggVkSlHtxuObpLycCTpaWj2WdBP6WxHnFivvyzznIKnjq
 eTlGujTZRSyB549FflKLAh5AvKW4gO1EFRyWRJfmD6bzDULiCzVrdlRDw2MSnZkkfmY=
X-Gm-Gg: AZFdTZeQnoDVnU40YrkTgGiEZ15rj9UsynqDclyT8RYwvRp542vSaFvxQwvkQwAP7co
 lRphver9DYo7QTA3p674bNfSsFxjSRfvyhmniyBpKiRwk3EiFrAnKTHRfGPpiFjD02AGEAL8K7X
 HmNZg7P19AnNo/7knfmy0S+BhpyxPlyWEJvketg9nTc/Cyn9uD+fmVIVtQhZsOw0m88ZG32R6uw
 SH7O9LaIO3IGPmSeUlp3zI5viCAT5fbDGp6KWOXR3udfDAQbwsw/QyIYd+VJ/CYJ58vanxCh95N
 ypi4aGOIYPFIO7a9igQ20sh/JQGCYvBKoAsx0HX29NQeikb7yBX00hDXl/0NJxG5ixqNzcCRupQ
 ZvA8EUoRW1S1NqDZptwzYGKcbSybkGVqKCqI5bu4s+J9YuYKXNXJEzp1mpctBMIyBRvp7Mr8xuX
 1VVntis3CP/0bRoRwHw3q1obMsHbTDHvOtTy/fEbwy/dsLKBnm/7061DdRLOcGZ+WdNnyf/Yb6Z
 PI3c1PsFAgSEovr/vAnuHEuAs1T32+QEJp/4otOWEfmZVVC/7hh3FoXdFPdIf8olZWancaRw1Mb
 jFwCZN52yogEIUPSZnCQiUVeRPw9x2QnpVvH3o4f0LJrzR7Qndd1N9158KMZIaa0ZO2Bxg==
X-Received: by 2002:a17:903:32cc:b0:2e9:4175:3079 with SMTP id
 d9443c01a7336-2f03f1cf4b6mr504857315ad.21.1796313322715; 
 Thu, 03 Dec 2026 07:55:22 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0b5647b94sm173235975ad.14.2026.12.03.07.55.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 07:55:22 -0800 (PST)
Message-ID: <da4b3b1a-a696-4767-81ef-cb40b06b155e@linaro.org>
Date: Thu, 3 Dec 2026 07:55:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/arm: Implement FEAT_HAFT
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org
References: <20261203-feat_haft-v2-1-dca67710a28e@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261203-feat_haft-v2-1-dca67710a28e@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x630.google.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 01:14, Manos Pitsidianakis wrote:
> We already have hardware access flag management[0] so it's just a matter of
> get_phys_addr_lpae() setting the access flag bit in the table descriptor
> if necessary.
> 
> [0]: added with FEAT_HAFDBS support in
>    <20221024051851.3074715-1-richard.henderson@linaro.org>
> 
> Signed-off-by: Manos Pitsidianakis<manos.pitsidianakis@linaro.org>
> ---
> Changes in v2:
> - Correct TCR2_EL2 case (thanks rth for pointing it out)
> - Link to v1:https://lore.kernel.org/qemu-devel/20261202-feat_haft-v1-1- 
> eda8a1a90816@linaro.org
> 
> To:qemu-devel@nongnu.org
> Cc: Peter Maydell<peter.maydell@linaro.org>
> Cc: Pierrick Bouvier<pierrick.bouvier@oss.qualcomm.com>
> Cc:qemu-arm@nongnu.org
> ---
>   docs/system/arm/emulation.rst |  1 +
>   target/arm/cpu-features.h     |  5 +++++
>   target/arm/helper.c           | 10 +++++++++-
>   target/arm/internals.h        |  2 ++
>   target/arm/ptw.c              | 17 +++++++++++++++++
>   target/arm/tcg/cpu64.c        |  2 +-
>   6 files changed, 35 insertions(+), 2 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

