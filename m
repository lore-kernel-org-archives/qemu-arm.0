Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C157E606A321
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 16:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WtbTYFrK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xabeF-0005rO-7R; Mon, 07 Dec 2026 11:33:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabde-0005pG-Aj
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 11:32:34 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabda-0005T4-G6
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 11:32:29 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b4d543b6b6so19729557b3.3
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 08:32:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796661145; cv=none;
 d=google.com; s=arc-20260327;
 b=FhkftYZ75mamUDj4pI5+lQiYacx7FMJ7pLFfs00/1qANhZt6VBsaAIsbnXeblfepN4
 cCJpt0FSV8EqXHuipHNi4upx0NcxAcWt6UwXez4YF0/GDWasD2PdTZeAQ41NfxNWZ22v
 G163f93zdLDmIuGALQYY6auqUqR/FCeg/y/MCU2Qoh7TYYHUB9SYs6Khtb5kzuXIexxu
 krsHRofCCZS4uXuphI/Zjj+tNVvf0Hsbt/rgTfL8MpXH3IvOLyTtJBPFp/U8X0kQS1yU
 YvpMO/WVhSubzHFrO+zrMycppgpRQ2zd6bEG8rnrnGI3LTBW+hN5BsKZj6yphq3O0stE
 zwRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ZVodiqI8L6Mjw7C9R/nDppDYT7tzexWLtnS9GtTv2cU=;
 fh=WWqjMD6BqxCk50ErPVyPwpIgWjOgBnQ5AGBbNFL/0y8=;
 b=dFNRjzyqxeOp2D0zikgDKAWHyHbf8cmVor94Qeg2OP17E/Ixyz7iJkYGDmo4h1cJfD
 4vvc4oKOwSFfHWZyT0nq2A8zzLhue7vC3bVV2OWZP2byPhiw8b3pNkqVsqnhaS7X2Fwd
 yM0yeRTxSdfpfmednM7YLYPTS66J6eq4e09ycV62yfOuj2gWNEmqiBckZvr6JPPrBwzp
 IJMzXQc2sBDINSD6tJFpM45ZgYiKyFY6ew6ENLrOZlD0AiicucTvb6kfUBkuh1CVCV6r
 V/vGi9LnMm2QsZuBc3C5alx5JatAQPUNcX0NISza5fNcpSDk8uWdDMHbDadb8xq2NPQ3
 vYLQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796661145; x=1797265945; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZVodiqI8L6Mjw7C9R/nDppDYT7tzexWLtnS9GtTv2cU=;
 b=WtbTYFrKDa91QK5m4AnQ+FrnRdKWbZvAo4YkhK4OG9KdmG07Sk8FQXyhvH+hbYV1K5
 U79+o8WaEvdfLtiy83x4CxRt9ZADcrYaOorlrrFWuWxK2Ky70N5u7uwBCY+uv3zc/tUf
 UqA30H5E1TZ7CKLvTDEhsEr5P0UesfqDFC5cY1p4mMd2hqUj5PgOIWd6DnroFJE51Nh7
 S9g5Ek9GhOZP0l2k5rlivGMp15V+QlbqTGRzLln88QYnb0t3vt4+wej2wXh+x4KHzcl+
 dW17Icvzldfj+CpbRJOB4LYMacx5SXgOMksLHGgbk/4UrBeZp23nY24LcsV6uGIYvsqz
 FBew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796661145; x=1797265945;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZVodiqI8L6Mjw7C9R/nDppDYT7tzexWLtnS9GtTv2cU=;
 b=GH78jwW9JdHidlU4j3qfGOBYxAyaNArVhnbQQ9b8VUlOn6JuL+jYMn28fosRkFzmjH
 8MbKk6V3/ey/Osj690FVOhRiHhzhHl93LbW0wJdMLFtqRjsms/cn8nflmSXybFJABQAt
 /dwGE1j8ZN8nBKSqs4DO29b4cU7+Q6bVqNgc7+68nawB73VMFkpTV+YLlEQKsuV61A9d
 SP8Or7YoXDCQmRFr1bvtoTAZqcnO+oGvJtl7Cpj9hrt3fiTXA87UMq99+UYVGMtetZUA
 kI1OczQLNvYckriPVtVl81K6oZ/KyyTgDE54Mm7Sxg0p0FuH951V5KDXlwHU+MwE/Owh
 BD7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEb0RXbgYrJnz8RNAjDL3em7jCEV9ZT2xVJklWry7fXFUKIMN+pgQdXPzdhspOkKArHiyRLFqNqRQ==@nongnu.org
