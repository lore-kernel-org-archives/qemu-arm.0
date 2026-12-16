Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DE6606A320
	for <qemu-arm@archiver.kernel.org>; Wed, 16 Dec 2026 18:27:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdtiX-0001FI-9e; Wed, 16 Dec 2026 13:27:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dominic.plunkett@gmail.com>)
 id 1xdtiV-0001CR-AP
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 13:27:07 -0500
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dominic.plunkett@gmail.com>)
 id 1xdtiT-0006x4-FZ
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 13:27:07 -0500
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so17599855e9.3
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 10:27:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445621; x=1798050421;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UrdzIYP6cAZ2wR/6VzXHJOCoCIZ53HjC6r8zZH9oEq8=;
 b=wXvGFbK16UTV6TE4bQ2kblqlRLKn0LY+VaF5lISyYlbaYJycHZaq5MXxnsbBuRmK/p
 eYL0Tq1XC6OlQj0jw7UaI4Wpt8HA1vij5+I//VrxkfLaouW3zJNXHArWTA6fFIc5lziW
 SzxA03lH4temiVhjVpNoEFykDZcadfnwSMeoIxw0SLzpHOlYgaSkHdnu0e1XEnFieixM
 BWsvspzeElOmCELmZbtUXFcLL1ruguoHmKHtfv0XtruVweCJEmMZ2VUwX9hV/E1WLZ1K
 JfRcYnFNHRbWwYBioiKlK6fBq3ZR7PANaJhsLmCPw8S2BY9qzB/bFTlvvw1UAlhOPswr
 uWvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGMdXiRjBxmROspF3Mwc8ClQdkCnWrje3DZnsE1sfPYtNW23d93zrGuWRjKBMk7v0LiXefgCV3dtw==@nongnu.org
X-Gm-Message-State: AB4q+uETaHDoz7FmZ0DE1dfbsjv0TsZuvmO07YbRVBwxW5gl0j/cMLJb
 CCcpZ3OXxfAXB0Lil831G/Yjlu/gKCit9h+tOgwR30EdUYuDDw5YJBCc
X-Gm-Gg: AZFdTZesIIQ6YDipA9bmQ704D2oRdfjRyIylVkXpeizgGe7JVJ7aDPUIEgduM1FuB0V
 WLQOtrdsZPt9dF/t24cb1DV376k8Uovr9UTwelaFbv+NlZZk7+Qkkyzi02yEaFiKE0BulkryXF+
 Pfctf9KXVeGcvbLnWhfayy9yB2nibvO693JD3UwW3UBSEBMYSrcv7PvuCFsbDGSLB577tcVqf89
 wta3hlLNdOno4F/NEBW3J4JEL+ZtVL1f3ZvIzXhxZDceB3HBuNIzIMM9tm0F6ZBbqW7H5qwc/Tk
 penLwhwTbV+rMH1xeYjFX86pG2BWmJfpspQdG3gcLHq2YmnpXDsBeIE9qtE/nqt/aW6XDT5jOEU
 ev1xiUPXYy6ivWePgRl8O9YlsCKHh9Za5TU5QcQJEmMkPQt69QOrnIzv1i0YD61LIFmM5uDllWu
 OJkeT7Kpb843M7cayfTetfex6qfw8nWujB3mEU7AUvcz6FaJrbt3ZE3anUanIKyQhQ4eKJfadQ6
 eaWkZhHFK3AmfqgttkSiAlnseAsK16WT8tTf38WSGX2SOQaRnMfcuL9PKUU7dl5SOrsC81jJlRD
 NlFv/Ar467E7ikKfzAwlHHFFs9jbLePK
X-Received: by 2002:a05:600c:8b4b:b0:4bb:7571:5743 with SMTP id
 5b1f17b1804b1-4bd936c959emr60517825e9.27.1797445621386; 
 Wed, 16 Dec 2026 10:27:01 -0800 (PST)
Received: from tower ([185.42.0.11]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897a1b24sm171142585e9.11.2026.12.16.10.27.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 10:27:00 -0800 (PST)
From: Dominic P <gcc@gcc.dp11.uk>
To: qemu-devel@nongnu.org
Cc: peter.maydell@linaro.org, richard.henderson@linaro.org,
 qemu-arm@nongnu.org, qemu-stable@nongnu.org
Subject: [PATCH] target/arm: Check element alignment for MVE
 VLD2/VLD4/VST2/VST4
Date: Wed, 16 Dec 2026 18:26:59 +0000
Message-ID: <20261216.qemu-mve-align-1-gcc@gcc.dp11.uk>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=209.85.128.52;
 envelope-from=dominic.plunkett@gmail.com; helo=mail-wm1-f52.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VLD2, VLD4,VST2,VST4 only require alignment based on size, not 32bits.
This patch fixes this and matches the documentation.

Cc: qemu-stable@nongnu.org
Fixes: a7498d625fb1 ("target/arm: Fix VLD4 helper load alignment checks")
Fixes: 26aa0e36bfdb ("target/arm: Fix VLD2 helper load alignment checks")
Fixes: 28b3745991ad ("target/arm: Fix VST4 helper store alignment checks")
Fixes: c9bc9f57ffba ("target/arm: Fix VST2 helper store alignment checks")
AI-used-for: code
Signed-off-by: Dominic P <gcc@gcc.dp11.uk>
---
 target/arm/tcg/mve_helper.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/target/arm/tcg/mve_helper.c b/target/arm/tcg/mve_helper.c
index 4a8e0b210e..1457196ef7 100644
--- a/target/arm/tcg/mve_helper.c
+++ b/target/arm/tcg/mve_helper.c
@@ -414,7 +414,7 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
         static const uint8_t off[4] = { O1, O2, O3, O4 };               \
         uint32_t addr, data;                                            \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -441,8 +441,8 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
         int y; /* y counts 0 2 0 2 */                                   \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0, y = 0; beat < 4; beat++, mask >>= 4, y ^= 2) {   \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
@@ -509,7 +509,7 @@ DO_VLD4W(vld43w, 6, 7, 8, 9)
         uint32_t addr, data;                                            \
         uint8_t *qd;                                                    \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -536,8 +536,8 @@ DO_VLD4W(vld43w, 6, 7, 8, 9)
         int e;                                                          \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
@@ -594,7 +594,7 @@ DO_VLD2W(vld21w, 8, 12, 16, 20)
         static const uint8_t off[4] = { O1, O2, O3, O4 };               \
         uint32_t addr, data;                                            \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -622,8 +622,8 @@ DO_VLD2W(vld21w, 8, 12, 16, 20)
         int y; /* y counts 0 2 0 2 */                                   \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0, y = 0; beat < 4; beat++, mask >>= 4, y ^= 2) {   \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
@@ -689,7 +689,7 @@ DO_VST4W(vst43w, 6, 7, 8, 9)
         uint32_t addr, data;                                            \
         uint8_t *qd;                                                    \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -717,8 +717,8 @@ DO_VST4W(vst43w, 6, 7, 8, 9)
         int e;                                                          \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
-- 
2.56.0


