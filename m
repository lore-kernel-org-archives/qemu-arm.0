Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BBC606A32D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 11:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hs3YD7Tp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeVuU-0001QA-HU; Fri, 18 Dec 2026 06:14:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVuS-0001PT-Oi
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:14:00 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVuR-00012g-4H
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:14:00 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-680b9ae988fso1772902d50.2
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 03:13:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592438; cv=none;
 d=google.com; s=arc-20260327;
 b=PCpueCI+rsmzNrL0B/G9XJi9zu55Omf7IN4mBcCQXeUlHkLQM11/4XEJFSHaAC2quU
 NhFDmi/JcplWYDJS7eCf9tp7kldsqlC6rz6v5KAx53FlXOQJuURdNs2/eScJ4Au6zTAu
 2uhznL4FiiTa7A9WgSlivc3Mv3HkGGGyYR+s/AEMjTcM7Ibd1Fv7qNYSugskVi4z5qlU
 iBE1GweJQWwbZzM8Rc/Ixy4buBcNwk8f5ilN2ux9nosB7MSau7V6z9RAXWTSnUJWNIjG
 SsUnqubQM+6bvLHvZyL6b6zrliuxyZjy4Xpaj89BNBNTnZDvcW79NEI62F/SCI7hrONw
 zZzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=8q3jz+weSqyH17FjeEm64VEv5+BwDh/65qKainZzbZo=;
 fh=RNZqWmrwOjDf9szmTfNjaSbB4mr2hrNxKErzW9ULGTo=;
 b=sC5cnWZ7gaU6PHMcbS+bEsrzM2H4VA9X3tN6yNCUYRY8qu3UUfsf6OTtQhcaNqS2Eq
 l+GJS4Lfio9yYadB7lPqJicOlSVy4e203jGCTIO+NOh+ftoTVJBfiSebSd755TqovKPD
 N3vt7ixEyuxfQZB11vHQTbBNPB9Su4JSxLOcpOi/EV3g4XILKaTxVx4Bd1SVwDwcv7lE
 nd478K6aqfh56MLkYVX58ARg+N7k2OGtXPh7IY7j0O7+C4dnqGEWD793+DpiE6mLXzXN
 UhScreUysiLj2GVcBhL/f57bjD8KdjqqY3+3lOrbVgIWq3+M61U0h2XCDVT7nBKgLwNs
 UquQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592438; x=1798197238; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8q3jz+weSqyH17FjeEm64VEv5+BwDh/65qKainZzbZo=;
 b=hs3YD7TpNqRTfaELEMsDZesDWzxO6kGXU9KNXWZBLx7O6N1l0yWW+ImxOzVh08EkaV
 x13r0Kc8I1zuTWVrqTuYQzPzI3V/Ux9pH1p/7PDOyrvfuOyHr/ORwZD6fItAL7fOB0LN
 D47ZE/cAvHBCg/INtsUdkf75VxOsrDikH8fqR5BlrWy/cjceWH/rVFfmR6gGcycaXY3d
 qKjSRSfjk3X7ZPrZ2v6+Qan0obL9TmlwUyxF03pQg3363O+15bFae5u/8Wl/kid8dVk0
 LZ1vSQNfZzTave3PuuF5tyuj905Wl30upNL2BTDOiBA0EDLT8uFKXx0MmWrHuYj+zd6g
 hEKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592438; x=1798197238;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8q3jz+weSqyH17FjeEm64VEv5+BwDh/65qKainZzbZo=;
 b=m19zjA8d130jYLcSaUdNIchN9/k1V41w9t0gfFyl1xo6Ff5kR07iqmzSqpuRw6nCEJ
 2QTMpTu7TfBSNzP7dNXwspLmAZT8f2bap5LLrjM4AESevycQdaD3g5GrCSdwBOaH+5Sr
 8HcLi9MsJDCQYjboy7r0nb6dmFPdcms5vlL5UFbZxYBW7ICUqWOSv6yyAlFY0QP0H/kz
 0Z9QgCk0h2o5znb1WspjjfYzyhaAL0iPd9bwoY54jqpfqSmZAfmKpXAmoyVdqhqEcjGQ
 6pyluQhkmbUgsmIC2BieT5ntly0N0zsfj5Klbl0j7ku60bX8/dZONHs9y4NnFrscTrzY
 shTg==
