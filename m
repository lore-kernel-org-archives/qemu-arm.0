Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD34606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmXDG4ON
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNU7-00066d-SH; Tue, 01 Dec 2026 08:01:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNTC-0005at-Uw
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:00:50 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNTB-0002CR-Gx
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:00:30 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67da62357acso1615248d50.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130028; cv=none;
 d=google.com; s=arc-20260327;
 b=qG9XR0k+ZIerqDlYask7ERV65RA9Rov+flevyRtYmRR2hI+K+v+g1Fkr4K8rgtQVE3
 /fP0RC5NOKbQIgmnzFSCSst5OB3ch4SBZz7uQgY5TvTMEQDpJoxfmDk0urHBzfUIicNG
 P+ngSAHZI5vWUeJjCtsazII7hVQtn9OxISEuOlgtnT6Dr01RyFTML+WLiMYzVX8wmhwj
 pg/mh46yjGT05XlFQvApK8BguPVTfz+3ayDqZqpnUEBl6Y9ZnybMtnQ9GUy79t3dV5/P
 cw0o3xhrm3W6CW/1F9Bh993GMraHpxVQmzXjsnKwoN+wAx+g1/0yRAF151JMItk8Tu9J
 msqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=4YQOD+T9qM2zx6NFaeuzt3p3wTxb0NxHoSsUJOiaizs=;
 fh=2BvENdKecApT6dHbHcpk3q1GN6bnJvU4muJYIF2BJm0=;
 b=lcShCTXJPEQmJtzbz4HneEn/w890kr4ak5xQbHL4ZWNw+eVvEWhiSug4SXy+JAJlKm
 a+/AdOatI+mtH8TlejIVq6r1IOEUXF4oesbB4uIxYSlt+4AFZ5PcTD+r1zOeILoIjJ3q
 RKem2s8HZtmIqA3rrobbmG90hjAyroro/4Skflf7Qeeqwzhci+Y1MjPtG1Eq9LOiENSx
 KbJBZjfc5R2aK62xP0I4TLmc23t5SIXd1aQYnaw0EImeCb6BweF0goq0MTEelkNGyCkw
 ZSafgsvpjGkIlFZNEugWEZRqk299xExnIHX3T1DENnIF5DIWUV5ateRFwn/L534MvQ03
 8UtQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130028; x=1796734828; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4YQOD+T9qM2zx6NFaeuzt3p3wTxb0NxHoSsUJOiaizs=;
 b=pmXDG4ONEYPVeEQoqwaC4tOR+qF9UUY5Nes0vqKiMla9zQ8CMCJ2/wO6T5NbTJnWU/
 HLX5DG50JsO5qh1awyGw/ga08YvCSjsnyo0Sfo1zIMfJORQdd4wfofSUMaqnsag01V3I
 EXzdrFIxF73JxS3uMHLFgkjBUkL99EnBTbmnu54V6NRR++fg7NdsqKbRyDy+3SdstCzj
 KanuUyHK3ZHfPJpd2NNmOB5/WFsoTpZfyQnHoLRAYTJXZFJThySjOnMx6rB3MafQrKz5
 pNaDqer0K3ZlJF/galJyNCokrlyNK7uDDVSSnU3CvLLSfIgxBU+O2CYrhT5jI89qAUPV
 8Ccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130028; x=1796734828;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4YQOD+T9qM2zx6NFaeuzt3p3wTxb0NxHoSsUJOiaizs=;
 b=EK0X+ZlrY8OpDSPlw6K62wbXcMeuEa0jOfgzaBvHCbK7aVrRjSknURdyOJFwCQzOpR
 Fn93PDAlLlGMxck8FdnVyPPcdv540r6ZbI1Xe1hy4kBw2xqD9HzI2mdrgFq+qNku42zh
 /GrWXNdqS8EW9LP5buhwb9ixRljJ1M8oG5FnEf0JNutltEdGFbe/q83y6uF0svDoEJQ7
 0dRzU6B9fb+bpT8HMKIJh9xie0myNKoPThGCkT2czM/rVWq+vEsXIK7GSlr5kb7AXJlU
 fmqurI+9fPhhEkHWk1Wkb0PqbsZKDYHCDjP6qWF77m1eYRERQyLTvWFLSZqwQ/aRJvT8
 zzVA==
X-Forwarded-Encrypted: i=1;
 AL+hErFFqAwILEne6VEgSHn0xen0y/lJpQMZQy63QQmTle3PlwkUHp10xU+YY5QlcqXv5f6bw0/69ssxOw==@nongnu.org
X-Gm-Message-State: APuU4Z902xFRtft6A8+TWelCZBcDDc/g/+W6cT0aPtyFXo8726iNu1F3
 4tyekqGYmfaadx4za04geDsnPKuwnd6dG+lA005e5v8leM9WWOU9n4gBW353eNJW5W+7N9OFa/T
 myapbcJXlM1wIWn6dM11p/IWRVNhvmAU=
X-Gm-Gg: AZFdTZcKFSf+Ys6yRBNfLRfrpHyY3IbCugYrDj36QHvsxZToSc1IP0PBH+cYlp/x34C
 +baEym4hk9PPTZmjctib8pUnJmA6rdDsxOz8jAU6yxRpQTlsr3y37AH3zgSvE7E9oOq4S5wZETU
 Uf8O/mC238SaPC4h1EpnGWKUyZkFysCkrZvH/Ayqm4cNuP4qFida5X7DMTzu5zv+98DmCeuydlo
 ORBbTLVJYEArCn8ON+rwiImsIrC2OnQn7/w7Qo34JJoP5mJ7uiy74al+/eYBlgbsj0CMAskEMzi
 bvOWsYPJU3An4fDBje5b0IZaOsCQh+faEyPinj03sV7J2MqO16p2wTzlZofY/3tstQmZtIMg8AO
 0dmMqB6eqaS1eE4DEK7svL6YmC17f+6ybZenKh6UUh74ngIWXiE+xWEAZMwYA0I32aAE=
X-Received: by 2002:a05:690e:a47:b0:67d:b7ed:2703 with SMTP id
 956f58d0204a3-67df44f8873mr17766936d50.94.1796130027907; Tue, 01 Dec 2026
 05:00:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
 <20261130-xlnx-csu-dma-cleanups-v1-2-6a56557f5428@gmail.com>
In-Reply-To: <20261130-xlnx-csu-dma-cleanups-v1-2-6a56557f5428@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:00:15 +0800
X-Gm-Features: Aa3M54ri99IE6dPGX3vTJfi1RlZkTgFhLf_tg5Ak3EUJuzoW4gjzJ0TRXRcgJcs
Message-ID: <CAEUhbmWc2a80zLaOqbYhwqpAEEah+zbqkxtXqvr5ag+bKo65WA@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/dma/xlnx_csu_dma: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 4:31=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace deprecated device_class_set_legacy_reset() with the three-phase
> Resettable interface by setting rc->phases.hold.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/dma/xlnx_csu_dma.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

