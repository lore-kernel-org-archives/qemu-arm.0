Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AA2606A338
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 17:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=OTqs/pUi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeFJg-0001qw-Bz; Thu, 17 Dec 2026 12:31:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeEAi-0004LW-1Q
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:18:01 -0500
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeEAS-0007Uw-HU
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 11:17:29 -0500
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso1177011a12.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 08:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google; t=1797524179; x=1798128979; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lvWVvWPf2ea7aRV3NaywXK7UyulDxxMm1fkjJCWhb4Q=;
 b=OTqs/pUiPG0gu1vwRMZn4aWDS/i3u6eukNPrrCawfS/RRYfhDETD5jfQ4FUteDv/+V
 Mg0HrWISWq3egj1XZnWhn3rN4d3IBgaoKIWXgRrYWhqqITzRCTt/lgl3oKjbm+Mg5Wht
 MmykDP3kmJGu1qzp4t9dQm/aZ2ea9hBB38WUyi4ngv7t+Giq3u33zq0KujprsarMSPyN
 0w9XS53u0P2Oca9A5W/s1bsplyRTn8HD2j0f03Ks4HKuGORM7obI4Veg/pk/IhEF59BI
 Jipi9ikSQsIlgwyjxiiVKFbafHrUsOXlsy3meGv3pt7eqLsWp1W02GC/nu+VCmHXxQit
 6tPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797524179; x=1798128979;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lvWVvWPf2ea7aRV3NaywXK7UyulDxxMm1fkjJCWhb4Q=;
 b=IKTtkL5iF/KHc8ZRE5G2rxeUFHtjBS2ekqW6oz86keVVeMv+MK0lQ96bS2BcpTayYH
 tot99javvB2yf1rl21zcsfQbRaUCHN6/J5dF5vSEFPRMvZm7PdNlgSu3Ykxyre/MFDmo
 ibcOXrvfwoW9gw8S1IYfFeenvGXqvTHOCSw5BSPr7BBIBHN8SUuD73oKxh1P+xV94STB
 JCUfTJi6CM/yUIO5eaRGOO7j3BlRxmzzFkPrwfDhudgRdp5lt6u8rhmjF0S1dX/rWeuN
 4yBtdH54Qx445aTPA8LrhojJK/fJ86HvieCiDS3rVnILhAsh5dHz724zj5yEKYRtLHCW
 AWGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGLVwMQY+slPo3cuodIFjxwdmDwdwhq7uTPbrqRzaaGZ1RmLG/gnGyh42VMVHvKu+Sm0qsswdZXDw==@nongnu.org
X-Gm-Message-State: AB4q+uFZisWtjwWfZit99y7E3q4XHSMZxaL0r6CQBHsOOHcVf0ZY6HTD
 /AjEyqXRK8DsVSzaXpA0BK6cxDTgpX0JD7ZmJJ0/XhXW7YMwKYKUNAqIl8ziVmU8M8meU3YZDr4
 OyF16
X-Gm-Gg: AZFdTZehGX0uePQCGqs0rVqI30e0Ub6FxjrXFAy+t5EmWoWyvuQ7k1XqZEyESj66nZK
 3Ot9Qv7gmcW0CrFXEEaJQoSpWV42VluyumOcFI/DzDys4p63AWaOBtpoS2tdbb3EAlUJUpHPM+s
 Dp+GxomIHLs8o6wshAKZYXMlVha7zbai6tusVqTRHIvEkiP0uYP78B5hDJPHUI96zxKMyg0AQDh
 8hcYFMNobKBTRavlpWKYW3YZnJt6phoDBKPkRj9xOQSNxJ+ggNtmXy2MGI5Z6w33DXMagtdqPz8
 1wEbN57aaG4xOTqy8LzI/V/hH4YQT+TdPeETBnudZAcHsxEuxWgNvNi3mT1Xh4RpQTyJAsuhaNW
 ZrUA9zMqnTC/ZSqXCIanEBuUI5YPc3rntyembbEj5i67ksAMnLwfhlksUzlpBgZXbADGmz1YJI6
 Qa6AL3g/siW9QVLjEmNgSRfwoQvcd+QvruUPTaYKXsnSBDhv+FDKGMqq7eFDB7NUZ7FI0GZkJhi
 lkn4ox/GHfSOdtSzyR3VGfqI5GND+ux7xaKLqfyTOILbbBfmDsEcbGDe03k02jNBrBg90snwQ0A
 GIfNMn22/l5EWFEtyWXGDqcQiWFQCApQ3ZugswHHu0sFxyWkIBNqxgB+oXTjZMV/+/9PKQHsGSw
 =
