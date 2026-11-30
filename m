Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648DE606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4hpYjHa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7ag-0002gy-W6; Mon, 30 Nov 2026 15:03:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ad-0002dG-AY
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:07 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ab-0004ve-KM
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:06 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f0634667aaso42065715ad.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068984; x=1796673784; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EBGHW6bvSp1DUlZj6vAs7JPOiO2dj4LLPMrtEzMwD9E=;
 b=w4hpYjHakD8tUvh64qVOJOQJRpMloU6f2e+Uo9t8jkpJSe6JYxc5LjwT8/tIm+UVt4
 AbMVgN2vs1Jn3nzuN5eGQRbA5DaSirVirWtjIUY3EVjGNNUgpE5f0Jmd4vPkiqc39rYM
 8bYJ3hXiNQ/9FPZplQhRI70JIC2JnPFhOCCKoqIOsYy9/9ORfXD76DT2wK7McNyhbmMJ
 SHCO6MNPYp9zCbJup8JvLgB+b80Jy0oFxfyLV7XUyWLXOun41X5rtg4ypSO6A9BnjAZ4
 B6cIOxaW6c7/WYAIzR0nah4Ns6RSs8JgDDUdPOjUCbruI1kRMwZM0Rkq01LKuMmMAUyQ
 8YMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068984; x=1796673784;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EBGHW6bvSp1DUlZj6vAs7JPOiO2dj4LLPMrtEzMwD9E=;
 b=hw+jJIX1KNLJ9L1xsyiBGzgUD8p/JirEcRYR22kTj31ZB5+ByaTqQbrXo/Wm5H/X8m
 cjuBHAvfLsCiW/HC6VZJ8khvETaTkCQI950PZWKr6Uo9l13wWg6pGgFf8awJKvkBcKvJ
 PXmIa2bAXjZp1LMHxwvTpU+Pn17S+iVy5ZPsxmrEq5Ecaw5yNgJzLH8l7zFJTzDWjvgC
 3JT8cB27M8+4/BFftsBGHT+I9hQlEHsd/vOyai0ankx5dqHsaT7t3qjXMDvPVAdJp3GD
 U/sNw2laIuSn7d+8e8fJxm7/H0PlROcZj0YmyoGfADskmLm4yoZJ2+mzaN49OBuT/u3Y
 VXng==
X-Forwarded-Encrypted: i=1;
 AL+hErGGIgICXDFvv9g0LeKNSU42t59e4sKJcGXrumlfeFYzKa1epwyAxUJpWOSdk++RXYEOsFzhFkvV1w==@nongnu.org
X-Gm-Message-State: APuU4Z+t9pG53Xel7DP9SPDxtkHW3u/0sKqmnr2q4MQkprEzR8ZNIGYy
 3iNNo1YzHtH29E/YkZwq47FBJ+j+aBfCdWbtmzdOH+VCLdgymk03nQAnEVG3cqnK
X-Gm-Gg: AZFdTZcii5T4mbiYAnfTBYsnc5+ubfgM2mzBep7DCn0jmRBgtFsmOG/dPZdBb3a0Tya
 8cn2qObQ7UwchQSFIaWKWuqapVifnvQvsjHojjwuGuldGIoi9nm3wsXjC239Yrc4VKme08DLj+c
 vSI5usuiplHMrE3OmqLodz73qoE9HkuEqV4CbflHXEGLiKLfuK0r4CK/hUPJR0uDSXJv41Pn98N
 dEvTeFkbDugibj0ZhtYNm5Wi4ajSDJVxjNvJ8AZLtNfc8t7yFsHEFohYvE+48ahOEQIdNHdfP+h
 P/bMM1XJqBEHo54JeRKC1kMBhWLdS+luWRBAp7xsmE2JqVoZ3qXjIG0RPyePHKBZ0Y+Qqvju8xg
 FlLH74Kuv6m51pTNKVxuFAhHF/u5YbCuXBSH2mkVZIYcsUcx4v/DpP9x2LndeFLa3xkYP0yWiDZ
 QMPmFruY/VCh135t2rXd1AVMFCLEnwVUYXiJv44mBCnH+lA4ph956zlk/ivShAbjSyLA/e3rpa9
 NxWfCqcOs2O0F9/EPHYJF0zkjjZcbpRxlpoct+1lKeUKtVYgdOb9LLHG8Tz51Ri0kOFbjhqVt4L
 2R1F7o9VALU0YzkHr3RcyMwChM1h8vefHko416dIKgmuW7oQv0EwxH/wyqVmKqEckYBrRjK1dsZ
 repzmiSpIbNUg4mXyHIqGxq69hNp/Ew040zKY0w==
X-Received: by 2002:a17:902:da82:b0:2ef:da34:7573 with SMTP id
 d9443c01a7336-2f031e1adedmr277812295ad.13.1796068983694; 
 Mon, 30 Nov 2026 12:03:03 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.03.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:03:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:50 +0000
Subject: [PATCH 08/11] hw/usb/hcd-xhci-sysbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-8-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x629.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
xhci_sysbus_reset_hold(), keeping xhci_sysbus_reset() for external callers.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-xhci-sysbus.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/hw/usb/hcd-xhci-sysbus.c b/hw/usb/hcd-xhci-sysbus.c
index 8dd50fb..8c0d67b 100644
--- a/hw/usb/hcd-xhci-sysbus.c
+++ b/hw/usb/hcd-xhci-sysbus.c
@@ -97,11 +97,17 @@ static const VMStateDescription vmstate_xhci_sysbus = {
     }
 };
 
+static void xhci_sysbus_reset_hold(Object *obj, ResetType type)
+{
+    xhci_sysbus_reset(DEVICE(obj));
+}
+
 static void xhci_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xhci_sysbus_reset);
+    rc->phases.hold = xhci_sysbus_reset_hold;
     dc->realize = xhci_sysbus_realize;
     dc->vmsd = &vmstate_xhci_sysbus;
     device_class_set_props(dc, xhci_sysbus_props);

-- 
2.53.0