X-Gm-Message-State: AB4q+uGvs7IX1sddtImzMjuiVGEtL7H29iTkm/N1ct79l8LY8xpHR0l3
 jaWnOGrtFNqfj7hanHatKw/1Zg4/O3MXbwkQa2yIAZwJfp5IWdnzgriZQvp6rF/QRy1Kj3b2tit
 qD4Xk0rtrPxxOYcn4vFuSgRoU9hRo/XQmO4Ga8yu0NiZA4zi2O6sN
X-Gm-Gg: AZFdTZdXSIqR0XsIfJ8IHZGbuFgUKwXBQd0k/Y9g7dGVH619BkrkyLxj+jlu4e19Ruf
 X9SxxH5azd4BQSRxQcUAswwGFxej4zOexkaSpZWtPSDqHlkzIVc833bp8KGxWwM8Ob04YzvGVix
 dWwNM5qjoM6i12+zTOTBss4WIpvxqC8ccxS51anQoDuWWbwWc8At2I+F1RYueS1lB71DPZbGVAy
 eGOfflAzbwdxIWJ5NNM9nSrkB5nkGoByOP/mcKAWuLoA7PBuEiqmrKoojL4lyqU1eFpVwfntS4H
 VAnhtR94vcFeGbokT0zCmjn+T4ihhfw4W/TaTTHnIZDe/Ix9xtkOg8gqYAfqByjtbM5t3MsaG/J
 4gUrjn6VdZWDabpEw9hjiFCE3/F07TepNPj3NY6LxjDwfaFMOALjVVmeBydZmuGCJgigM+4t+wJ
 m+X9yqn8dCHaOdafYzz7oL
X-Received: by 2002:a05:690c:498d:b0:8b3:7621:f68e with SMTP id
 00721157ae682-8b660d4e405mr40212977b3.68.1796661144862; Mon, 07 Dec 2026
 08:32:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126231631.3392756-1-peterx@redhat.com>
 <20261126231631.3392756-6-peterx@redhat.com>
In-Reply-To: <20261126231631.3392756-6-peterx@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 16:32:13 +0000
X-Gm-Features: Aa3M54qWExH1zwzX7SMBUYZZ4MOw2xOwnrUxPV2i8XbjvMo46GFwbPz_l8bQZB4
Message-ID: <CAFEAcA_MJKuMCA_EqPAO2whMAvvaAUbU4B=sUkS=7hncTUuoAA@mail.gmail.com>
Subject: Re: [PATCH for-12.0 v2 5/9] hw/gpio/zaurus: Move VMSTATE_VALIDATE()
 check into post_load_errp()
To: Peter Xu <peterx@redhat.com>
Cc: qemu-devel@nongnu.org, Juraj Marcin <jmarcin@redhat.com>, 
 Fabiano Rosas <farosas@suse.de>, Gavin Shan <gshan@redhat.com>,
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112f.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 at 23:16, Peter Xu <peterx@redhat.com> wrote:
>
> To pave way for removing VMSTATE_VALIDATE(), remove the use in this file by
> moving it into the post_load_errp().
>
> Cc: Peter Maydell <peter.maydell@linaro.org>
> Cc: qemu-arm@nongnu.org
> Signed-off-by: Peter Xu <peterx@redhat.com>

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

