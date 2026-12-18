Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569AF606A6B3
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 11:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Op69cBoY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeVmH-0003dz-Qs; Fri, 18 Dec 2026 06:05:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVlr-0003WS-88
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:05:14 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVll-0002zZ-5C
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:05:03 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67ea52372f7so491160d50.1
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 03:05:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591900; cv=none;
 d=google.com; s=arc-20260327;
 b=j7r2tikFA/sxNh7M0jSnvOwZ3OvYhQYBPjE9essn3yUmFl5I5IaVPYknESxbCVpZUo
 skSc1nmHsXZpEcFnEN+YHFaoTsHTEQd/2uxOCHY9HIGSoVA9jn6m2AIO+RcbDPRHboGR
 OO8Tr9aOcdbgn5Dh8uU2pAwwQk3paCU4cYlNfrNj/hGl6PWY9kngxxmTe6gcZAxK0u1n
 ZHd6TedK6U+aNsizJgT8bi1WVqYULw5uzdiY4yxfutw2+DC/fmb/X2SYMp2b8Eq1BLrd
 4i+yukilsz8bW8i7Xf1A2u9XGCZmn0iaUEds6uP2YWI1qFTEjCF9SfsEGjwD45SdyeSE
 CqAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Xt8C2Vn7qT05xzuReiaVz+UoXfz9nQBOdRAxZE6n8TM=;
 fh=7QbUvo9pMFQ722FxWtZ0OYwOOTLu1BeHMNqYbxAxiew=;
 b=TASZIy6V3a2DBnXS+21uNfRUpW3Q4aM3jo9e0SfCPlFJEWVm2XrIra+Sc+ySQYkalZ
 bkPzHYj/8xJ2g23v01hBXtkjkDVgfaNgREkc/kNoKw2wyb6bBa/y3JNN69RmIkRnoq+4
 pGAEgxEzPF/aG7XdG3kkj69GBDTtZlJq0qdefstNVQdGWa5GFk4UfbeaQuB+FhzGDSb7
 dfuSwRZb0ILSPtF5auNN7VwQrWseH3KL1jjk70xOl2RXMWdnj002FtxQ8gsUDigzUJSU
 6fKJHOqBdej4AdlZ5k1fQD03e+uoj/cOfJThwKMS45qTKlSq0FpH/XDCZZRZv/xn/8qo
 X8Wg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797591900; x=1798196700; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Xt8C2Vn7qT05xzuReiaVz+UoXfz9nQBOdRAxZE6n8TM=;
 b=Op69cBoYtuHqbcUHZ41huUh8KPArADk9R0g89GVMrzz3dMU1Zy2BNxJOIokq506KSs
 WBfyjQ1EQbeuVv8RuBb5EeWb3ZbjavnYtmXqvrIvwbnY0mvuL/eTUy+9VMfakRUcp/Rh
 wiLG+jGpdxsXH5f4ch3RWA3eDU3H6hwrZQTBpakIVWsO29nsiVl9Lzp01FglwyWGHVI0
 tI7ZtEcM+5MEmQhOOi+6Xq2zhmpUFWfMpYG3vFPTqSOPGzlgME+8TOvP6GJkTCnpVpql
 24v9LuK/rdD1T4vfAPv0tfcUjDN4V7LCCJppGq7sr+zVvFV8wwHYyOAH1ctQejJoXhXh
 1FKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797591900; x=1798196700;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Xt8C2Vn7qT05xzuReiaVz+UoXfz9nQBOdRAxZE6n8TM=;
 b=pusQ2LW4sFUIRZWZ3kllrSthQI7adGOPiZ3BuFoZiz3qvaupy7k09vixvWvoCWiLBu
 fx/5wvgGcrBwXYzOEtvozaN3Zz7wXnaJyqJEDgVCv67G5DfZdXuYSCBrYShhl7GhPQC+
 81f4utdf8hWg5tcRqX2YkcMQ5x5WsofkQoV+zfvHEu/rYte0d5w/LMS//kZkcP9HTMPy
 7gb8WwbwrmP19uQUojy+C/waSKj5vi9HG7Jy6/CnEKuODo/XGVk11RY7nVo/xHTcScLq
 AHAsTh4wx2/GN3rW2ztwXDmzcFughVjuFS771f/3q7+uxv9mOddEp4wc56hu09Q8E2u4
 5Ccg==
