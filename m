Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEC8606A336
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 10:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=spacecubics-com.20260707.gappssmtp.com header.i=@spacecubics-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ma8p5cr9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZQap-00039N-N9; Fri, 04 Dec 2026 05:32:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xZQao-000393-EG
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 05:32:42 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xZQam-0000Bu-BC
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 05:32:42 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38190551625so735644eec.1
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 02:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=spacecubics-com.20260707.gappssmtp.com; s=20260707; t=1796380359;
 x=1796985159; darn=nongnu.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8MkgUslEeKyt0JcdxO3KwBYd0ZNTdX+QbRiEBppO/4c=;
 b=Ma8p5cr9sXz6dUd+sVL90RegHdHDY0Zuf7nT9HVUG8hrBV4NPIkvr1QhcZCn3aZ0Dp
 Vk6gFu27bNMQ0L1erfFsoJPGmBDBal587mB2JMqLaqbpSY9SSwI8ZH2ErjxVMM0c5SbP
 UMxv2Ebi5dNSIAee46v8b+62wREBC6N/PeJMSX32ixBuAHWF4g0fOwt4lUIGB6doEA3J
 orsLXK1836swdrKeUkpuuwlITvle1mpFmFanImBdrCPPAIj0Tiw816Q1oH5x/zOM+Ekh
 678SLsQAvOqYxPv5EPwEtCfNsxB8x5ksMoOD2E9ITa4byf8jA77/RH7CgxDIdJEXE0l2
 VELQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796380359; x=1796985159;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8MkgUslEeKyt0JcdxO3KwBYd0ZNTdX+QbRiEBppO/4c=;
 b=ZdWCRTI/qLjgMGW+/tWLxAUGFguhf/Hvb48z2k25HYsLSbM8LK0epxNNAU6tlFe5nO
 8qBftJZ1w/auqowv0kVb+lYPCq1+RvDRTngln5bFugwETh3RI9BXV4EXMnhQMXKoebCp
 O8asZUdY6cF55+AJKSs3Xf5zILMg6W2anBcuLLJKBFFzPXNt0qu6v3WWlDFxBDqwodHn
 AbH7zaIrkc8g+PEXOp8c6H5OpPvPVwrc7Vlsfh9iLixE7HNhb4qLAnUEHPZsuL1JqsYP
 IBGQisu/6njxOD9/M/9yOJNEiGXNTNF1fwyO1W6BreoSCAemyLHNmlupWsqlPBJ+uVy0
 et/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHqrXgeLFcXdCNUl36X3UrN+zol1o85w7nw+Pdj97aBJflhwWt8zN3X25Fmc3t7892y91OPfmNrOA==@nongnu.org
X-Gm-Message-State: APuU4Z8U405GySklUjYhEshzOsyi5c5tg0p8DC1+Wqva6LWT1ifLHmyZ
 7WJYeIuriXGvzFLlzTc4rKqrewsufRz04ojm1IlBxAjAU7WJYnfyx5SLVTD1AqtxFEKTAYd/q7d
 iElRL
X-Gm-Gg: AZFdTZfPT1k0NK97tpCGurb1coFfqz5aNq0ZTjqUYgXY1Q1a/4JqT0CsEBv6GYHX6XC
 v6YnqyxXjJj/oqxzSCo9yQF1OOGUmlstWhH4ew1L0kxjnn8EXRe0/Y7gD9WighdFNAkn75L0W2p
 BQl52GODDOZGhLbB8qkDwGev1hIIfnvsIOoJbs5wukMhKbh5+rwFOCHQaSflBAdj3+gSfYwRV1u
 CwBMWwkG6VTTWbvIAOO4+ROaZabeMt4GhPlPwda8da6iRr1mQ4UZYsVOXmC05bGLUnseHV5+0YR
 3CdHWlZpp0w8cyfxB+bjUbtVc5IrRKauRBIZ0cFhiFqzr6PB0Pe+KpszdToeVDfCZON85Ra5bTX
 oEZjEKZhGYXwHb3V5NdKBxtaS5V9pSQ091Q4aGf5vW2VR2zxL6pf+Lo8QcdMwf4RQpCotljjVRV
 Ihn/Sj3K+JSuSi744ZO6FXruZwkq6pbAmN5JakEQh+K/deit3mHyuZ1VA5Vi008WgueDGWKvWAZ
 x8DOakCQAGush3hixxlfbYizWdivTwa8lgQO6h2jSlgoZKVQ/CJSXy4AY56ue0zNEqZGg4aFyNo
 y4hO9nCyeqmldSCY8m5STmcjB4ex75Bja3HtaIQ1voyBdrK3RqNB9ZDE6AeBTernGGbK3KFihNN
 YxMcr6EkXHWgLVtI/cUVa
