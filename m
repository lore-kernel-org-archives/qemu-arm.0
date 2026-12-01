Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3AA606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 20:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjsjGang
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYUO2-0007NL-TG; Tue, 01 Dec 2026 15:23:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMy-0006uq-49
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:37 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMj-00080p-EG
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:20 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso5968818a91.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 12:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156535; x=1796761335; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9BaogQjfeeRXWA8P3hI2IL7TSiCvo/GH6jRj5LGq36g=;
 b=fjsjGang1/8/JomoFyY1yyOfk0kU6BtnZAbvbLmxeyA08J1emf1RZmd/7JvUD446Pk
 7riyzugWFXTBGc3JXjM+5wygZOcw3eCfPEk8teoYH059OKER8o86s6aWptPnms03VnHM
 0idwGsB5pFt6ES/zeXud6a00jiqvB1kjui+e1OMThXPBksnM7415mmB3o+IhhhUZdXAk
 vq+4NoD9IFsmtG2QCZiPfSZKHZgOw829awBm7uHaRFPieKyw87WGLlDM65bcnuYYJ47U
 UCcm2YjIgKsL2g6cVyf1YGYD0Zht3EhN9KJr7ItQsPnQVPU2x7sJ9Thn/z+k1EMZ62AV
 szrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156535; x=1796761335;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9BaogQjfeeRXWA8P3hI2IL7TSiCvo/GH6jRj5LGq36g=;
 b=lzj3xRHr/H5TowtGCNMHddtqCjzbqT97Ev4JI5Wx4W8IrXI1UdYhJAFd7OpfYdXksJ
 P9ddDpOnzEQf/w767t8IBAMfmnWM3bCS0YLOeD7zfKptgcFI97LovOf0tMy9kGoeinhn
 ovla63SFK64+9YCsAPjk6OOSkJST5F3ZzMGTUq1qWyyQt4VQIeBm7oaLw5fGWy0NzGRJ
 gtY8n+ltng0jU/f4/2v32HSzten3AMvDTiNJ/PAhC3b65ukLO0gXBce7URl/5Babs95N
 3smOfXPgNPXfkZ22OjqWgWTxNUZ3kcdSW/9dA8RJuWdcsviOjWYtGH+AJS1uvjv2GOBx
 OX0A==
X-Forwarded-Encrypted: i=1;
 AL+hErFPTPSxZyTUwlwFKlyjvxKlPJ/kW1c/SQV69fpz28nN3Gx0VzbZ4V+h3LeJnsH2II4FAXYrL4qTlg==@nongnu.org
X-Gm-Message-State: APuU4Z/IcvKZ5UMPD3kZa/WP3AlbM3kWPMP1UC3YyF+9JcqJhp8HFgkq
 zhejJEEV6cKAqN5FkYdC9x3f04kiOUQA4MT4yPmlaz5o45jCapvhuCA4
X-Gm-Gg: AZFdTZfWqLX6Hm2G0Rkcgm0RufyVLtxKdFYjw6M7JFmhdck0NSXDka9oAvYQzM3QNTx
 b9LY0Ok7O/lqnNSkfAAse/qF7CNlwQHo4ODqE06lniy5hcSMidjVQIhP48X6zC3VCLbpvvigqgq
 irCDTtwz+uTqSak/rUshW7r+UIYMuihqLVCVkhpWSxBm55L+CxFeJVo2lc++KfNf8NMHwVtTRCd
 5Jy6/1NHdcKVnOaIvkhuCZO9svigY3/lIzExXtjKW7yzUAbjMz8qwcfKSYv5ff4c9UHLu/LXubp
 v5rJKLgIiN/dUu0miPCzRhvsbt/xWH2jApfmY8x79d46J884/AlTVoW3NeSO1WrYzibk5hkyc2c
 +bra5i+/c+uh5SBdQrCa//VFbo5Q0dgfjPjeLOoypRBBdOiun6n376h303O5MiUvoOXIBj7BRt0
 84QoRKRXF09OVkzRpQUAPz77oHhEa+GGgM2skJXFdl4AjAKtH2oBEaC0nDpScYe+MLuogSvi8vy
 HhjYynqg5vLVXcEXw1xlcb1grsksrD9pgwPrM5bSUPbTrw+0npoLJfOM3ZvqFfJonLtZ0eU/gQS
 i86A5lIhapKXTZsAHYVQkPGjEY0vxPFSiQjUPvM5lfiHjmkmbLb7fMEqMA07iaXDiKpzDVTKLzS
 jPpLG+P/4jqrxiwRHpwuuSj1Abpi4bJs=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id
 98e67ed59e1d1-3b41c9080fdmr37587547a91.34.1796156535476; 
 Tue, 01 Dec 2026 12:22:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:11 +0000
Subject: [PATCH 2/8] hw/pci-host/gt64120: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-2-df08972f92c3@gmail.com>
References: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
In-Reply-To: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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
gt64120_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/gt64120.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/gt64120.c b/hw/pci-host/gt64120.c
index 566f928..e00d1ec 100644
--- a/hw/pci-host/gt64120.c
+++ b/hw/pci-host/gt64120.c
@@ -1034,9 +1034,9 @@ static const MemoryRegionOps gt64120_pci_data_ops = {
     },
 };
 
-static void gt64120_reset(DeviceState *dev)
+static void gt64120_reset_hold(Object *obj, ResetType type)
 {
-    GT64120State *s = GT64120_PCI_HOST_BRIDGE(dev);
+    GT64120State *s = GT64120_PCI_HOST_BRIDGE(obj);
 
     /* FIXME: Malta specific hw assumptions ahead */
 
@@ -1297,10 +1297,11 @@ static const Property gt64120_properties[] = {
 static void gt64120_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, gt64120_properties);
     dc->realize = gt64120_realize;
-    device_class_set_legacy_reset(dc, gt64120_reset);
+    rc->phases.hold = gt64120_reset_hold;
     dc->vmsd = &vmstate_gt64120;
 }
 

-- 
2.53.0