X-Forwarded-Encrypted: i=1;
 AL+hErFCgaPcc+UMkCN5YtlkEeD/J59no1G6mjUg5qHldVq0kPGT4jm+vdDuZ3SYyQMRocw9mzqZGGfwpA==@nongnu.org
X-Gm-Message-State: AB4q+uFIIqpOqwpk8bmgiRASKmY8TIw8autaN7ezAvNz00pGF50Wp4p3
 xGUmdZ3ebaZ7HjO8bSkanvOZsJtfDfqA+K1Q99OVRo3OSu+GlaIPHPRDcKfH23gy5aqg+dH+1cP
 JKT9Bt5anRLvZv8wg/46oKEQ3JVM2dkYrZowdXgPXPw==
X-Gm-Gg: AZFdTZf+qz76yAnCc5ZsnLbyhpb/zfUrUJK2M/8BXRQiB8gsHQUXlpgcAfwGcMzkTbu
 lZ4nwYV2ME1xNCTzYwt0Hmi9BGSYNb4pisvDxmNbds2iqVezHnpzmvi9rWS5c5ZiBcyDMztb3Zy
 XJ9dQj/mwK0HEFrcXJhGvpcYVFo4zJY/r9c1ePhqZos63vga3Am/a9StRLU8+FmpqoMPWMksRRS
 ne56jYwC01GXemJKZc45HwI8z1qtxWroo0iiKECFfnMKszHGscbrezKIQsiEOwUPpZs0OTVGt/V
 5bS+TW/l0LbBt3je8HQB6C2e+GQHQP1Y9WqK8hPfklrmjlGLvWAX7zS5xeHwHbrWRVsb48ZxQEG
 oC9WXEssyZ7RM2EoSEKr/NLo/stdEkAFeqtraQ/MBWm8Y4kv9EgNNFHQs7HnsZV9NbnswKHf4X2
 +u3FlhFgxJOB/0zL8fdddWghJ9E6yncrzOZ6iefz3UvA==
X-Received: by 2002:a05:690e:488d:10b0:680:73d8:5885 with SMTP id
 956f58d0204a3-680bd4b1934mr1469819d50.11.1797591899675; Fri, 18 Dec 2026
 03:04:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118135631.3563037-1-rdondi@axiado.com>
 <BY3PR18MB461002AF05C1E42E741C0AF3B55F2@BY3PR18MB4610.namprd18.prod.outlook.com>
In-Reply-To: <BY3PR18MB461002AF05C1E42E741C0AF3B55F2@BY3PR18MB4610.namprd18.prod.outlook.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:04:48 +0000
X-Gm-Features: Aa3M54qkRkSFHhoAWYfiZSPEbvUCFMz9wDg98HpoH1_5x4HMcrBKA97pSQ_OOf4
Message-ID: <CAFEAcA9Y4Eo7tajoOaC=1XEf3uP3MOiXoKUW54XKbT5Z5uQS1w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] hw/net: Add Axiado HCP network model for SOC
To: Ratan Lal Dondi <rdondi@axiado.com>
Cc: "jasowangio@gmail.com" <jasowangio@gmail.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>, 
 Kuan-Jui Chiu <kchiu@axiado.com>, "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>, 
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12c.google.com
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

On Tue, 15 Dec 2026 at 07:30, Ratan Lal Dondi <rdondi@axiado.com> wrote:
>
> Hi Jason, Peter,
> Gentle ping on this v2 series.
> Could you please take a look when you have a time?
>

I do not at this time have enough bandwidth to review any
patches in the "add new Arm board or new device to an Arm
board" category. Where patches are reviewed by some other
established QEMU developer I can merge them via target-arm.

-- PMM

