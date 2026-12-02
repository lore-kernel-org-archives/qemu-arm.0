Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C01606A6A7
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 18:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K9T44zGW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYpIL-00033X-Ks; Wed, 02 Dec 2026 13:43:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYpIK-000337-Kf
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 13:43:08 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYpII-00008u-6V
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 13:43:08 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f04244c3d0so102858435ad.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 10:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796236984; x=1796841784; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NpJQxdS9UGsdPf60jyaP3j//GN8CNVPTPrY7uZpX5Ww=;
 b=K9T44zGW+pFCUxt1B9IICPoX9MGlYWHR2aBPsRn77RSZlBxewOEi0w3kn+zu/vEJri
 ooJnWQrAjhHzJUZHSPTnYYLdyXg8ymzgZ7FsQv4Fo+59V/b4ObDqqa+JEv/AOKQmBekp
 JNfCLNaKC43VlnphpZ/x6jUs18rbQjYhgSCU070ofvL1JbTlQZWK5btbCM95DvpTcbsb
 dSat7qN9Dm+L/hDRVua0sxIP6rdF1sYtQrU9hmGC7PWElAJfjSNB3fOQkuw12OmZBWC/
 AhDYPxFlxMfLJycdVmZ1ToUrw4Qqkvk+NilzTNmF6MaiNiEDy9C5xx/RD3umpqjrSM+i
 SHVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796236984; x=1796841784;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NpJQxdS9UGsdPf60jyaP3j//GN8CNVPTPrY7uZpX5Ww=;
 b=cpn0Fx3Fg2IUUWo3zwZwlufa8T1xpPB4xBU4v92C6z0wOcU+b7o54WUfC8qkweu84N
 W4y85Arj+VQjPgp33oZCM6J0Um20IIRPI5jywkDy/T7q/Z+8BmREneTCaj6G3NGco4Th
 qPWPMS6Wt3NxbyPL7zem+5NpZqZ71eogdKhzbXLYry0s/4LfyXs3chpGNUT0AHVilxya
 V6SIn04iz/9m6urisj7MeZY+cuDF5JS3Z0/MEvL9Xf1Ks7oT0ziCEAOcrjQTAfwI9tCw
 v5zdyD+CvzzSDXSqCwB4zDgCz7v1U9HZtkG8GruV1+mvXEZsrJyuTQbpZ4Vy92zXSjnF
 cXoA==
X-Forwarded-Encrypted: i=1;
 AL+hErHGm8rwafrEpZqwm1GQnCw7/vHKRuLCOKmtbG9dfb+oaZYmfZZ3zWRqGHxztCMgTTI/IkyZyRI1gg==@nongnu.org
X-Gm-Message-State: APuU4Z9sg/TETJE79xXeOaN2l08NsoJauw22M+juLWirRxugJh0kfKaH
 8I+lsyByrfMTlRzFp50HPczW8ddVXxOy5413CIHfW/kIsYUIM1u06ncXztAPdlf6T1o=
X-Gm-Gg: AZFdTZfO7corO5E0T4h+3ws1uusjqE5Ee4Q75mS1OO0g5kU1aJHHoWZCXasxMoq3ycA
 w6F91wMKYtj+PcKxfb9KXy8/USHM5RLVLBrCc8RpUmv5N4eCcIK7GcP14KmiT6jkKx8xAs+Hwv7
 zUtsKOaw0+TaF+jl16dt55qlOC2SDFmYgbuqqrdU9YSkzyEzK21rEfnYT8MTE3TTD3fXQTZrhwa
 4MTvO2NnsVO3oFjrsam2uPk6O71+DhWIrqjggxwdVU+TZ9QT5JjS8C+JP6wKDz4SmYC6K59UMXT
 +rnXWBAlv1QMixhhJGY8mWPZrJqTuz3bkl7ZicP2ChOgvw2+bSjxP1KRYD72cvnKYYy7Qer5cZL
 uySeTU8jzBHRnzb3qIb1vzrVNNhEfsUh+mhYBqN8WmhUU7uwKX9kqkBBgCoZUIJoqcG4OI075qS
 oE0Z4ZNuPs7S9hGkOT8TrRWXlp4QXmicgUlB9rpdrEN1HzBB/aJXwM9shtaXepFmIrVC4gdVxI8
 G9aUPDLVzHPsLXxGmDmJgWKnVdGmzLtCWElxYGrQpo1u1glAK+82OsMZJ3mQ2QDhdP2KS/cfdQg
 65CUy2x2YPhWoMFq3Y0uc41CMeATalxeLaOU8xSa2M3j4JX6GBFFb5mo3XCWvZJpDDRb3w==
X-Received: by 2002:a17:90b:39a7:b0:3b3:9ce9:f747 with SMTP id
 98e67ed59e1d1-3b41c9b2d4fmr41738409a91.19.1796236984283; 
 Wed, 02 Dec 2026 10:43:04 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c78561fesm394563a91.8.2026.12.02.10.43.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 10:43:03 -0800 (PST)
Message-ID: <1baa3074-15b3-4d29-b12e-3affd81e7c4f@linaro.org>
Date: Wed, 2 Dec 2026 10:43:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: Implement FEAT_HAFT
From: Richard Henderson <richard.henderson@linaro.org>
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org
References: <20261202-feat_haft-v1-1-eda8a1a90816@linaro.org>
 <02a6f11c-0913-4bca-ae44-39a9ff6e6395@linaro.org>
Content-Language: en-US
In-Reply-To: <02a6f11c-0913-4bca-ae44-39a9ff6e6395@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x631.google.com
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:26, Richard Henderson wrote:
> +    haft &= ha;
> 
> Or move ha above the whole block.
... or mirror hd and perform the && during assignment into the struct:

     .ha = ha,
     .hd = ha && hd,
+   .haft = ha && haft,


r~

