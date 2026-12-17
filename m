Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F512606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iQRTZL95
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKLK-0002zp-Gw; Thu, 17 Dec 2026 17:52:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB7-0001ui-Tq
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:31 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB4-0002me-Q4
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:21 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so868556b3a.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543494; x=1798148294; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
 b=iQRTZL95S3ckQkTKI6G6TLgz1BSvIcqF7sLzHwVQIhJdgitqXjsgSGiVdiJmKBNfbt
 yC9U06jyMETDvj7E+xRfCC6t3sfdgSYjKlTqjMM47/Ls2/8l+9zL80qKMOL47Q+94BL7
 wJ7YjK9ZK1ULIHpiN1FKb+Eh4fj3+q6gLHjFdONY9c4NINuRvU8HyY46BycExAb87kHN
 k7YJ0/p2sRJ2r5BkxgpVDNGXoiWA9IRH5IktKuHwCCzTDQXitY6/PuDTKi2kJf9cE2mS
 VTPbJi327fCHSR+0QpXQ7syDvE5Cqp2IQkt67xdjcTwfsfk2iISdf7yuQ0cw+StNzD8i
 yhAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543494; x=1798148294;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
 b=vArt3Fa2isP+/loUb6II3L9Utl1KsQvaxAwsWzr4wfNQBvK4cW9+yVUVCRTwNmdf2J
 J2HCMAOaCENHf4i/b0XOxD5A+2P8UGsBDY2KaL0GvU5/wFG3rzoKThZIcqpFwjsts3vX
 B0Waz7YIwoQq48NyVQ7Vj04bHMnuF+Uaej+whMUlplRBjaxACT5oY9Y9JZ5xXUutz5gM
 OAyiOkLWkseF1s7akknfo3zGNm4NtRIX8GbviaUNJdMy5AYTNw2LG3owCd9EUJGg06vG
 E8DRAhq1518qJIN98U3fzfJ1y1BwSqHbTtF3yZMv7+3mOCXyaVkGK2wZiGo2jskEAogq
 WnXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHooz7xq/vPuUNfT1WkfNz0X43Cfk5fgMljvsG3yPfkVTlYneaAN2AJcKaQZOdTNVFDq+Vu7FHk5Q==@nongnu.org
X-Gm-Message-State: AB4q+uEUyyjO4ksImNYDkts4Ak5nsxVf46hgI/SBWsb9wK9gES0CdmH2
 OxHpLfRtvAaS5tx9pOXE1sor8Ijjmwj0Q67iBb5GUs4L5GKKXyq1FtKaScMlToyGLm0=
X-Gm-Gg: AZFdTZfP04fEtxcCx3Xmb/+7bUu8gaA0ef+Y0UAjm+Nnyf2cV7OSgCpr+aOgnHA4qY5
 Eafj42T+2IGgF3pEKG049QxGS6QK54Sf3OQzu+L1YJfzRsbo+qpjpvhw4QW3zuOjW1vYgDYAts6
 bXWLAFBulBz91cP01IxevwAA2sZZVQX5UKFU0v1So80dDOLoKIv9oakibq2borZUx80943TTz9y
 m5D6DA2PQ9Lluyi9nL2AXTLunY2TQwouBix6W0Rxrd3CVrrrmVg1ymoXpNTzTnXtD8qEajrDAHY
 J5CHUG61t/VYzH/Wr7QBR/MCnX79k9mYv5QNkrpbw04KHfLgp0+IOhoQjuknzK7U5O0UoW9VZti
 7lHc+ns9/NWb5D9ShBJ4Lf1boiX1KoDs/dx7z8GSfaNSD2E49TGnYPJzZmWREpWIO8ZfbRMIuYb
 eOa0KS8Ed8hnMsUE6hfQR0PfhRHqUue10JBEFX88fHPcQ8XibzqeEpmW1Vwv0iZFLl6l2T02KlE
 Usksll3DnzNcrr2kXvxmKJhS/7XqJn4hrGyc20wY7hwc5M+5UB93XpOLIpsGL7uOPoILs3TUCeW
 UZ/a8W7EY1LR39LzBTUVPmO01qm2FWC/vXXyAujBuM+1RgDXcCCTeGeuJ02BQroJqfP+qA7+PcL
 5
X-Received: by 2002:a17:90b:1c8e:b0:3b4:a90:7f2e with SMTP id
 98e67ed59e1d1-3b96fe68a96mr2662036a91.5.1797543494325; 
 Thu, 17 Dec 2026 13:38:14 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:13 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 09/24] target/arm/kvm-rme: Keep track of images loaded in
 Realm memory
Date: Thu, 17 Dec 2026 15:37:42 -0600
Message-ID: <20261217213757.2945959-10-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x42c.google.com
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Add a Rom notifier to keep track of binary blobs loaded in Realm memory.
That way we can deterministically calculate the Realm Initial Measurement (RIM).

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/core/loader.c         | 24 ++++++++++++++++++++++++
 include/hw/core/loader.h | 14 ++++++++++++++
 target/arm/kvm-rme.c     | 30 ++++++++++++++++++++++++++++++
 3 files changed, 68 insertions(+)

diff --git a/hw/core/loader.c b/hw/core/loader.c
index 5cbfba0a86d2..644d55c9e0ed 100644
--- a/hw/core/loader.c
+++ b/hw/core/loader.c
@@ -74,6 +74,8 @@
 #endif
 
 static int roms_loaded;
