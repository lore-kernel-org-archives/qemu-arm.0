Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB6D606A31D
	for <qemu-arm@archiver.kernel.org>; Wed, 16 Dec 2026 14:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRajIteI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OidU3/b7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdq17-00036m-VA; Wed, 16 Dec 2026 09:30:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0c-0002ao-3Y
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 09:29:36 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0X-0002wi-KF
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 09:29:32 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbEMm3909880
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 14:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PEHwzRQUWSLlKT/3PSLviEgV1g5oHpx/aBhZwQqEv5M=; b=jRajIteIferbeSEP
 bhd3LxWA1N0JWZ8N3KRHic/OdP68pIw0yAQCLR4SJQ9PmVjv1mM3pHsj5+811xQU
 VYs779k1VfgVIk0DkN8AoZsYijf1gW27LUSmUYmjux3dEYLOYM4TUc5y+xf4BNXY
 4VqDET9ZS8qd739LU5WnekJ7Ce7bA4BJ7oii2adGi4ULFVYBOr+Gh/QquUWl4kmA
 4P+txJtXXPyxX8H69uLuN4oJZ9y0UXCJ3BOUfA7QH9qh9kH9oV4BwjQkeY3u7X3K
 VAskEhXNu54n4Ebw4q2uMumxjfwYHg85SYu9f6QJOMdDvKPP2/O35ra/DSauODOp
 xDwgpQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh35c7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 14:29:26 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7d2cba05824so1319149137.1
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 06:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797431366; x=1798036166; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PEHwzRQUWSLlKT/3PSLviEgV1g5oHpx/aBhZwQqEv5M=;
 b=OidU3/b7KLR/8Y7vPtw5yUxG83dZQ3/lv6MCPfoDYimuVpfX1yHYAs0Mcb0Zyk7xAc
 ScaZJynb+RzA3Ii6sFfzofjgNqNK9RKEIqbX39FXAYAJ1jaTBSGDn8ha90LIJHf8mCgT
 sJCDyLnupEfI6NrGmJ/WYD/+R8NGCvAocsspkEfX2TbvW+14keYpOdUytuWaRekg3IWg
 1SPxfAnYl38EOAw4CbPUKfOZ8ARopYFVVmQLhZIJazJcUBjjDzzdid30TcJE39NgI11N
 nrLRDHIbRwO22Q2KbxtaeTj7oIgJWb+33f0adPHL7hSeB5k7h9jYG/4zV7CZlfq9+INm
 lQmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431366; x=1798036166;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PEHwzRQUWSLlKT/3PSLviEgV1g5oHpx/aBhZwQqEv5M=;
 b=nfbHYNcfTviDdGSig7LTpqwudufEbuBbKFjflaz9xvaSg0t67cxALO330FGOK5Jxra
 DOs/wgjUgZaEua1nxxNUFXOW/u/M/pDzGzJLpM5R31c02LQy6ZNc5unvAhe7p8r+Lfrs
 kQBialMo+0VRre5Mgz2JOynsUYFLiq5Ql20496iYiLY4og1QPRPXVbSvsQuihsGL6yEk
 J40kNDNZJnYipxQSVQrUv9yVHApRzldr7itGbsqKelsAjSTqBU7dYaSZZY7HlU1SGjRW
 HWsq+HPhPS5NMvPCZlu9wPinI4MLhiU1ideqG7mEF2rA4GPlfn2zTfP4dFOAnHoqhuNu
 GkaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHHNPUUqr6Sc39MKkJTIg5qJsgZWw+EmQBEFomiv2OTx1Y52M5vun+yIN5OEX+QVULh6Q2QJrf9UA==@nongnu.org
X-Gm-Message-State: AB4q+uG09XebkcHIQLClR76oJq6qsT1YoDfsBAykRR3IYYvnhRolMnPt
 lptUwJnXGZU3Dtqn7lkLycDDW9elXxGtmMI28700Wo/MczvV6gbZZyd3bFgO6+psqCAX6Z0O166
 rmOW0srKFCseZwOQElqv/o9E/MZrF3Up0paJ1dKkSjg100L7PdIQYOa3zpTajTisCqw==
