Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6031D606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gIhf6bBx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mS-0005O7-LB; Thu, 03 Dec 2026 06:15:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jq-0004Hr-LP
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4je-0001Wf-4n
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:30 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-48e47347279so8750537f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296340; x=1796901140; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+bPDu9gy/hIXhjH5mYYOGxXXlybCwV+mGdSYRpQtP28=;
 b=gIhf6bBxe24J3ow41zpYhn2rGqq+x08tj2Fj0vqp2MEfp5u5wB6W9I2j+RrhRm/t0y
 9qx8qOSvFX8USGPk3Lplhww+8tgtT2F0DOOghcqVRCdzc44+EkSghpaj7KNRBp3PRmJJ
 /pioP7HY83zk6zOypYT9QGRolU4kwBbKVera0kaUmFueyZuvuWCgAQjCKUpqpaBHYu+F
 A3l+RgxQ+2n1tNvpQHPloWc/o35E6DsqoFIb/iRgG1wYtdP2o/tUrKxaQDOhmUVburNc
 wuXRd83PG8TvSMGwphS5Q/1yEL78qVO8CvCVEwBHBVDxRmEXOlytlvgUxOsIfk3kOlgt
 kX0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296340; x=1796901140;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+bPDu9gy/hIXhjH5mYYOGxXXlybCwV+mGdSYRpQtP28=;
 b=gx5VoDpxwf3C02T70n2CO5TjUcV4skmt6ue0n0Hfq6yR8bZ4ei2UB2clfP0Jebgafr
 MShmpMrcaktx3s1cXGDdGYFTopET455Cey7AnTiP/5eitRIuKNXAZslZTY4tqclXQKC0
 UkJg/RRZ3UhS5OpCljacGaCGNnKougNP/lG5ZoErWOHzR+qFc8Fe7GCNt6GdK4lFiZZI
 dTSZ0unzoPehLuFcX7jSSDRjyi4KdHeygGk39ZoKjfo9mTctrVDPBTQtm2VBZCjdQcIK
 3rVCdK/PPRJL7pPn5fx8u6aYjq8NiVl7xbtLeLB+79axungId4upRx9V97FqLq+9mOw4
 H0qg==
X-Gm-Message-State: APuU4Z/Ufc2Pm38qh4aAR4unt65R+UthBjWVKtaiEb0kAXdBUjtyXoiz
 iIz40fUFPFN2wHzvvvw0DIkdg2RDeDpzOd1BTjLAHjuh/6mueuIBb4mHI1aaPUf0jKj83gPa5Oh
 BbYMt
X-Gm-Gg: AZFdTZfCcB3OcLuL7Lmyr12/QHisHlqqRQHPOjBWyQK6azabNjhkjN1cWqe6nGDR+HG
 d28vnW9ZLZt9y4chwlTFWnS5WhzHIq1azYdzf4b14iiLfIdNPjoLaJh7XIhoJ+0Fc4EZvR4L14Y
 WhxJHwYgtBeqnyf4oXaCFRO7UvjzpDPF4e4VjUuRR9VR4xeq9PqHrjWU12B8s4HN8sr9ZvnghNm
 kG31c03Z44JRLk3RFlucq1ypTXuoRojAMmh9DoAvKlz/yiBFlcwmyZnj3ys6lVCJeSZWSbHBn1N
 Tqt69YTC3tRH8L0MOxYfg7ddhHBM9jAbSNQnh1sQjF7/tjuD0Vh5qj7pT4mMx+3Ww7KCph2yLJe
 rkADK+BrNZSx7KkqMerGpfEFd53s0R1gWHCAkb31GL2PdmHue05edVZ7+uNq4BtH0nhfrqDH7QD
 ALfCfcn4q2z0Oc7hu8gtowWV9MKsHTeBOPBZzZaAZYq5dSjw/+HXsbIMlAck73x6kY3/FQvuPfS
 iPOcM5lFF43jYVEEj93uDLNQ595qjc7p9cWFNdROqi/+hMJfuWyq7ez3bcKJAB2X6HvK9IGj5Kk
 7Xtw6a8+iLYI4T/bU0j5bU4pIP0bvnwrZfXbOdjY0VlCQHEd05c02j/TS/voX/LDVWVy1MdxO+M
 f19lcuLrV3h7v51zRHpF4P5vBbYOBCgilTHABIUlia7CEPT4iPZkkWL8=
X-Received: by 2002:a05:6000:4809:b0:4aa:842f:5f78 with SMTP id
 ffacd0b85a97d-4abb759e947mr79648775f8f.46.1796296339754; 
 Thu, 03 Dec 2026 03:12:19 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:19 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 58/77] hw/intc/arm_gicv5: Implement IRS_VPE_CR0
Date: Thu,  3 Dec 2026 11:10:59 +0000
Message-ID: <20261203111118.1380524-59-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

IRS_VPE_CR0 is a 32-bit VPE configuration register which has
semantics similar to IRS_VPE_DBR.  However, the only configuration
field it has is for configuring 1-of-N VPE selection.  Since QEMU
does not implement the optional 1-of-N handling, for us the entire
register is RES0.

We don't need to implement the "writes to the register trigger a
re-check of the validity of the VPE in IRS_VPE_SELR and update
IRS_VPE_STATUSR.V" when the whole register is RES0, so our
handling of the register can be simple.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 7c5b8670333..dcada1b68f5 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -2333,6 +2333,10 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VPE_CR0:
+        /* RES0 when VIRT_ONE_N is not implemented */
+        *data = 0;
+        return true;
     case A_IRS_VPE_STATUSR:
         if (gicv5_domain_has_virt(cs, domain)) {
             *data = cs->irs_vpe_statusr[domain];
@@ -2524,6 +2528,9 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
         irs_vpe_dbr_write(s, domain,
                           deposit64(cs->irs_vpe_dbr[domain], 32, 32, data));
         return true;
+    case A_IRS_VPE_CR0:
+        /* RES0 when VIRT_ONE_N is not implemented */
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
-- 
2.43.0


