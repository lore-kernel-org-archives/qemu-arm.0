Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D0F606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhZ6dNCc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyed-0008Nz-UZ; Wed, 02 Dec 2026 23:42:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyea-0008M9-PJ
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:42:44 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeY-0003dR-LI
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:42:44 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f0458cc9easo107974675ad.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272961; x=1796877761; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jdo9ifDzdj8EH4YW1Uxz1k6efk6KfzysM5IpB32Oa6c=;
 b=FhZ6dNCcYuOsSC2j86osrdKKb16fepX8IlnjnuxxDn2hJ7MIHzbIv7evzPAmeNQ/9S
 WcakNpxiPDz4sQ4uHttxCdH51Sg/Bn92ta4YdouxsOOgMViaLMhx9uSj74POXU6WfFn3
 M3vNb0B4miX+n8YgBr7E9h2il/2AyR/vNDY7wXLy0PLEmsDj9rFZd3JutYI9GQmkP+ct
 9lyz9p03ZjNcdntAL3ax5ieqbw85owGXX52zEuZ4w0/tLE8fQEHlRXvkHueROcPOQ+iG
 9vWSD8Z3edVzRmZiIRyBxrJ+aSww5TfKk9T1gQWFDuO4XbE8o1WsodXk3Xhzh8YQJ2dw
 6yCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272961; x=1796877761;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jdo9ifDzdj8EH4YW1Uxz1k6efk6KfzysM5IpB32Oa6c=;
 b=q++cBfrQA1xKqd8xwjCDUKbfdn/jAORRZdJkb1Nv7cUbu76iLcczPmyxDN1sL6qx3H
 GRiq69wPLBB1HSpXg3smR+NuVt9498E6YiHQJKjo+8JLkqssX1VavAvCw/loYZEYcHRG
 ASmgTzV5KXPn46no0Gi9V15K7odZdJlxUOknOaSVdGK3DFaq5UMcEFKZ/1TCBgB5TYSk
 NZ0WTYGjmdsuaiX1tSaYswqYiNcTG9oS5t8lR1rKPZlV7r1INOPR8CCRAEbd7Np01Ls8
 FtNfAaWhn/p8ebTlrlh1iMhWijwQ3MJg9a97+307IpVZGy4f7DimeoqH4hwxzVLVnMyU
 xFbg==
X-Forwarded-Encrypted: i=1;
 AL+hErEJEhyyTZJJPI0qEw+VFVYLqf6YUsHT9Z5SCeGqbLyHUkNwWS6vjMSMn9SSAQaEz3nAoWkmNYcoZQ==@nongnu.org
X-Gm-Message-State: APuU4Z/Zbx6LyyzBGs8g92CAqMIS5yfOD5bAAq89xNaPja31QwRVv24T
 vlf6JyGh0ScX2Ouk7b7BDPD7GEIeagx3usOlaCkiBle2vkSu+tqMVj0d
X-Gm-Gg: AZFdTZf5PkcJ74VVsHuj2Tt0qThcB3LoZ6bFLLAJD8Lacquc3Hpbak4bJDX+VjXwiO5
 Vu77NAYqA7z14S4pxiYypqZA+3n0LbHveXA/ekYfvZeNCm8OEceTC5m/iUiuK5JyHZDnYggDTeQ
 JtYyYbiF+gfIJOuCTfG8knLFd+fpFSQaQkAcx8W6B8LwF9jx4I49Wu1ybOzdE5LAVtIJptWA0sY
 NPdkSRHi1TuYukTOMgZjGsjXRZ4pOi89LEOnY+j0Yg7SHCZyPJ6gmiTWDZpHeU3Li4OT1+pvN8y
 rElotjiSbM5WxyTZD9tQltGfs7+bN2ZIqL8+c1dq8IJmHp7UF7KHwgSU6IQuMIea/CJvusg3DlK
 gO2dDdK5LOTXchNrRlFb5miGjn7jd1Kqrz6gaFaZig56fhefqkMPpOfRU4ZKqLZNvzGKU2Wmr9v
 GXqcxBYzQLlExMd/WcfS573dSYr0g+fyyVHZg7TVk70g1tpnLpzeKQSwnkDxXbsMPy1H4T0U+fz
 FTYvx27337KZhfYYY9bodPs/13nCOf+s6/TinX8E9UmXi29SsLnNvXaTaAc6hnltvt05+wxbtyK
 IrbSJYuP42Mm5iu7Xw2IT6mkZP04Qw6MMo/aIawUvSjFy/I4zeHSsdMmEKi/N2W2jqYiIqv0Mhz
 clzbMHYQOuIm5L/jysi89F1ZUofGVxro=
X-Received: by 2002:a17:902:fd8c:b0:2f0:7f99:e46b with SMTP id
 d9443c01a7336-2f07f99e585mr380640475ad.47.1796272961263; 
 Wed, 02 Dec 2026 20:42:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84285sm209716735ad.3.2026.12.02.20.42.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:42:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:42:38 +0000
Subject: [PATCH 3/3] hw/timer/i8254: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-special-v1-3-61187aacc811@gmail.com>
References: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
In-Reply-To: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 Antony Pavlov <antonynpavlov@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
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

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/i8254.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/i8254.c b/hw/timer/i8254.c
index 1a8b6bf9ab..ec8ede4216 100644
--- a/hw/timer/i8254.c
+++ b/hw/timer/i8254.c
@@ -287,9 +287,9 @@ static void pit_irq_timer(void *opaque)
     pit_irq_timer_update(s, s->next_transition_time);
 }
 
-static void pit_reset(DeviceState *dev)
+static void pit_hold_reset(Object *obj, ResetType type)
 {
-    PITCommonState *pit = PIT_COMMON(dev);
+    PITCommonState *pit = PIT_COMMON(obj);
     PITChannelState *s;
 
     pit_reset_common(pit);
@@ -361,12 +361,13 @@ static void pit_class_initfn(ObjectClass *klass, const void *data)
     PITClass *pc = PIT_CLASS(klass);
     PITCommonClass *k = PIT_COMMON_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_parent_realize(dc, pit_realizefn, &pc->parent_realize);
     k->set_channel_gate = pit_set_channel_gate;
     k->get_channel_info = pit_get_channel_info_common;
     k->post_load = pit_post_load;
-    device_class_set_legacy_reset(dc, pit_reset);
+    rc->phases.hold = pit_hold_reset;
 }
 
 static const TypeInfo pit_info = {

-- 
2.53.0


