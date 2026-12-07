Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC2C606A690
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oCzcj6sM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xabJB-0000TK-G0; Mon, 07 Dec 2026 11:11:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabJA-0000Sw-7i
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 11:11:20 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabJ7-0005Nq-9L
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 11:11:19 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b3402105b9so22621577b3.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 08:11:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796659876; cv=none;
 d=google.com; s=arc-20260327;
 b=FBNcz0dK1OFxZDsYikifl2QhhgsT7KQ9NVr6mJ/GOqOgxesb+zDUku7AHX8PI+n25V
 m7FBcmLBW3eCmJtayXb0Hv3K0MuR2Bj7rt804sk7c1Pz3GxNf0/VIuHlcq4ToAe8AQts
 mLP/6nVSQ6eJ+Bc4FZxKJUr8r+4010J9RLtlCHWNxsDXSEznip6054x+ywWxAbLKHUiO
 k089a06FbKGFWgE3o9vPt1WElSUnhLvPe+9ybGCoxgIVhEOf7qndu4JNLymh7uFUAFpH
 oLdVzCqaoMund50uISdFx8Z/VYHHGff0RD0mVTGc1dGGk7sXnhHh4Al7mjYcWgGpJN3n
 YVbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=S3XJlm9fuxQ4pJv12u9dVYzAjIiJvf/LR4FZLMq1SGw=;
 fh=f5ElceEh6r9M7neDHHlMMWBG+Y4E+5MSHPbaxeGAxFk=;
 b=Y3N1tG5LRbiLMXMwM2RJjPPJ7C9E4L0PLmtTpfgDqx3WxkLLJD8bstBCtuREPOIJoO
 NkOvVq5we3+BJmVSpA64pHzL8rVIbiqmljOoe6qZjV9Las2vwBoeTTeFyEXfBTEa6geu
 Ik8q5K/S1sFk1jTxMIgkYyk3ByKVGhhMAi9eQ3INwuyEYezDYhYNSY8mS4kR/1BwWjht
 UIITYN+gF3uMG9otx4D683dOxfd4+5dN8UT/Q3icXjr1NqEOW+dTdw2ILruazTjHRfBm
 1B7APWFISJw6tyFts/VNyw+JIu4CpMyQa8Yo/Slc+LGIMMU2UVT3qKMJYryBH9oetPL+
 iOdQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796659876; x=1797264676; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=S3XJlm9fuxQ4pJv12u9dVYzAjIiJvf/LR4FZLMq1SGw=;
 b=oCzcj6sMfpD6oLLWpQOaY1Bce7KZa1x9qeVxQWTi8As6N5tiDaBeyo/ue+afYl7Hok
 4VFsHuJWL0n7Qi0fUp1+Xo7LBogfdSVRBWGdYDP0YxARTDF3SDsec+lDbDGQ+vCWsSnw
 q3mxwFgumzfREEmw+HxaQJD9bil+H2ck+L5YUpfXNemKuTosw5UzoEVJmz5ojw5pCI6C
 tO79bTSHytlgdIpOiNdAH6WmvrickQIAZ8jh/Wb29lt9DBQZ/tswaQbO/sT7y+OZEDMi
 8z9WKKatBTs+UGdEeQHb1iRlxbORWRB+Ta5g0WvgYNqex97yLQonQZo7CeMwR2YhcCxt
 5GUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659876; x=1797264676;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=S3XJlm9fuxQ4pJv12u9dVYzAjIiJvf/LR4FZLMq1SGw=;
 b=EG6pM2oiCt+TqJadNBmgPnW/89FL9Sf/0dJr9JZaxjiiZFKj9ekXpelj+R/MAlXLy7
 m3YBH5EFuB7mdDxtLF6wKGGZOH0KDmD6h46rUxR7OLazYJa294P/sutca2G3JJj3RtwU
 5FSDWqDPqCaIFG/3u31SFtgwIA8vSwGFvUjnzbSBAwQ6H/HTggsIo7QzCWfIYGYQTstB
 Qsj983q8MYObRTcz8H9GjID1HXhedg7phd2NLiN8m6fNICaSx79AZs2qAd7ZaxuwEwgO
 NjmQur4UhmfZUa3iH82gzyIs6GRk0w5+R0mIKfWsiC+UlCWaFis42TuBsVi35MdS8mg8
 ShZw==
