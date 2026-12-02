Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0828606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSOconuQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr63-0001y0-U7; Wed, 02 Dec 2026 15:38:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr55-0000mE-4L
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:36 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4v-0003hm-6I
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:30 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so9829934b3a.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243843; x=1796848643; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hLLW1YT9DIxDX5g+KlVfkkYN6W3G6Kp4VSNEGVdB/Rg=;
 b=WSOconuQZB5v3cjWhTrA9kU94K07BVuemoHfQGd7QT0BXOqSuUqQ+Q1XvJU6OLowj7
 C8ROtwK3A22j7YKp3U4TJl4x6EuOaHKqLK2hBQQ3J6N4SnO5mZRWLPDVPbptDCeC/4wx
 HRTlQEgO8s+VB8ZVOfvyOS+xomj5BcfGWFmz15hwbTA6mbdipt5cYyA2Udc5euKWQBI7
 NKM4fsGwpxHhrj9Cbi3Nxsx1BZNTQ90+zTyIDC3kk8i4TR6vfM9YcOPFHdLtQPwfmYA+
 /WnnOcGlRMxjBYbGAOM1T47WGYsFO8E3Eb/uKs9GonKeSA7QvVk/C2ASLDIYo9MYyI5F
 9beg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243843; x=1796848643;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hLLW1YT9DIxDX5g+KlVfkkYN6W3G6Kp4VSNEGVdB/Rg=;
 b=Sf1xZMt5ztuQqxRtvjx7gNiWXMoZzvuz+5+ZIT6Cl4ncVN0/FL1WJDGVWgzyMlhu5o
 9DlDaN8XtbJ/Jtg75CuO+LXfalgZ9LLfnaYVbpoIcAV2E7+weEr9nt4p/MY5uN4ZAAP5
 jtQhnNaWVGsHMF+aQWAiPPNoiplKYh2LibiCwYgYhcdH+GcLLA69bIMgK6VNt5lJGzcD
 u7tQdb8CBibLxhCPh4PRCTyU6hplMOiZDvPmvMgQRIMgWqUCp/oVK4+Y8x7zcqM9qM4a
 PlcJQE3cIvgi8K5kLRlC0Ps1zOA2s+ZLLnxUOjmglGH/Dp4heXHihB37hiMERaLtNUma
 wOXA==
X-Forwarded-Encrypted: i=1;
 AL+hErHgLo8j22kBsX82zACV5u1fYlTAAsRn+6+u22fKov6jZMMLYsHJTWvkEhfkmdXtHtNTAJOS/iaacw==@nongnu.org
X-Gm-Message-State: APuU4Z8H8XXIyHVqCjw8ECOrKHLh07EbyPb+16PB+gCd67qrquXRSp8j
 B10gleU1qJJgQwdeB7atJhhm0jfPUe8rq+Fv4mE6cHwJm4c2xvCHBZT7rwxTP+K/
X-Gm-Gg: AZFdTZflUh+0P5oWV0glZNDJGwN6BmeDNcl1kiEy5jLoGhO9jkk1XiSdyo2X8Kuh/il
 jkWmh/9pbXXeOX8Z4doVYwhSOu7QVGVXDRWENr8yc62cDNdVKcG2vXpLDfwMNP5n/xeyygB6e/w
 NXuS8ifAHTse8gcLRpkMeeQTtawoaNr/KEaeYtWcsS2ltYX4IIrLTbOoYoCa+BNHs0teYZl9uWA
 VV5lRR5uhyCsgiM25cSW2iwyJ3+o7KDg3HP/VdWqrwE3/BMuKPCzOVaphiVZCDpC9SNz25FghRz
 buX6Zr7oWrh3zNIpKq73V+SCMvA7W5Qm3s+Y6ey7+81CgSfE/qGr2OI4kzqKCv/kRNHP38hzy1c
 aPFxuZIJlzaeF1cDByyo8HleFtI0+a9Xshggnc3a0XG4Qunq2AVRheucWQZrnitbdH9stSHubWi
 Hpza7OPozP4N1BLza++S2VqfIeyGfwVo8/bjAjkjfr65v8NiKGspJRUGzdU+PuAwKmjBGRWHYp9
 FpEnUAywNcWHQ43CHlbkZKC5wLrz39JCWVgGVy7ReHUM2bjK8n2WP0gwSeSAg6unf1TQTdU0V9g
 hD4QL/iTP1VHDnbVHQ0xpZJlz00uOIhvw3U4h4AlKWZQo0IuUz/YHVTQ+Go3uya5nI6l/B2G2Rs
 U3LRzCzkhfn1aSTwrWR5RhBqEz9v3TmIHChjFKEt+s0F8OvOrKVed0w==
X-Received: by 2002:a05:6a00:838b:b0:8dc:926f:26df with SMTP id
 d2e1a72fcca58-8dc926f2915mr345339b3a.14.1796243843048; 
 Wed, 02 Dec 2026 12:37:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:16 +0000
Subject: [PATCH 11/15] hw/display/vga-isa: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-11-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x429.google.com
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
vga_isa_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/vga-isa.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/vga-isa.c b/hw/display/vga-isa.c
index 2cccb0ef12..b1c1590bf2 100644
--- a/hw/display/vga-isa.c
+++ b/hw/display/vga-isa.c
@@ -47,9 +47,9 @@ struct ISAVGAState {
     PortioList portio_vbe;
 };
 
-static void vga_isa_reset(DeviceState *dev)
+static void vga_isa_reset_hold(Object *obj, ResetType type)
 {
-    ISAVGAState *d = ISA_VGA(dev);
+    ISAVGAState *d = ISA_VGA(obj);
     VGACommonState *s = &d->state;
 
     vga_common_reset(s);
@@ -104,9 +104,10 @@ static const Property vga_isa_properties[] = {
 static void vga_isa_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = vga_isa_realizefn;
-    device_class_set_legacy_reset(dc, vga_isa_reset);
+    rc->phases.hold = vga_isa_reset_hold;
     dc->vmsd = &vmstate_vga_isa;
     device_class_set_props(dc, vga_isa_properties);
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);

-- 
2.53.0


