Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8EF606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HAJY69qR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO6k-0005vS-26; Wed, 09 Dec 2026 15:17:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO67-0005QS-T9
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:17:09 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO64-0001n1-7N
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:17:07 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f1d18fbb98so10013355ad.3
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847422; x=1797452222; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
 b=HAJY69qRT5KREJWG7d4GEYrIXoL9M3qIk1AKrJ2tp5M4NRraY2PJe57BWIE+CEkA6a
 cgTVZI3CkB6XoOiT98G42GybwELWiX3xVInto00xCL1dzeF4nqpHUSqoBM4lquzkTtwr
 BysdLuP26pcKWEC2FTMvXSg5wq0dWa0+SYskrmLUJ8Ut2o/2TCJIRXeKQ++vQNKr3xlC
 xGQMtcEaA8nW1qtpVEgYdtQtAcySSsECiZu5Pz8BZ7GG9rW7z7JeydcPTj5KTn+VfO6a
 8t+oC9Pn8zggiGfjqOfgr24IGDz9kdx3Q5SRr2FM07okgTgf5PZc05nYvT+5oZkvzTXX
 5E7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847422; x=1797452222;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
 b=BNNLH8OHc3tY9u8CtJa6z6f0NqTYK2GINWxvFwQ0pFIUUr8pRdZF7LtN+5VvOf7N2j
 KsGm65ZXUZ7zezJY7YwpIlF5NcQ5PGQ4GRkFj78vLZ5A9sVkPA2PB7Z5PLagGFvii1xM
 DTIgojGzUlIBWKYyTjAoDDgrDPydlwumUneTW/ruIvtJZSV1GaF4qeOg3YMnMjBT+ceZ
 +twPehUnY/FtMUzY+gPmVlNkY5Msi3TkcKmQ4OfjNFkck3u74wvOq+JiYaPoPWS/ZiiY
 qpLHloVaeyRRBxEV3y+c1PmE484q7CF415tOJW6P7/vN57kMf4BxVjrAAzbT8fy/K6aH
 9MOA==
X-Forwarded-Encrypted: i=1;
 AL+hErEFY+h9eGbDrOfKMk/I/DLZcnEfIZR0Qepu2gPdkB33wWQoQs4Y2Y7uzGJ47oFECDEYsC7a65Seng==@nongnu.org
X-Gm-Message-State: AB4q+uEaQ+3Q2l7p5WQ12bcuL//eJ5Eczw2ICV0q9ETbM5RuFE5eRsOd
 nx5mlrvTSVl5BWsCziABncSMuZ5Br64qKbO1SQh0N3LsT6+c0Hx9b8cn9Ij1v2cymVA=
X-Gm-Gg: AZFdTZd4j4g+amwAWQwbgXfwvLEDNHAe0IoZGQADWdF887uUyN51z0bSeOxkWS7HDB4
 1fAg7Gl3LQfLXjGUa2klOoTrJ9zVmK8kbJM+XRB1B1Cq19OQo2/JJBASPtXiWYt4NfZF30iCto7
 Y9t1IFXtfyyO2+ChCx+/f5TYBTU09idyrQr5FS13SzzQFhzRDfBD7Da811e59Ve56F3Z/whxhhR
 q6VrCCKwxcpjAOTC+mTgWTb2H0xOstlP3JL1umZDEh6crb95iVSF+G27i1ERGQyvRfstu45avDr
 qNvWgeTrKBUDgsK0RC7uckfw7U6FwO7p5bjJW+NUA2vFe/gTeJR1qztmtXrsuihHl5hU2NR2EZH
 sL5DMn+9/5G/uDUfZ80VhY4sfVZPL17SehPWK9QY0l8AU7Jn969My5H5UkwHa0J9EA0IA1Y5lFI
 MJPQoBsDXNdfJDJ0ZDMk7p5JLGRI6bafzwnWu+rjXIyMDB0dQYjSW5sE9I6zT//EPl/IWVFcxOF
 /hnkEOw6oh2fTQGFhnZScvROX9h2LLHy0gJuDsLFoEI1u5b9TceYMwd+VY7mJ5wbSh0joQRCWCX
 eWcqGTFfSA0+th3w/ctykSBK/ZMoUHVW6DwbXs9VpKz2qxUK12Ngybw=
X-Received: by 2002:a17:902:d481:b0:2ee:1fab:158f with SMTP id
 d9443c01a7336-2f42c42ac08mr40197345ad.43.1796847421765; 
 Wed, 09 Dec 2026 12:17:01 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.17.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:17:01 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 22/24] docs/interop/firmware.json: Add arm-rme firmware
 feature
Date: Wed,  9 Dec 2026 14:16:25 -0600
Message-ID: <20261209201627.358877-23-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62b.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Some distributions provide packages continaing firmware to be run under
QEMU, such as "qemu-efi-aarch64" or "edk2-aarch64". Those packages also
contain descriptors in /usr/share/qemu/firmware/*.json listing the
firmware features, so that environments like libvirt can figure out
which firmware they can load.

Define an optional feature for arm64 firmware to indicate that a
firmware supports running in a Realm. Firmware implementations need
extra support for running in a Realm, in particular to distinguish
shared from private guest memory.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Acked-by: Markus Armbruster <armbru@redhat.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 docs/interop/firmware.json | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/docs/interop/firmware.json b/docs/interop/firmware.json
index c8bf0ef1a1bf..a5e36de8db6c 100644
--- a/docs/interop/firmware.json
+++ b/docs/interop/firmware.json
@@ -156,6 +156,9 @@
 #     options related to this feature are documented in
 #     "docs/system/i386/amd-memory-encryption.rst".
 #
+# @arm-rme: The firmware supports running in a Realm, under the Arm Realm
+#     Management Extension (RME).
+#
 # @intel-tdx: The firmware supports running under Intel Trust Domain
 #     Extensions (TDX).
 #
@@ -224,7 +227,7 @@
 { 'enum' : 'FirmwareFeature',
   'data' : [ 'acpi-s3', 'acpi-s4',
              'amd-sev', 'amd-sev-es', 'amd-sev-snp',
-             'intel-tdx',
+             'arm-rme', 'intel-tdx',
              'enrolled-keys', 'requires-smm',
              'secure-boot', 'host-uefi-vars',
              'verbose-dynamic', 'verbose-static' ] }
-- 
2.53.0


