Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69409606A335
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGp8vrAW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgWE-0003k5-Nj; Wed, 02 Dec 2026 04:20:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVi-0002Jc-Bt
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:23 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVc-00006t-EJ
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:18 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso7771843a91.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203209; x=1796808009; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xEBv5T1QPLsiI2pJ41w1Ro+NUcbPAbxJ2LzKDivFnu4=;
 b=QGp8vrAWfndydBim18wf/HCUOjvxNDMIC1aQ55fmoYWmwggzMNaqSVy0bSuFZrfWhV
 FY2DwN7jAhZHfNfd9MQXMBidcaGo+3c9d+f0s4pzGzF18iEx4OBrvimHE/HyISoqJwiB
 h+zuoJ/jhXvpqt7bI9LaMvzs9+4PKdByqRa3YKTV5fW/onvllp+5rskSSqLv62iRYP2q
 R0O+XzLmVqhygPTB8JsUP2PNmxx5jsy5wmcLQy0D1gFR8Y7sLxHBcvQwNwIiHfmwRcy0
 CZh0fECcfTCpEEC8pmnVao9x5ssgSUX1OSXLBgflyXUDp8LSjApXLebCPF7KHLbA7qDI
 3IpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203209; x=1796808009;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xEBv5T1QPLsiI2pJ41w1Ro+NUcbPAbxJ2LzKDivFnu4=;
 b=v6y5jdlPjzRe98eKwNs4xYBC5IIJPW1+aUX7lK0eDiNDv1YnZ9olWMEFhpaNP22AzU
 4P52ck+tICOfrVL7KHTrTzBZ8CZ7arRD8JIgXDB6+Yopf09Hu6y4/XZmtmzrrYfEYC7j
 8jSdDJAekUoQQj75MLsp+Hh/gYjWgtWQAxF7xYcrg1dt0n1UW20J0/wJAsKQEPFDRlET
 XS2K/zpj9JTh5Lkxt6+eRSQOo+1C0ZyzHGUAlVYlQLh+B8EaVE9Fi+rVWByEGn04b2Ne
 TU8uWW+MJfNttvw7FOob2JeB4DtLkhdAHv+n44w7zosH3sqzuCuGhzIB4LoASxEIZdZd
 DJuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFTVXRNKnjHm3g+/kEKLMz0CRxRkgjhx4FvaHf2s0H7CUVpBUEQhS+X+xsg0nh+kqQCwO9KpfS/BQ==@nongnu.org
X-Gm-Message-State: APuU4Z8mCeUym+EKqm4jqv5gFeLRpfLEVV2ERLhfhFSaR/VW4MGNTbeu
 gLUgGpEimHY2lGkgW3H7PwAJ/8taYBu0kIUTcHcHJWArNWJbv1FPJW3d
X-Gm-Gg: AZFdTZcjtM+/ZuRVpozeYUpDG1Qyg15+r3/S0sd5jxJ1Vts2Kz501wyTkr79/oAKZ1Q
 KvbaXdGioXIW+dbfTvh8DR/cDx73BEW1CXKnVRCiSkJ3+jtt5DRE381ECIoinV00Fal4UrJFvfz
 3YhBxZNd+ha8tlLHhRMZF1HVumX+4Ain3QS9KKyZnvFw2Ry7r2mn+9hkiQRVrTHN8EZZm3tx1vJ
 nVvVOjroV7DsFvo+M7DF5DG8I4szH5q+sCaascOxXum15bqxde0D8z5xT9kJ0PbDypti7cFu4Oa
 mceGS5x6cj6QcKfSwwf6IPMn+OG7V63pLznVXv3FwUJkQyp6uF0SKWxgtPWi9fza7loMF/ZfkEl
 Spt0ufPNPu9yDtjbttjDDVG//hao7aA8VH6Ibz1W48VCWc53Q9iDp4/HW6vIlZT6mQQgihne7Cj
 XCq6Qc2t81dBCVVTmX2Gst+DFGXrBoA0aOKsy9NLqiYmy+Wl8LV/Xd0xjMm8FjsnMlEcJs6mzLv
 RBJOmSssvbZM1R+4cQZZVsi/GoZzdj3wJDX++ApYddNZHhe3zEM+zq+rDOTLhUoXjHaPZ5Pg2id
 NKzoGrhgLl7q5KCGeqR6TRk1VTsuerU6DVkloZwmVZYjdgZ3Ousyg9bwspgka4Gzrl22I06aQIw
 HQYnu3roL7P/sjVgDH4VQv14T5RPk15Y=
