Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D24606A32D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 18:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zhRCjYIh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeGWa-0002m0-Ib; Thu, 17 Dec 2026 13:48:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPY-0007yf-SO
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:33:21 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPL-0004U3-Uf
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:32:48 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1b5cd9b3131so695851c88.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 08:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797525158; x=1798129958; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SH5Qv9amWKhk1lfw5CNar6Kd4bfmzR6u41/MOObpRCQ=;
 b=zhRCjYIh7JpbwdPwEtfoqUPCjgHYqyHq1uBwBQFjHC3Rx2gzF3uII2mdeRHfdsx3X8
 /soYrz0nQy8tccWYbUmi0bNyzLis3qMdZLX4xu6NNZUvHTVQsJwMdaW+6x1bbDjErvd+
 SNLePMJ4e+6g+2RbVdprN67jC7QhXQjXjRl4zKIppvkHa2hKk7dz0QBVarpGSWTvO/il
 7Tx+GqeJmFKaVzqJZL7nGyueCDBLWc+4PvTzcYrrOfuZ00GYvNq/scxRn36gbFCZbKsu
 4uF/LYiXFH32qT9jzg1gZyf/FFLXypbAwOBVu7Z07WUsU4iRfB0FoLOcsSNUH0e54PuV
 7KEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525158; x=1798129958;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SH5Qv9amWKhk1lfw5CNar6Kd4bfmzR6u41/MOObpRCQ=;
 b=K3Y94buN3mtb6lI3SjC02US3LKmfPQ2RfNEUUwxMcoUfp1E6pJkHeXIJag4zt4mjwh
 7VZybGSPRjCiaaAGiJH5sQtI1txBhkkjWbtmvbZZHK1xdxEdZ1RD7oIAb9k/upZ7e6ZV
 DQi63G2OyND/6Kx1aDSvf9yiuN5itufxA04/hkpkxWkSxPbCa0LBGxZ05O0WdjldZYzU
 al0Z1Y+ZUtkZ5IllEzT5f5jXiRSpnoJFKC6jnCQ+O7oELqxgd0eT71zZ4peJYc2Di52y
 XQohaalAZZW//E2WP9gZ8pnyeX3YhGZAdoxUDbgAXHtoE7HIoAnKz9CiNTdciIZMl0BP
 Z5tA==
X-Gm-Message-State: AB4q+uHB83yayqnL5fcSYa7XqSQqoztn2xTbokroMdvDIUXxt122gq0x
 skzJ1exU9mUFKqdL3vlaoWJQ5w+InOTgqN/QeJYrrP7mnwMBOfyTQfxz
X-Gm-Gg: AZFdTZd3+abuJSHjcPBBbKUzkcWI2UmQfhvHWqMOT4zR02yHxRqvBV+ioL6sgeLnzMh
 eEl7w/KhCF9RgqtN/49DyhGwXOgA7Bl/N5GAsM7kX8w+LL65I95p1iZVy8dcxcXZf04jXaQFT7Z
 Xb7BegSO4C2W1hmt2x+m7AOHSH+bLqtDautf40zae20fDy9S2tUAwjjK0uJupyx/phDjYLmjbqm
 LMeVq/P7S+2HNqCntdDAC76a76QpF0w0fliX009HHN9n1x+O6Y286UVDkoARTCIPNdHZve+MpVn
 Jg6QTN7U5ec/9ObzzOLJvA1qLYomhnPoqjjPMpofpw7qk3r1a3NjwV/j8izt98SIx0vSPj5yzs1
 XiZ7trj0xtBxRjjo/gaAx2RF0ZPDFEeyguRqPD6uFSVcNiHguVTl64+Dv8P0/krCZSQTM9mL9dX
 Yxvmkt/zYNfTgz8kVn+FGXU43AXEPj2GbY9PHgwUktor88h3RJ8+8eR1SY15H2mENIPrlMUjl9G
 QhecIK3jESpfMw+po07iw0XgFTdONRW2O22FOETxwd8DDrqJd50L68Ul6ySfxnFiTjrppPUlWjH
 /82nFN2PkeJKWafnqurvxS3q+gaYoVTqYs8zZgE2rZfe+TP1rQS+jW/YBnr8WJ83gjRNykAd+4u
 28T/CdKs=
X-Received: by 2002:a05:701a:ccde:20b0:13c:f65c:d5b5 with SMTP id
 a92af1059eb24-1bacf5d8cfdmr3595387c88.3.1797525157522; 
 Thu, 17 Dec 2026 08:32:37 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841c23f6sm19135586c88.11.2026.12.17.08.32.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 08:32:37 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v2] hw/intc/arm_gic: Only clear current CPU's PPI pending bit
 in GICD_ICPENDR
Date: Fri, 18 Dec 2026 00:32:33 +0800
Message-ID: <20261217163233.393438-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1230;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1230.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In GICv1/GICv2, GICD_ICPENDR0 is banked per CPU for Private Peripheral
Interrupts (PPIs, INTIDs 16..31), while writes to SGI bits (INTIDs 0..15)
are ignored and Shared Peripheral Interrupts (SPIs, INTIDs 32+) are shared
across all CPUs.

Previously, gic_dist_writeb() passed ALL_CPU_MASK to GIC_DIST_CLEAR_PENDING()
for all interrupts, so clearing a pending PPI on one CPU cleared it for
every CPU. Use (1 << cpu) for internal interrupts and ALL_CPU_MASK for SPIs,
matching the structure of the GICD_ISPENDR handling directly above it, and
remove the now-obsolete comment.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5089
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
Changes in v2:
- Move the 'mask' variable declaration to the top of the 'if (value & (1 << i))'
  block to comply with QEMU coding style (no mid-block declarations).
- Restructure the loop to match GICD_ISPENDR (set-pending) directly above it
  so the parallelism is obvious, and drop the obsolete '???' comment.

 hw/intc/arm_gic.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45c3d..be87b4b84a 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -1334,16 +1334,15 @@ static void gic_dist_writeb(void *opaque, hwaddr offset,
         }
 
         for (i = 0; i < 8; i++) {
-            if (s->security_extn && !attrs.secure &&
-                !GIC_DIST_TEST_GROUP(irq + i, 1 << cpu)) {
-                continue; /* Ignore Non-secure access of Group0 IRQ */
-            }
-
-            /* ??? This currently clears the pending bit for all CPUs, even
-               for per-CPU interrupts.  It's unclear whether this is the
-               correct behavior.  */
             if (value & (1 << i)) {
-                GIC_DIST_CLEAR_PENDING(irq + i, ALL_CPU_MASK);
+                int mask = (irq < GIC_INTERNAL) ? (1 << cpu) : ALL_CPU_MASK;
+
+                if (s->security_extn && !attrs.secure &&
+                    !GIC_DIST_TEST_GROUP(irq + i, 1 << cpu)) {
+                    continue; /* Ignore Non-secure access of Group0 IRQ */
+                }
+
+                GIC_DIST_CLEAR_PENDING(irq + i, mask);
             }
         }
     } else if (offset < 0x380) {
-- 
2.43.0


