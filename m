Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2552606A33C
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 19:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdiTpN/A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeGu4-00011E-Cp; Thu, 17 Dec 2026 14:12:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xeERC-0008JN-EG
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:35:00 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xeEQy-0006be-QM
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:34:29 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38a18d15c4cso1464488eec.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 08:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797525200; x=1798130000; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3wAMnFNjVXu1j+9LwzO/yH6VSGtBK8opzszt1RvG4+w=;
 b=OdiTpN/Ab3YcXY8exIahlWrPJ17acqyAXQ2ddG6tcXyFxoQ84ilmgeInb1UdKArFiN
 wqEjQQLrHMCV2Zx+hVC3ZSP7uOq/q/mljA/s8JIyZM7aGHjlIT9LXCs5kzt/Cwvu9+8F
 U8IRgCp0XrZB3GppcbRbIusotAbw2AYqAAI6V150Nrvwq3dJXGKv4SIXfwMiWKUx1mr9
 rA8YVrgz1Ce9Fxu/4WLDfqylyxZRHRDVLEOE2v0QekJk3rupOWiV71KxNwtHQLNV+B+U
 ybvhJybReUTXC/OBgYoHhpCBrQLfi0QqPgZjwjxF0gqG9tS3GWuBm3sHZXaLGIUykTJ+
 g/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525200; x=1798130000;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3wAMnFNjVXu1j+9LwzO/yH6VSGtBK8opzszt1RvG4+w=;
 b=RbPR/xQkauVAX61g8aWvM7XpdBgv1OiB/22K9QMnCJayXQIQP4/FX0r5cdkwe2XDU0
 XDo8Lim2ioloGaeFS4Yus1NWQYmYZnI1Lkh1pSK/4tsghKuCiO6rjZdIYLV8T8PZP7OO
 Nk4iwXFe+UFahViPw2E3DDsiZ0HGlQQgjDHVOJs9eeTzM+6kUc8JzIOn2TBkxDtehIWD
 MBZeHlWnkDj0Lk+OQugmRUWe03c3CrbjxaHLuBSQ9ViWRmqEMVt4CpVH54QNijEvVagb
 S07N8jlGg8PRlAyjytQ2ZwiDvrP9ohQ4W4w0y+qJUEbQEy7Nk4QxstxlXlLO4AE46hEM
 6Fag==
X-Gm-Message-State: AB4q+uENjeJqZB2xM4xbkHJAcy2BGh2+mJms1h3tZl3yl5JWicvs7dns
 k9LTftd8jCYnqjr0EglskEj9qnnNNpa9u7bzrRTz6A/BemqNDwPm2XCp
X-Gm-Gg: AZFdTZeadHUEbq8UKUIAZKT+qoh/fmfSRUPL5ojeeZms890NXrAnlvx7P1t4hLZvoN4
 jPMI1IghQzfF98YsFLmOg+BXQEdpzM8vBlwvI55ILcpJBhG4V7olpjCuEXT0/k5VCYZQLGHUDvr
 8APWTprg1tt8rMK2yTT0+II6qXyv+agB4zTleRU4ennFpNmCT2vdiyg7D7IMlYEYkGgzFE6k/oB
 EUK9o0jpZpbTC37VIonY5pSvd7Rhxgvf76i6A7uW13O3A7ZgWN4IDURhEXHG0MLeH3AGFo6qkdL
 innaOyjM0XpgWPJ5yCiSVDRWKEEaZYb6weA9D3ksz883VAtl69BlVlvBsL1OgbaEUBD7Bs3VfH1
 9dGP6R+SWJbFNuuBXAZb1jH5SGOMMGbEbqQvawMxjHvR1Lk63fVfIMZbFHHR3sIMR+AoxinVGI9
 llerfWYFsvAgpfO/7SlbdgqhLbnBrqJbUwMgAuZ/xGmRQbZO7RE9NSaGhvcbKBigLE/1CptBQdf
 kjCJzIf8JLt84Llrx8pq5tJYP/6JOmvzaCYjLBi9FzhdlTG+FeF+GpXmgGD66K7X2CZnA8Bm5hM
 5NGNXepAkxonw/9tc0UMm/1HujLCNLNkSn9UEkOEI/UzLvbyxlTygtd5N2yfyY+DaEQhU9ocBhn
 MnspCnEabylNz/g==
X-Received: by 2002:a05:7300:a508:b0:386:b351:d5eb with SMTP id
 5a478bee46e88-38a725b311bmr3100739eec.7.1797525199578; 
 Thu, 17 Dec 2026 08:33:19 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm19257495eec.15.2026.12.17.08.33.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 08:33:19 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v2] hw/intc/arm_gicv3_redist: Fix LPI bounds check in
 gicv3_redist_mov_lpi()
Date: Fri, 18 Dec 2026 00:33:15 +0800
Message-ID: <20261217163316.393513-1-q1969730106@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x132a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In gicv3_redist_mov_lpi(), pendt_size is computed as 1ULL << (idbits + 1),
which is the number of INTIDs (bits in the pending table), not bytes.
Checking (irq / 8) >= pendt_size therefore allows INTIDs up to 8x past the
end of the LPI pending table, and there is no lower-bound check against
GICV3_LPI_INTID_START (which also catches negative irq values).

Reject INTIDs below GICV3_LPI_INTID_START or >= pendt_size, matching
gicv3_redist_process_lpi().

Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
Changes in v2:
- Fix commit message to reference gicv3_redist_process_lpi() instead of
  gicv3_redist_lpi_pending() (Peter Maydell).

 hw/intc/arm_gicv3_redist.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 90b238fac0..0ec5a1f698 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -946,7 +946,7 @@ void gicv3_redist_mov_lpi(GICv3CPUState *src, GICv3CPUState *dest, int irq)
                  idbits);
 
     pendt_size = 1ULL << (idbits + 1);
-    if ((irq / 8) >= pendt_size) {
+    if (irq < GICV3_LPI_INTID_START || (uint32_t)irq >= pendt_size) {
         return;
     }
 
-- 
2.43.0


