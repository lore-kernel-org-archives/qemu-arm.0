Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749F5606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 02:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQtOmjE5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYZfq-0006SM-PS; Tue, 01 Dec 2026 21:02:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYZfo-0006Ri-Ot
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 21:02:20 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYZfn-0002bd-2f
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 21:02:20 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so7478741b3a.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 18:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796176937; x=1796781737; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=37J98d7EY85CE0owecSMXO9NYtWC4GnEDFYJtjWbMKE=;
 b=uQtOmjE5hpemFsJVJCswA1qw2FiABtgxSe1zj8/j93wCPMrvfdpxJooqX/p6tUIDDj
 UVXCUkhHL3rnF0PvdtcK1CymSPvjE5rI/WiXt+l924l7/sYT/GiF+fBAIWFY5PLr+jNW
 K+FwM3YgTlyCoeWZGoJrr1fpfsPgVQjzfft5EQrF7hFrvq3lDzReiJfW429B+zxRfmOr
 BXlrjFdnwMv3wxRDcvpBJQ0df5M3BhdphhSygPTvKviCvYusXwrSwr54bLRzLWRQZjOS
 wuk+ckq4vpCFNN5NJz4kQyX1oIGL1AxEuyGjPBoXWh/NFEab2WYIPYwE+F9AX3zDNWaK
 d5YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796176937; x=1796781737;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=37J98d7EY85CE0owecSMXO9NYtWC4GnEDFYJtjWbMKE=;
 b=rJRE1i5ehc6N1s7HA1uiyGWNXqmks0CFthDPudDiw+/2u/KIbr5nA11+XmIHo5pUJt
 7cmsoF7yyp7/v9WcWuT+Ar68ge5020zXo++hE7i9UV+nntelUnOduRW02S1EV8zjg/xc
 tcelmSytAESibYR128Dg5PbrMqtiZIFlkJBhRn/QdTfei7+dgvtEgZy0j2tNel874f78
 A4cB/YnVi5D6pDdIrQeA2foHeLTc3QV6v50M+be57dw6j4g0j7a7wucQ10V2flvGK2Ut
 peGttCsbnXLDYcOGBU9lB0Wd5BHjQgCDpTQW/aJ8YlYXqsVphkhc5XSee7z48cB2Yzg9
 tQtA==
X-Forwarded-Encrypted: i=1;
 AL+hErGTPOhY5LU6+7Q9IMilnyvIIRXHihIN7KGcwPzESSuKaJ4OtlYA+zpZD4L5gva7ydJtLHsk1APa+w==@nongnu.org
X-Gm-Message-State: APuU4Z921fj1ShbyWCer+SdLRyett73yhZxPg6kXx7giv4l7tBNICvIg
 Aywf+63tyxJyyGO0vPe07jp0WTRCIxn8W4Y5gOAh7dKhueE/Sqk1LifsdvfoVTrO
X-Gm-Gg: AZFdTZd3EPxYkm2ZCXlr5uqp37vTKOPkdNZvANoQZEgF6bsb2NUAwegb/P+GmD79P3L
 +mx7H9u4WJK6U4XOT682l+9iQv5hDGiA47l16ORwiv3auce6SETGtsh3XVBisTsYgRNmYseHv8b
 WtkphhQ/A0HzH1tNLnZD54EbcNEzrzodSPn86I5FwpqZWyCz0lGqE3kDM+OVdJ1M65hR8IqcH0P
 4MDv1a/1Snfvvfvb1PvEtVqMBbhjyfpU5f99uZMAOQrExmaZvcIwQ6McX/BVtYKB78l/yfANAMz
 Ofbq02uwnxKkv1oNivuj047jGb91KD1gVMcBLWIenfTfAqpjru+5LYuFM1mCtg+J6qR8ngx9Vmv
 UAryMEu8OP0uMtOz8LBoUdqkjhBLDDl4Kq4uGX87JuRNKEm2mFQAVo8hSEy3l+jasnnCtEhkjd0
 nopig4z062ofMkTG29gf1YN5Q+56FBj68qrTmeFVgkv0ld02ZCJutO8e95sWkzi6Mf2GVgcPRry
 HuGO/U+w5lJEy+iClxiIAFv42CDQZV5b2IjxuiHI5PZWvuhOUnyeFTAiiw0AKew0dAmWaELrvgN
 WfGb4CLTtd2tm0f4C2XSXp4BTaHmQKCz6Pe7KqpbZ4HX1qK08K/PE9cHixyyYZXHiA0hRNC5w6a
 Zk5sNr7sq4D0mFEkXKCIJ54kTAh0KInM=
X-Received: by 2002:a05:6a00:2d84:b0:8a9:b07c:7709 with SMTP id
 d2e1a72fcca58-8c87d0232e6mr24932116b3a.19.1796176937468; 
 Tue, 01 Dec 2026 18:02:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm20916719b3a.27.2026.12.01.18.02.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 18:02:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 02:01:56 +0000
Subject: [PATCH v2] hw/arm/virt: Use g_assert_not_reached() in
 virt_get_caches()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-virt-assert-not-reached-v2-1-d58f4b4ce276@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0Jm7Rha5CeuvIdhMZYBxgg1bW00h
 Ltb8AAuX/K97y3g2Ql7OGcLOI7ixc4J9CEDM9I8MEqXGHSuK6WKHKO4gOSTFnC2AR2TGbnD5mQ
 qKlRZkykh2U/Hvbz352v7Y/+63dmE7W5bjOKDdZ89HdW2+1+JChVS36g+r5uyIH0ZJpLH0dgJ2
 nVdvxEdwp7QAAAA
X-Change-ID: 20261130-virt-assert-not-reached-84c6a3157ac5
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Jonathan Cameron <jic23@kernel.org>, Bin Meng <bin.meng@processmission.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace error_setg(&error_abort, ...) on an unreachable branch with
g_assert_not_reached(), as documented in include/qapi/error.h.

In virt_get_caches(), clidr is never populated from a host CPU by any
accelerator (and is explicitly forced to 0 under KVM). All non-zero
CLIDR values come from static TCG CPU model definitions in target/arm/,
which only encode valid CTYPE values 0-4, making the fallback branch for
reserved encodings 5-7 unreachable.

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v2;
- Explain in the commit message why CTYPE values 5-7 cannot occur in
  virt_get_caches() (Jonathan Cameron).
- Link to v1: https://lore.kernel.org/qemu-devel/20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com
---
 hw/arm/virt.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e..278882e 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -383,8 +383,7 @@ unsigned int virt_get_caches(const VirtMachineState *vms, CPUCoreCaches *caches)
             set_cpu_cache(&caches[num_cache++], INSTRUCTION_CACHE, cache_level,
                           true);
         } else {
-            error_setg(&error_abort, "Unrecognized cache type");
-            return 0;
+            g_assert_not_reached();
         }
     }
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-virt-assert-not-reached-84c6a3157ac5

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


