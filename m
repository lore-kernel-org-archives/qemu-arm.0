Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269EA606A32D
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XQ39l7Rt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mC-0003rU-La; Thu, 03 Dec 2026 06:15:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jr-0004Hy-6Z
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jg-0001di-2a
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:34 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so10038127f8f.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296342; x=1796901142; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XMJLHLtyPaIU7JTsd2bM7YP1+lBevb9bYpRPcEowTLQ=;
 b=XQ39l7RtYm7I2z4DjVxBDXNZiRdov0EYWtyMZP9D5Z3LpmXWSQZjEmHGTkglHMr9bB
 7eaB5Tf/RH3Y5QJCnWSNnDxM3XxIPbkURbRwZEy2dF+pTc9fqRs1EkEzqa8tzgDr1ZV4
 2XOTcHwkI302xS+kay8X4C1z5Ec2MbwaxgK7u5Qzl6vxMlGH22WLYVaV55Q5vHJxsJzL
 4DMoUT3cVnCC/dBrBHTEWXpc/y9OVPcO22cqAEGIe45VeCoDV0BCxkW80HlE1SlW6/8K
 tx3lGL9mXRsDhyWQmZKjwjZ4BthONUWJ+L1TNn0JROyvjXYoXOBqaqAbiWaQvZ4zkCF/
 sAOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296342; x=1796901142;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XMJLHLtyPaIU7JTsd2bM7YP1+lBevb9bYpRPcEowTLQ=;
 b=dSLeOqdipU9gH0drtZSPRuy6u6dpWdh5j5+4CggBn7upIdCPUcl+TdmCYpj9L0gmmG
 0rZNwjdmxLN18KyCAT0x/4d9RAQBhRtwwzMquN8qGPXyeBtsnpSWmkGY9M/iwA2OECMR
 +bx4MnY0voMZOkKi4afBaTpIR+3zhILdAbsbFH6k434De+vqok/KxjP4aGhaZC+2skZg
 m2WPVVpLhAhNNrIKzE3TvuVD8GQ9TqBd8YjWTTDCtd9cq90iyJMvf1IgzCQikvQqJq6l
 dYUmjbaayzzuVmkqsoGjAl0Y0otZDOmk0b1a6/hWaxzOCB47sL9fhTzuFBstqkBiRGP6
 a1XQ==
X-Gm-Message-State: APuU4Z9nqMwlBkuZXyMGsqCQ289avHxsJ8J3vJoacivUM4xDNF7EZMLa
 PyatO9lqS3cdXyIN91koF+15iIJrn6PmpKbaJ9410L0UJG422HG3nZpWvcMICDmf/TUNMXB953c
 oeazY
X-Gm-Gg: AZFdTZdsbqJA7893kWBbi7I11gNx5eSb84Mw6lVtmkSpCHUHJIpTJb1vicXIphugUot
 Ug5BGTfF1kQSNcYwbRmm84ga0zpilrmAlpoduryt0A1qPxd0oLOZfeeEMqw/kEapVB987wiQtdz
 sL8AGpAX1MXqcbDJtcoS3EetrEx/H9pngP6Smle7cTAo7QWU9/pnWsdPAAKbepO8imSSEjQrGke
 OWGSO6K9AyMuPn0l2PAWHzfELYDp1ah/n/vBHZgnxCve8bItE3Jj1I2uIUq6iUUmzs+d/bXbWFO
 dFJnbwrQ/nIwC8/6rMbyO/f0Z0h+3mR+b3jV4auAAuDfuJlSrY9bkXaOX1+xNohbYzXsCkTEM/o
 J3yj+dUAFy6YC/FxO/5RS5M+KyytTNnb8e1BDp7MVvS6w5SswC6FTxLA6u1qsKCLzP4/wynPqPb
 9Jdrs+uRL+UKPYO9Ptib6H/Bjibj3Zd2u5faoUj2SaQpkqcZIoWDsoaY7jWIaMo9UST0JQIJ6w2
 mCUT+8toT/P31y4aGzjFP11jhd/DNcZKCTIEzCo1jmuiqhivqXw6884E3ODbBMN0AnZbwW6vfLr
 0cAHf8SL91cR15sTaHMHhueBxLh5EAinA3k8Q4gr51Tvu58i8saciYhiQsAnf232SWazf9va0WF
 As4Jp6zbKKu4048DzhwehkmM5D06Uw+//jqzJmNiMqJ697wv64oS0YPk=
