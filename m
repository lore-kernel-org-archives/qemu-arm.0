Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5003D606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jl9xj0qF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ7dv-0002ns-Pm; Thu, 03 Dec 2026 09:18:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4ho-0003K8-0c
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:10:29 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4hm-0004zC-DP
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:10:27 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-386c71feeeaso12308863eec.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796296224; x=1796901024; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8YlRdpFXLyMgTjKINghD9v7WiHVLEWL7xC4CTBs6T6M=;
 b=Jl9xj0qF2V9GwsBW42fPupierJfMTZ68YdMoTjFFwzgQvdizFVczoUwb6ijijRgEUb
 tpwHkCr9fXzFz7cKeWg90GDuQPOq3+9fhgM866+E5Qu+NqyFP7Jk4tCSKE2sXk9+XP3T
 AjO334cwFtW9Y6MXT2XiA+amlZgFMM8O9rsSsz1afnTtEoiNV10efrzg3GSdrKDHN02e
 1q3L8kcSAZqEPhdEvWgQiO0WonjM7ixENDu9hw0Pq6QNV0tS8coZlRYdHB1RgFUZ49x1
 ir/1KrupgJR5dwmEBdrYI5GQkhB+FARSrxg1XmfSsYX7MDuqbSIXbLo0XmAyFquwxipY
 k9Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296224; x=1796901024;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8YlRdpFXLyMgTjKINghD9v7WiHVLEWL7xC4CTBs6T6M=;
 b=RdazuqApsv9Zb3gAp1pMNXbtz208hh2W77j359FZmJ9SLS24Ps/ODbt1PzQVo6BJvY
 lbee0oF5Mz1Ehefhx8GUwgoJsHDfZvQW3P/27SrR+XDcIesfC01L1VAaWCK0ELXSTULt
 DdaD0sJacFBIavNoFcuxufbPvDhDU5RDSSUxFP+PzqDp1eogbHTV7OBg29FzOLz6u9g1
 akQOj5bQAiaaeKqOKblRAx8RruNXCv0rOZ1tYprr0xRGeKjqEr63FxfwF2nPX1TywWgO
 Xy6bkjxQ+RZedz2HnpIrnm5NTgVdTdvOH/8wRZa6LCkXGx9DtxEqLkU22HZJMmK7ONvh
 jCiw==
X-Gm-Message-State: APuU4Z9xUHra5cAdbW58HmwC5QkSITxY8SKD2JO9mVLHCIdlzdzhoSxP
 8JrHEOY479yZAnkXi7DuyyyD57ZeUj24Yrqw6K4O86jI6a2tW+s8j8uT
X-Gm-Gg: AZFdTZcoMv7p5Ef7sKFvPjTZC4SugaSOPUhk/hycGYtx/HradfHf0Y1EJxcIrKXqp6e
 ZxnKi/+B1zi4ydxM4kKe4AMBvjV/4vO8jpiKl89oU/1UnjhArX+UVtEPA9nuRauodgg1kXSgqND
 9YL1EhJA7/NqtM4Iql2UCGblkxDz70TASFMdgvB0NN4X00ISng5Rx7Npd5WJafpoWfv1lwr7zTK
 vHRVrtbZ/iTt0Yp0DucWyn/Tm2wPCtw5++v4HPCUe1GCPQ8NX8dCrdvqwzi/Oib5siZVhLXHuMi
 VHxONGUr9yHsun6BEgegUnGRDJNdRG+PZellmYXx9lbKQF17h2W1eePCtrikHAfwU3LGzFZUBE6
 d3Pap7ih63YjIlcVJXsPoknTPWxJap+E5fvqlD3DLk6RRNf2zfzT19PX1viSLBFPxSTAn8yD+c8
 nBretjSo6YxoO5ILSORai7UpCPIBIfXjlaf5HmyspNMCCh+4/IcYBoQGN3JZKI4LZZHoNKYiL1r
 LQqovGFg6FgPMBr7Vx8geT0zS+9my+YM6Mvm5E/w/3R7Bfu2bcI8PRLUsozCi/iHSQDL9e7DWDg
 AxsMi6NPOeWz8ZQ3DsOEZDtmkwPY9B8yqdsuKaxpMI4Gtqy6LjxyckaLPg==
X-Received: by 2002:a05:693c:87d8:b0:386:b896:319c with SMTP id
 5a478bee46e88-386b8963d3amr32171069eec.35.1796296224254; 
 Thu, 03 Dec 2026 03:10:24 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672ce402sm120816688eec.16.2026.12.03.03.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:10:23 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] hw/intc/arm_gic: scope GICD_ICPENDR0 PPI clearing to
 accessing CPU
Date: Thu,  3 Dec 2026 19:10:20 +0800
Message-ID: <20261203111020.3402018-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:18:32 -0500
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

gic_dist_writeb() cleared pending masks across all CPUs instead of only the
accessing CPU when servicing GICD_ICPENDR0 writes for banked PPIs (INTIDs
16..31). Restrict PPI clearing to GIC_DIST_TARGET(cpu) per Arm IHI 0048B.b
§4.3.8.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5089
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 hw/intc/arm_gic.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45..7a651ba 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -1333,17 +1333,17 @@ static void gic_dist_writeb(void *opaque, hwaddr offset,
             value = 0;
         }
 
+        /* This register is banked per-cpu for PPIs */
+        int mask = irq < GIC_INTERNAL ? (1 << cpu) : ALL_CPU_MASK;
+
         for (i = 0; i < 8; i++) {
             if (s->security_extn && !attrs.secure &&
                 !GIC_DIST_TEST_GROUP(irq + i, 1 << cpu)) {
                 continue; /* Ignore Non-secure access of Group0 IRQ */
             }
 
-            /* ??? This currently clears the pending bit for all CPUs, even
-               for per-CPU interrupts.  It's unclear whether this is the
-               correct behavior.  */
             if (value & (1 << i)) {
-                GIC_DIST_CLEAR_PENDING(irq + i, ALL_CPU_MASK);
+                GIC_DIST_CLEAR_PENDING(irq + i, mask);
             }
         }
     } else if (offset < 0x380) {
-- 
2.43.0


