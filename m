Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC610606A323
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HS3E8oEO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgW4-0003OS-1X; Wed, 02 Dec 2026 04:20:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVk-0002Ks-BI
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:27 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVi-0007ty-1D
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:23 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so8110911a91.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203203; x=1796808003; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0YduJsuPwq3i2G6Nn4A+nCchQ8VtmAji4cSlggWBdwI=;
 b=HS3E8oEOX2h3jIzdoMNP0KJO9aC2ZArSC8esjhnBImCptmaesZI9k0FF2BppD2Zb4G
 t7ft3i/FwT1S+E/Ppun7ReWT+wGknvLjEr+/CicM04WBJzBVoHUOeTWeFLo7GPxwu2SI
 TFL4S0aqb6FUPXx5wozJTFAzHkND0UWgeI0lPl//4hnIzh6/8JkeNDuawKAcf9Uk1CBb
 /XFsOCR/gNjUSZ8uTgOyH7qLduQFF9I40PkgsDWWVqZ0SjtNIBIbgTwhiYnbn/r391Gm
 5xq1N4QGkZL4SuuBhAdQtvRMZS7BjpzLvAHDTtVFY+DxTxiJBOWU1JyI/kKHIEGjKbLn
 NvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203203; x=1796808003;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0YduJsuPwq3i2G6Nn4A+nCchQ8VtmAji4cSlggWBdwI=;
 b=hGvWx6ivvmI5mIdNhZt3FOnfzIYmW4c9gZcRhm86fYcwm7CZrA+z2+uB8hs+c6ZANa
 j1hl4QPvcBRoZjUKiaRePWZvA9sJPGChuINQUA4QqaFMDTIvW3H3sPM0TKpe48UBt8Jq
 kEP7mcP4jj3j2dpOLnvtLemCBPX4EtYJfazMl0EtiEjLSU6LiYdiaH1nEHy7/qsqBGA+
 6U9+rXDlYCv6LTuL9vn51Xj/JLCvTju/PdCdIoLFA8CSrXfU+Bhin/r9yPtALKbUqo+w
 y6H8D1SCezEsD07wGoJ9bsgaod/ztI5aH1GrTMZlSX0bwltQAl3SubflgsEtPPI0diAl
 bpEw==
X-Forwarded-Encrypted: i=1;
 AL+hErHwijLw2K9xLomzWnq5m4iSlECwfUFOUq2Zcuo7hyxqJuys4Gm8LwlFv9lepuK93Koqu6mGQ5W3lQ==@nongnu.org
X-Gm-Message-State: APuU4Z8WaI8wKosaYB9AnuLsiapOaQ2JdwyQRQwHVDTF+5zDu0QLZnot
 64mkDHrr/lGI9zcwdCDpoEx3LzdECK3fWOHrZRUiZRGKE0Zw3DknUjfr
X-Gm-Gg: AZFdTZcE2NpHfDviJ/W2+XVoj9MbnbZYT29o1b8hOU5LAnRIQ0Lvr8mG1kc5a2s+aTE
 5wQQp18wmpduLQhH4nEkSVLqhOKxGMp9UqrDAB5blqMrKaSLJAZeFeDHaDCqntMFHCRfwtoIFT7
 Sj+HtZuxSFvyZbtAlqkPv5Nl4XHpkG0UgiyFkMMu5dObNldmoUXXE0hz8U+vDc5BrQl9xSWodA6
 0S1SsBiIpfNQ+vZ1CahrGi+lhoWoEiy93Uy53wntMKWXSKhmwzDlSCmutO8zjZt/ul6CgGfX0G2
 tNtNaUwpAjnjhKpcaNV+x+cu/zXhojgbq8BYx+EHXmWgfXhs7XLYXP8fvgoibLELhCMxWnKxMO9
 5uRSFie1ixqm79d9AMKQjldwtpUBgCYiUTBFDSvfaqRzvdBR/XRnh9a+GXvNcTfrtUDBDvjSRlw
 8dDat+SviG8fEyRXt545o4wFnz1AoVJFc9flBnAWrgFJLdxBc9fUWcZVe9BEsAfwBnvDSQj394E
 2kugjKVeZewrx4zsG5AkR1SzYgchOp7jsbYK2vzekbsNFaoRZlPigYUCD9mS9bVAbhfpF7csX+C
 djrIMFx6W8WVqXmcK5Y4aLI257e3AenHmwBGoHYwdlh1KCjjjDfxa86TbfT92/BQpo0gITx6uzc
 EpBc7ikwoCVpqEJ8aaCb/e1SRgGVzc40=
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id
 98e67ed59e1d1-3b41c9b25a2mr42959130a91.11.1796203202633; 
 Wed, 02 Dec 2026 01:20:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:57 +0000
Subject: [PATCH 06/11] hw/ssi/pnv_spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-6-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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
pnv_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/pnv_spi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/pnv_spi.c b/hw/ssi/pnv_spi.c
index f3add8c..380741f 100644
--- a/hw/ssi/pnv_spi.c
+++ b/hw/ssi/pnv_spi.c
@@ -1010,9 +1010,9 @@ static void operation_sequencer(PnvSpi *s)
  * The SPIC engine reset does not have any affect on the attached devices.
  * Reset handling of any attached devices is beyond the scope of the engine.
  */
-static void do_reset(DeviceState *dev)
+static void pnv_spi_reset_hold(Object *obj, ResetType type)
 {
-    PnvSpi *s = PNV_SPI(dev);
+    PnvSpi *s = PNV_SPI(obj);
     DeviceState *ssi_dev;
 
     trace_pnv_spi_reset();
@@ -1240,9 +1240,11 @@ static void pnv_spi_class_init(ObjectClass *klass, const void *data)
     xscomc->dt_xscom = pnv_spi_dt_xscom;
 
     dc->desc = "PowerNV SPI";
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+
     dc->realize = pnv_spi_realize;
     dc->unrealize = pnv_spi_unrealize;
-    device_class_set_legacy_reset(dc, do_reset);
+    rc->phases.hold = pnv_spi_reset_hold;
     dc->vmsd = &pnv_spi_vmstate;
     device_class_set_props(dc, pnv_spi_properties);
 }

-- 
2.53.0


