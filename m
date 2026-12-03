Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF77606A334
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 17:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9MMLcG7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZArz-0005jE-8L; Thu, 03 Dec 2026 12:45:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZArt-0005en-J5
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 12:45:19 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZArr-00034R-4U
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 12:45:16 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1b589050416so57388c88.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 09:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796319913; x=1796924713; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/QMjv1ZXPFnvjP/E0PR4LUZe3ItJs7kwQOyXsrpi+3w=;
 b=w9MMLcG7qZ9Sxi6AklpJm7muBcLXz9TLK09RxlT19gp7Vs6UyYrQiVPbq1ijhOq5pS
 0nsmYiF73AAPoNp1qiCK64km2kP2tZw9rK4xqiB8gw0/DTQ3rID1G/6u3Ag5nvFCC7Oj
 ITRoLMhLXEcFLyj6Vwg18+Ovm1WQvQl9iOCVc9VQA9kyFKDiHcTgzPxyxK8TVsjp9ZjO
 8U+kFx7qoJ1wbFC2hpAKSU8DMRDQ6wviNtPJvki+t38uP7s64SlA6S+WDmdkvHzUjQnM
 2/o6vsNl6hO5DQL8y7238OnfcJBwbFNtU7lnN4FdMfVmmG+mVlexZJKldyLnphYtR793
 Z6SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319913; x=1796924713;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/QMjv1ZXPFnvjP/E0PR4LUZe3ItJs7kwQOyXsrpi+3w=;
 b=DSE80aMBSNtsk5tJ4Xvyj1T8KAbJFUwKkliU4vY3jxmjjreYx/G88DExWdV8Z3xAvE
 6WV92fgTBpchAaKUvCBVTCJDOQc1pNxiuTGvJLNMC0Y6GOLk8qzogmlEVg/yiCSnfQrd
 zPEYYpqFmwGggmoVhG+OSpkDV0iWji9StiTpKF6fz2nmID3ia+uYbKCNCjUWu1b8g3wB
 u4S5iV+7RDh15d/LZSk4v5yomh6bxfYZ//JvXh86KOTXMfnI0bnY1pcotjIrbkiC9+Sy
 fhazy4fC02wTv1yDaqEebADwf7sEfCFYSsn/GF5MEioY1Gwk+1A/boL+ELVpLip+tk44
 Zr5w==
X-Gm-Message-State: APuU4Z/FnhhMOlxF9di3F+drBDxlhaNYFLw31X4Hvjyn60LlVy6AH1T5
 wfmQQPvilH1s0WOGp430funyg9M/vvxq7gVNPew+B9Lc1URBnskzZNTr
X-Gm-Gg: AZFdTZcmJgZqhoPQ97zooDMR2fyNuSl2rB0EPQ4eBubLDUCpeVY+Ar5urzCQa5LPIkY
 E7/58uN0DXmcrcTN8w1YjV0+5RYxtmxbOPDzgQSCuDKOYx1VAZWBLOIxI+DHZPFp32oQnK/BJ6w
 1p8ADStzynrnE9T0be4ADeEr+oaTZlPllkqcLbSPJvA9Lgdw8xbJDuMWdE7v/EB337IGtMLFkgo
 zE+wrNL6ZxiF23xNSEVegQ9y4n8H2gfen+4mPl4n1Lqraat6ZEqVQqrgHFIVG6WiEYh5rzI+JE8
 42OSpQrqITbplmq+BiywPKc7x7iN9w4JCF5a/lapNsJPW72yTkEB4lwb3D/lTObPhT3GsTPO3uR
 mDDQrFv/8i9F4KhS9l2vg2WwhcHvdW+IDbxEgoq8pDmXcJVNn84LULUBoSrrZeWrNrwOtf0boHl
 fwrOlsP56kjLUHNvFuO8UPKMB03np2OzmdMJCDdrLTyB+RFJHjJhGVjWiuIAGRqJaeZms6wlahE
 BK/3WSFoNf2q1zo/BnPYGGCkzJE0codUWjBKHABapwmlLjdUHNgsIBnpAiZdVDpH9K1qrbvXb1P
 eOblQe58gF3ZuwKA1HzC5o/M+g892GP0Gdt92J8omE2ldhlKHD+qNkbDJv0=
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id
 a92af1059eb24-1b5568a16c2mr36784412c88.11.1796319913035; 
 Thu, 03 Dec 2026 09:45:13 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5569bffd2sm96791970c88.0.2026.12.03.09.45.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:45:12 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure GICR_WAKER
 accesses when DS=0
Date: Fri,  4 Dec 2026 01:45:07 +0800
Message-ID: <20261203174507.165714-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x122f.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Guard `GICR_WAKER` reads and writes in `hw/intc/arm_gicv3_redist.c` so
Non-secure accesses are RAZ/WI when `GICD_CTLR.DS == 0`, as required by Arm
IHI 0069B §8.11.26 (Arm IHI 0069H.b §12.11.42).

Reproducer: https://gist.github.com/canxin121/dfd77677accc15c852d8e8a69c03919c
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5098
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 hw/intc/arm_gicv3_redist.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 90b238fac0..23a2f8a9b1 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -367,6 +367,10 @@ static MemTxResult gicr_readl(GICv3CPUState *cs, hwaddr offset,
         *data = 0;
         return MEMTX_OK;
     case GICR_WAKER:
+        if (!attrs.secure && !(cs->gic->gicd_ctlr & GICD_CTLR_DS)) {
+            *data = 0;
+            return MEMTX_OK;
+        }
         *data = cs->gicr_waker;
         return MEMTX_OK;
     case GICR_PROPBASER:
@@ -507,6 +511,9 @@ static MemTxResult gicr_writel(GICv3CPUState *cs, hwaddr offset,
         /* RAZ/WI for our implementation */
         return MEMTX_OK;
     case GICR_WAKER:
+        if (!attrs.secure && !(cs->gic->gicd_ctlr & GICD_CTLR_DS)) {
+            return MEMTX_OK;
+        }
         /* Only the ProcessorSleep bit is writable. When the guest sets
          * it, it requests that we transition the channel between the
          * redistributor and the cpu interface to quiescent, and that
-- 
2.43.0


