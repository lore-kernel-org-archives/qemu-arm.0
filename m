Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC68606A325
	for <qemu-arm@archiver.kernel.org>; Sun, 20 Dec 2026 14:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSDjL8eD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfHVY-0005ZR-S0; Sun, 20 Dec 2026 09:03:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <agarwaljayesh03@gmail.com>)
 id 1xfHVW-0005ZA-PV
 for qemu-arm@nongnu.org; Sun, 20 Dec 2026 09:03:26 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <agarwaljayesh03@gmail.com>)
 id 1xfHVU-0000MC-Tq
 for qemu-arm@nongnu.org; Sun, 20 Dec 2026 09:03:26 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso616988f8f.0
 for <qemu-arm@nongnu.org>; Sun, 20 Dec 2026 06:03:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775403; cv=none;
 d=google.com; s=arc-20260327;
 b=qXVYsy+AJtucN54nRlCSZH3Gt09bkSIZ9+lSm4ANIpNf+ekOlLsErpteg6wb8Aevlh
 j3XREh6ECi+2eeAysFv06dVFa3dLytITqLTFPBwvmobK4yCBn5AxvhlssfkaT+RmYvxY
 1j/IBYqozkQmZnheB0qFLbt8qFI7efXljaOG1mmqmGthFfopTG65pjbjTquSH4ZK6/hd
 IZ0EVB7OGz9OB5xmu1l49oXGeN2uxNA7z0FRvaybjXXzdvBV8jT/tbPcddLitULWKqIH
 6/utfe+08yMQFVJQk0ux3koB5Bp2ypl4hQqp2Qe2KkTA7wJUD+IsQurUBJpi5HHRIwtS
 Dpzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=YA1QV8570T+0V/F9hO8G4RcqflhdFLD3EtwNR0+S9Pw=;
 fh=3bXMbXBTq31pf2gEr4OK9+KrXjg09SwUDTnjNAWszyc=;
 b=lyCsf2Wt5ENYVhrGJznMOJjsykZATy/3Nl9UrOROSd0KUSPwO+LmMr1NV5/3ysSu+p
 28+58Gr4Rzhc2dUOVSxCdAUJ1jEOYV3OOSYV123ivNLy5xzxyrZNPrLTf+AH3jG9Cfm0
 l/4tbQ+NHuN+dehjm68OIUtAe456CZqRlzFs097wC1zR1BhAD4Txo8hnT6NTa2/3yyev
 Z+NgZkc/o1InKtBuvJDfqo2SCe/jHNzBkEHt4GDt5Hq+tyt8bJyoZoEVwCj2CtCoNS5D
 BPbMubEcKiNDq/y7b0y/8lJv87/LviTXMaj8Vxz8FkWo4sDo0Yf519mMxjgm8yvTt1/I
 AC7Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797775403; x=1798380203; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YA1QV8570T+0V/F9hO8G4RcqflhdFLD3EtwNR0+S9Pw=;
 b=mSDjL8eDZl+uNNY1DjFAj/cK0PZaiS0nU2yLH1vhMWwAGZoYY8eNMSPdJplcaQpcQn
 ugh3/NsI2lBInzgNGOzivaMbt4H/JeyBkQblVjTl8JlzbluVhrkomIMz+Vdlm344FVGC
 5lpgdYuWY/t4gD+2Xb20AKN3IRFU7x5tMYv4YDBjeKmbYxu5UXP+RlxXUwxODVbsxIIq
 luyAvkYGKj13ifKJ/hWIiwosp6YnYxxp8UyLHulIMQDXUgjiqiAHL23Svv1r3dSDz3JV
 KQdJhUBJxqoIc3nfsfHtJCLR4gg2UFKkYokp2KCgReVfhPDuy/7AC1kK0NP1y5P4eJHS
 14/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797775403; x=1798380203;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YA1QV8570T+0V/F9hO8G4RcqflhdFLD3EtwNR0+S9Pw=;
 b=cYq0rzXRbh2DnhDN4/+rSekXV42eemEGmBJE6vmayVh3ej3R7YUZUl8rpMmSTKxHTo
 0cohHkCNEup8djSp4R3LDsRflyuNy0fNSUyny0JraVQELaTMoDYfVKjcO0mYZQmkqygi
 NPfji2Y7ibImGrne8+ER6m2QnFGSoMkMXZLiVpb+GxQBP8uaUL97JyAhMSvvq9fBFZKe
 u58oUz+q2HkleNWZ+S3pyBwD1TVzu51hBLm4sNnb21kg0btsaOQXNZ9vnQ66sR2wAwfo
 5q7g9AbYULwbtuxjt61gJpiGPXL1MBfzU8mkar4L2RxXMpgQyG4o/oc7cwtAl6C58Rvt
 AD2A==