X-Received: by 2002:a05:600c:37c9:b0:4bc:8888:bef1 with SMTP id
 5b1f17b1804b1-4bd9e0bbad7mr36695135e9.17.1797522364266; 
 Thu, 17 Dec 2026 07:46:04 -0800 (PST)
Received: from localhost.localdomain ([188.111.3.154])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd030cesm218347625e9.0.2026.12.17.07.46.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:46:03 -0800 (PST)
From: <alexander.hansen@9elements.com>
To: qemu-devel@nongnu.org
Cc: eblot@meta.com, titusr@google.com, clg@kaod.org,
 Alexander Hansen <alexander.hansen@9elements.com>,
 Patrick Leis <venture@google.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-arm@nongnu.org
Subject: [PATCH v9 1/2] hw/i2c: pca954x: last-byte-wins, activate on STOP
Date: Thu, 17 Dec 2026 16:45:33 +0100
Message-ID: <20261217154534.641025-2-alexander.hansen@9elements.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154534.641025-1-alexander.hansen@9elements.com>
References: <20261217154534.641025-1-alexander.hansen@9elements.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=alexander.hansen@9elements.com; helo=mail-ed1-x534.google.com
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

From: Alexander Hansen <alexander.hansen@9elements.com>

Instead of activating channels on the first byte written, save the last
control byte and activate on a STOP condition.

This is confirmed by the following datasheet sections which contain the
similar information for all 4 devices [1],[2],[3],[4].

Handling of multiple bytes:

- PCA9544A Section 6.2
- PCA9545  Section 8.6.2
- PCA9546A Section 8.6.2
- PCA9548A Section 8.6.2
> Following the successful acknowledgment of the slave address, the bus
  master sends a byte to the PCA9545A, which is stored in the control
  register (see Figure 8-8). If multiple bytes are received by the
  PCA9545A, it saves the last byte received.

STOP condition is used to activate the selected channel.

- PCA9544A Section 6.2.1
- PCA9545  Section 8.6.3
- PCA9546A Section 8.6.3
- PCA9548A Section 8.6.2
> When a channel is selected, the channel becomes active after a stop
  condition has been placed on the I2C bus.

Tested:

```
QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9545/pca9545-tests/channel-select

QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9545/pca9545-tests/last-byte-wins

QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9545/pca9545-tests/interrupt-status

QTEST_QEMU_BINARY=build/qemu-system-arm \
    build/tests/qtest/qos-test -p /arm/imx25-pdk/imx.i2c/i2c-bus/pca9545/pca9545-tests/interrupt-output
```

References:
[1] https://www.nxp.com/docs/en/data-sheet/PCA9544A.pdf
[2] https://www.ti.com/lit/ds/symlink/pca9545a.pdf
[3] https://www.ti.com/lit/ds/symlink/pca9546a.pdf
[4] https://www.ti.com/lit/ds/symlink/pca9548a.pdf

Cc: Patrick Leis <venture@google.com> (maintainer:pca954x)
Cc: Emmanuel Blot <eblot@meta.com>
Cc: Titus Rwantare <titusr@google.com>
Cc: "Cédric Le Goater" <clg@kaod.org> (maintainer:ASPEED BMCs)
Cc: Fabiano Rosas <farosas@suse.de> (maintainer:qtest, gitlab:@farosas)
Cc: Laurent Vivier <lvivier@redhat.com> (maintainer:qtest, gitlab:@lvivier)
Cc: Paolo Bonzini <pbonzini@redhat.com> (reviewer:qtest, gitlab:@bonzini)
Cc: qemu-arm@nongnu.org (open list:ASPEED BMCs)
Cc: qemu-devel@nongnu.org (open list:All patches CC here)

Suggested-by: Emmanuel Blot <eblot@meta.com>
AI-used-for: code, tests
Signed-off-by: Alexander Hansen <alexander.hansen@9elements.com>
---
 hw/i2c/i2c_mux_pca954x.c   | 46 ++++++++++++++++++++++++--------------
 tests/qtest/pca9545-test.c | 11 +++++++++
 2 files changed, 40 insertions(+), 17 deletions(-)

diff --git a/hw/i2c/i2c_mux_pca954x.c b/hw/i2c/i2c_mux_pca954x.c
index 597e57d99a..bc50b7be0e 100644
--- a/hw/i2c/i2c_mux_pca954x.c
+++ b/hw/i2c/i2c_mux_pca954x.c
@@ -64,12 +64,15 @@ typedef struct Pca954xState {
  * struct Pca954xClass - The pca954x class object.
  * @nchans: The number of i2c channels this device has.
  * @has_irq: Whether the part implements interrupt logic.
+ * @parent_event: Hook for our parent event handler.
  */
 typedef struct Pca954xClass {
     SMBusDeviceClass parent;
 
     uint8_t nchans;
     bool has_irq;
+
+    int (*parent_event)(I2CSlave *s, enum i2c_event event);
 } Pca954xClass;
 
 #define TYPE_PCA954X "pca954x"
@@ -123,11 +126,7 @@ static void pca954x_enable_channel(Pca954xState *s, uint8_t enable_mask)
      * enable it, otherwise disable, hide it.
      */
     for (i = 0; i < mc->nchans; i++) {
-        if (enable_mask & (1 << i)) {
-            s->enabled[i] = true;
-        } else {
-            s->enabled[i] = false;
-        }
+        s->enabled[i] = enable_mask & (1 << i);
     }
 }
 
