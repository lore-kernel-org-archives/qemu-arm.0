Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6511E606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KVfoGUe6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mo-0006t8-Mz; Thu, 03 Dec 2026 06:15:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4k1-0004mN-OY
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:46 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jw-0002L6-4f
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:45 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-48e47347279so8750785f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296358; x=1796901158; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UaRr474L1d83aGuAsK9n6BeMk3+QDtlrARRnce/wupc=;
 b=KVfoGUe6WcP7y41AZzSulMlsJSjf5M0GaP+vK6dg8ngOb7kRpgAxRzUWC97Hum57uU
 Gr9RF/yNz746gUA2bXr7eMtVJrpfLVZEB6SVl9lP0NZyIj9nI1G7BdhiuVuSoZ228GF0
 VNbfUtv5TTBD5cw+oQErPr977KDNRnuHu44FXorUneAyDHmcWuzBYIJ85O8Bb/QeRku+
 orgQ2+pV/OAqcXazzYjOg3+KXomdHdMlp7o9YaJLrMFLNxYlUp2yBJd6gEzex/v0Ac5U
 HMEKG87Zhojlua9AtSChK8Q3xoqLfOGukyjQ6eCulR8q7mAxhCdagUJBMVwn4jbPsqNE
 ME7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296358; x=1796901158;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UaRr474L1d83aGuAsK9n6BeMk3+QDtlrARRnce/wupc=;
 b=trqS4vfdudyitSQ0HgYGvvJew5Wy5On/9XZHi+aQQYDvGma9WlO9ORyN+DVViDVslT
 T2NY/Z4gPxD35JBsSQTH0ReMx4N9NXzpp500yBYAYoqPeB3lbS237fFyNu+pKWt+jzWK
 5IDlbudTOmnN/Vglwl4hbsXJx2nms1Wg7OY7UICz1O6+hHvTf2ffCMa8YhDaANt32jfe
 rFEwjMXburMRjtK1VTa5jm/g1qBxvftkqoh/Zg0ZoeRYiTFCmNcL+AfOiJdfaF5Oglcu
 cSlUIJEEvYOMqST7Oj2gvucxTEdpEfuyDkeeGXOoQ1IDIjZBbt1Wb09veoex+ry+xDij
 RkfQ==
X-Gm-Message-State: APuU4Z/KrVzuIA6fA5/GzBYUt1JZMYTS6BOhFHZW4HUSZOH9PYhmD9Hr
 m+kP/nr5lifzlEBEHZEWr6vPxAihv8HeVgMZoW93o/YEfh+2Sg0u1npVk+XTFctQV3wK14iVcVu
 gsR8h
X-Gm-Gg: AZFdTZfQgwprTlixlYqcZ9rmN+htn9k7h5KaxhkEkd2r/yX5OpPZns3rVZSx6lfSRXS
 uSadVEdEMPYobDU+ycKljT3FCbTMPZtN0i/DgTEwwivvLJ9KbpyI5q0YZD5rQEkbJOY8bvM7HNt
 8u4rz8Mwwo3j2DXb/L7jksODKuntMLNDF38xGXSfc2bdafVi4m7OUUnw8y9NylX1rboki7pLHZe
 0k7g1sOctwETKiv4yC+WeVkHfwLeQQwFlrP7PPm+y8sOLOajSUO2Sx1zlfiA/SEz33klV7cHpGe
 Yh6Ynq96W35QUck8SYxRI5fiAdnUadcAgfldJvwUlIa9rCLnSLF6wG0Zg+89BLbUwWfn+62Ihtu
 cqmqxxZm12Y21AH3HZ4zGlvtf2HCd++azsQgWyfvxK/ocWdxiFBJbDFdfF/Xw2JxkpKZ5x8xWZj
 YwAnsgnOEm8QrXXYQccC/NfaCmGuk7pUM5FFWmwHe8ermx4cP+u+opf1FxBLVabyUO6YWd9bwqr
 5RLd4eG3I2yAC+jERoUJIFDukNTu47AGC2i5YVpstqW0VQLTKdPpZy/VIzfXrMr/Gr4eiVqYM/k
 tQXWR7x8lPKi5Nww6ZDJ5HCKvQCjL0h4bzpJVUs7jowa97sBSmpgK/nndRKj+dpPA1i3wHC6OpB
 2UikP3bHrmKJSsbfrgkWm/pXGXvIlG2A5Mg==
X-Received: by 2002:a5d:5d82:0:b0:4ac:7595:6f68 with SMTP id
 ffacd0b85a97d-4ac75957253mr74258946f8f.36.1796296358592; 
 Thu, 03 Dec 2026 03:12:38 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:38 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 76/77] hw/intc/arm_gicv5: Implement no-passthrough
 IRS_SPI_VMR
Date: Thu,  3 Dec 2026 11:11:17 +0000
Message-ID: <20261203111118.1380524-77-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GICv5 spec recommends, but does not require, that the IRS
implements passthrough of SPIs to VMs.  Linux does not currently use
SPI passthrough.

For our initial implementation, implement the IRS_SPI_VMR register as
RAZ/WI, corresponding to "passthrough is not supported for any SPI",
and with a LOG_UNIMP message if the guest attempts to configure
passthrough for an SPI.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index b04e6d4981d..b1947c21fec 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -2582,6 +2582,24 @@ static uint64_t irs_save_vm_statusr_read(GICv5 *s, GICv5Domain domain)
     return value;
 }
 
+static void irs_spi_vmr_write(GICv5 *s, GICv5Domain domain)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+
+    /* RAZ/WI if no virt */
+    if (!gicv5_domain_has_virt(cs, domain)) {
+        return;
+    }
+
+    /*
+     * The spec merely recommends that passthrough of SPIs is supported.
+     * For an SPI where passthrough is not supported, IRS_SPI_VMR is
+     * RAZ/WI (indicating "not passed through" and not permitting it to
+     * be set to "passed through"). Log the missing functionality.
+     */
+    qemu_log_mask(LOG_UNIMP, "QEMU GICv5 SPI passthrough not implemented\n");
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -2873,6 +2891,11 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_SPI_VMR:
+    case A_IRS_SPI_VMR + 4:
+        /* Always RAZ/WI until we implement SPI passthrough */
+        *data = 0;
+        return true;
     case A_IRS_VPE_CR0:
         /* RES0 when VIRT_ONE_N is not implemented */
         *data = 0;
@@ -3078,6 +3101,12 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
         irs_save_vmr_write(s, domain,
                            deposit64(cs->irs_save_vmr[domain], 32, 32, data));
         return true;
+    case A_IRS_SPI_VMR:
+        irs_spi_vmr_write(s, domain);
+        return true;
+    case A_IRS_SPI_VMR + 4:
+        irs_spi_vmr_write(s, domain);
+        return true;
     case A_IRS_VPE_CR0:
         /* RES0 when VIRT_ONE_N is not implemented */
         return true;
@@ -3245,6 +3274,10 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_SPI_VMR:
+        /* Always RAZ/WI until we implement SPI passthrough */
+        *data = 0;
+        return true;
     }
 
     return false;
@@ -3284,6 +3317,8 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_SAVE_VMR:
         irs_save_vmr_write(s, domain, data);
         return true;
+    case A_IRS_SPI_VMR:
+        irs_spi_vmr_write(s, domain);
     }
 
     return false;
-- 
2.43.0