X-Forwarded-Encrypted: i=1;
 AL+hErFxEebtZ8dfE7VnXOKy2Z7jRbdP1DtVKL9qpBUcEmR2Hd1euwRxo9UU5erm6m1gRic9eIFpNbadWg==@nongnu.org
X-Gm-Message-State: AB4q+uFuuxgabYKpDawH1sk45w455hoNw1dqsRBHi8iCQTGmvOXifYnF
 qELDomm2ZYkGdjaDNq4ylIvKBgiowAXBVfXv/cCEJjGemillwuJG3JwG29vyh+Vh73BLS6pnHzy
 Xpnm8Q5lsMvgjwF45gYWq+oJ+LxwJA0w0oYpX9B6YNw==
X-Gm-Gg: AZFdTZdVlm6qmVpgool+s6TyIjcXlr8vLLMuQmK9+0ht7M7ZaXJgRuEycOC7DwOF4UY
 SyXQ5iqpelRG1FeLCxLb5SpYHS2yHKdUUfN0/iryrxsla7mMby11HTkFI2Kf+DX3n6WwsV4Su7l
 4GjrF0ypo8YRsaFyrYioRpw330j8oRyPqbtcHYF1oyB6VL9/rPH7+Sb7fj6Xesbj5vEyZftOw32
 ntyG9XVXBJPG9DQZa4S+rFl/vMacwq8iqm8HV83JV/IzIfxumYB2NGloI7DENgTuVShA4mmFq05
 bjqXOwzFc6x1y0ggIxIZ2fIui36abMtbQtEaIMvf1Wu7okDOTqzOYwyyv18E9I8ExJ7YDEiGRPg
 FusE8yM9MphIN6GUdTCIHRCGVCuW7UgCwZAvhKNJ92VttGA1Cn0BkrJHQOxov2PR809MM1yCQvI
 idOfXGH+nalALD7zZTU7NMHlX1ahHpG0FYtVJD/83f2w==
X-Received: by 2002:a05:690e:11c8:b0:67d:e499:b288 with SMTP id
 956f58d0204a3-680bd4b5b60mr1899075d50.53.1797592437861; Fri, 18 Dec 2026
 03:13:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163316.393513-1-q1969730106@gmail.com>
In-Reply-To: <20261217163316.393513-1-q1969730106@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:13:45 +0000
X-Gm-Features: Aa3M54okU2-8j4bfmhd5lOTgXVb920TiM2JUf3KedAzwg3b39NFS3fQONODK5UQ
Message-ID: <CAFEAcA-_Su+Qj3Sq43iRP-i3_f5zhL4u90rkqCsHUGvHn-34fw@mail.gmail.com>
Subject: Re: [PATCH v2] hw/intc/arm_gicv3_redist: Fix LPI bounds check in
 gicv3_redist_mov_lpi()
To: Wei Zhang <q1969730106@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 16:33, Wei Zhang <q1969730106@gmail.com> wrote:
>
> In gicv3_redist_mov_lpi(), pendt_size is computed as 1ULL << (idbits + 1),
> which is the number of INTIDs (bits in the pending table), not bytes.
> Checking (irq / 8) >= pendt_size therefore allows INTIDs up to 8x past the
> end of the LPI pending table, and there is no lower-bound check against
> GICV3_LPI_INTID_START (which also catches negative irq values).
>
> Reject INTIDs below GICV3_LPI_INTID_START or >= pendt_size, matching
> gicv3_redist_process_lpi().
>
> Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
> Signed-off-by: Wei Zhang <q1969730106@gmail.com>
> ---



Applied to target-arm.next, thanks.

-- PMM

