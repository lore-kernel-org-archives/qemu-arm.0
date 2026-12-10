Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA70606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IJlyH5EU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbdYA-0000gp-Jy; Thu, 10 Dec 2026 07:47:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX3-0000Tq-RV
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:01 -0500
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX0-0000VM-1C
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:45:57 -0500
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6bab10842f8so1548738a12.0
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 04:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906752; x=1797511552; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E2I2M2OTULg9h1Ny9YLEbyvnogSRZvNjlyd+9kl/lEw=;
 b=IJlyH5EUV5XqbtVBu8EQzApcOhAu2JnZv4Yjdgz/hl97m+9hoZF404uNJZYfiz5Hei
 VZQOiRapuqG6tQTE3Ab4fU41IE8p8D/lyk6i3dpv9CsIXifYr/WWCHOmqHXHCU/48pi+
 LqJL6qBkaAxasYEw7njgVsrobO7fzcRDGSACZSVKBiRrhPR6RuHwGqCJ7O7uNv+RTtFB
 A1CXGwIEPx9OLxmPx2Ms1klBzZZaUKMrCyXI29Nper6sVsFRFEp/FxxYyaJFKRYMyA6H
 B2Iwl/OwUGBMvBwmJ2eYlBKATsAOYTqRQLzCQp+6Uuh5GBFiXJCYVcTdPufZdwex/Oz0
 YAAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906752; x=1797511552;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E2I2M2OTULg9h1Ny9YLEbyvnogSRZvNjlyd+9kl/lEw=;
 b=zhUDHBKO2eLnTmtirP5RX4ECzK5TXtP4LQzvxsX+q8E1PiudBChcLHvAAAu5mM884L
 WrT1yXgEhA/a6OW/k7h85vBs9E7WbUtRllCRTuK8CGhLpsFoolnlIuZ+xTnXL74Rv2Um
 TC0drudANQpwUJWHcFAjj1ng7mt3TZYzNfJ3Mu5Av910xDxSqFsWkNsYl605iPVbQ5si
 NQ3THXXOIY59CC3K1SqajlCQ6Ri++k2Hjv7PrrSDNsPN9bOeD2I2ubCyWvsPKPYK55yB
 9w0gLeED9I2gXYcviLkm9L4j/u5J3cNtC9AovWcqhw9cTFnG4Mw4WOP915TCheI5Nl/R
 EN3g==
X-Gm-Message-State: AB4q+uEJZG1FUrwvnpN4FrVtFc/UJv3OZiY6RSdcfdctsRnCrH2Y9uXj
 aWwLFyc32PfE0q6qEmMrLstielb8PGCvTGfH9Y/4ura3CEuZOZ8RtNTDrXATKSmCwmaon4zLJG6
 JTCit6vc=
X-Gm-Gg: AZFdTZdNpO/f2wjGMAmHWMP4JDaQQIDoCy/KN/HO0YYgqz7pAvIMCcvMSWegPjnDYaM
 /sKa/YFX8FnraYDXAClA/TRzI9GfznhZjvsAQJncohvDOy4RfuEuxRf/VJ6PrzWkD0CXM5+Q2p2
 YrXxjoffwZjk1dHbfeH8DCTc0owFb60jp/NdDcp03fgm6e8u03jm2QuyMhc4U69DGCS47FKhJ24
 ymtpk025RRee91iW26e8AzUlQr73a2099pJopsfrLQpxQlyW4VyQStrrjBRGad6tW4iCnj5Iq+W
 rIbEdFjzGh2l6yoZVZOayNR1PfYOJ4sE27HWCkG9PP0zIe3oYLPc7DeXJxZu59r2eGd2JfFZ4QX
 aXRjpfA+7WoBn4Ixk5ANFSMMN2/Ko8/J8rDbB6e8R3gxTqGTJ1wxbVdnrvZAhUynDt4nPxFsHHC
 we4u73OmFr4t+bADTQ48vY+ERYUMlWnmfoj2jvu5GjlFWthpunWrBMqzFR3/h98EXHtjP8/LeUV
 MhW1niDD+zFAsikuQgqpD9hQW5F2AienqXIKhonX33NN5HikS30/jGlDC25op292qhOSe8+5MoJ
 mX6Il5OecXYBd94Ko9We6pjbK5bkFfMkOmlNPa7QZufegaUTSTYv3hDlMyTUXCzyPLPkOMD6Ovy
 +4x6iy16E4JEj4g25MA+b58R2xBHtM+QpAfrR4hV5X+CxuCe/WOSyLxgp59YtX+3YXg==
X-Received: by 2002:a05:6402:42d5:b0:6bb:3e87:10ab with SMTP id
 4fb4d7f45d1cf-6bfd461e6dbmr1531539a12.4.1796906752123; 
 Thu, 10 Dec 2026 04:45:52 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:50 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 02/10] target-arm: tcg: add PAC key MSR handling
Date: Thu, 10 Dec 2026 13:45:37 +0100
Message-ID: <20261210124545.79727-3-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52c.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/cpu.h          |   9 +++-
 target/arm/tcg/m_helper.c | 111 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 119 insertions(+), 1 deletion(-)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f501..439b5f52f9 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -143,7 +143,6 @@ typedef struct ARMGenericTimer {
     uint64_t ctl; /* Timer Control register */
 } ARMGenericTimer;
 
-/* In AArch32 mode, PAC keys do not exist at all.  */
 typedef struct ARMPACKey {
     uint64_t lo, hi;
 } ARMPACKey;