X-Gm-Gg: AZFdTZcu9AZtXmTgGU60GcFLMmOarQ+zcs6nE/TGyAQMaLXpXBl7OGfqL2crrormKcj
 am4jbzyJc8/07dPHCp4KmPHTm7O+GwWbX1fk5h6lp0YyV/mMKC416GkgFtnEbWQaESlQ+Z0WD13
 nyyOSlOGLN9k0eISBuw1s8eBnmGday3+p7y5mNn7K6cLgZ4JatD1U1LNidAsGTyuWNwaG+T3mX6
 COieDjAbWVqkp2oGpn/mJOvmdH2qC3sRnLH4IcazB4HEKloSdMW00QTzHyJGp35z5ajyPKZV9v+
 ouAUdg3/3DY1x89lFVxSF+YOzVJKyzc971PeaqQ6BZx/u2W9NgvsQrH9RrjXrdQYYUbyW/RbKTn
 MTT7fCW+/E8xO00nUPmPc69adpMCmLjZkdKmgZxENxOcEwiXJwz4/+hE52tnImEJ1jGZjRanhhy
 ew2tgVt09bLrUrPpdOXi5PquJM
X-Received: by 2002:a05:6102:d90:b0:7db:bc7d:9bbc with SMTP id
 ada2fe7eead31-7dbd259f929mr1031427137.13.1797431365676; 
 Wed, 16 Dec 2026 06:29:25 -0800 (PST)
X-Received: by 2002:a05:6102:d90:b0:7db:bc7d:9bbc with SMTP id
 ada2fe7eead31-7dbd259f929mr1031406137.13.1797431365047; 
 Wed, 16 Dec 2026 06:29:25 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8970ebdesm135780255e9.2.2026.12.16.06.29.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 06:29:24 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 3/3] hw/arm/omap1: Remove McBSP I2S codec support
Date: Wed, 16 Dec 2026 15:29:01 +0100
Message-ID: <20261216142901.61930-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216142901.61930-1-philmd@oss.qualcomm.com>
References: <20261216142901.61930-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: TxvZ3pYwvQSO6FSEIW9JoGRcDzBjxhWB
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b22a046 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Kio7ut1Q1tHxO43AqlEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: TxvZ3pYwvQSO6FSEIW9JoGRcDzBjxhWB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX507S4fpAUiOs
 LbuJt2IHrGoOmR4HpnbMjogPUFJHLtqb4QTd0Vq1I8YHVsX6OzkdXzFzhyrTsaBEcqrrTW463X1
 wzwpuYw2lrrkI+5+rmRSLdaweCCI6wA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXwqXa1C1WQsDS
 u8TlGG7uDmXXD46jQ674z2q+oRuM6w0qrbaeKweDPf+ZQTTGiy14J2osApTZ5GqUYcbkAzwwhBX
 gC0E1wJzOmNguNvRI98CZt7m46N3T8vYv2ha58O6M+yAr8TMLAgLh81NHA2ApNoLYtt5V7ZTYNF
 oxFB+8ghOtFnH4M4GqQeK+OftAgFY48jFIrbuAv1ecJcOqPR3l4JXfLMseXAhRYaABnr1XG5XcG
 88qHgoKf9vwnyopDKqKFB7x9USZ6vYDHjLMa/1CuI984kr3zshy2RnAl4iLIBTWfaGC7ZJCEUj3
 A7inMBq8BKMGbEfKPnrzRbWJF7LE58cD9u51arYGw/AEjrKAZOw6xDzIC1H3wSutxGVB1Ejz1Ib
 GaSFhKc6DR+tQtrFpD45Cyfm4XbwzkdYHmHZh+CGvGYW5T0FG1i7QDR7auuMCWon+udjWXlV5qv
 VcO20MjOVHc+yE+JJtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

