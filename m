Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50A9606A32F
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+znMJX2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYz4y-00078S-0V; Thu, 03 Dec 2026 00:10:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4p-00076u-9a
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4l-0005wS-2f
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:49 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b51a9606e8so5095272a91.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 21:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274584; x=1796879384; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JZcpXujCNPT/OKZQJplNud+1NX3AzaMwGPkwgM6QlQM=;
 b=J+znMJX226s+9UahGW61jTQl7jXcpCj/XPdLW9agp49r3iidAZLHS85PXqHgi9dZd8
 8pqTu+ncO/LAIW5oyauMOQd9O3JQlv22uqsXbBNMbHPXt8oXjN8SHn7vXoAXOV+b/APx
 seO2avF5RtYWRjAvVEknL4wGR06z7VbgAf2OVGGkwX6D1lWBNJE7DNGDPx6FF8OJEiqz
 VK6bxrVx93GwYddWkdn7rLb4i1ebauDypctOL2czhyRkV8a9cV7hRJFiCgKNm1fWdBsf
 zVJ03txdZSV11NqspbBHxfjp9CgVqH5Z1ueehFvX6Tpt7a0NM2bMo9IBM5kVXZukpiic
 qjAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274584; x=1796879384;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JZcpXujCNPT/OKZQJplNud+1NX3AzaMwGPkwgM6QlQM=;
 b=BUVcNekPrCNvPavlUWHQuZfAOcjMvmvIESc58MDhIovmirtBwJx3O7WA5IDTIpqYMj
 Mk1wznBH+EGmHcyvT9LeREYbq/oyYfmZf1DuNBExhudA6ZtZQx4RSVG0f1GKeHNkTXJ/
 0QqmN+1jeAZs7k/5GksOiVnmQQaDMCmRQgIFdb0wZ8OXDf9Ofa4Op/APpfIWwQNNM1ku
 E/Kdj+FFleHkBYI+X3fbx11JXJNAmH8/WL1BGa8/JXdI0TI20wQ9fb5a9L2oOidTtCa9
 pq99pjmsZqQXuFt6xszgnxF1VNCcZUVun1GWw0+lqckT8WBRJnovKxqQaoZYzTwi/0Ks
 zrTw==
X-Forwarded-Encrypted: i=1;
 AL+hErEXGVeow1cgLoV0Awy67i+BHosBnZRVn+8JUkGZbY1XMmyGilO6KHB3NT5RBIuBh777i+ZdPY8R2w==@nongnu.org
X-Gm-Message-State: APuU4Z/YOHWda5cmxQZdOlvXwMfXsOtL2vG0Tl3t9PfN6ZTdzyuTDou2
 +IweatoHqtxizw7QHsPVHaIZNe38Y6BIZl6FDTqewch1h/zA9pMH97oqfz7G9dpO
X-Gm-Gg: AZFdTZfB24acdFXjyJ3izw6Mn2WxbkRsDlXNvT9Ib7NDX2SfUGxlaR6/mnvCoItNTGz
 RYZtph64x71fAjBBI25QFvbfZ4RkCSEq4++6CRJVkcbWOJcSlYzkUyYi3X2Og6oRkUfOovPdzOL
 8dg4VY9TOIi6wMBo0Mlx8kDG/3JhU2gQeVGNiHXrfV1RsNkyBRtyYVQjKaVp2o3pbtFLpUuGC9a
 Bb5v4nTpoDT9Z/4NpvPOajYze5QBHu1tQiRQxZZ++/lznnxlIlXtgfR34cUH09xoxTzOA9uw1nl
 3flgGRYtlusAXapBRcPHi2ixq5xx8d6/+ZVMcTzREpjJoZlMEk3PtEhhDRC2v5MXJCBwyxm/iOX
 qdUkGlO8SRRmHTIZ0sPjHuZQS33zXnV8Kbr6hfpFOJVg2nXJC75jJYVdrUu+txdWSpL49SIF1Ds
 QWkBB4k04g+aZ+y3yQ1UrOpRDxp2mxXd4BVxZtb3ePZqsa5mcBV8/I5Qx7JfaRAlE8cDVGJPui9
 CwcCTIrUVC3ayiuxvvh+CVjE2/zHyUsel6v+yYG1+95I7qelIgU3FTqraMAZLXiB6XHJZ875X3v
 Cd0oARHYbD/bds17R63iStXZDWe57pWq0z3teyzDBfzjGtxuAsPOYQ4xu+VvNKmm6d0emv+sJ2o
 DYYlNN31q2iOFcklSNh8hyXeB86D2Tc8=
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id
 98e67ed59e1d1-3b41c7e0d55mr39338174a91.6.1796274584426; 
 Wed, 02 Dec 2026 21:09:44 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/intc: Migrate ARM and Xilinx interrupt controllers
 to Resettable
Date: Thu, 03 Dec 2026 05:09:41 +0000
Message-Id: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQoCMQxG4asMWRto6yjFq4iLaf3ViFZJqhSGu
 btVl9/ivZkMKjDaDTMp3mLyKB1+NVC+TOUMlmM3BRe2Prg1KwyVpdTMk965yU1KY4yjS5uYYoy
 eevtUnKT9vvvD3/ZKV+T6ndGyfAAsEQuqeQAAAA==
X-Change-ID: 20261203-reset-intc-arm-xilinx-e440b58b8881
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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

This series migrates armv7m_nvic, pl190, xlnx-pmu-iomod-intc, and
xlnx-zynqmp-ipi from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the
hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/intc/armv7m_nvic: Migrate from legacy_reset to Resettable
      hw/intc/pl190: Migrate from legacy_reset to Resettable
      hw/intc/xlnx-pmu-iomod-intc: Migrate from legacy_reset to Resettable
      hw/intc/xlnx-zynqmp-ipi: Migrate from legacy_reset to Resettable

 hw/intc/armv7m_nvic.c         | 7 ++++---
 hw/intc/pl190.c               | 7 ++++---
 hw/intc/xlnx-pmu-iomod-intc.c | 7 ++++---
 hw/intc/xlnx-zynqmp-ipi.c     | 7 ++++---
 4 files changed, 16 insertions(+), 12 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-intc-arm-xilinx-e440b58b8881

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


