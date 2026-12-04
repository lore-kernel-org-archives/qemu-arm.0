Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB7C606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e52UXTCV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZM54-0007hh-As; Fri, 04 Dec 2026 00:43:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM51-0007ew-9b
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:43:35 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM4z-0001qK-Ll
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:43:35 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cdb2893531bso207411a12.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796363012; x=1796967812; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zzMkP2zTaU5lkuqT4mh4caKK3Iw54ystQ5zEydJhpuM=;
 b=e52UXTCVaYtFh+etoAsSF4LTt0tKBuyY/ksofPgtgxLzzl0b80SHNme4OGmD4HSmOa
 r/eTYo+xycFiOr4O9G5Hbi9UizBV5X+Dko5QZm7WCCcd/9wI1PzqPwZTqbsNlzR8erR0
 ZhrTDXUmSH2GZ2tL56qM/WtjdZLzPUrIgRzyCb4sGJZ6JyPS+pItpaOeQrNpogD2Xpsx
 xLjc6tXLdmGUeuLCR7zNAlt0V6KFyCmOFvJ8gFe7YtHxzwqOFt0tko5bXYIjnewaIEp1
 eCOzQ3689un88rtDUmQEa4c3Y/hdWSMQE1OtqX07wHEEMsvl6b9iF2iHhWsWcWihTN7Q
 Nzqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796363012; x=1796967812;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zzMkP2zTaU5lkuqT4mh4caKK3Iw54ystQ5zEydJhpuM=;
 b=lJ4hjt5LTaW7Y3iAyes/voUZANQUfVSDDaEeyUuju/GucI2zHvjwhB6GM8BN69l7Oo
 rD0q/BqC1SSTy4HuM+YQbuMGR24mhM2Opsi7/4cZWtwPmtjKe0ZUFjdguREiRsXbp7Hn
 Vr/MSIm8DLNL7XaFgr1JJiD7W0eL8Zizsc3gIUPI7ExuU2yacAC6FrBfnL2ez25tvHRc
 +qRRanD+UrT9oG9UQspqL3sEOejmBQJYzKqTgKZXyAqUFuEFRk1WF2LzG4zeInw0TPZV
 uqutDtY3b8MJWa/na0UjAZ9rop+5dZ9B0aRz9r/3JHLH0/V5Z038fhr5DYP+g4SPjwB+
 VEqA==
X-Forwarded-Encrypted: i=1;
 AL+hErEar87SvHakU9GVyAeAR+Up7J9QAOlzBqywWp5lfjtHIF9QcWZwVy49mxFiJHdPeROgZJqYh2S4bA==@nongnu.org
X-Gm-Message-State: APuU4Z8fc3yupAAe6vYpHg3sBw/ugkQ5a2yL9u4JRjaOskCGM1OZfkLA
 HwWo86JhHacN/Y/HK8SlJcVr94e3gLNpSrlqtqpSq6EfgD/5AIGIXEtF
X-Gm-Gg: AZFdTZcZ6EXTpfvtpcYTHGTTK9dbywKuhA7/okWe0Qo8m20k/+6+HuqquIAhm0UcgjN
 wXV2WU7FQyTPQe8AR5jMW3gI3+z9r8xiImhEY68U6D40/pF0Y7OtHvH0Yy4nUX1bYUjiaKFg1VO
 m8zEy5JFWPJRkF40HTpdjJMVfW0aCPulxORqf1GTSjoLJYsJWedQMsP2h0R0bLdiNkahxPELifP
 NqfHSwyAFeYpAUy6Nz7tnq9ap9D6yrvpKcJxFpscXJUwHi8kGNVUUGG19WeBg5Zp93KhO/LLUWP
 54QYfyQ3bq0NJ2pBB8t13vkPOWrwYNP8gpsA/5tZacDKmolmrpDbAp400JmI3Hd4Amm86NFtxiM
 Woz/LtrLUWp08LfhuIFBUkXtlbUnJ9S1rnMrW0DfSNztf8mBV2purzDSGIFHC//rf9bT/up1l4J
 CryOFjAxgr5qwoUvndADnB/i6ALu1FD7IpWe7JvQznR8LVysWtR4RDi9icS/XK6Tz8+K9zHNlwm
 jaIXUlz8yK3+OGTA45Cpf8eGqGER0ozXBaTqQelSpTg8IvQXn3LW/VDEbRnxQpRbJIlpt7vVoZk
 e972rF+7np0unYyfRmWwhfv5oXjFOmpwAKAUywI0WFR7+M5Od5EEzAZ1T+6o1nrA4YfXkmggfzb
 pt6qpgaC/yt5GUoyzfTT8MUJjMb3wjX8=
X-Received: by 2002:a05:6a21:1644:b0:3e0:b445:5612 with SMTP id
 adf61e73a8af0-4156164996bmr1073866637.14.1796363012071; 
 Thu, 03 Dec 2026 21:43:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm613639a12.23.2026.12.03.21.43.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:43:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:43:27 +0000
Subject: [PATCH 4/6] hw/misc/ivshmem-pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-xilinx-pci-v1-4-570848db8663@gmail.com>
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
In-Reply-To: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
To: qemu-devel@nongnu.org
Cc: Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x535.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/ivshmem-pci.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/ivshmem-pci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/ivshmem-pci.c b/hw/misc/ivshmem-pci.c
index 372e9dc58d..7345e44624 100644
--- a/hw/misc/ivshmem-pci.c
+++ b/hw/misc/ivshmem-pci.c
@@ -730,9 +730,9 @@ static void ivshmem_msix_vector_use(IVShmemState *s)
 
 static void ivshmem_disable_irqfd(IVShmemState *s);
 
-static void ivshmem_reset(DeviceState *d)
+static void ivshmem_hold_reset(Object *obj, ResetType type)
 {
-    IVShmemState *s = IVSHMEM_COMMON(d);
+    IVShmemState *s = IVSHMEM_COMMON(obj);
 
     ivshmem_disable_irqfd(s);
 
@@ -1006,6 +1006,7 @@ static int ivshmem_post_load(void *opaque, int version_id)
 static void ivshmem_common_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = ivshmem_common_realize;
@@ -1015,7 +1016,7 @@ static void ivshmem_common_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_IVSHMEM;
     k->class_id = PCI_CLASS_MEMORY_RAM;
     k->revision = 1;
-    device_class_set_legacy_reset(dc, ivshmem_reset);
+    rc->phases.hold = ivshmem_hold_reset;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     dc->desc = "Inter-VM shared memory";
 }

-- 
2.53.0


