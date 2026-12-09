Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEC4606A325
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+vgrkI0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO5q-0005Ib-EC; Wed, 09 Dec 2026 15:16:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5e-0005ER-Hh
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:39 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5a-0001eq-J8
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:37 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f01f296937so12378965ad.3
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847393; x=1797452193; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
 b=u+vgrkI09k54bmqrkw90rb3ODZ+/82tUb2yysNGrBgXpRqG6l8QdfjcDBIBmSdgCjx
 RmCgMaXYFTJpVT37i9qo6qI7weat/LLtsIf1m6L5LBNearKYDSsmgq0Ml5HoxDytetWz
 C3QTFno9meiNVyfuRQfPFbA6oQERWYvDGH2b5OpaPReHchXdkssxWgJLVtYIZ5Iwk/YR
 Kl3Zl0nXhLmy+vlvHs7InSX48jlxbxLCGhObxY23yZQ0otm4UTQRbk4/JelqrhsPwAME
 cCHnJLBt+qHBwdDQ2a2oeHTlsHZjHxXuaKW4FUPvUM+OvQEJvm4Z4x0NbArZLCJ7J0+P
 pvwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847393; x=1797452193;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
 b=K8HKBZZxKqlw6nHju3Te/6/ZOSqGgeDuMCYcjvCv2i+ROz2jRpmniUxV1pijTOIS93
 dAL3NGiHY0lCjCoroXHhdcFxkt4bYvP0S3tHuI0moNqIaknI3tpdnb87wbfkdT9V11lS
 r8DQdwkRDCzOUbq7Mofh/e8tKJfAPFwJ+YMZ+cuHuOQ7KA6bqfbf5PzLGXpGskmITgwy
 IXwUB3FpZFd+RwIqKkf47x1HeFsTgxnqaIt9RjxF4ywhW5ImBIr9FvdUpDl2C7yRP1OC
 KFNcSW75PTN4iZYCAOTgkQrN9Cty8Hb34GIlIkDtyOfMyxhUvd7pK372R3beTs7OBoQs
 lF6w==
X-Forwarded-Encrypted: i=1;
 AL+hErGkO0Q8pegMrnozyzONvFQCdkW8u/BIa01qTcHDb30+UtfnvAdCv4yMg9rMPpDkRzxxjzxV+5RKkA==@nongnu.org
X-Gm-Message-State: AB4q+uG7RutLrtscpRy/A1zQqASJJx48oTkjv7d40YZe6ch3uq98V+J+
 uIeD9uuJ2tF7AxgjabNcRcorAm/qvXvWvXx4ctgMSOk4X9E0TsMWsU3GjtO0JK5tKPY=
X-Gm-Gg: AZFdTZf1wfmtN4aoZ1zP7ZbLzMHCEmm8/YzIzLc0LFu6Ya8x8l1wzL3yk1AqO/R4R8A
 I5NxvWeKPfZQGsxFp8mqR9wDVWg2sKTrKFVBFtfH0aL1oNSJxxbv91OVtyS0xDJjQk/wmvuWnOJ
 jsOzcsXqnMfYiALSmIZtFlk8k5pKjYjK2f+lZUpOUAuogdyVwymmhGhHxUUSZtdghQlKlAip7/1
 i7p3Pc95HOrICddhLi7Iu+GF2df/7MXBtK3XZHMLn/3qxC3KXBtPtyuqlQlHiILGo80TafZyJn2
 JmUbqsf3M/v3WbcfS44qtC5Mq8pelCe6s/AV/INL+TX5aR5ZRd2kN5Qc0WCiFj17BXXz1DEAyht
 8whmzrVzki3H09Il5hlbmE3781129OBXnZd0DyeLNG6PRy8XYkj+4D9hCoj1rkTEvF6djT94ykF
 2m8G0FZ7Si7DrEORhsohfwQvLUwSi3BhWE0dxQ+wAx5gzhsmf82Igj+Tak4Xsdnbrl+8V6Qk5np
 kf/kxFnMt3Fcw15pyZuxGC12IRDi/SY7DookHkhJpWLbiqD0WvgqX4jBMA4Hg3IAJTE/keRsuA7
 3VyvOrn1DLDROMtivRS4RXEqNQy+gg0YrbTpGtbHUQ0um5jDHJdytEArtVka4ubjaoBU4MZkd5T
 v
