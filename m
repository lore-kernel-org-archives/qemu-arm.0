Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8325C606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SCE8Rkt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr5v-0001ax-Qa; Wed, 02 Dec 2026 15:38:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr5A-0000oo-TN
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:42 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr54-0003jU-N1
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:39 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8b67f25e6e1so6769558b3a.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243848; x=1796848648; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XMvaNEt6CXr4XizVu45d/gxxC0ApOXWNjyHqntJG8rg=;
 b=0SCE8RktDIbEk6q47v13zHrDUbQIuNZPlm8yrKtW37tJL7hiDnXb3bjZMoPe/ElaLY
 Yby53yE+0DD3RFB40r31/xLaanN1HXxlS7yCFy3gX6brN1FeB0Y97AXFSM1w3RJ2LLQh
 +FD+2ZAlb9Je6dVxqCFMp3KbBfzcOVUwyEpeICrgioTFtcGAw5fyyBwzxLePLcT4Kx7x
 +VPU1vPXkA5Gu5kW/sEAC9spX8EPDbIO6wShWK8erAhuTCSwzrx25TEx/O3KTsvT2m+u
 alqA4NIpbaBYr5ZSCf8ptpu3S4X6Iab/urksvmVDbvVZF/hv06XGr1Hw+SyoImxSWSrS
 jt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243848; x=1796848648;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XMvaNEt6CXr4XizVu45d/gxxC0ApOXWNjyHqntJG8rg=;
 b=UYczGWYOE3e5Ix383k3MWpimp2c9bv2HJSoxNogs7n6bcL3H+l/PNXiLVwOq8O9AEI
 NsBXcCc+pzCOEbXfLE9xKNsRpYIiyUzGATzDleZkv5zVhprkuZ992bMeAGjcBQLMcXXB
 8Ln2ERBgh0CbGr7cybCqbSDN7/HUuaZv0Q7yYNO1wOK/pQ7U79xfVMs6azZxgr1Isk8w
 5BHat6HoOT09MREcudlFcgDRz0sZsn1EYp57GKXpB7mFrIaxpOILc1LTZVdNQvwMlPEZ
 ZTdl7HcaboAdsHVzdj5m+eygPrSUTqWx7QKwOjF0rLQG8PtgC6O0hKae1V28/EIm7Jhf
 UQqA==
X-Forwarded-Encrypted: i=1;
 AL+hErFc4NBbBsLiNwf4K4/f/4G90phobywTJkDdIoiFNFYa7iAnFzMvCWmsDxjRSC4k+lRA5AKUv3Cb/A==@nongnu.org
X-Gm-Message-State: APuU4Z9W2fEAx9aUZuFT5IETDI3MhhRlXfsm85cAJosrEdHiFEue25SA
 RCy4gKYp/m2NZ5ZfXDdYzQ2l1Rje2gUBjkA3a1TF3hUCBeWHMckS3m9BSaLGhO0f
X-Gm-Gg: AZFdTZeHMXT2t8dBItOpI+yQ0qAVmhbkMB005DKBRGiWBaSJ4sP+zRR4ZSUZPdrSdH4
 pm1WIeSVKSPmWb229DP7uGMAaplnNoFkb+i+3RCcZVICi6tM4j9n4njKLgO3YDs4wq9Z44rYNUU
 kL3jNuwKKOqHpmpFYSItmjkb01yc3ec22m6MFf77Et35Qd4Zm6IMWcpwYjMPJmFwFmZamfRafsM
 OHkGnGfsYAUN9s/n8yF1TQehiDP9i1Qv6LLcj9P+zRFy+gv0K3aPnMQaS5lnnUz53YgLr0eGxUd
 uB+InCoOKaRViWTzCtmYI2t4i/CsZE9iwqoLimsnkhUnLN54UlKursYrOqd0Eq9PITToKHvMitC
 WsECyt4zMwWcP+5bZeew4Zkt1oGeppuHxTpEjWly7wSCLWaY97EgfVfBwUMuBaMqRYShLAXGjat
 Lco9Auz93hpTzesz8mFpnkzxLaczVcpRxCoJpMXG6PWVDuf/C1rTLeS5kj+i5JcfspbrxnOagJM
 f2lbDvLiNRgYJK6wbxv5AR67ii87MDuaaj0E2IGQp44amTiphwggzkOgUPVNCExVTFoc/7lw65P
 9DyrmEADOQ5a3b59404xU7JbSC1rDfPGp7YeZsOdX23TO6gjHRxmQK+SMtzaefeBNybdxIHf2Jy
 07qawEmFSEYMq/dMsVK7DjfEaEjtcDfw=
X-Received: by 2002:a05:6a00:aa05:b0:8ac:3a71:38a6 with SMTP id
 d2e1a72fcca58-8c87d51b350mr43892067b3a.52.1796243848480; 
 Wed, 02 Dec 2026 12:37:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:20 +0000
Subject: [PATCH 15/15] hw/display/xlnx_dp: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-15-5a38ea0f926c@gmail.com>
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
xlnx_dp_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/xlnx_dp.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/xlnx_dp.c b/hw/display/xlnx_dp.c
index ad6c495206..adeb961f72 100644
--- a/hw/display/xlnx_dp.c
+++ b/hw/display/xlnx_dp.c
@@ -1435,9 +1435,9 @@ static void xlnx_dp_realize(DeviceState *dev, Error **errp)
     ptimer_transaction_commit(s->vblank);
 }
 
-static void xlnx_dp_reset(DeviceState *dev)
+static void xlnx_dp_reset_hold(Object *obj, ResetType type)
 {
-    XlnxDPState *s = XLNX_DP(dev);
+    XlnxDPState *s = XLNX_DP(obj);
 
     memset(s->core_registers, 0, sizeof(s->core_registers));
     s->core_registers[DP_VERSION_REGISTER] = 0x04010000;
@@ -1491,10 +1491,11 @@ static const Property xlnx_dp_device_properties[] = {
 static void xlnx_dp_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = xlnx_dp_realize;
     dc->vmsd = &vmstate_dp;
-    device_class_set_legacy_reset(dc, xlnx_dp_reset);
+    rc->phases.hold = xlnx_dp_reset_hold;
     device_class_set_props(dc, xlnx_dp_device_properties);
 }
 

-- 
2.53.0


