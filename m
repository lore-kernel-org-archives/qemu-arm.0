Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003A1606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 17:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAwBuowa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZXAe-0006UY-1r; Fri, 04 Dec 2026 12:34:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXAE-0006QP-Ng
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 12:33:44 -0500
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXAC-0003TQ-HA
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 12:33:41 -0500
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-1b5d5f3d5b8so1304375c88.0
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 09:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796405618; x=1797010418; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oh0I0qDQnrpDWxeDmSIZKQvvuV5768QTCYSLsommmiw=;
 b=sAwBuowaXS8gX7M7spqb+Q3mhBbXMP95UNlQpSslag3s32o2xTQ+oXdCr5Qu86ILSR
 ZRNXSk96VddVMOTa3gCWEsmk3fUxBEXcVVuox3K7GSfgtOkpiLSQmvVovbe/z30IX31Y
 71tCJEK7vFUaK/cvXkAAnmaXX9VTSUKkenl67ZIq1t2dayIE4c2I+EJu+R7fhI/uJIn+
 JAz0PAS3dK5vUpeJbhmsCdBi2ZctXnSiOr9NmeRp9RODUgQ8798KYMMKOkOeN3fI12Sr
 XbJ9imeg9vQVfEfdrVIj1XaXJ6fHnW14+GkLcrTgDqgFgL0pOZ5Idp0hc0s08xbcjpXX
 Kihw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405618; x=1797010418;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oh0I0qDQnrpDWxeDmSIZKQvvuV5768QTCYSLsommmiw=;
 b=2F7NFr7+B7IfLdV/nb2B04EtOxhOtC5aX0OSNvq4LzUeWHMP+EesjySrr7AS2VVruU
 BmBr4S2ExyVy6Rpqnl2nX308pVRWMy6UmRKkmrSKe30bQyvZWfALCcjO5HElB76bL5L0
 oL2CE6/S9DNjRcnt3TZkePcDtKApQxX44CdJ8yjOMhoiIAlunTjbABndalte5aeD/yMn
 UdiAeu/v6FBAP70SnSYiLegjWhZQZ4vaeG5IbLmawjWkm7jQe2QJ2KPHp0DeJCfkUEsx
 gYHomKanIbN8ZBumWhhXXXxeWOZsYq02gv8MOE8mFqdu3sJkoQjVCFzXp/f1dBpffDyG
 9k0Q==
X-Gm-Message-State: AB4q+uG4lg0GXzQByYF3cOZ4KnhbVk+hX31jbVtcAHZDOO8/xVGIRUh0
 LICx1m+X3L2X9DEDk4WZZ4ZIrrPjMQxRJhg7SsncI2/BPDduFYEAGFMj
X-Gm-Gg: AZFdTZdrh04OOY+pY4VLuqCgpKXufHrmHWQiX3snbT4TqK1qAVUP646Vtc4vWZDvMcj
 KvLstaX2SEg+Uck14fSZ07cb5QMalHixQZn7OAysEmMg+ajzGHFTOToFmtZ07ljkLqIrhIkOKbv
 74UE7THfAf3yBXQFx/06MEiQCqSpwguOe/cHE1YDjeZauDI/lpBtsAI3oO2zYyOG4ANDkC6GZm0
 XaxCUt5mm3Rb6rvon0CgOHAbmzaw7dhT/vO5WWWvv2BQfBV0dnovvDIrofdgVVzf7m4L0LxrA85
 wNqJFduTpKKihbYi2hiyqAFbLYt1a9dEK5izTFGPCwWKgnb4EaVLpJQIhB51+ihfrV/FQi94bBX
 DeG1qeU1lGswTZmRirooY2R7c+41XXSbALkbHh69p1IMvWiefXe6Y8sffcNmzhLMRKoYcgiJ4EQ
 Ezlsv+pLRBDTgBIiTrrVkCIjCK+1g8zR8xQ+anNAD7HlTcWC91X8WPqw40f/qV+wabT4ouqJtRZ
 44l90ZZBsdGu7GBflJCLviAYAzGi+ks5pXt0P9H8OelEIr5BkSTQEoJlHdWYXwHNVys4ST0W7B4
 wnDiiZFUfb+i6IbjsZtU7OiKRLRbsLIO31jOls4Ledvn4FMutm+/ciIiYu1c4Yg=
X-Received: by 2002:a05:7300:a506:b0:385:bc4e:dbbf with SMTP id
 5a478bee46e88-38752169f20mr2746667eec.37.1796405617962; 
 Fri, 04 Dec 2026 09:33:37 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224312fsm9784278eec.26.2026.12.04.09.33.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:33:37 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH v2] hw/arm/armv7m: Register reset handler for all CPUs in
 armv7m_load_kernel
Date: Sat,  5 Dec 2026 01:33:33 +0800
Message-ID: <20261204173333.2007543-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122c;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x122c.google.com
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

armv7m_load_kernel() previously registered armv7m_reset() only for the
single CPU passed in, which left secondary CPUs on dual-core SSE-200 /
Musca boards without a system reset handler when SWRESET.SWRESETREQ is
triggered.

Follow A-profile's arm_load_kernel() convention and loop over all CPUs
with CPU_FOREACH() to register armv7m_reset().

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5090
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
Changes in v2:
- Follow A-profile's arm_load_kernel() convention by looping over all
  CPUs with CPU_FOREACH() inside armv7m_load_kernel() instead of moving
  qemu_register_reset() into armv7m_realize(), per Peter Maydell's
  review.

Tested on mps2-an521 with the dual-core SWRESET.SWRESETREQ reproducer
from https://gitlab.com/qemu-project/qemu/-/issues/5090 (3/3 PASS).
 hw/arm/armv7m.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/arm/armv7m.c b/hw/arm/armv7m.c
index 68a1cbd631..5bdf3b6caa 100644
--- a/hw/arm/armv7m.c
+++ b/hw/arm/armv7m.c
@@ -639,7 +639,9 @@ void armv7m_load_kernel(ARMCPU *cpu, const char *kernel_filename,
      * way A-profile does it. Note that this means that every M profile
      * board must call this function!
      */
-    qemu_register_reset(armv7m_reset, cpu);
+    CPU_FOREACH(cs) {
+        qemu_register_reset(armv7m_reset, ARM_CPU(cs));
+    }
 }
 
 static const Property bitband_properties[] = {
-- 
2.43.0