@@ -723,6 +722,14 @@ typedef struct CPUArchState {
         ARMPACKey apga;
     } keys;
 
+    /* M-profile has 4 PAC keys, for the security and privilege combinations */
+    struct {
+        ARMPACKey secure_priv;
+        ARMPACKey priv;
+        ARMPACKey secure_usr;
+        ARMPACKey usr;
+    } keys_mprofile;
+
     uint64_t scxtnum_el[4];
 
     struct {
diff --git a/target/arm/tcg/m_helper.c b/target/arm/tcg/m_helper.c
index 65dcf97ade..523640064a 100644
--- a/target/arm/tcg/m_helper.c
+++ b/target/arm/tcg/m_helper.c
@@ -2700,6 +2700,51 @@ void HELPER(v7m_msr)(CPUARMState *env, uint32_t maskreg, uint32_t val)
             }
             return;
         }
+        case 0xA0:
+            /* PAC_KEY_P_0_NS */
+            if (!env->v7m.secure) {
+                return;
+            }
+            env->keys_mprofile.priv.hi = (uint64_t)val << 32;
+        case 0xA1:
+            if (!env->v7m.secure) {
+                return;
+            }
+            env->keys_mprofile.priv.hi =
+                (env->keys_mprofile.priv.hi & 0xffffffff) | val;
+        case 0xA2:
+            if (!env->v7m.secure) {
+                return;
+            }
+            env->keys_mprofile.priv.lo = (uint64_t)val << 32;
+        case 0xA3:
+            if (!env->v7m.secure) {
+                return;
+            }
+            env->keys_mprofile.priv.lo =
+                (env->keys_mprofile.priv.lo & 0xffffffff) | val;
+        case 0xA4:
+            if (!env->v7m.secure) {
+                return;
+            }
+            env->keys_mprofile.usr.hi = (uint64_t)val << 32;
+        case 0xA5:
+            if (!env->v7m.secure) {
+                return;
+            }
+            env->keys_mprofile.usr.hi =
+                (env->keys_mprofile.usr.hi & 0xffffffff) | val;
+        case 0xA6:
+            if (!env->v7m.secure) {
+                return;
+            }
+            env->keys_mprofile.usr.lo = (uint64_t)val << 32;
+        case 0xA7:
+            if (!env->v7m.secure) {
+                return;
+            }
+            env->keys_mprofile.usr.lo =
+                (env->keys_mprofile.usr.lo & 0xffffffff) | val;
         default:
             break;
         }
@@ -2797,6 +2842,72 @@ void HELPER(v7m_msr)(CPUARMState *env, uint32_t maskreg, uint32_t val)
             }
         }
         break;
+    case 0x20:
+        /* PAC_KEY_P_0 */
+        if (env->v7m.secure) {
+            env->keys_mprofile.secure_priv.hi = (uint64_t)val << 32;
+        } else {
+            env->keys_mprofile.priv.hi = (uint64_t)val << 32;
+        }
+        break;
+    case 0x21:
+        if (env->v7m.secure) {
+            env->keys_mprofile.secure_priv.hi =
+                (env->keys_mprofile.secure_priv.hi & 0xffffffff) | val;
+        } else {
+            env->keys_mprofile.priv.hi =
+                (env->keys_mprofile.priv.hi & 0xffffffff) | val;
+        }
+        break;
+    case 0x22:
+        if (env->v7m.secure) {
+            env->keys_mprofile.secure_priv.lo = (uint64_t)val << 32;
+        } else {
+            env->keys_mprofile.priv.lo = (uint64_t)val << 32;
+        }
+        break;
+    case 0x23:
+        if (env->v7m.secure) {
+            env->keys_mprofile.secure_priv.lo =
+                (env->keys_mprofile.secure_priv.lo & 0xffffffff) | val;
+        } else {
+            env->keys_mprofile.priv.lo =
+                (env->keys_mprofile.priv.lo & 0xffffffff) | val;
+        }
+        break;
+    case 0x24:
+        if (env->v7m.secure) {
+            env->keys_mprofile.secure_usr.hi = (uint64_t)val << 32;
+        } else {
+            env->keys_mprofile.usr.hi = (uint64_t)val << 32;
+        }
+        break;
+    case 0x25:
+        if (env->v7m.secure) {
+            env->keys_mprofile.secure_usr.hi =
+                (env->keys_mprofile.secure_usr.hi & 0xffffffff) | val;
+        } else {
+            env->keys_mprofile.usr.hi =
+                (env->keys_mprofile.usr.hi & 0xffffffff) | val;
+        }
+        break;
+    case 0x26:
+        if (env->v7m.secure) {
+            env->keys_mprofile.secure_usr.lo = (uint64_t)val << 32;
+        } else {
+            env->keys_mprofile.usr.lo = (uint64_t)val << 32;
+        }
+        break;
+    case 0x27:
+        if (env->v7m.secure) {
+            env->keys_mprofile.secure_usr.lo =
+                (env->keys_mprofile.secure_usr.lo & 0xffffffff) | val;
+        } else {
+            env->keys_mprofile.usr.lo =
+                (env->keys_mprofile.usr.lo & 0xffffffff) | val;
+        }
+        break;
+
     default:
     bad_reg:
         qemu_log_mask(LOG_GUEST_ERROR, "Attempt to write unknown special"
-- 
2.54.0 (Apple Git-157)


