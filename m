Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BF4606A323
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lUSRXao0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO6q-0006Ob-Qb; Wed, 09 Dec 2026 15:17:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5u-0005KJ-Sn
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:54 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5t-0001jx-5V
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:54 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f0634667aaso1271625ad.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847412; x=1797452212; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
 b=lUSRXao0WG0ZDkuU+e++3tgVWYc32EC2xa3Z2VtuCng8kPD7EvMVsNLe3Rf32pWXxS
 BFNDjRsGaVD5JhKuAxei4FuPYUohr0H2ajNCfNrIa233AVv0ocu5CBP1j+K/JSfRtFua
 6CdYsjWU8OHbczoa+Rkc6g1s3umuVca3nBV3/GH7WqJ7+BOoyiPQDd3PDXuEbLkNamEq
 /m8e4WZ5Axw50VgeFxZ8VNqrA5mKhRYIROuUNogCTt0KeIHJZSKgtaxoEeA3S3pfT2aZ
 OfGpRKOpaMRhynJajrhiSBk1ky3kOsg+1avGmCLWnKUtBcSKwCy/DKSrmcRZKGhGus1Z
 OPow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847412; x=1797452212;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
 b=mglVQQyhdMtc+hiV13iRPveWSUSFKOWKkZci6f/h7rAXaoFJoyHTin2PZbV9HTKw+6
 MGnKcrAGc8ms8ySEQwaJ6mdfYzaxxfQV5GnoP1FnZ513+0ZHicl2nyBYc+Phnpfwm6i4
 UjWOLcP2+9h+9ykh9vTrehwOPJDfzVLn07LV6Z4b+Ypoi0MyZSMCynzkMJJ8in9IyhJL
 +pL4mDyCb9qcaG3smZ9sVombrg/X2bZayb7kzUlVuF5HtcbGv6EBVleb71ZZgKWQNf1n
 WTY4l8IWtnJl2A199VSiu+chR2ykqRYE1dB+f2gyer9ZMXf5m1JSPP5zzYd6I+cbAwQP
 t9+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHfZ+jPsTUND9Zy1V6mLLsKvVte2xix9bgG/ztX3O7WbQCs7Z911EjjNNiL74uEw65244oQ+xIcsQ==@nongnu.org
X-Gm-Message-State: AB4q+uHI+UOLDegjq9Mno5CqEOv16EH4A6plYZxMx09LzOHloBwnnUXB
 E1NFPrt0LRhtrR0L8Txz5EWLGQdAeW/u3jZH1bX9ZultahWM7V/wDdOogyUH/ngqfkY=
X-Gm-Gg: AZFdTZd+yRSlBEU/H9zqHFRyDp6fcmfyhj6z79uJ7TMXKb7JpbOpxa4rREtoycemZio
 SBz4TZss/fPyOG33P5BGMRT0JH67aYCZHzy6Ha2N63kasIfJvndJ1s2snCGzV5XJ/zsKVbyW7Ea
 BS46vRAU/VMvoe/mqMsJUouyBP9yE6R/FjTPF28bjCSm85aRtWrDTb+Ck1Dt+CD3Lj+07hGCjwJ
 +yjVZIUAWiKtkYfz9gH5OV49bP00QsUWJuKysRIV/PcK4PGfxCGWCEjjyhioqEGW16NI6YUItmn
 5qJte2tZPLOP/GoE1kgCJI00UHxd0SLeOuAimHdd2pkx/epjfUdXPnqV96OvPnceM0sYiJTgC5f
 vSsopVSVnpCO1vIMkHfdDYOI8hIufrs8Lc/E0l1nrZ/o1Ll1uP6yopUKGEgJJYKGODQo0GUT+0O
 I0lLL3LS8k9i26TUPo53A/B1wItnGiG3t9Uz1utDwN5HNrvX6JtISa6vzjwYsqkrDoUFMr4PC/I
 248nmD0/BZfvDUWqgXzFHVPu+NzGpxmOXv6jRhjBw6iN3/aXIQcaqZ7Jt7i39q89gPKptTJUMRD
 1O/K5IoLKHLg1M2hDULKZT6zOH/UB+QPx0RU+Q0Nz6vE+uqcjobKDKc=
X-Received: by 2002:a17:903:3905:b0:2f0:446a:dd3 with SMTP id
 d9443c01a7336-2f4573795c0mr3765795ad.37.1796847411591; 
 Wed, 09 Dec 2026 12:16:51 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:51 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 15/24] hw/arm/virt: Set proper conduit method for Realms
Date: Wed,  9 Dec 2026 14:16:18 -0600
Message-ID: <20261209201627.358877-16-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The HVC conduit for PSCI is not supported for Realms, so default
to SMC.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328cd..0ed6df4b9b9e 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -273,6 +273,11 @@ static const int a15irqmap[] = {
     [VIRT_PLATFORM_BUS] = 112, /* ...to 112 + PLATFORM_BUS_NUM_IRQS -1 */
 };
 
+static bool virt_machine_is_confidential(VirtMachineState *vms)
+{
+    return MACHINE(vms)->cgs;
+}
+
 static void create_randomness(MachineState *ms, const char *node)
 {
     struct {
@@ -2963,10 +2968,11 @@ static void machvirt_init(MachineState *machine)
      * if the guest has EL2 then we will use SMC as the conduit,
      * and otherwise we will use HVC (for backwards compatibility and
      * because if we're using KVM then we must use HVC).
+     * Realm guests must also use SMC.
      */
     if (vms->secure && firmware_loaded) {
         vms->psci_conduit = QEMU_PSCI_CONDUIT_DISABLED;
-    } else if (vms->virt) {
+    } else if (vms->virt || virt_machine_is_confidential(vms)) {
         vms->psci_conduit = QEMU_PSCI_CONDUIT_SMC;
     } else {
         vms->psci_conduit = QEMU_PSCI_CONDUIT_HVC;
-- 
2.53.0