+static NotifierList rom_loader_notifier =
+    NOTIFIER_LIST_INITIALIZER(rom_loader_notifier);
 
 /* return the size or -1 if error */
 int64_t get_image_size(const char *filename, Error **errp)
@@ -1201,6 +1203,11 @@ MemoryRegion *rom_add_blob(const char *name, const void *blob, size_t len,
     return mr;
 }
 
+void rom_add_load_notifier(Notifier *notifier)
+{
+    notifier_list_add(&rom_loader_notifier, notifier);
+}
+
 /* This function is specific for elf program because we don't need to allocate
  * all the rom. We just allocate the first part and the rest is just zeros. This
  * is why romsize and datasize are different. Also, this function takes its own
@@ -1242,6 +1249,7 @@ ssize_t rom_add_option(const char *file, int32_t bootindex)
 static void rom_reset(void *unused)
 {
     Rom *rom;
+    RomLoaderNotifyData notify;
 
     QTAILQ_FOREACH(rom, &roms, next) {
         if (rom->fw_file) {
@@ -1290,6 +1298,22 @@ static void rom_reset(void *unused)
         address_space_flush_icache_range(rom->as, rom->addr, rom->datasize);
 
         trace_loader_write_rom(rom->name, rom->addr, rom->datasize, rom->isrom);
+
+        if (rom->addr == -1) {
+            /*
+             * These blobs (ACPI tables) are not loaded into guest RAM at reset.
+             * Instead the firmware will load them via fw_cfg and measure them
+             * itself.
+             */
+            continue;
+        }
+
+        notify = (RomLoaderNotifyData) {
+            .addr = rom->addr,
+            .len = rom->datasize,
+            .data = rom->data,
+        };
+        notifier_list_notify(&rom_loader_notifier, &notify);
     }
 }
 
diff --git a/include/hw/core/loader.h b/include/hw/core/loader.h
index d9431e8a8d12..e22f587627f5 100644
--- a/include/hw/core/loader.h
+++ b/include/hw/core/loader.h
@@ -342,6 +342,20 @@ void *rom_ptr_for_as(AddressSpace *as, hwaddr addr, size_t size);
 ssize_t rom_add_vga(const char *file);
 ssize_t rom_add_option(const char *file, int32_t bootindex);
 
+typedef struct RomLoaderNotifyData {
+    hwaddr  addr;   /* Address of the blob in guest memory */
+    size_t  len;    /* Length of the blob */
+    uint8_t *data;  /* Blob data */
+} RomLoaderNotifyData;
+
+/**
+ * rom_add_load_notifier - Add a notifier for loaded images
+ *
+ * Add a notifier that will be invoked with a RomLoaderNotifyData structure for
+ * each blob loaded into guest memory, after the blob is loaded.
+ */
+void rom_add_load_notifier(Notifier *notifier);
+
 /* This is the usual maximum in uboot, so if a uImage overflows this, it would
  * overflow on real hardware too. */
 #define UBOOT_MAX_DECOMPRESSED_BYTES (64 << 20)
diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
index b3edfa8e0a95..ca90bf5af890 100644
--- a/target/arm/kvm-rme.c
+++ b/target/arm/kvm-rme.c
@@ -10,6 +10,7 @@
 
 #include "hw/core/boards.h"
 #include "hw/core/cpu.h"
+#include "hw/core/loader.h"
 #include "kvm_arm.h"
 #include "migration/blocker.h"
 #include "qapi/error.h"
@@ -24,6 +25,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(RmeGuest, RME_GUEST)
 
 struct RmeGuest {
     ConfidentialGuestSupport parent_obj;
+    Notifier rom_load_notifier;
+    GSList *ram_regions;
 };
 
 OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
@@ -41,6 +44,30 @@ static void rme_vm_state_change(void *opaque, bool running, RunState state)
     kvm_mark_guest_state_protected();
 }
 
+static gint rme_compare_ram_regions(gconstpointer a, gconstpointer b)
+{
+    const RomLoaderNotifyData *ra = a;
+    const RomLoaderNotifyData *rb = b;
+
+    g_assert(ra->addr != rb->addr);
+    return ra->addr < rb->addr ? -1 : 1;
+}
+
+static void rme_rom_load_notify(Notifier *notifier, void *data)
+{
+    RomLoaderNotifyData *region = g_memdup2(data,
+                                            sizeof(struct RomLoaderNotifyData));
+
+    /*
+     * The Realm Initial Measurement (RIM) depends on the order in which we
+     * initialize and populate the RAM regions. To help a verifier
+     * independently calculate the RIM, sort regions by GPA.
+     */
+    rme_guest->ram_regions = g_slist_insert_sorted(rme_guest->ram_regions,
+                                                   region,
+                                                   rme_compare_ram_regions);
+}
+
 static int kvm_arm_rme_init(ConfidentialGuestSupport *cgs, Error **errp)
 {
     KVMState *s = KVM_STATE(current_accel());
@@ -58,6 +85,9 @@ static int kvm_arm_rme_init(ConfidentialGuestSupport *cgs, Error **errp)
     error_setg(&rme_mig_blocker, "RME: migration is not implemented");
     migrate_add_blocker(&rme_mig_blocker, &error_fatal);
 
+    rme_guest->rom_load_notifier.notify = rme_rom_load_notify;
+    rom_add_load_notifier(&rme_guest->rom_load_notifier);
+
     /*
      * The realm activation is done last, when the VM starts, after all images
      * have been loaded and all vcpus finalized.
-- 
2.53.0