X-Received: by 2002:a5d:6f0d:0:b0:4af:cd40:6fcb with SMTP id
 ffacd0b85a97d-4afcd40712emr69705710f8f.57.1796296341555; 
 Thu, 03 Dec 2026 03:12:21 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:20 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 60/77] hw/intc/arm_gicv5: Take cpuidx for stream commands
 on virtual interrupts
Date: Thu,  3 Dec 2026 11:11:01 +0000
Message-ID: <20261203111118.1380524-61-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42b.google.com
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

In hardware, the GICv5 stream protocol is a set of 1:1 links between
the IRS and the attached CPU interfaces, which means the IRS always
implicitly knows which CPU it has received a command from.  For QEMU,
these are all function calls, and so the IRS doesn't know unless we
pass the cpuidx.  For most of the stream protocol commands, the IRS
so far hasn't needed to know, because operations on physical
interrupts are the same whichever CPU requests them.  But for virtual
interrupts the operation will be on the interrupts of whichever VM
owns the VPE currently resident on the requesting CPU, so we do need
to know which one that is.

Add a cpuidx argument to every function corresponding to a stream
protocol command that can operate on a virtual interrupt.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_stream.h | 25 +++++++++++++++++--------
 hw/intc/arm_gicv5.c                | 18 ++++++++++--------
 target/arm/tcg/gicv5-cpuif.c       | 21 ++++++++++++---------
 3 files changed, 39 insertions(+), 25 deletions(-)

diff --git a/include/hw/intc/arm_gicv5_stream.h b/include/hw/intc/arm_gicv5_stream.h
index ea27d6aec0f..0d62f86820d 100644
--- a/include/hw/intc/arm_gicv5_stream.h
+++ b/include/hw/intc/arm_gicv5_stream.h
@@ -59,6 +59,7 @@ GICv5CPUIFStatus gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs,
  * @domain: interrupt Domain to act on
  * @type: interrupt type (LPI or SPI)
  * @virtual: true if this is a virtual interrupt
+ * @cpuidx: IRS CPU index of this CPU interface
  *
  * Set priority of an interrupt; matches stream interface SetPriority
  * command from CPUIF to IRS. There is no report back of
