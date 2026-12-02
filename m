Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFDF606A33E
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik2QO7Ii
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYh3h-0005oA-Q4; Wed, 02 Dec 2026 04:55:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3d-0005hu-L3
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:25 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3Z-0005a2-PV
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:25 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so6201034b3a.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205320; x=1796810120; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gYRLbxeeWlf79vfCgJsQMYh8vfD+6X751LggsFjNq/s=;
 b=ik2QO7IiKOhF72L3YuGRQfpIj7Kzq1lza5C3j7ClC/0yIlFqIqkgosf8ecZOP/89vl
 thlYM9r3FSnXDS37uMhRO95Vx1vdop7f8K3lrx7C5wMCDtgVeJkXxTsgfzsiDveReEPf
 dG7EJsTnUnGMYFP1vP5rfJpGD+elMFu6DKGEcheTmJ7xFfxb1q/AxLME3ZK7Gv8NYuwU
 VqmENJ/iIADhZ3R7255BlswrXrN2Ze7tDU1kfvWDy+EUJi+Rt4bRujav0Lan6eAJxGj1
 J01Dn4NzKagCtYLnjkQPuj8e6A/Mx0e8zvo7KkFH1X32Zk4yAfAT9iTQ88sYv9N6zrl0
 k0Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205320; x=1796810120;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gYRLbxeeWlf79vfCgJsQMYh8vfD+6X751LggsFjNq/s=;
 b=yXxqXbEpAXNr9j6vSDERNlVXyuL7Hkg4KU7dH5JWg/9GqTq60qKsYVI1fKRIWV9TeS
 jj3YeP9Dwqj0XE8NyBASdWmGwqh/4YsXs1W86MykYPHqAvHE1dJGhKgCcnEff0BgtDvY
 2mFqJHtJCDL4UNbswUMNMBHfSOTAlxy+lXPjkmUk787xjAhjCD63EN8S3KHfTguwa1nk
 3XENFLbb7Ev68g98psw+2f3WHkdjlF5UH9xn7/jdM+pq8W2eNksHWb77NDbldRiHz0sn
 fGlhUN6ZuKQfyYijKnVMg7jgsgPn6zWlhO97ejzR6q11o5JqzcM5veu6P1sSvpDHEarL
 dA6g==
X-Forwarded-Encrypted: i=1;
 AL+hErHT4YXfdAKHBAIT7olGdGu044GrHbo4gXv4E4Ee3A0s4wv4D1O6WLZ7wGwTO7Tq97NvM2DV8bohSg==@nongnu.org
X-Gm-Message-State: APuU4Z+SbGfEC2EyzZDKjjJG6MltqkX5wjuWpCQcaEkQ79S+q4PwEeMt
 yPiCdJv1cJoHyL31fLhVj8ko1VhBm6VOnjKhlrFDlt2PiAX1OOxmFHc/
X-Gm-Gg: AZFdTZe5HxHqJTbSjHnwXviV4srsJr9S2JS9C8x8u6r6zgNKNZHIYBQ3c+aYXMYPfYE
 keWe5gAw8Q8K/bsDPW05udBh+A+Yg2OG7bLBKjSLGwKthojrnBMWVkq0ueE5vhKD22NQfukyN/q
 +myRXayHokhdAMBIah4t3lWHp+Rqji9o8XOjNEZ0G4Qib47LUdwp9+qqC326BkoLigWUxE7AZC4
 6xuuV/mz5xjq/CNRXFEMNeYd9HpwN2vS3kicvjTvA+bYjLVZMdygrKWXorPDto4J99CqSIeucM2
 EMMRpXVDLb73x7L2NkoelOAlb0WceWOLvr3ZcFjb/fvzPuAQ37OUSjdxASoRArysxoXxAWZOaso
 cs2hAHsr2AbQdGNpleUvAtnAtj0a1Wzds6n83RhDZJAq6vY9RyavdQ4iuAvjabU0+CALOGSZh8n
 DaDYxtKdMPUKDVH6MCUvAyGfpqyIrZoXHmg2qCU6JQypT5znPlv9HCLCUU2K4xGXlZf9fCWxttc
 /GBZmsv5J4wbp8wo5sYJ12qW5oPIjZr/wVED7WfHV7Wurd0Cqv0D7wlIrQUkBBW4qA71zQD3Umd
 pH8XJJA1YY73yTIn6tFOlDSboR8BIwd/8xD2EfK7+9hLCpw6Js4LkXpNlUJqtXUbPojG7fVGzeb
 abrNHpkU/aqADffpqCMDSUPD+vIu52p8=
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id
 d2e1a72fcca58-8c876739fb1mr37337495b3a.0.1796205320292; 
 Wed, 02 Dec 2026 01:55:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:16 +0000
Subject: [PATCH 04/10] hw/char/renesas_sci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-4-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
rsci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/renesas_sci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/renesas_sci.c b/hw/char/renesas_sci.c
index dc2810a..552fa13 100644
--- a/hw/char/renesas_sci.c
+++ b/hw/char/renesas_sci.c
@@ -245,9 +245,9 @@ static const MemoryRegionOps sci_ops = {
     .valid.max_access_size = 1,
 };
 
-static void rsci_reset(DeviceState *dev)
+static void rsci_reset_hold(Object *obj, ResetType type)
 {
-    RSCIState *sci = RSCI(dev);
+    RSCIState *sci = RSCI(obj);
     sci->smr = sci->scr = 0x00;
     sci->brr = 0xff;
     sci->tdr = 0xff;
@@ -327,10 +327,11 @@ static const Property rsci_properties[] = {
 static void rsci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = rsci_realize;
     dc->vmsd = &vmstate_rsci;
-    device_class_set_legacy_reset(dc, rsci_reset);
+    rc->phases.hold = rsci_reset_hold;
     device_class_set_props(dc, rsci_properties);
 }
 

-- 
2.53.0


