Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CBE606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 19:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddtq/D9O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeGkj-0007at-G3; Thu, 17 Dec 2026 14:04:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPx-00081O-Vl
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:33:41 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPX-00083h-8f
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:33:02 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-386bd881d39so1886041eec.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 08:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797525167; x=1798129967; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YM6kf3ddg9b9/hwQrz/kJ1k3ldYb7wGYReGRLNE3Uj8=;
 b=ddtq/D9OQLa2pXVGDQ03b9J6RED7ULbdqLe0b7AmKi8BBH/q1LbXtw3ISTnvSjvEr8
 rObbTZVstuqeV4lhSCg6F+e/3AC4GmkM8EfgQeD0/12LVD32/c0QgeT3bcdCynbgahnx
 9A1irhWiTEYZd+ctHc58gN08mjd4db5G3jePDcK8swBPd0YisLf49RP/xTWjN9hxeCal
 7CfrR7HZpYFBMqpRkeq3CnEaqwxWSwfdqGKRqwUkUmjkH0YnxJqMGdEPX3HzexONVbgu
 oQ05Y/AXonQTfVgQcAXLDHNMWOsVN/xe3aR7KEl+I7Fo+oNm2D/4fdIMHjuwAQ6/E71Y
 cMiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525167; x=1798129967;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YM6kf3ddg9b9/hwQrz/kJ1k3ldYb7wGYReGRLNE3Uj8=;
 b=gX4HffTpvGa11jFHTWWsjj+V6vvYKPhqIbN9ljmAMJJKNyFFYGHJkb5UvDLkWZKnQf
 hura1d4uYmibbxXYw5t2qY3HSRW8r4kkvkIA1SeNcbF5x53ohMVIWTDwpuU0rH+V3K/W
 8nUU79fRscMGLXKhbb3Hjk39HpdXJi39Q8747d3dDOxL8V78RDboVfqtdz9dmpSUOkaq
 8UAVqshF7h09vPeNsN7i6YI+PdgVDoh1MJnKOsZPLqZK9HjK9ZbAUaTGqBPc6tAvJdgp
 T68UpSJz9AyiHYsokQcO4OW1h3t7pm5PqF8/INgDjGSmKxEwClipjdamJMLwdu6QsldY
 PLwQ==
X-Gm-Message-State: AB4q+uH9UmlscdN9t0kYGfWuLb9bvEp4WhUz6+mquTw71pfUJMKnYy85
 QHYcXg7r8HKMSfuJAcaia3ddR5rGNr3yCIbPiKJIqNZSIXqeWlBuP8+pAmvyowLk
X-Gm-Gg: AZFdTZfsArtyGBOFH0VV51oUsYL8OsgML4njhqMo4ovLhXMjdvUvPxUT7Vy12rcgjmk
 f2nXjg1ihx5eU8NqTiNbL4BjDuj0gKx+Y9P4UroBAlYecalolK6Q2uuxLCFFXzjBd4itA5Spgki
 EyRnAoOm4z6/OkdDifKwvEklJ71d0pVaHCovI6K7Z9Xkp/DIx9U23XoRh7ukg+94G/U4Uvn/OPr
 Rfhu3EkFUo5JSLJXHRyFfCUxg/v9jSeo1O9mM4FyeOMdv1ah0cu8OQP2NaX7ZDyHRteVdK41gwK
 RAfmCtgSPhPhWuhiU23H1P4aB+CmmmqChoSZcwV2ZMdEJSVqNPpULQ4/EbhZeSr2N/CYkrRhHMr
 N1G/+r0EwIf8jVf+Y3Nw5K9GDv2KM+sf0uZ9L0mMFVNYrAp+Ylkv06zCFuWNDpS4I0r95Dov3J5
 VdcCMb3Lqxrln36m2ZTsepvSm/+rWeDIfl2r7s5WgUjeT0Lm28Lbosba7w7s9otYKkOYJcHLncW
 dQH7+JrmeYN9JhxA6DmDhwYkmkK5h0b77qhVbzqJJSTLTlbkhh0oV78knEQuz1g+3MhZ5oqnAi0
 eqM/N5p5PoS3gXU7VNtUtzSeHeE2WdvqhlapCiUD1ResW048U1VtdloxCUqp1moB7ailJ9dlP/G
 iJh/Hr/0=
X-Received: by 2002:a05:7300:6da4:b0:387:5d44:942c with SMTP id
 5a478bee46e88-38a725def44mr3118240eec.16.1797525166425; 
 Thu, 17 Dec 2026 08:32:46 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a5a05ec8dsm13034866eec.21.2026.12.17.08.32.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 08:32:46 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v2] target/arm: Avoid 32-bit shift overflow in
 tlbi_aa64_get_range()
Date: Fri, 18 Dec 2026 00:32:42 +0800
Message-ID: <20261217163242.393469-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x1336.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In tlbi_aa64_get_range(), num, exponent, and page_shift are all
32-bit unsigned ints, so:

    ret.length = (num + 1) << (exponent + page_shift);

performs the shift in 32-bit arithmetic before widening to uint64_t.
With FEAT_TLBIRANGE, num is in [0, 31], scale is in [0, 3]
(exponent = 5 * scale + 1 in {1, 6, 11, 16}), and page_shift is in
{12, 14, 16}:

- For 4 KiB granule (page_shift = 12) and scale = 3 (exponent = 16),
  num = 15 yields 16U << 28 which wraps modulo 2^32 to 0 instead of
  4 GiB (and any num >= 15 truncates).
- For 16 KiB granule (page_shift = 14) and scale = 3 (exponent = 16),
  any num >= 3 overflows 32 bits.
- For 64 KiB granule (page_shift = 16), scale = 2 with num = 31 wraps
  32U << 27 to 0, and scale = 3 shifts a 32-bit unsigned int by 32,
  which is undefined behavior in C.

Cast (num + 1) to uint64_t so the shift is evaluated in 64-bit
arithmetic (maximum shift count 32, maximum length 32 << 32 = 128 GiB).

Fixes: ab1cdb47bf89 ("target/arm: Introduce tlbi_aa64_get_range")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5101
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
Changes in v2:
- Drop the TG != param.gran check removal per Peter Maydell's review
  (Arm ARM R_XKMMX allows not invalidating entries with a mismatched
  translation granule), keeping only the 64-bit shift fix in this patch.

 target/arm/tcg/tlb-insns.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index b24eb57788..bde122fb3d 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -865,7 +865,7 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env, ARMMMUIdx mmuidx,
     scale = extract64(value, 44, 2);
     exponent = (5 * scale) + 1;
 
-    ret.length = (num + 1) << (exponent + page_shift);
+    ret.length = (uint64_t)(num + 1) << (exponent + page_shift);
 
     if (param.select) {
         ret.base = sextract64(value, 0, 37);
-- 
2.43.0