@@ -66,7 +67,7 @@ GICv5CPUIFStatus gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs,
  */
 void gicv5_set_priority(GICv5Common *cs, uint32_t id,
                         uint8_t priority, GICv5Domain domain,
-                        GICv5IntType type, bool virtual);
+                        GICv5IntType type, bool virtual, uint32_t cpuidx);
 
 /**
  * gicv5_set_enabled
@@ -76,6 +77,7 @@ void gicv5_set_priority(GICv5Common *cs, uint32_t id,
  * @domain: interrupt Domain to act on
  * @type: interrupt type (LPI or SPI)
  * @virtual: true if this is a virtual interrupt
+ * @cpuidx: IRS CPU index of this CPU interface
  *
  * Set enabled state of an interrupt; matches stream interface
  * SetEnabled command from CPUIF to IRS. There is no report back of
@@ -83,7 +85,7 @@ void gicv5_set_priority(GICv5Common *cs, uint32_t id,
  */
 void gicv5_set_enabled(GICv5Common *cs, uint32_t id,
                        bool enabled, GICv5Domain domain,
-                       GICv5IntType type, bool virtual);
+                       GICv5IntType type, bool virtual, uint32_t cpuidx);
 
 /**
  * gicv5_set_pending
@@ -94,6 +96,7 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id,
  * @type: interrupt type (LPI or SPI)
  * @virtual: true if this is a virtual interrupt
  * @vm: VM ID (for virtual interrupts)
+ * @cpuidx: IRS CPU index of this CPU interface
  *
  * Set pending state of an interrupt; matches stream interface
  * SetPending command from CPUIF to IRS. There is no report back of
@@ -101,7 +104,8 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id,
  */
 void gicv5_set_pending(GICv5Common *cs, uint32_t id,
                        bool pending, GICv5Domain domain,
-                       GICv5IntType type, bool virtual, uint32_t vm);
+                       GICv5IntType type, bool virtual, uint32_t vm,
+                       uint32_t cpuidx);
 
 /**
  * gicv5_set_handling
@@ -111,6 +115,7 @@ void gicv5_set_pending(GICv5Common *cs, uint32_t id,
  * @domain: interrupt Domain to act on
  * @type: interrupt type (LPI or SPI)
  * @virtual: true if this is a virtual interrupt
+ * @cpuidx: IRS CPU index of this CPU interface
  *
  * Set handling mode of an interrupt (edge/level); matches stream
  * interface SetHandling command from CPUIF to IRS. There is no report
@@ -118,7 +123,7 @@ void gicv5_set_pending(GICv5Common *cs, uint32_t id,
  */
 void gicv5_set_handling(GICv5Common *cs, uint32_t id,
                         GICv5HandlingMode handling, GICv5Domain domain,
-                        GICv5IntType type, bool virtual);
+                        GICv5IntType type, bool virtual, uint32_t cpuidx);
 
 /**
  * gicv5_set_target
@@ -129,6 +134,7 @@ void gicv5_set_handling(GICv5Common *cs, uint32_t id,
  * @domain: interrupt Domain to act on
  * @type: interrupt type (LPI or SPI)
  * @virtual: true if this is a virtual interrupt
+ * @cpuidx: IRS CPU index of this CPU interface
  *
  * Set handling mode of an interrupt (edge/level); matches stream
  * interface SetHandling command from CPUIF to IRS. There is no report
@@ -136,7 +142,7 @@ void gicv5_set_handling(GICv5Common *cs, uint32_t id,
  */
 void gicv5_set_target(GICv5Common *cs, uint32_t id, uint32_t iaffid,
                       GICv5RoutingMode irm, GICv5Domain domain,
-                      GICv5IntType type, bool virtual);
+                      GICv5IntType type, bool virtual, uint32_t cpuidx);
 
 /**
  * gicv5_request_config
@@ -145,6 +151,7 @@ void gicv5_set_target(GICv5Common *cs, uint32_t id, uint32_t iaffid,
  * @domain: interrupt domain to act on
  * @type: interrupt type (LPI or SPI)
  * @virtual: true if this is a virtual interrupt
+ * @cpuidx: IRS CPU index of this CPU interface
  *
  * Query the current configuration of an interrupt; matches stream
  * interface RequestConfig command from CPUIF to IRS and the
@@ -159,7 +166,7 @@ void gicv5_set_target(GICv5Common *cs, uint32_t id, uint32_t iaffid,
  * ICC_ICSR_EL1.
  */
 uint64_t gicv5_request_config(GICv5Common *cs, uint32_t id, GICv5Domain domain,
-                              GICv5IntType type, bool virtual);
+                              GICv5IntType type, bool virtual, uint32_t cpuidx);
 
 /**
  * gicv5_activate
@@ -168,6 +175,7 @@ uint64_t gicv5_request_config(GICv5Common *cs, uint32_t id, GICv5Domain domain,
  * @domain: interrupt domain to act on
  * @type: interrupt type (LPI or SPI)
  * @virtual: true if this is a virtual interrupt
+ * @cpuidx: IRS CPU index of this CPU interface
  *
  * Activate the IRS's highest priority pending interrupt; matches the
  * stream interface's Activate command.
@@ -182,7 +190,7 @@ uint64_t gicv5_request_config(GICv5Common *cs, uint32_t id, GICv5Domain domain,
  * its hppi[][] array.
  */
 void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