X-Received: by 2002:a17:90b:3c11:b0:3a4:7195:ecba with SMTP id
 98e67ed59e1d1-3b41c907eb4mr24513538a91.20.1796203208753; 
 Wed, 02 Dec 2026 01:20:08 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:07 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:20:02 +0000
Subject: [PATCH 11/11] hw/ssi/xilinx_spips: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-11-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
xilinx_spips_reset_hold() and xlnx_zynqmp_qspips_reset_hold(),
chaining the parent hold phase via
resettable_class_set_parent_phases().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/xilinx_spips.c         | 21 ++++++++++++++-------
 include/hw/ssi/xilinx_spips.h |  1 +
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/hw/ssi/xilinx_spips.c b/hw/ssi/xilinx_spips.c
index e4fce2c..6c5b526 100644
--- a/hw/ssi/xilinx_spips.c
+++ b/hw/ssi/xilinx_spips.c
@@ -366,9 +366,9 @@ static void xlnx_zynqmp_qspips_update_ixr(XlnxZynqMPQSPIPS *s)
     }
 }
 
-static void xilinx_spips_reset(DeviceState *d)
+static void xilinx_spips_reset_hold(Object *obj, ResetType type)
 {
-    XilinxSPIPS *s = XILINX_SPIPS(d);
+    XilinxSPIPS *s = XILINX_SPIPS(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
 
@@ -392,11 +392,14 @@ static void xilinx_spips_reset(DeviceState *d)
     xilinx_spips_update_cs_lines(s);
 }
 
-static void xlnx_zynqmp_qspips_reset(DeviceState *d)
+static void xlnx_zynqmp_qspips_reset_hold(Object *obj, ResetType type)
 {
-    XlnxZynqMPQSPIPS *s = XLNX_ZYNQMP_QSPIPS(d);
+    XlnxZynqMPQSPIPS *s = XLNX_ZYNQMP_QSPIPS(obj);
+    XilinxSPIPSClass *xsc = XILINX_SPIPS_GET_CLASS(obj);
 
-    xilinx_spips_reset(d);
+    if (xsc->parent_phases.hold) {
+        xsc->parent_phases.hold(obj, type);
+    }
 
     memset(s->regs, 0, sizeof(s->regs));
 
@@ -1502,10 +1505,11 @@ static void xilinx_qspips_class_init(ObjectClass *klass, const void *data)
 static void xilinx_spips_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     XilinxSPIPSClass *xsc = XILINX_SPIPS_CLASS(klass);
 
     dc->realize = xilinx_spips_realize;
-    device_class_set_legacy_reset(dc, xilinx_spips_reset);
+    rc->phases.hold = xilinx_spips_reset_hold;
     device_class_set_props(dc, xilinx_spips_properties);
     dc->vmsd = &vmstate_xilinx_spips;
 
@@ -1518,10 +1522,13 @@ static void xilinx_spips_class_init(ObjectClass *klass, const void *data)
 static void xlnx_zynqmp_qspips_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     XilinxSPIPSClass *xsc = XILINX_SPIPS_CLASS(klass);
 
     dc->realize = xlnx_zynqmp_qspips_realize;
-    device_class_set_legacy_reset(dc, xlnx_zynqmp_qspips_reset);
+    resettable_class_set_parent_phases(rc, NULL,
+                                       xlnx_zynqmp_qspips_reset_hold,
+                                       NULL, &xsc->parent_phases);
     dc->vmsd = &vmstate_xlnx_zynqmp_qspips;
     device_class_set_props(dc, xilinx_zynqmp_qspips_properties);
     xsc->reg_ops = &xlnx_zynqmp_qspips_ops;
diff --git a/include/hw/ssi/xilinx_spips.h b/include/hw/ssi/xilinx_spips.h
index d1eefa4..f7c1405 100644
--- a/include/hw/ssi/xilinx_spips.h
+++ b/include/hw/ssi/xilinx_spips.h
@@ -125,6 +125,7 @@ struct XlnxZynqMPQSPIPS {
 
 struct XilinxSPIPSClass {
     SysBusDeviceClass parent_class;
+    ResettablePhases parent_phases;
 
     const MemoryRegionOps *reg_ops;
     uint64_t reg_size;

-- 
2.53.0


