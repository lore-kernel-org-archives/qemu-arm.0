Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3E9606A333
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 13:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TC1Lepef
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1re-00007A-KX; Mon, 30 Nov 2026 08:56:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXwlm-0003rR-Lh
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 03:29:55 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXwll-0000n0-8g
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 03:29:54 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so4817802b3a.2
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 00:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796027390; x=1796632190; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/CeFzRntwpas+5JERbLwXyQBQgH0wEJjMkB3Z9CFZfM=;
 b=TC1LepefTX6LvWRxkYpbEVp0jnt1XuuiZfNPeUExkS+qzZ5d6P/DFGCWFD25XmUDR3
 MkruhMXn/S+5ij+01zF/qx70xugMYBSlZwP3rAMa2Ch4y4UbK1HRR305lC0/t2i35Whm
 Xmg0tmh5plYXDNoQ+S/SGVsPfPjAMZTKSVGXNVhDHytPQ4JOOjqAlJFSVzjFVvXSOZAk
 gt0B7mIYpOz5fHjn/F2PYKNkcvcDeCRHlUdTY9HwSs6pYkGnSHd8Fas1XpD4y19sXUUn
 btuaMPSx4u+57Iv3BcDxRjGTOggyYRgv/72Q/fzXkRynr5E79GGJMDvXfil6+FKF9bbU
 7h7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027390; x=1796632190;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/CeFzRntwpas+5JERbLwXyQBQgH0wEJjMkB3Z9CFZfM=;
 b=EuzxeTtbdVduJuekaBFLiMNsQZJvidUCUGHmh6ma7/rYygXXSg6BUp5vmlSAV1I5a5
 GlNDAWU6gkm+O6ZkvyIGrUuXgDVHec27K6kqFeNsBKvowlSCrJCgBzCLG2yQbJYVbIyV
 HaLXjwpj610eFZU6Yl+quDtA2y24QQVJ5qDytkeaKqWazYMQGcUDGFzplD4EUJnjsBoG
 aOZtQQSu4du3sjTG54UNUnKt+BvgEl2O527niXUjmDFP05MM7gzBDmdCJUB8a4eHWuZx
 SmzszMirW0LayJxBv8b10u/J6/wzprtbzeqTbCWxUd5ZzqKrBrVU7LFUmJd1TAcL4u8s
 jrHg==
X-Forwarded-Encrypted: i=1;
 AL+hErGECmJH38ECpqUWxxVco0rtToBDOFx7jnKDPIaptMl8GSuwKZVw3EnEED+Y8aLvluSqpLenpsRe3g==@nongnu.org
X-Gm-Message-State: APuU4Z/XuPJht+TyZbAAb7R6Iu+/3ON0G7UUc7wsSMrnjTz3sk0cFRZo
 pkdFTkTWLkHaSVptdHQThiWOkidXnNInB6p/6ciilOaEhJgdmhU/M4rr
X-Gm-Gg: AZFdTZf47gf6Om4wwmUlpRU2YT3uql0SzPbgweAGshiYcvgX7+rccLkirs973ysKWZ4
 SUMEWj2OTr2H4kxGmiP9G9l/YMMkKNpnpqUm2ZYb8Cl+zT1xVz8fObmayolH7eyCCjdXIc7pbbw
 tAtCw1AiJ70bcnTiQ8nTSrlwToUOQZ6ReklgZy2PrkOKApRtP4+9lpApjr6iivFx2qyJ83WC9U9
 67opzw4nNsN8lde3JtZNwvPZhL0cpo7H0Mg2GA+/5TmnBn8/LJAm36Ob5WpBClR+jKkKB3NA9Pi
 et5+c746TgvRtEbMbcq41AgsfXUtAf1sQA+d3SaZIadBkyyi2WENoANeWlSuA0+0Xf4DUPYOXSZ
 RmupdO9beEDCTZj1A/7MgqPSVaZcKUU1wp0yiSyVMs6giQbsvlZN0QMUTXsaI15PGL3TOjZ/haV
 H1XfFgytAaV5BqQa+x06/oENp6Xvf7PvOyKyEQ5XS4vpvL5ZNB1GJ4ayrj0Tk0n3B0yDtM4h1Q7
 VZBzKM2h3HrOqFq2MhHAlO6M5uvi8kScE+TMSpLZKqtlodqtuu1maBU6CpmhunXUX8M8/fuJ70B
 izTcaJjGQUxp67yHuSmGPJc99FpQBbTNbv6VyEHx7zlOojpk8bQurhhKjScbECqsz4139KHtV2U
 9KIabyYma39AeG422xtHrOJPuzdL9ZHE=
X-Received: by 2002:a05:6a00:4c8d:b0:89f:6989:cb9d with SMTP id
 d2e1a72fcca58-8c87ca503b8mr29719368b3a.35.1796027390304; 
 Mon, 30 Nov 2026 00:29:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm11533712b3a.49.2026.11.30.00.29.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:29:49 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/2] hw/dma/xlnx_csu_dma: Clean up address_space_rw() and
 legacy reset
Date: Mon, 30 Nov 2026 08:29:47 +0000
Message-Id: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTsJLfKjVyEsSpnqGKikQ0kTw
 t2tuvwW7x0gFJgE7sUBgXYWfvsMdSnAPo1/EPKUDbrUjVJViWn2Ca1EnBaDdibj4yrYurpq62u
 nb42D3K6BHKfftx/+lji+yG7fGZznB9n5HOd5AAAA
X-Change-ID: 20261130-xlnx-csu-dma-cleanups-7f537548296f
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 30 Nov 2026 08:55:56 -0500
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

Replace constant-direction address_space_rw() calls with explicit
address_space_read()/address_space_write() helpers and convert the
device from device_class_set_legacy_reset() to the Resettable
interface.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (2):
      hw/dma/xlnx_csu_dma: Use address_space_read() and address_space_write()
      hw/dma/xlnx_csu_dma: Convert to Resettable interface

 hw/dma/xlnx_csu_dma.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-xlnx-csu-dma-cleanups-7f537548296f

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