X-Received: by 2002:a05:7023:e44:10b0:1b5:4aba:b087 with SMTP id
 a92af1059eb24-1b5d7061cb7mr1561464c88.3.1796380358789; 
 Fri, 04 Dec 2026 02:32:38 -0800 (PST)
Received: from 184.0.42.10.in-addr.arpa (58-189-220-39f1.hyg1.eonet.ne.jp.
 [58.189.220.39]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d644171bsm6195699c88.7.2026.12.04.02.32.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:32:38 -0800 (PST)
From: Maximilian Zimmermann <maxz@spacecubics.com>
Date: Fri, 04 Dec 2026 19:30:38 +0900
Subject: [PATCH v2 3/3] tests/functional/arm: Add SC-OBC Module A1 test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-add-scobc-a1-board-v2-3-99f33808e2cb@spacecubics.com>
References: <20261204-add-scobc-a1-board-v2-0-99f33808e2cb@spacecubics.com>
In-Reply-To: <20261204-add-scobc-a1-board-v2-0-99f33808e2cb@spacecubics.com>
To: qemu-devel@nongnu.org
Cc: Maximilian Zimmermann <maxz@spacecubics.com>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
X-Mailer: b4 0.15.2
Received-SPF: none client-ip=2607:f8b0:4864:20::1332;
 envelope-from=maxz@spacecubics.com; helo=mail-dy1-x1332.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a functional test for the scobc-a1 machine, so that regressions in
the board or its console UART are caught.

The test boots the Zephyr v4.5.0 hello_world sample built for the
scobc_a1 board directly into HRMEM and waits for the boot banner and the
greeting on the console UART.

Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Maximilian Zimmermann <maxz@spacecubics.com>
---
 MAINTAINERS                           |  1 +
 tests/functional/arm/meson.build      |  1 +
 tests/functional/arm/test_scobc_a1.py | 30 ++++++++++++++++++++++++++++++
 3 files changed, 32 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index bc02f6e1be..3bea382cf4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1104,6 +1104,7 @@ L: qemu-arm@nongnu.org
 S: Maintained
 F: hw/arm/scobc_a1.c
 F: docs/system/arm/scobc-a1.rst
+F: tests/functional/arm/test_scobc_a1.py
 
 Stellaris
 M: Peter Maydell <peter.maydell@linaro.org>
diff --git a/tests/functional/arm/meson.build b/tests/functional/arm/meson.build
index 72c7afc84a..88e567e90e 100644
--- a/tests/functional/arm/meson.build
+++ b/tests/functional/arm/meson.build
@@ -70,6 +70,7 @@ tests_arm_system_thorough = [
   'realview',
   'replay',
   'sabrelite',
+  'scobc_a1',
   'smdkc210',
   'stellaris',
   'sx1',
diff --git a/tests/functional/arm/test_scobc_a1.py b/tests/functional/arm/test_scobc_a1.py
new file mode 100755
index 0000000000..41d18cfef0
--- /dev/null
+++ b/tests/functional/arm/test_scobc_a1.py
@@ -0,0 +1,30 @@
+#!/usr/bin/env python3
+#
+# Functional test that boots Zephyr on the Space Cubics SC-OBC Module A1
+#
+# Copyright (c) 2026 Space Cubics Inc.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+from qemu_test import QemuSystemTest, Asset, wait_for_console_pattern
+
+
+class ScobcA1Machine(QemuSystemTest):
+
+    ASSET_HELLO_WORLD = Asset(
+        'https://downloads.spacecubics.com/development/scobc-a1/qemu/'
+        'zephyr-v4.5.0-hello_world.elf',
+        '1578aebe742e4b3fc10af22994de4cd7feda3b54be19486a2efe42c099734c60')
+
+    def test_scobc_a1_hello_world(self):
+        self.set_machine('scobc-a1')
+        kernel_path = self.ASSET_HELLO_WORLD.fetch()
+        self.vm.set_console()
+        self.vm.add_args('-kernel', kernel_path)
+        self.vm.launch()
+        wait_for_console_pattern(self, '*** Booting Zephyr OS build v4.5.0 ***')
+        wait_for_console_pattern(self, 'Hello World! scobc_a1')
+
+
+if __name__ == '__main__':
+    QemuSystemTest.main()

-- 
2.55.0