X-Forwarded-Encrypted: i=1;
 AL+hErHSwab79V9e1QjIXmmxxVKFCDlUXunMWLm0eqn9lI9zN4K+tY5pHJs0kKw2DEI/8VHYlR1NjMlC4A==@nongnu.org
X-Gm-Message-State: AB4q+uGG80CnnFl5iFDHmnjyINKtIlNW0p9GLn3kk4JbxEM4H5j8jAft
 Ln6aLjoMCbw22rC9hP1tDShhJLh03zVvNRgUgSRoWfMukqp2oMaEYvt50tinJKpC/NwzBxmuPZY
 xjTkn0JgJhhYhRxNXoceAVW5JeOsckJTM+Jp9icl9Ig==
X-Gm-Gg: AZFdTZfcxpsmBxZEE0o2RiTyH8BxWjSY0Pw17NV5XT7Xayu55MfUvvKe7sWtVJKsYt4
 rT5txOSJY+rCpM19+v3M3+C4sFXtecJIxvMHvANZ06FmQnUPcvNhcCF7wvEhsCFcTGS4diLXUbR
 cgCoh8NJW5SCIUBXSaU1vYOoIP2Lw4r+nQCbNP8UojlESvcikjZ1WZ3uhRibV5dmBgIgtVz21NO
 e46LZOYEEfpwukaQzwm4Rl4I1IjO9y1gJBcA3X9vQicKpri2//oIZioX4yOwWNMb8ChVoPZ3SqA
 FaxY6iQ4IdxRlfAL37WqPPFOgTqzuSor1JvyeOxUIVS+yLJcZIDPQTBDbtNtHj2ZO4J42zLIVl9
 B1ffoNK9R5/4YbxR7phLgzk4hv2Hxr8ndjLMwRuUFtiCgHbnSSG/zKQ1FkTN4kcJSq3pfvx5y6N
 d1oNLm
X-Received: by 2002:a05:6000:298e:10b0:4ef:7b2e:6aab with SMTP id
 ffacd0b85a97d-4ef7b2e6c88mr3691229f8f.43.1797775402895; Sun, 20 Dec 2026
 06:03:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAFEAcA_4+PcP8f2DF+mtjkO5iO6eU6C6R6hjfBN7dg0o_TGPiw@mail.gmail.com>
 <20261123144943.9630-1-agarwaljayesh03@gmail.com>
 <CAFEAcA92futWE7aK_ppeBan7Fgr+SsemmQ0E+sz5hFX2hfq7Uw@mail.gmail.com>
In-Reply-To: <CAFEAcA92futWE7aK_ppeBan7Fgr+SsemmQ0E+sz5hFX2hfq7Uw@mail.gmail.com>
From: Jayesh Agarwal <agarwaljayesh03@gmail.com>
Date: Sun, 20 Dec 2026 19:33:11 +0530
X-Gm-Features: Aa3M54qVGmPLB6G1vKZcTEbIYxSu7T1LyDLHx5xdpyB24MYSvR8mONLugxWyKlQ
Message-ID: <CAKUa1oEhjaBXB+tNM99pgG0pjOCnaw+q7Co8YN-yzhNhZQHeng@mail.gmail.com>
Subject: Re: [PATCH] hw/arm/bcm2838: Route system timer interrupts to GIC
To: Peter Maydell <peter.maydell@linaro.org>
Cc: philmd@oss.qualcomm.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org, 
 s23adhik@csclub.uwaterloo.ca
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=agarwaljayesh03@gmail.com; helo=mail-wr1-x431.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 at 20:30, Peter Maydell <peter.maydell@linaro.org> wrote:
> Hmm, that's quite a lot of devices. We should fix them, but I
> suggest you have a look at whether there's a useful way to
> limit the amount of code-duplication involved (e.g. use an
> array of splitter objects and a data-driven loop rather than
> open-coding all the creation and wiring individually).

I have sent an RFC doing this for uart0 and the mailbox.
Link: https://lore.kernel.org/qemu-devel/20261220073834.11619-1-agarwaljayesh03@gmail.com/

Thanks
-- Jayesh