The SX1 board never attaches a codec. Last omap_mcbsp_i2s_attach()
caller was removed in commit 6af139c385bf ("hw/arm: Remove 'cheetah'
machine").

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/arm/omap.h   | 27 ---------------
 include/qemu/typedefs.h |  1 -
 hw/arm/omap1.c          | 76 +++--------------------------------------
 3 files changed, 5 insertions(+), 99 deletions(-)

diff --git a/include/hw/arm/omap.h b/include/hw/arm/omap.h
index 9f744ac5e41e..28eab483e27a 100644
--- a/include/hw/arm/omap.h
+++ b/include/hw/arm/omap.h
@@ -266,33 +266,6 @@ struct omap_mpuio_s;
 
 struct omap_uwire_s;
 
-struct I2SCodec {
-    void *opaque;
-
-    /* The CPU can call this if it is generating the clock signal on the
-     * i2s port.  The CODEC can ignore it if it is set up as a clock
-     * master and generates its own clock.  */
-    void (*set_rate)(void *opaque, int in, int out);
-
-    void (*tx_swallow)(void *opaque);
-    qemu_irq rx_swallow;
-    qemu_irq tx_start;
-
-    int tx_rate;
-    int cts;
-    int rx_rate;
-    int rts;
-
-    struct i2s_fifo_s {
-        uint8_t *fifo;
-        int len;
-        int start;
-        int size;
-    } in, out;
-};
-struct omap_mcbsp_s;
-void omap_mcbsp_i2s_attach(struct omap_mcbsp_s *s, I2SCodec *slave);
-
 /* omap_lcdc.c */
 struct omap_lcd_panel_s;
 void omap_lcdc_reset(struct omap_lcd_panel_s *s);
diff --git a/include/qemu/typedefs.h b/include/qemu/typedefs.h
index 488d2556670f..4843e276abcb 100644
--- a/include/qemu/typedefs.h
+++ b/include/qemu/typedefs.h
@@ -56,7 +56,6 @@ typedef struct FWCfgState FWCfgState;
 typedef struct GuestPhysBlockList GuestPhysBlockList;
 typedef struct HostMemoryBackend HostMemoryBackend;
 typedef struct I2CBus I2CBus;
-typedef struct I2SCodec I2SCodec;
 typedef struct IgvmCfg IgvmCfg;
 typedef struct IOMMUMemoryRegion IOMMUMemoryRegion;
 typedef struct ISABus ISABus;
diff --git a/hw/arm/omap1.c b/hw/arm/omap1.c
index 0f78cbd41049..46f35fcd222d 100644
--- a/hw/arm/omap1.c
+++ b/hw/arm/omap1.c
@@ -2863,7 +2863,6 @@ struct omap_mcbsp_s {
     int tx_req;
     int rx_req;
 
-    I2SCodec *codec;
     QEMUTimer *source_timer;
     QEMUTimer *sink_timer;
 };
@@ -2932,12 +2931,7 @@ static void omap_mcbsp_source_tick(void *opaque)
 
 static void omap_mcbsp_rx_start(struct omap_mcbsp_s *s)
 {
-    if (!s->codec || !s->codec->rts)
-        omap_mcbsp_source_tick(s);
-    else if (s->codec->in.len) {
-        s->rx_req = s->codec->in.len;
-        omap_mcbsp_rx_newdata(s);
-    }
+    omap_mcbsp_source_tick(s);
 }
 
 static void omap_mcbsp_rx_stop(struct omap_mcbsp_s *s)
@@ -2979,12 +2973,7 @@ static void omap_mcbsp_sink_tick(void *opaque)
 
 static void omap_mcbsp_tx_start(struct omap_mcbsp_s *s)
 {
-    if (!s->codec || !s->codec->cts)
-        omap_mcbsp_sink_tick(s);
-    else if (s->codec->out.size) {
-        s->tx_req = s->codec->out.size;
-        omap_mcbsp_tx_newdata(s);
-    }
+    omap_mcbsp_sink_tick(s);
 }
 
 static void omap_mcbsp_tx_done(struct omap_mcbsp_s *s)
@@ -2992,8 +2981,6 @@ static void omap_mcbsp_tx_done(struct omap_mcbsp_s *s)
     s->spcr[1] &= ~(1 << 1);                /* XRDY */
     qemu_irq_lower(s->txdrq);
     omap_mcbsp_intr_update(s);
-    if (s->codec && s->codec->cts)
-        s->codec->tx_swallow(s->codec->opaque);
 }
 
 static void omap_mcbsp_tx_stop(struct omap_mcbsp_s *s)