@@ -136,7 +135,6 @@ static void pca954x_write(Pca954xState *s, uint8_t data)
     Pca954xClass *c = PCA954X_GET_CLASS(s);
 
     s->control = c->has_irq ? data & ((1 << c->nchans) - 1) : data;
-    pca954x_enable_channel(s, s->control);
 
     trace_pca954x_write_bytes(data);
 }
@@ -150,17 +148,7 @@ static int pca954x_write_data(SMBusDevice *d, uint8_t *buf, uint8_t len)
         return -1;
     }
 
-    /*
-     * len should be 1, because they write one byte to enable/disable channels.
-     */
-    if (len > 1) {
-        qemu_log_mask(LOG_GUEST_ERROR,
-            "%s: extra data after channel selection mask\n",
-            __func__);
-        return -1;
-    }
-
-    pca954x_write(s, buf[0]);
+    pca954x_write(s, buf[len - 1]);
     return 0;
 }
 
@@ -199,6 +187,23 @@ static void pca954x_irq_handler(void *opaque, int n, int level)
     qemu_set_irq(s->int_out, s->int_status == 0);
 }
 
+static int pca954x_event(I2CSlave *s, enum i2c_event event)
+{
+    Pca954xState *state = PCA954X(s);
+    Pca954xClass *mc = PCA954X_GET_CLASS(state);
+
+    int res = mc->parent_event(s, event);
+
+    /*
+     * When a channel is selected, it will become active after
+     * a STOP condition has been placed on the I2C-bus.
+     */
+    if (event == I2C_FINISH) {
+        pca954x_enable_channel(state, state->control);
+    }
+    return res;
+}
+
 static void pca954x_enter_reset(Object *obj, ResetType type)
 {
     Pca954xState *s = PCA954X(obj);
@@ -206,6 +211,8 @@ static void pca954x_enter_reset(Object *obj, ResetType type)
     pca954x_write(s, 0);
     s->int_status = 0;
     qemu_set_irq(s->int_out, 1); /* INT released */
+
+    pca954x_enable_channel(s, s->control);
 }
 
 I2CBus *pca954x_i2c_get_bus(I2CSlave *mux, uint8_t channel)
@@ -303,8 +310,13 @@ static void pca954x_class_init(ObjectClass *klass, const void *data)
     ResettableClass *rc = RESETTABLE_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
     SMBusDeviceClass *k = SMBUS_DEVICE_CLASS(klass);
+    Pca954xClass *s = PCA954X_CLASS(klass);
+
+    /* hook our parent event handler */
+    s->parent_event = sc->event;
 
     sc->match_and_add = pca954x_match;
+    sc->event = pca954x_event;
 
     rc->phases.enter = pca954x_enter_reset;
 
diff --git a/tests/qtest/pca9545-test.c b/tests/qtest/pca9545-test.c
index 91f56db92f..c970c384fe 100644
--- a/tests/qtest/pca9545-test.c
+++ b/tests/qtest/pca9545-test.c
@@ -55,6 +55,16 @@ static void test_channel_select(void *obj, void *data, QGuestAllocator *alloc)
     g_assert_cmphex(pca9545_get(dev), ==, 0x00);
 }
 
+static void test_last_byte_wins(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *dev = (QI2CDevice *)obj;
+
+    uint8_t buf[] = { 0x04, 0x05, 0x07 };
+
+    qi2c_send(dev, buf, sizeof(buf));
+    g_assert_cmphex(pca9545_get(dev), ==, 0x07);
+}
+
 /*
  * The interrupt status is reported in the upper nibble (INT3..INT0) and is
  * latched regardless of which channels are selected (PCA9545A Table 5).
@@ -110,6 +120,7 @@ static void pca9545_register_nodes(void)
     qos_node_consumes("pca9545", "i2c-bus", &opts);
 
     qos_add_test("channel-select", "pca9545", test_channel_select, NULL);
+    qos_add_test("last-byte-wins", "pca9545", test_last_byte_wins, NULL);
     qos_add_test("interrupt-status", "pca9545", test_interrupt_status, NULL);
     qos_add_test("interrupt-output", "pca9545", test_interrupt_output, NULL);
 }
-- 
2.56.1


