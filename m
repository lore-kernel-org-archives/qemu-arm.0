Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1198E606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DaDqqmOd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYSJ7-0006oE-SO; Tue, 01 Dec 2026 13:10:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIs-0006Xp-4Z
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:10 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIp-0008EF-Su
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:09 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8b5a6f2f27fso4653669b3a.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148606; x=1796753406; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=18MAhT0Faf3gTxgSDdBryy+KOKbIvZk5ibUsvBg8h2Y=;
 b=DaDqqmOdVEnzD6mpfqxUpDjxc9Yo3i9ikN2HnU8qGxiPMuvrOzr0DdAPqRld3Yrw/X
 UZJf9CA0B6qH1yN/Smi0onTI4EbgqI3UuusKzWBx4RHaLU0Cmfu3vKy/UGTEL1OjoRiH
 G8i/SPHGwP3TAq5KS07ZLcBG5waPHjT9bv8CtK8FEb22o5+RrrpyM65nkwqdwKUSDB2c
 uQ2gh+FuEST2qh83O1/Wdef+4gpSqGqg5dq3aF7B2VFn8OPOVPas619y4khEiKIv2tVT
 mgVca2EMfIU3eQxgVYLBP6lp84tNwW9CG3i7O7hbspBNeVhd66ke1aQIS5Z6zN6V5tu+
 GxNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148606; x=1796753406;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=18MAhT0Faf3gTxgSDdBryy+KOKbIvZk5ibUsvBg8h2Y=;
 b=zEPY6xZB4dl2Rn632cfcw9x6a990rlucB+1LMWFHlvQg/orXzBhw8cn4lzDjGkZKWh
 8fqfUaOR21NfU06/BaWBhpAaM23SPDscwD68b87Oz36LJWXPn+7mmHmrjnBMbyZ7YtUd
 7cM/hP0/0mS79ubV6xZXAlUNdH/L75qvy5dkKjhXGfh2MCGrGpTuD/1+KdQl74yF6YMe
 WraqmAcRP86tOe5dup4IzTmITEZUKzD61EGQCT415nMUa3TOj4tQsLEviECZvPL6p3rX
 NT5jiOFvonWNxWJQC3YauGqbx279cgtPdtRmTmoTe7bhm5h9yXuQIK9gN0QlaKWqRZ/C
 xFlg==
X-Forwarded-Encrypted: i=1;
 AL+hErF8d/gh+K7swAs5Gps5nUepsTzs+eaqz9knrVUJnb66V9/6EjRuQawYrgovXbjkbkruUFBRVS+POQ==@nongnu.org
X-Gm-Message-State: APuU4Z/c/EjJLWN0iWOn0/tRoBf9WH3KI1L4112poOWFTZFPljFz3mP5
 aan9yITadAyzzIQl0aBXz8cdaKOWtHWYmqY6DEt7WyNB8D2s2jiWUqDw
X-Gm-Gg: AZFdTZdUKo/fCNta5/tGca+AOv0ES5qj5M8XkOveKkPgbGut/sgiO9Ipz2L+YHTc5fi
 KEbS/Z0uwgCh7h79rsCDEs7+hF0fyt18MS3badAoIpsHwiSn1qnjHUoaYWQjbawk2At9kXD2CDE
 uTCd84gkXMR2weGEXJv9THMPx9YIw7CsXZvqJcmWsgqtpn0/A5phyre1YY30FrUAr7fC/3tx0q9
 SYHre8iH8fk/2dUkz7GOv2r5Aq5vBI4iuMm9KBe+oqwzgPnBj2FuLkCRTKJ12pn1gsxV0co+hjY
 skDRbV6WCZVNqgmGy8yqjl3061aBBMFrxcr4hvy9Zir0akIr45UuQbsxDrLznWNVv2KUJptMapM
 n1GV/lZ8u5SGKovi4l47Tnq6oI1YK7qWPkRwIpKi4F2uE6fZcffG9xLoSxSO84aaK0Scoj8hP5F
 JGsCAbZ+MIR/GDXLNVfurVBHTY/zJeejHiErZi4jNebCmx6oAzqn3KGM1PObeGrdOBXG5XeK8vy
 uPVRzoEIW//jjx0rRG7xbmZPWNvZlRk414W/kDHONXdAPxUTN+2KM6U6BQgHSdoer9x5Wv7T19q
 B8CJCra8hMJHMwzY8+SPAgk/GjO6iDi5htbE+kErc+uxSe5YiW19bTZ4ZaEeJwqNXj4lw+5Hn2e
 mb61yUtE/SeV9x1auCDZAw8amIDywxFtzSfIy67iEWJWAbEDqBNT1
X-Received: by 2002:a05:6a21:6e82:b0:3f9:c2af:37d9 with SMTP id
 adf61e73a8af0-4014e06373dmr40369170637.56.1796148606382; 
 Tue, 01 Dec 2026 10:10:06 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:03 +0000
Subject: [PATCH 01/10] hw/dma/sparc32_dma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-1-947a4c5ec46b@gmail.com>
References: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
In-Reply-To: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x434.google.com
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
sparc32_dma_device_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/sparc32_dma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/sparc32_dma.c b/hw/dma/sparc32_dma.c
index a5dc35e..f60dce2 100644
--- a/hw/dma/sparc32_dma.c
+++ b/hw/dma/sparc32_dma.c
@@ -237,9 +237,9 @@ static const MemoryRegionOps dma_mem_ops = {
     },
 };
 
-static void sparc32_dma_device_reset(DeviceState *d)
+static void sparc32_dma_device_reset_hold(Object *obj, ResetType type)
 {
-    DMADeviceState *s = SPARC32_DMA_DEVICE(d);
+    DMADeviceState *s = SPARC32_DMA_DEVICE(obj);
 
     memset(s->dmaregs, 0, DMA_SIZE);
     s->dmaregs[0] = DMA_VER;
@@ -277,8 +277,9 @@ static void sparc32_dma_device_init(Object *obj)
 static void sparc32_dma_device_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, sparc32_dma_device_reset);
+    rc->phases.hold = sparc32_dma_device_reset_hold;
     dc->vmsd = &vmstate_sparc32_dma_device;
 }
 

-- 
2.53.0


