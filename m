Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C358A606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 16:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ftp9sjHZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZWEx-0003Yd-FL; Fri, 04 Dec 2026 11:34:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZWEw-0003YK-2c
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 11:34:30 -0500
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZWEu-0005Xc-AZ
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 11:34:29 -0500
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b4d543b6b6so7379327b3.3
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 08:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402067; cv=none;
 d=google.com; s=arc-20260327;
 b=lex8Q6CzCBmcFA/q3Jl9vrZZnFEcSx7LDto84QhpmINw8Rl8Le0KhShjldc5Mh1/2/
 CvEMu+Be3xRz9wZ+njINP7Kd8+pR4H78QvQAKucG+z+QKzw04oFcW3R4diw93Petdz6+
 BYUrJWEp5RQBIZcK+rqDmwkvl8kJgvxdyIdzF9SUaCwUONNu7t0U13UeqVD2KQiwr/Al
 xoutZwt6vA29rnJTUSRziN/j7xBz28PDotY/O/ubzavRmZiUTLcyiOWyz1KrA4REMAsH
 Xn483MkqVzdTszKXssvdzfL+TE3YnOtMIRbvGvyxVkXDHbCLV0z5gvUPP+fsf0/g0sAQ
 n3hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TcE/6BPgxkreFdGmJ4mp5a5GEr0Phi12XCLIcsvZTOg=;
 fh=LyoJlQntWMUNDZxv2FjNzghZ+vFX0NJfIIThvo+Yu3w=;
 b=WRNxxrieYLvsZkQdtD7hVDR9EZ4kvEwy1otcwVghsB7MfVNH6JavkHrZ0GdH7kkJKC
 /C7CM8NL4bTDH6Ud9cUeNNNsffuCQ+pJvKvfOyRAKdnDhA/ZxI8/dEqqlu6y+CQdTa40
 oz4MeQezKc1fj5TixdNGGa08WvaGDDjR9pGffOU2YL3yJ6Ckuf3ObwQhuZk6CGQBVC8R
 j8F9BRmwXndAcaxH+niKe+tf1Ag1SgNLKdf4woVlhU/BBDCor8lgCoPplJCjwLkRNOPZ
 nQBWbC8ZKrUK2x+XF2QQ/0sLg1LQSoeZu8+uZjQoEGIQu98sbm7eI7n2Rse3FDovYaWj
 nhDA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796402067; x=1797006867; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TcE/6BPgxkreFdGmJ4mp5a5GEr0Phi12XCLIcsvZTOg=;
 b=ftp9sjHZtb6pC3WqxA4HgjXgThPM6HbA0JpDmcZtpffaULwJ2Xs//EIEsReq9LE2jz
 h976kBb0+9nbdA+9NV2EL6v739GF1F20guEgT9ZLh9E+mYcDG6e0UIfIWTkHDzC4SmQa
 LML6C0ILZ48NhGIlkCcVijvRlHzZF19LWiQTtzdWM41ggDEhkO4JPw+SK3l+SZhAAHFP
 toMSjjPt3ND4k8Tmy3jfO3aKB1sFfJAv8SpifIx+hIYKxl8L1J3C2S175a1vSH8fsvgB
 Axqn/L5//Mkw9cZCtPmy8vIKq9n4hobxtEvUGp9rUxjW5P3aauh8ZLN9htXfQ4xQSTqL
 QoWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796402067; x=1797006867;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TcE/6BPgxkreFdGmJ4mp5a5GEr0Phi12XCLIcsvZTOg=;
 b=GfFbpgYARhaSDpfJCIr+fLVTxMuEWGGjZ2DUiETEF93RKr6cbXbl7Of9qxFsWOJJBU
 ev0duCVE4/eGnZwG/Q8vG7uxyyVYlQ3QT4gIVaPpPA4CA6Iy4rXhdXnJkCpDlhrbuCrk
 2jIgtndh6HDboA7QLFwZzq93y8s912yIDztVuF3U+9xOUcy8vorIT4bDprTbDyJoJeF2
 kSOJTvlT0J1AH+GLowwEp6etUBLpm+bQqqxsa92TbTZo6wRZt8JHMDD6ShgmFwhNKP5O
 2xFqjDNvaIwEPdtfArmdEAcWGu5nH06qDUm5iFTEhtYYMyeTQWCYuwCN2Lz7Q7WHKF/s
 qpIA==
