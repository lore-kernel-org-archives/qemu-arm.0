Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCE7606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6ElMer6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYrDE-0000PS-Ur; Wed, 02 Dec 2026 15:46:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDC-0000Nd-Qj
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:45:58 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDA-0006gS-TH
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:45:58 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso2502437a91.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796244355; x=1796849155; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S20sco6yoNF0+NG5PTJvRW0Tg9UlfmfR7bs5CJR6nCc=;
 b=y6ElMer6E2w5i2TTMYiY0xQvAoX8bV/srYMqWjA+uUkv+occ8dgeCpScJVJhr8yOF/
 hSwx43cq0FdgAbT0E2t9QfkE5gXXFXzfOGysHRG4GURJyYashvURIZgNcMk8QVxQkVS7
 Co4m4MvxZTfMc9SJ6vTY7E2lMefeNhRF9448a+7tm5xyo96YrbWuEHK9vob5NdaXwPWC
 mj+Ql4nlSlmp16q+GjGEC7gU7U20OFYmoaRUeB20ubmtq9l93BpeiRmOqGmkpgvZMz12
 bfJXZ94K3LpwWpNm+te8TD0wkfdrzDl/h9b1+BKJPfP0epJ7qWI/s2hdY1nKKtjlwApG
 jrvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244355; x=1796849155;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S20sco6yoNF0+NG5PTJvRW0Tg9UlfmfR7bs5CJR6nCc=;
 b=oMkZZUk8muq6G4zXaE+UeQnq99Uw6Dq89E3EzNje1piTUCjfzxkvYZ51on/kM040ZL
 76/zdSLYBFdogW17YBtKdIaHy07YckhZFmYNtDx3EqEcHvO3nGdFQpAY8B+jeG7+sniW
 eQrMk3MkW2RfybzbNzYMfqXHK/Jipohm8Q0MIEprmIF7pf3fS9CmqoWHn/OKn2XB6+qT
 D/s0OwDbWVNBovAPFZ+ZEsDcV9eKj684g8DH2YD+d+my+e1Pk+WGfXQEJ2Byx/Dyza0J
 ebtHTVWbfYurLGRKZUAl/s8frYgAUtJ+wyL2EWE6l4rnGHSprIEmpLVDmTB8GzkYa3yD
 pI9w==
X-Forwarded-Encrypted: i=1;
 AL+hErE2hS9WtkEg3JmrTxM/ZJXE7RMlGHnAE62exVe3WAZzDxmz+venk2hU6osrc3g+EPItUIX1WK7PTw==@nongnu.org
X-Gm-Message-State: APuU4Z+fcYWolrbJ5oVb+2+/yQ+CHLJFWH10fz0iezbh9vkkskYDxW2W
 YljGUmL60TQEY7CSzE8AQXMs1wFSkPc00owiW11XPb+Jdd0ncC2Tu6M2
X-Gm-Gg: AZFdTZceSe8pR8fW9GkKszz9FmugPE+Xx0N184//dA44+LiQCFueFYaTog1WiUxkKJz
 NF2DNBYbYJvKQtihFiSO6VfmUcqCabn7qnHQKBhgjMP7pMt0/KbEKHGw4LXhoHNpmCq8dia7sCu
 JHWLumgjL0PV9fbSZF/gaeGwCOSxa0pC/ZKnY0uUp5Tzx3+1+1GeujaX7k32Xh3YOQEAdZGFlZ5
 FyxI6M3PBnhZBK4eCyC0u8i6LF/ul1QJHitYgq9hD9i0jZmPVRXCQnvsAJYm9InjWzxAzonMgMh
 ZCdPjeZZ5SPO/zuzS8qPFJUXpKBlq9xidVtrag1NaJjUX7esFQ5VgH+X/bqk0U18Mt5ZcvxBIPo
 aqHgdHyAZByYRRVBQdfX0KjSyqobWrWtowNmqQmM/BCTe6Z/zGjMmkFyrfdiOwBXY5ejjeqpGXz
 3UuTZMBW5BJ9uj1Nw6YvMbUuHqwopveMJqaUiwd0ERIN9wTbCNnyZcQ782+wvF1mYCEsJNhW6is
 o8QVRrClaw4dNY4tJaLf2iR/qSR9zgc1jZiflSB5xIA62EronNR/6I7GY8y9RrZdQkpaWdmbV0t
 GrAEdFxVofuk32liLXWLZG0SLqwWZUtiMu6Az6CIBIsM5CYFuHBvYY/0qvQL9TLBUDn3IiVbmO3
 wdMwkbwHCMbBeAla9kGvxPFOTS6wH9vg=
X-Received: by 2002:a17:90b:3e81:b0:3b4:7ef:e265 with SMTP id
 98e67ed59e1d1-3b41c979c74mr37164791a91.57.1796244355425; 
 Wed, 02 Dec 2026 12:45:55 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm729970a91.11.2026.12.02.12.45.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:45:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:45:50 +0000
Subject: [PATCH 3/5] hw/display/dpcd: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-2-v1-3-6c67fb4edefc@gmail.com>
References: <20261202-display-resettable-2-v1-0-6c67fb4edefc@gmail.com>
In-Reply-To: <20261202-display-resettable-2-v1-0-6c67fb4edefc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
dpcd_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/dpcd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/dpcd.c b/hw/display/dpcd.c
index a157dc64e7..13ac5b823f 100644
--- a/hw/display/dpcd.c
+++ b/hw/display/dpcd.c
@@ -93,9 +93,9 @@ static const MemoryRegionOps aux_ops = {
     },
 };
 
-static void dpcd_reset(DeviceState *dev)
+static void dpcd_reset_hold(Object *obj, ResetType type)
 {
-    DPCDState *s = DPCD(dev);
+    DPCDState *s = DPCD(obj);
 
     memset(&(s->dpcd_info), 0, sizeof(s->dpcd_info));
 
@@ -144,8 +144,9 @@ static const VMStateDescription vmstate_dpcd = {
 static void dpcd_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, dpcd_reset);
+    rc->phases.hold = dpcd_reset_hold;
     dc->vmsd = &vmstate_dpcd;
 }
 

-- 
2.53.0