X-Forwarded-Encrypted: i=1;
 AL+hErEbfVUuEu3mdAMVXaFbdrgSRT3XeN5O8u9y4q1If5d8RdNn5bnzr2CIujFlEuKcd/B5ESNe5lkYYQ==@nongnu.org
X-Gm-Message-State: AB4q+uEkP/RiT60hTrTQsRr9p51wRsTyVHdPy3J5ebI2N7X8Pq4iEAHJ
 OSfmDZFumI6SqQKvENCVfFDQBH8NEJ1cf1ZRM+HVNgDWFxrkiLuuNIvuo5ktGv2hCVbixQO+UHT
 TgbOqJF+1fwgHHbzn7Qxqcky7Zcr6t1u2cXToUYhVeQ==
X-Gm-Gg: AZFdTZe7ZxQcSBNJKRVW/q7XN+dfgUSg5Vd/6yYJdkIWDmT9tTkFa41XvywIlG42fwF
 ve9rWdjuXQfnlRM+MbAg4E0coyOYmaXO5MY64r/SNsh05xOaqxjI5QypcwQ7cz3reGRG2IEofZO
 L/tDIyCl7HECr1j9WpJg47E1iHlNmCu1fpdz6xyyj0xbT9GImZF/aC0zRgtbfMl3YavzTk6MGI3
 hgK8KRHr2UWpqadzChuAJuSvyrPqifRSfOcH3xs8q7diXVFYY/SMxUfsC2uM7oZjLuJXpo1D3Jp
 5z/7Tv2N+K9zZQy/UK/zwyIpq57gjR7qW86qP9RDlKdRUH3eJlw2yRgGAblODUEU5l9XztQyQ+4
 iIUD9a6hNxHsjYs/Qq1zkNSPd9USXXe2EAPnEbsGTar/qyyoo+DekmIiTbw2YI5RsB7tIJZCsql
 PoftLj5ZPwXqpSdTEyJYtL
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id
 00721157ae682-8b660d5dc2fmr42552307b3.52.1796659875737; Mon, 07 Dec 2026
 08:11:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115074607.456045-1-tangtao1634@phytium.com.cn>
In-Reply-To: <20261115074607.456045-1-tangtao1634@phytium.com.cn>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 16:11:04 +0000
X-Gm-Features: Aa3M54r4bPDVBbxFNcFp7G4KX_yDP7COG0Y0bEs4BYxlc0i_629q2-KMp79vBUg
Message-ID: <CAFEAcA_v-1iv5kydPToPf=T_LSGfWSa+Bpfb3qPPNiUQFeTL=w@mail.gmail.com>
Subject: Re: [PATCH v6 0/5] tests/qtest: Add memory-access attributes
 (secure/space)
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Chen Baozi <chenbaozi@phytium.com.cn>, Chao Liu <chao.liu@processmission.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1130.google.com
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 15 Nov 2026 at 07:46, Tao Tang <tangtao1634@phytium.com.cn> wrote:
>
> This is v6 of the qtest memory-access attributes series. Many thanks to whom
> reviewed previous versions and provided feedback.
>
>
> Changes since v5
> ----------------
>
> - Move the raw command response helper before the attrs helpers patch.
> - Move the generic response assertions and typed failure helpers from the test
>   patch into the libqtest attrs helpers patch.
> - Check for TCG availability before running either attrs test program,
>   and return early when TCG is unavailable.
>
> This series is also available in a branch below:
> https://gitlab.com/TaoTang/qemu/-/tree/series/qtest-secure-v6
>
> The CI passed with warnings from two jobs, which also occured in upstream CI.
> https://gitlab.com/TaoTang/qemu/-/pipelines/3065518609
>

Applied patches 1-4 to target-arm.next for 12.0; thanks.

-- PMM