X-Forwarded-Encrypted: i=1;
 AL+hErGWghGf7x/LSaIefePlxJ86tFi8PL2kk2GBt+t4vk77SoExEazCw7FfCpLJL5CMatjvM8mdlfEt4Q==@nongnu.org
X-Gm-Message-State: AB4q+uHA/VCrVaRCDSCcD1+VH0rUpp2pRnQEKZwlTGZTfxZwzt8v9ZaK
 wDFT02T70nD6phke/D2j0ajtWhB5aL4hnyCks+FAbutYg6fpbVH8NDmfbFzCLyJWLMBrmJocuCI
 QyEvx4VCeGT47qrE+kyWe9+rtWJ1bNjQ7BIpbmneALw==
X-Gm-Gg: AZFdTZdTo5ECejkfEGWQDg9sVNiOM/uiXJNFGaVfBzcKe6wFd07JtHuFh7CixLk/f3R
 AJScCh+7PSnLrW0IjD1hbn68N18JIU2ey7y3yaUQqLqfJcdqO/RVK4DgNa5SOVnSU10lfl+Tkze
 HRFFoLhg30MDWRyegKwEGfg3rQORDjowNeYHqP3rKTYqwFcpNPqTSzlGpzEw2aVzY22eP/K8XPF
 bbUADY4mGJ1Pnqwg/twVaC7guK9Aqdg3k/Hxy4gfv59lgxzJMkqmEzc6D4HrA/b8XI6yen4mS5r
 RJycn4dd8JMM9Ba/8iC4v14FyU5yszWPT9fsLCoYgfY1c1a9VMJp8vkbGVxA/34zs1Z+I0rR8kT
 DnE8AzRxqZINrOQqrPBi6imJKEc1wlGPsN99/wUGuR4DF7p965qdh1d2jSRfVTzcy0nBk59wvHu
 WMcGQ7QXioawS2NAySdW7d
X-Received: by 2002:a05:690c:6981:b0:8b4:d554:3245 with SMTP id
 00721157ae682-8b660627b56mr12028717b3.26.1796402067030; Fri, 04 Dec 2026
 08:34:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111055.3402076-1-boxzxd@gmail.com>
In-Reply-To: <20261203111055.3402076-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 16:34:14 +0000
X-Gm-Features: Aa3M54qwAv3KlW7xW7R5fjhUikp90B-6iU1kBym6d1fR0jv9eJ9X_JZ_11KicEQ
Message-ID: <CAFEAcA986iZyUyxV91c7+ih43r8cOm7e00kByi67hn_ahCDG1g@mail.gmail.com>
Subject: Re: [PATCH] target/arm: implement Outer-Shareable Stage-2 IPA TLBI
 instructions
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1133.google.com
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 11:11, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Wire TLBI IPAS2E1OS, TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and TLBI RIPAS2LE1=
OS
> (plus nXS variants) to Stage-2 SoftTLB invalidation handlers instead of
> ARM_CP_NOP and place the range encodings in tlbirange_reginfo[] per
> Arm DDI 0487 =C2=A7C5.5.2 and =C2=A7D8.17.6.1.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5093
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>

These changes are both correct, but please don't do two things
in one patch: "move TLBI R* to tlibrange_reginfo[]" and "fix
things that should not now be NOPs" are different bug fixes.

It would also be helpful if you identified which commit
introduces the bug with a Fixes: tag.

thanks
-- PMM

