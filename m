Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0C8606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 11:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Uyd3pSSl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xe9Mi-00020y-Ka; Thu, 17 Dec 2026 06:09:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9Mh-00020d-FD
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 06:09:39 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe9Me-0002wW-QE
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 06:09:39 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680b0717916so585199d50.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 03:09:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505775; cv=none;
 d=google.com; s=arc-20260327;
 b=sCpsYaHKIZflo1xPTcJ7JMG9BNucuwZpVAX/Yp+W8S7LYGqAIABzm8zFQjriJawAeR
 P4yie34cgGg8KlVcUIKGGLA/luzUVljgDP35QtwWTTj700t67wEvBrx4dAYJ7yGRgVIw
 V5S74T6ecgb4GyQwbfVq3wVW/wqpzTNK1i96g0SlMFgyNCVpJBCpyNSxk7/znkccYhMU
 oy7Rt9uaUEhXMA+SUVmJ21wMNUwlOZiKhssl3r+cXwLlQm55IjDeBM1JZu2vFFhtFK7l
 nD854uxEJoGh5L4162kt0Yzxnx5tXQ/2YPzZELuGtG9IPA/BOOvCnkiNf32LpSFjVSBM
 ZHRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=9e0knput6Kl9lU6t2lGIjb7xDnXbMVjYhNspmsuLtfU=;
 fh=7qqtSHLXgdHq311zkFP4vIeymJeYkL0KWKE2QU6zYA0=;
 b=pReUuuP3Oym8MqemSfY5VS0isHzelWEyCWjUpsaHQsTYmpl5iKmdA8SX9svAYNrfb8
 bSoFhS810lAFXkkeCxhpz5vyvANdM3J0PNDW/r4qrj02Q5224ZEevbekxwop+WWu0PWi
 Zlr8JZhFch+ISLGux+2RKW9gSuddmvqy+mdFdBibNXKg1mOMp4Ob2494nIH9csnr11zb
 srGKJP+ku1QBREZYI5zRk4S7G5qq8UL4yTq7X/FGIkV7PEMIq07otEBYYxxccY98IbqV
 bnJM1TLhNp4FYBRpy61ZVS7rbZD207+K0E9mlfZfmfznUAyKJgMYqDjzjOXnxtyQzM8e
 N2og==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797505775; x=1798110575; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9e0knput6Kl9lU6t2lGIjb7xDnXbMVjYhNspmsuLtfU=;
 b=Uyd3pSSlDyfsv6Dh1Vqpt22ksTKVBzm4J4GmYEiaeIvYMYESf/R6PW3MIGZrPLWtki
 EWjT9WWoRJ9dLKayabZgonWiD+/Xc+8VKdZtjCcsdwDNTHXdNlqdIzMNjaV4tzNSfSQI
 PTl7lIkCn/yYX/wMUWDyfKb5qaQ5VSG/BAMNdHIxDh2qvPyjSi/cYpGyUYOAQwdGMxw9
 GrROPEPd9im6Yo63Dy8dk1gXXbklVLDa/wGGcn4LEY2RplFKuiMQuVrrYoKWecS67xXP
 uKoJ3j1Toe0auPcuGV/YFPX27LI958rundd72a1P6KaBor5JoGSz98HMkAwyGVgXoXtx
 iL6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797505775; x=1798110575;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9e0knput6Kl9lU6t2lGIjb7xDnXbMVjYhNspmsuLtfU=;
 b=jLJaZjcrcfhKjRhjWPQGAqeUFQkKdRjpX9Ciugnz8Dc3rZVuxFCbE2nryBmweDzlAi
 bU6Wt4MFkuEVWNC6rbQb/axfwlWtu6diEn6laTB+2nkc4x/UgrnBfGG+CJggKuQSFFo0
 z7ev5ES2BoTxokL+WqSaA693R54QYXTVx9tWbkTn+eRt1u4dB/zrTlk+kX95WtIyaTbv
 3fmqxa0CS8/TRTY+Nj2UizAMxvxIn3fQoi7z+GRGUX8R2QtNNSJy/P1qTPpGBuwKxsvZ
 JB/Yf9HfhLXtAc0ujSu2lNOmoJ6pIGd+iORufi5oB+H34fjuX97KyiYpTdQgi1bqk79L
 aSJw==
X-Forwarded-Encrypted: i=1;
 AL+hErGkEJncJ1eer7TCpT+PlByWNgA11qRYJqVTUotc6Ra6GFWUrtw9xgNE6QaDgxo5wGsy5Rch7DAUVQ==@nongnu.org
X-Gm-Message-State: AB4q+uGoqKeIBvC6Nuz2IZLfa/CKbW6FDnUffk1qDERQzk7s3Vzu6i5b
 H7IlKZ1NBEkVEtMfUJKFh6Jq8xrh6ciJ/x3cem0jUYmJa2ZJF865dMBynhjnPEMTS5iuxNrLV1V
 LkFEZfEllVUp1pyN+dY0QrN6w0sL3JMfX3oefr7qXUQ==
X-Gm-Gg: AZFdTZdBAZIEeGq8G2zaJBowiT+grQbdFaUD1XYkk8hKLIfq7lXOEseaOU3A0abaH4M
 fEMyjAiu8zxe14eG/HYZ9Iitiw9/2Pl8ZXhLQz6SWQIlaaHdePBEeNVl3hGUWGUGyQXfyxgTmv1
 diXqUvpLxiz2D0Yq9eJOMRj4DPd5FP8uE8pYwcx0Mj0B09XLyW+1DppnvjqUYG97kG5mVaH383n
 4N+Jg8k0Hj0c5qxIyYQ218jhUXby24koJEnKyywHyRQrhmqRSPkW+XClmnD9gMX5TzYY1Xa+AwE
 /9b6NIyvXQI1DfOycp3iv0sEZSGbT5aUMW3Hrm59E17Bt417FGvsJDfynLg19IwXdle/6vol9nI
 5eCmS9eIjrHUcnWLqwO9k7htbtHQkh2TuXXRsjUyqrJmtigeaPg2sV1ggj5MfPIiChMcZhyWGv/
 B3qJAhMXc6uz/gT1fTo1XzupT7RsIn/9pFTLi+IE+2qw==
X-Received: by 2002:a05:690e:23c4:b0:67d:c184:8f8d with SMTP id
 956f58d0204a3-680bd5af271mr345367d50.54.1797505775125; Thu, 17 Dec 2026
 03:09:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209143039.644003-1-khushit.shah@nutanix.com>
In-Reply-To: <20261209143039.644003-1-khushit.shah@nutanix.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 11:09:23 +0000
X-Gm-Features: Aa3M54p3S8R0KjHp9-EP1c1lE2Rc4SXy2V4GK8S0q9pjg0BX0GbNfPyKkbbK5JA
Message-ID: <CAFEAcA_fTHwmeqDXvnrUsMY=0PbUKk9ODOsr9L1NyO1hudT93g@mail.gmail.com>
Subject: Re: [PATCH] qtest/arm-cpu-features: Replace __builtin_clzll with clz64
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 at 14:30, Khushit Shah <khushit.shah@nutanix.com> wrote:
>
> __builtin_clzll(0) is UB, which happens when only a single SVE vector
> length is supported (e.g., vls=1 and max_vq=1). This leads to a test
> failure on GCC 15.2. Fix it by replacing __builtin_clzll() with clz64().
>
> Fixes: 6fa8a37949d9 ("target/arm/cpu64: max cpu: Support sve properties with KVM")
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  tests/qtest/arm-cpu-features.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>



Applied to target-arm.next, thanks.

-- PMM

