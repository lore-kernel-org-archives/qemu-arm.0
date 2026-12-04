Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CCD606A32D
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 17:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU5ckCnS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZXAZ-0006TV-Jl; Fri, 04 Dec 2026 12:34:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXA6-0006P5-Jm
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 12:33:35 -0500
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXA3-0003Rk-Tm
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 12:33:34 -0500
Received: by mail-dl1-x1235.google.com with SMTP id
 a92af1059eb24-1b546061d58so2773850c88.1
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 09:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796405610; x=1797010410; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UD+RSzky57f1579vOY9g1IqC/tRDZSm8qD8QmkMSEbo=;
 b=vU5ckCnSq5CPPhdX4y6bufCOvnyirrSSimeiGik4yQzTYUkojYBVvCfpn91zOp5FHw
 DWT8yq1P4+vodUMSy3uhcIJp2HLs6BzSA3BwshX3NuhJ8G/nJo1r21l/KsGcBNnUSRQ4
 dcXs1uPfw00oGTIWjToAyIHbWiz1dpYsJvbSvpS4ONtdv4PMu9I3dMuu5KEbzhgxxTzN
 gXg8GuZCC8tSm+gOWWxuJqOkzBMIAc3e1hqDR8muQcWI8f643yNVWJz+NXcpl8EKTH7b
 kZJ7mjHO6e6LPcmWnV3Z5X8Ks1R9lGwMw4gOgvqoHHFMNuBf1675s8CDURowfKLFUmuE
 uU8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405610; x=1797010410;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UD+RSzky57f1579vOY9g1IqC/tRDZSm8qD8QmkMSEbo=;
 b=TL7Ep9GQpK/U5/UyFoQUPrdgjzB9BtJNQ0wqq4HCfQ5r+sz3HcC+8l9TrulUK0QmRQ
 DMjMunkrdSIfdxm+MijpBqHaQMT+6Q4oOoyzZQCWBSedwd87cxzYTnujYoUcwKJ9Ixe4
 7IjdQv74I5t7izGuezBXf/zA3nLVS7jo0/snbCrSzn/JffDDzgJV+FxT0LVwh7aePfW7
 32/rkfd3HJExXFsWqX+HLXdRDpR1tAC9njDcSSHfbz/eW3Y5RJgpqmi/yoS+zy97IVLT
 n4/yAM/u2S9/kDp1wTSKZ00bZzuUCM0DnXeV8XLCHOZ4JheZbsGz9DisJO+D5AyLfL4H
 lABw==
X-Gm-Message-State: APuU4Z9HFusDZWFgBOLshvnB5jrboGWrVKYB9YuR/mhnYl0UhPjIRiY2
 VAnHAIsIWWpatiIGcHCFPax6KON7YoR1tDzWzfEX6hgc6jE9AS1umWmP
X-Gm-Gg: AZFdTZcvetPlLRiX8KaROiTMbHKZ6NR/jONKDtq77/fcqdNw0khVuF2ry2jhu/O5Ba+
 uD2vA+2cfH8VU93WWPbF3LrZ1Lt9QDrVunyakGwWIIp6D3f7GyailLGj5jr5qSNHaPm6Pb+kZ/6
 1ZXl1lWDl3YuiC6ZmWYrSedSjWwgivPcUUebvkjtr8RguOidkzNlPuFCCxvr42at6CKApi/LSOT
 WLJxQVvxxDwqKSg33AhxWdhUZW1q3NLxFYpu2dWA7sMl3SPpgFLoLzABADmxc+MrzRFeERcKeob
 QV7ARcmZC1SmB12IVMZAJI5IgvlbRTZlHh5Q9sOCA0UBOQuLxchlxbT00q4R7Lnva4pyG7ErJ8V
 YA3nYxGLK2nRmplUo+bOyEevE4hzvBp+6RKbwh5JEViau1f1xKL0SFK/1PX77kiBxk1Bj129hDq
 Y4RFoPMgUORdRszQ5DHtVFKHuZ6O9WiApdc4C9PL/r/nJjVBjaRkbR0sSskHCViAGG99A4phZ9d
 8ss2a/ttfPBer/Hf/3QeS/dNYLA3Df7AmyzyxLddu1TrbdDecZy8Q7VmxI0WE9JeO5L0tSlRj2L
 nu0m2H8BWBGDSmfl5SbGA9kCcvKPCMYxnlbUthNaLCNCzs6ZQGaEy/wqCm029Q==
X-Received: by 2002:a05:7022:f903:b0:192:e5a8:6bae with SMTP id
 a92af1059eb24-1b5d71241bbmr2404335c88.40.1796405609747; 
 Fri, 04 Dec 2026 09:33:29 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm8776562c88.1.2026.12.04.09.33.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:33:29 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH v2 0/2] target/arm: Fix Outer-Shareable Stage-2 IPA TLBI
 instructions
Date: Sat,  5 Dec 2026 01:33:23 +0800
Message-ID: <20261204173325.2007500-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1235;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This v2 series addresses Peter Maydell's review of v1 by splitting the
two independent fixes and adding Fixes: tags to each commit:

1. Move TLBI RIPAS2E1OS and TLBI RIPAS2LE1OS from tlbios_reginfo[] into
   tlbirange_reginfo[] (Fixes: 7113d618505b).
2. Wire TLBI IPAS2E1OS, TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and
   TLBI RIPAS2LE1OS (plus their nXS variants) to Stage-2 SoftTLB
   invalidation handlers instead of ARM_CP_NOP (Fixes: 575a94af3c11).

Tested with the 5-case bare-metal Stage-2 IPA TLBI reproducer from
https://gitlab.com/qemu-project/qemu/-/issues/5093 (15/15 PASS).

Xudong Zhang (2):
  target/arm: Move TLBI RIPAS2{,L}E1OS to tlbirange_reginfo[]
  target/arm: Implement Outer-Shareable Stage-2 IPA TLBI instructions

 target/arm/tcg/tlb-insns.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

-- 
2.43.0