-                    GICv5IntType type, bool virtual);
+                    GICv5IntType type, bool virtual, uint32_t cpuidx);
 
 /**
  * gicv5_forward_interrupt
@@ -230,12 +238,13 @@ GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
  * @domain: interrupt Domain to act on
  * @type: interrupt type (LPI or SPI)
  * @virtual: true if this is a virtual interrupt
+ * @cpuidx: IRS CPU index of this CPU interface
  *
  * Deactivate the specified interrupt. There is no report back of
  * success/failure to the CPUIF in the protocol.
  */
 void gicv5_deactivate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
-                      GICv5IntType type, bool virtual);
+                      GICv5IntType type, bool virtual, uint32_t cpuidx);
 
 /**
  * gicv5_set_resident
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index b1ce04fe414..3d7d87a2ff0 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -562,7 +562,8 @@ static hwaddr l1_vmte_addr(GICv5Common *cs, const GICv5VMTConfig *cfg,
 }
 
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
-                        GICv5Domain domain, GICv5IntType type, bool virtual)
+                        GICv5Domain domain, GICv5IntType type, bool virtual,
+                        uint32_t cpuidx)
 {
     GICv5 *s = ARM_GICV5(cs);
     uint32_t iaffid;
@@ -617,7 +618,8 @@ void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
 }
 
 void gicv5_set_enabled(GICv5Common *cs, uint32_t id, bool enabled,
-                       GICv5Domain domain, GICv5IntType type, bool virtual)
+                       GICv5Domain domain, GICv5IntType type, bool virtual,
+                       uint32_t cpuidx)
 {
     GICv5 *s = ARM_GICV5(cs);
     uint32_t iaffid;
@@ -670,7 +672,7 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id, bool enabled,
 
 void gicv5_set_pending(GICv5Common *cs, uint32_t id, bool pending,
                        GICv5Domain domain, GICv5IntType type, bool virtual,
-                       uint32_t vm)
+                       uint32_t vm, uint32_t cpuidx)
 {
     GICv5 *s = ARM_GICV5(cs);
     uint32_t iaffid;
@@ -723,7 +725,7 @@ void gicv5_set_pending(GICv5Common *cs, uint32_t id, bool pending,
 
 void gicv5_set_handling(GICv5Common *cs, uint32_t id,
                         GICv5HandlingMode handling, GICv5Domain domain,
-                        GICv5IntType type, bool virtual)
+                        GICv5IntType type, bool virtual, uint32_t cpuidx)
 {
     GICv5 *s = ARM_GICV5(cs);
 
@@ -771,7 +773,7 @@ void gicv5_set_handling(GICv5Common *cs, uint32_t id,
 
 void gicv5_set_target(GICv5Common *cs, uint32_t id, uint32_t iaffid,
                       GICv5RoutingMode irm, GICv5Domain domain,
-                      GICv5IntType type, bool virtual)
+                      GICv5IntType type, bool virtual, uint32_t cpuidx)
 {
     GICv5 *s = ARM_GICV5(cs);
     uint32_t old_iaffid;
@@ -883,7 +885,7 @@ static uint64_t spi_state_to_icsr(GICv5SPIState *spi)
 }
 
 uint64_t gicv5_request_config(GICv5Common *cs, uint32_t id, GICv5Domain domain,
-                              GICv5IntType type, bool virtual)
+                              GICv5IntType type, bool virtual, uint32_t cpuidx)
 {
     GICv5 *s = ARM_GICV5(cs);
     uint64_t icsr;
@@ -927,7 +929,7 @@ uint64_t gicv5_request_config(GICv5Common *cs, uint32_t id, GICv5Domain domain,
 }
 
 void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
-                    GICv5IntType type, bool virtual)
+                    GICv5IntType type, bool virtual, uint32_t cpuidx)
 {
     GICv5 *s = ARM_GICV5(cs);
     uint32_t iaffid;
@@ -985,7 +987,7 @@ void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
 }
 
 void gicv5_deactivate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
-                      GICv5IntType type, bool virtual)
+                      GICv5IntType type, bool virtual, uint32_t cpuidx)
 {
     GICv5 *s = ARM_GICV5(cs);
     uint32_t iaffid;
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index ec4ee9825e8..08fffa16dfc 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -684,7 +684,7 @@ static void gic_cddis_write(CPUARMState *env, const ARMCPRegInfo *ri,
     bool virtual;
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
-    gicv5_set_enabled(gic, id, false, domain, type, virtual);
+    gicv5_set_enabled(gic, id, false, domain, type, virtual, env->gicv5.cpuidx);
 }
 
 static void gic_cden_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -696,7 +696,7 @@ static void gic_cden_write(CPUARMState *env, const ARMCPRegInfo *ri,
     bool virtual;
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
-    gicv5_set_enabled(gic, id, true, domain, type, virtual);
+    gicv5_set_enabled(gic, id, true, domain, type, virtual, env->gicv5.cpuidx);
 }
 
 static void gic_cdpri_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -709,7 +709,8 @@ static void gic_cdpri_write(CPUARMState *env, const ARMCPRegInfo *ri,
     bool virtual;
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
-    gicv5_set_priority(gic, id, priority, domain, type, virtual);
+    gicv5_set_priority(gic, id, priority, domain, type, virtual,
+                       env->gicv5.cpuidx);
 }
 
 static void gic_cdaff_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -723,7 +724,8 @@ static void gic_cdaff_write(CPUARMState *env, const ARMCPRegInfo *ri,
     bool virtual;
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
-    gicv5_set_target(gic, id, iaffid, irm, domain, type, virtual);
+    gicv5_set_target(gic, id, iaffid, irm, domain, type, virtual,
+                     env->gicv5.cpuidx);
 }
 
 static void gic_cdpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -763,7 +765,8 @@ static void gic_cdpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
         }
     }
 
-    gicv5_set_pending(gic, id, pending, domain, type, virtual, vm);
+    gicv5_set_pending(gic, id, pending, domain, type, virtual, vm,
+                      env->gicv5.cpuidx);
 }
 
 static void gic_cdrcfg_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -776,7 +779,7 @@ static void gic_cdrcfg_write(CPUARMState *env, const ARMCPRegInfo *ri,
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
     env->gicv5_cpuif.icc_icsr_el1 =
-        gicv5_request_config(gic, id, domain, type, virtual);
+        gicv5_request_config(gic, id, domain, type, virtual, env->gicv5.cpuidx);
 }
 
 static void gic_cdhm_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -789,7 +792,7 @@ static void gic_cdhm_write(CPUARMState *env, const ARMCPRegInfo *ri,
     bool virtual;
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
-    gicv5_set_handling(gic, id, hm, domain, type, virtual);
+    gicv5_set_handling(gic, id, hm, domain, type, virtual, env->gicv5.cpuidx);
 }
 
 static uint64_t gic_ppi_hmr_read(CPUARMState *env, const ARMCPRegInfo *ri)
@@ -1471,7 +1474,7 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
          * name of the stream command, does both "set Active" and
          * "maybe set not Pending" as a single atomic action.
          */
-        gicv5_activate(gic, id, domain, type, virtual);
+        gicv5_activate(gic, id, domain, type, virtual, env->gicv5.cpuidx);
         break;
     default:
         g_assert_not_reached();
@@ -1548,7 +1551,7 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     case GICV5_LPI:
     case GICV5_SPI:
         /* Tell the IRS to deactivate this interrupt */
-        gicv5_deactivate(gic, id, domain, type, virtual);
+        gicv5_deactivate(gic, id, domain, type, virtual, env->gicv5.cpuidx);
         break;
     default:
         break;
-- 
2.43.0