@@ -3017,9 +3004,7 @@ static void omap_mcbsp_req_update(struct omap_mcbsp_s *s)
                 if (~s->pcr & (1 << 7))                 /* SCLKME */
                     rx_rate = cpu_rate /
                             ((s->srgr[0] & 0xff) + 1);  /* CLKGDV */
-            } else
-                if (s->codec)
-                    rx_rate = s->codec->rx_rate;
+            }
         }
 
         if (s->spcr[1] & (1 << 0)) {                    /* XRST */
@@ -3028,9 +3013,7 @@ static void omap_mcbsp_req_update(struct omap_mcbsp_s *s)
                 if (~s->pcr & (1 << 7))                 /* SCLKME */
                     tx_rate = cpu_rate /
                             ((s->srgr[0] & 0xff) + 1);  /* CLKGDV */
-            } else
-                if (s->codec)
-                    tx_rate = s->codec->tx_rate;
+            }
         }
     }
     prev_tx_rate = s->tx_rate;
@@ -3038,9 +3021,6 @@ static void omap_mcbsp_req_update(struct omap_mcbsp_s *s)
     s->tx_rate = tx_rate;
     s->rx_rate = rx_rate;
 
-    if (s->codec)
-        s->codec->set_rate(s->codec->opaque, rx_rate, tx_rate);
-
     if (!prev_tx_rate && tx_rate)
         omap_mcbsp_tx_start(s);
     else if (s->tx_rate && !tx_rate)
@@ -3076,12 +3056,7 @@ static uint64_t omap_mcbsp_read(void *opaque, hwaddr addr,
             omap_mcbsp_rx_done(s);
         } else {
             s->tx_req -= 2;
-            if (s->codec && s->codec->in.len >= 2) {
-                ret = s->codec->in.fifo[s->codec->in.start ++] << 8;
-                ret |= s->codec->in.fifo[s->codec->in.start ++];
-                s->codec->in.len -= 2;
-            } else
-                ret = 0x0000;
+            ret = 0x0000;
             if (!s->tx_req)
                 omap_mcbsp_rx_done(s);
             return ret;
@@ -3171,10 +3146,6 @@ static void omap_mcbsp_writeh(void *opaque, hwaddr addr,
     case 0x06:  /* DXR1 */
         if (s->tx_req > 1) {
             s->tx_req -= 2;
-            if (s->codec && s->codec->cts) {
-                s->codec->out.fifo[s->codec->out.len ++] = (value >> 8) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] = (value >> 0) & 0xff;
-            }
             if (s->tx_req < 2)
                 omap_mcbsp_tx_done(s);
         } else {
@@ -3309,16 +3280,6 @@ static void omap_mcbsp_writew(void *opaque, hwaddr addr,
             return;
         if (s->tx_req > 3) {
             s->tx_req -= 4;
-            if (s->codec && s->codec->cts) {
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 24) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 16) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 8) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 0) & 0xff;
-            }
             if (s->tx_req < 4)
                 omap_mcbsp_tx_done(s);
         } else {
@@ -3393,33 +3354,6 @@ static struct omap_mcbsp_s *omap_mcbsp_init(MemoryRegion *system_memory,
     return s;
 }
 
-static void omap_mcbsp_i2s_swallow(void *opaque, int line, int level)
-{
-    struct omap_mcbsp_s *s = opaque;
-
-    if (s->rx_rate) {
-        s->rx_req = s->codec->in.len;
-        omap_mcbsp_rx_newdata(s);
-    }
-}
-
-static void omap_mcbsp_i2s_start(void *opaque, int line, int level)
-{
-    struct omap_mcbsp_s *s = opaque;
-
-    if (s->tx_rate) {
-        s->tx_req = s->codec->out.size;
-        omap_mcbsp_tx_newdata(s);
-    }
-}
-
-void omap_mcbsp_i2s_attach(struct omap_mcbsp_s *s, I2SCodec *slave)
-{
-    s->codec = slave;
-    slave->rx_swallow = qemu_allocate_irq(omap_mcbsp_i2s_swallow, s, 0);
-    slave->tx_start = qemu_allocate_irq(omap_mcbsp_i2s_start, s, 0);
-}
-
 /* LED Pulse Generators */
 struct omap_lpg_s {
     MemoryRegion iomem;
-- 
2.55.0