X-Received: by 2002:a17:903:1d1:b0:2ef:effd:4606 with SMTP id
 d9443c01a7336-2f42c34a4a7mr45311585ad.2.1796847392798; 
 Wed, 09 Dec 2026 12:16:32 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:32 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 02/24] target/arm: Add confidential guest support
Date: Wed,  9 Dec 2026 14:16:05 -0600
Message-ID: <20261209201627.358877-3-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x632.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Add a new RmeGuest object, inheriting from ConfidentialGuestSupport, to
support the Arm Realm Management Extension (RME). It is instantiated by
passing on the command-line:

  -M virt,confidential-guest-support=<id>
  -object rme-guest,id=<id>

This is only the skeleton. Support will be added in following patches.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 docs/system/confidential-guest-support.rst |  1 +
 qapi/qom.json                              |  1 +
 target/arm/kvm-rme.c                       | 42 ++++++++++++++++++++++
 target/arm/meson.build                     |  5 ++-
 4 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 target/arm/kvm-rme.c

diff --git a/docs/system/confidential-guest-support.rst b/docs/system/confidential-guest-support.rst
index 58732d658f95..2d0b5c1b2654 100644
--- a/docs/system/confidential-guest-support.rst
+++ b/docs/system/confidential-guest-support.rst
@@ -44,5 +44,6 @@ Currently supported confidential guest mechanisms are:
 * POWER Protected Execution Facility (PEF) (see :ref:`power-papr-protected-execution-facility-pef`)
 * s390x Protected Virtualization (PV) (see :doc:`s390x/protvirt`)
 * AWS Nitro Enclaves (see :doc:`nitro`)
+* Arm Realm Management Extension (RME)
 
 Other mechanisms may be supported in future.
diff --git a/qapi/qom.json b/qapi/qom.json
index 47fb6306a427..491fa2d98bbe 100644
--- a/qapi/qom.json
+++ b/qapi/qom.json
@@ -1304,6 +1304,7 @@
     { 'name': 'pr-manager-helper',
       'if': 'CONFIG_LINUX' },
     'qtest',
+    'rme-guest',
     'rng-builtin',
     'rng-egd',
     { 'name': 'rng-random',
diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
new file mode 100644
index 000000000000..42e1d1e7b859
--- /dev/null
+++ b/target/arm/kvm-rme.c
@@ -0,0 +1,42 @@
+/*
+ * QEMU Arm RME support
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright Linaro 2026
+ */
+
+#include "qemu/osdep.h"
+
+#include "hw/core/boards.h"
+#include "hw/core/cpu.h"
+#include "kvm_arm.h"
+#include "migration/blocker.h"
+#include "qapi/error.h"
+#include "qom/object_interfaces.h"
+#include "system/confidential-guest-support.h"
+#include "system/kvm.h"
+#include "system/runstate.h"
+
+#define TYPE_RME_GUEST "rme-guest"
+OBJECT_DECLARE_SIMPLE_TYPE(RmeGuest, RME_GUEST)
+
+struct RmeGuest {
+    ConfidentialGuestSupport parent_obj;
+};
+
+OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
+                                          CONFIDENTIAL_GUEST_SUPPORT,
+                                          { TYPE_USER_CREATABLE }, { })
+
+static void rme_guest_class_init(ObjectClass *oc, const void *data)
+{
+}
+
+static void rme_guest_init(Object *obj)
+{
+}
+
+static void rme_guest_finalize(Object *obj)
+{
+}
diff --git a/target/arm/meson.build b/target/arm/meson.build
index 0369f96b4cc6..9d322a7aad28 100644
--- a/target/arm/meson.build
+++ b/target/arm/meson.build
@@ -31,7 +31,10 @@ arm_common_user_system_ss.add(when: 'TARGET_AARCH64', if_true: files(
 arm_common_system_ss.add(files(
   'arm-qmp-cmds.c',
 ))
-arm_system_ss.add(when: 'CONFIG_KVM', if_true: files('hyp_gdbstub.c', 'kvm.c'))
+arm_system_ss.add(when: 'CONFIG_KVM', if_true: files(
+  'hyp_gdbstub.c',
+  'kvm.c',
+  'kvm-rme.c'))
 arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
 
 arm_user_ss.add(files('cpu.c'))
-- 
2.53.0


