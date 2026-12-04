Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C56C606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2u0etBp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLiL-0006wq-D6; Fri, 04 Dec 2026 00:20:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLiD-0006ri-5j
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:20:01 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi8-0006r2-Cp
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:20:00 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so6106535ad.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361583; x=1796966383; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bD2RS50auUAwGNVN42h3+QiDcOfHyUD4MTYdKf1nmUI=;
 b=l2u0etBperLIfjjQGu5N2ZGrqJ8scdQ6fqGFROK58NiAPvnpVB+W47ugUPeZnCk9XP
 9yUo3wH+kuS1UGrDPi+hPgsFbzsDvbUWX0rbkYY5gsj4360+SfY0I9qDzppKAzDx+iII
 lsXtO2u4MhAkU8XDgMkQQYKVGpAkIZ8Qr+S1gN+cVs+yT0YiyaMehiBfHbydME/kob2p
 CxXz3XVlIG14K42JEFKgpusjaQXTLvz/6G3WUuJYcypZjZu9S+mxJdD3FF8WXXdFp5X5
 xpa+liDWtQaTBDXgA0ZnY2p1/CA95Yclh1gmjlRf+7FMzNvQUoyWx6NtlnlaElNAvjzE
 fCvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361583; x=1796966383;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bD2RS50auUAwGNVN42h3+QiDcOfHyUD4MTYdKf1nmUI=;
 b=yfbLto34Ng7E3nNNs8e6PZWwX0Ins0abbkYOOmgK7vlYn2K7bDYpxTwqmSzQ3M1fvd
 +ObuAdCdzMnl9cDEAiDLJuCCqwqknbnF69rgCpjGP6nG8+QL43mkU/hbW3bZiQYRYe6r
 9ILKTq+5yuz4aYW0nlXh+VTRNTnRu+jKIj31lC3XQuApI6kPpgHIkDit911MpGTbcbKB
 2Szu/4CSOBpZ/UL0efR4aluzA6aIGkAP68K4KxYiV9fq4A5phNOtSo1J0b1SmGGeG0ET
 aflnxoSlEy21pcr3+G/k1G73K1+5sNRlbHkwejI1iyjIDg5fFnjFunSwrlEw47Tj/KH2
 l1Pw==
X-Forwarded-Encrypted: i=1;
 AL+hErFIR7SyzTuUekzGKM5krc/ln4QngTZk+shRU+SQojXPiOPzOrM+WkKdDGd4GzWF4LuVE21xARucBg==@nongnu.org
X-Gm-Message-State: APuU4Z96zCvdvHsbBrp/8CqFNTRl07mGeH33WQTKxQ+2sYxLI/YDbdzT
 6+PsUF+5t4dD7cpprT9QQlaIeFn+LsaGEoDhbySqPSiPCjSDcQsh7Kos
X-Gm-Gg: AZFdTZfOIJs9d9v8dcu7FbKtN4s1Up4bAe2ropZRqX6h0YB/1c8gH/RREa1yrEMsHrw
 +THhpVtNlSaOI/Y3Re6GvXPhxpCuiai9aWnR8mcR44HragtL0I4Lx3XTDtAp3jp3K4KeACxJipL
 uOjhV9Lk0LqF43tMIShDCk4jccy9ps48qiJ6PUtTJnyGazpdL+SHSGvMQHY6CoZmUkcASRcvb7s
 lpPldvoK1fsFvkxkJ0HFSn0dKb18jJarTDSgVdzQApn9jtzDjqqBCW2k/buuFI4xZ2L4WIHZ656
 m63WqF9KP/yA9ejjwXzUL3QVzt0j5eSt8S72RBUwl/dkuWDCgSgS2VKPuBaFW1AMuK+ZV2ATjGk
 GA3JWiUjHr/XvchxEMUHufcFQJQMUhV5eSbdFrV7806jyFV517bS/ouFnq8A5NjZpCQyx0iqrBH
 EdUupgfPziKfdFVOff5SH6R8VSc27TPix94EF+ItUMiQ26MR2ytIo2mUpl4pmYw/8Oahp6XGGXf
 x24twxTH/TOmwQ5zQAqcUCRxd3+4tS7zc2bSW5hlJhUJB0ZeFh8SmgcLEQz4JZZHzJxCORp6zSs
 UF98jK3BkVJtOpAO+9fgIsugzSBB/ekkMLiwhaN/CBRsZZeLT2WCPrj+xti1FiBXK4qmKm2Tr+E
 jPMHRhROtSUtAnv1r5ISG1QP0vwYa8zs=
X-Received: by 2002:a17:902:c943:b0:2ef:df75:337b with SMTP id
 d9443c01a7336-2f1ba200043mr8440155ad.48.1796361583099; 
 Thu, 03 Dec 2026 21:19:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:42 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:40 +0000
Subject: [PATCH 7/8] hw/misc/allwinner-sid: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-7-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62e.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/allwinner-sid.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-sid.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-sid.c b/hw/misc/allwinner-sid.c
index b5f827d4bd..8cb2f03cc2 100644
--- a/hw/misc/allwinner-sid.c
+++ b/hw/misc/allwinner-sid.c
@@ -107,9 +107,9 @@ static const MemoryRegionOps allwinner_sid_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_sid_reset(DeviceState *dev)
+static void allwinner_sid_hold_reset(Object *obj, ResetType type)
 {
-    AwSidState *s = AW_SID(dev);
+    AwSidState *s = AW_SID(obj);
 
     /* Set default values for registers */
     s->control = 0;
@@ -146,8 +146,9 @@ static const VMStateDescription allwinner_sid_vmstate = {
 static void allwinner_sid_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_sid_reset);
+    rc->phases.hold = allwinner_sid_hold_reset;
     dc->vmsd = &allwinner_sid_vmstate;
     device_class_set_props(dc, allwinner_sid_properties);
 }

-- 
2.53.0


