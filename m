Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C52606A6A7
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 11:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qE97JqeE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYMA5-0001gI-M3; Tue, 01 Dec 2026 06:36:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYMA3-0001fQ-9S
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 06:36:39 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYMA0-0007MR-Kk
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 06:36:39 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so56649075e9.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 03:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124995; x=1796729795; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YUK9a+PUjKNR/RE+U9t7hGt3C01xjIwwiWHdTsneGMg=;
 b=qE97JqeEUOmFb+7txUbYWmOadN95+Vy+bnWmsXiz2A1pwS7Mo/lIb5g/Th2OXg4Zuh
 ojSUFQl1FFDw7x62sCvsJ9Dek1xpttC3dLswp58AwQW32+kxkCn/8SpYBdqjzlIBH98R
 AvltVyVNnx5Hn6EJlKW4bmQKOI2sM+qOFTRmP9/6tRVkPsmJPxO2WjY5BVk6HdlN61iJ
 aCh1GMZxG46TnJ8VXrljwq4bL9lqQjgfa6rNfvEadK7Drzu9uIM1iHnsMcPaea2jwZVT
 s3jSAUGIPhEHxqwhzXqqO+SdmmsQcRB2lf6TBOWsX3nIJW0tJbAYTS4SO4XTGv0VJneQ
 0EjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124995; x=1796729795;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YUK9a+PUjKNR/RE+U9t7hGt3C01xjIwwiWHdTsneGMg=;
 b=IF0FBMHerIBEPzIOlxePqROx3WItEXgj2cso44aDdjRP/gnhiNdJi+rmeFovocFIKR
 fGrASUrmZ02as7jHY6OtML+C+XyKbWclyt6FX+R7P3XxN5rJtq8GQ1+SQTq70QNUUYlN
 vCSmIGTrjgSfsk3oy5OEIQ0HWMYpqfcA4aNrXcLKJDvJ2LBxvgHn4S7xdP8rlx5W2mcB
 /PTJMp173wZ/aIFqx2h4uTtYrM1etSibliF64p5+Hssc2XjQNH+/T2XBfT+jw6ai04QN
 7f977D9WXFRIpYoLfHkM27aXdGdEQJR43ADPnCH6O+Y0PN6R5vTspTLZKC2HvZuMoOO9
 b0Dw==
X-Gm-Message-State: APuU4Z/xX5b/Z+kipbCpITSpcaJg8+8Xx0khIram7lIzDrcW+88nDJwH
 J4rKNIphSojvpmEwooJVdJVY44cZKA2s3hmMHR6EyY045dqPtpsuofpYZB9sz35hhDXlE0Nfy56
 xTHag
X-Gm-Gg: AZFdTZcKXf/L3eIsaYXLBbvt3ydpGYfYywTo6vqZ/tS6NeDZVdfh5LvJhw+haGX/Kq/
 mseAV78tjcRBL8TveE5YHj9bJTp6hsxPmuWrBCNgtg9DYUd0n2WfRz6puwOIHfLdX1MVBdh5cs8
 Z9G8VzitWsfDEojohn8oWOttawGneTZm5U4C61uQ8+tGxI7hjWtwWR0i2Hc+wTAw6If143B4E/f
 GJqcO5/PXxEPmD0+vPg9AghNnzXw1SQF1VrYw7R9x9a1YuXnqrrrjXIcN4GAb5xTe35V+to6vDu
 FJn/eo5D6iW1D1nN1cXS7UnoD7GpQJdSzdT2I7UQlp98axPOjsZ6/0i1JIMrBqvIMrClvWy0P+h
 ivviwo3quv2l66OYxYPaPSDIZSJp8SHKEKqfn30g/cujMbyXxCosDf+zOtYWtrBtGw3GxtigAKS
 blVmPBn1l4pq89az8UICeoH3iJ4WXjkns1CWDEsqiWRBGcJBeUXCBN561j0joedAI4CGT/6aqOs
 j7XVSA0otbgi2b4h+glVUNjyhSCsI1tYlweRcNTb+O4BMEqqAF+rZApccjFL1mzNEtUvYPWzO9Z
 u9kAab00uVP490i3lIqwFCI5NqQyFlL5lL//vWCwnAtAg5GJ3Ld1LDkhRb2jhQlypRZKf+sxqd/
 ywcivh+F51eUXvGnyYEOOWS7QRs+ab+0dgwdHuBuFmhhXmQMnbAkPU9Y=
X-Received: by 2002:a05:600c:530e:b0:4b2:2ec5:8a2b with SMTP id
 5b1f17b1804b1-4bb887fe8f1mr708724005e9.10.1796124994841; 
 Tue, 01 Dec 2026 03:36:34 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c3csm67695290f8f.36.2026.12.01.03.36.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:36:34 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] hw/intc/arm_gicv5: Make lpi_cache hash value be L2 ISTE,
 not pointer to it
Date: Tue,  1 Dec 2026 11:36:33 +0000
Message-ID: <20261201113633.1083586-1-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x335.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GICv5 model uses a hashtable to cache the L2 ISTE words for
interrupts which are currently pending.  For this hashtable, the keys
are GINT_TO_POINTER of the interrupt ID, and the values are pointers
to allocated memory containing the L2 ISTE value.

Because the L2 ISTE value is only 32 bits, we can avoid the memory
allocations by having the values be GINT_TO_POINTER of the L2 ISTE.

If we ever wanted to use the architecturally permitted option to
store implementation-specific metadata in guest memory in an L2 ISTE
(which makes L2 ISTEs bigger than 32 bits) then we would need to
return to having hash values be pointers to allocated memory, but it
is unlikely that QEMU's implementation will ever need to do that.

Suggested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
This for-12.0 patch cleans something up that Philippe pointed
out during code review of a GICv5 bugfix patch.
---
 hw/intc/arm_gicv5.c | 67 ++++++++++++++++++++-------------------------
 1 file changed, 30 insertions(+), 37 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 59b8596bf0c..5a923eae6cf 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -390,7 +390,7 @@ typedef struct GetHPPIUserData {
 static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
 {
     uint64_t id = GPOINTER_TO_INT(key);
-    uint32_t l2_iste = *(uint32_t *)value;
+    uint32_t l2_iste = GPOINTER_TO_INT(value);
     uint32_t prio, iaffid;
     GetHPPIUserData *ud = user_data;
 
@@ -646,12 +646,8 @@ static bool write_l2_iste_mem(GICv5Common *cs, const GICv5ISTConfig *cfg,
 typedef struct L2_ISTE_Handle {
     /* Guest memory address of the L2 ISTE; valid only if !hashed */
     hwaddr l2_iste_addr;
-    union {
-        /* Actual L2_ISTE word; valid only if !hashed */
-        uint32_t l2_iste;
-        /* Pointer to L2 ISTE word; valid only if hashed */
-        uint32_t *l2_iste_p;
-    };
+    /* Actual L2_ISTE word */
+    uint32_t l2_iste;
     uint32_t id;
     /* True if this ISTE is currently in the cache */
     bool hashed;
@@ -674,22 +670,20 @@ static uint32_t *get_l2_iste(GICv5Common *cs, const GICv5ISTConfig *cfg,
      * If the ISTE could not be read (typically because of a memory
      * error), return NULL.
      */
-    uint32_t *hashvalue;
+    gpointer hashvalue;
 
     if (!cfg->valid) {
         /* Catch invalid config early, it has no lpi_cache */
         return NULL;
     }
 
-    hashvalue = g_hash_table_lookup(cfg->lpi_cache,
-                                    GINT_TO_POINTER(id));
-
     h->id = id;
 
-    if (hashvalue) {
+    if (g_hash_table_lookup_extended(cfg->lpi_cache, GINT_TO_POINTER(id),
+                                     NULL, &hashvalue)) {
         h->hashed = true;
-        h->l2_iste_p = hashvalue;
-        return hashvalue;
+        h->l2_iste = GPOINTER_TO_INT(hashvalue);
+        return &h->l2_iste;
     }
 
     h->hashed = false;
@@ -708,32 +702,31 @@ static void put_l2_iste(GICv5Common *cs, const GICv5ISTConfig *cfg,
      * Once this has been called the L2_ISTE_Handle @h and the pointer
      * to the L2 ISTE word are no longer valid.
      */
-    if (h->hashed) {
-        uint32_t l2_iste = *h->l2_iste_p;
-        if (!FIELD_EX32(l2_iste, L2_ISTE, PENDING)) {
-            /*
-             * We just made this not pending: remove from hash table
-             * and write back to memory.
-             */
-            hwaddr l2_iste_addr;
+    if (h->hashed && !FIELD_EX32(h->l2_iste, L2_ISTE, PENDING)) {
+        /*
+         * We just made this not pending: remove from hash table
+         * and write back to memory.
+         */
+        hwaddr l2_iste_addr;
 
-            g_hash_table_remove(cfg->lpi_cache, GINT_TO_POINTER(h->id));
-            if (get_l2_iste_addr(cs, cfg, h->id, &l2_iste_addr)) {
-                write_l2_iste_mem(cs, cfg, l2_iste_addr, l2_iste);
-                /* Writeback errors are ignored. */
-            }
+        g_hash_table_remove(cfg->lpi_cache, GINT_TO_POINTER(h->id));
+        if (get_l2_iste_addr(cs, cfg, h->id, &l2_iste_addr)) {
+            write_l2_iste_mem(cs, cfg, l2_iste_addr, h->l2_iste);
+            /* Writeback errors are ignored. */
         }
         return;
     }
 
     if (FIELD_EX32(h->l2_iste, L2_ISTE, PENDING)) {
         /*
-         * We just made this pending: add it to the hash table, and
-         * don't bother writing it back to memory.
+         * Either we just made this pending and need to add this to the
+         * hash table, or else it was already pending and we need to
+         * update the hash table with the altered l2_iste value.
+         * Either way, insert or update the hash table value, and don't
+         * bother writing it back to memory.
          */
-        uint32_t *hashvalue = g_new(uint32_t, 1);
-        *hashvalue = h->l2_iste;
-        g_hash_table_insert(cfg->lpi_cache, GINT_TO_POINTER(h->id), hashvalue);
+        g_hash_table_insert(cfg->lpi_cache, GINT_TO_POINTER(h->id),
+                            GINT_TO_POINTER(h->l2_iste));
         return;
     }
     write_l2_iste_mem(cs, cfg, h->l2_iste_addr, h->l2_iste);
@@ -1268,7 +1261,7 @@ static gboolean irs_clean_lpi_cache_entry(gpointer key, gpointer value,
     CleanLPICacheUserData *ud = user_data;
     hwaddr l2_iste_addr;
     uint64_t id = GPOINTER_TO_INT(key);
-    uint32_t l2_iste = *(uint32_t *)value;
+    uint32_t l2_iste = GPOINTER_TO_INT(value);
 
     if (!get_l2_iste_addr(ud->cs, ud->cfg, id, &l2_iste_addr) ||
         !write_l2_iste_mem(ud->cs, ud->cfg, l2_iste_addr, l2_iste)) {
@@ -1394,11 +1387,11 @@ static void irs_ist_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
         if (!cfg->lpi_cache) {
             /*
              * Keys are GINT_TO_POINTER(intid), so we want the g_direct_hash
-             * and g_direct_equal hash and equality functions. We don't
-             * want to free the keys, but we do want to free the values
-             * (which are pointer-to-uint32_t).
+             * and g_direct_equal hash and equality functions. Keys are
+             * GINT_TO_POINTER(L2_ISTE). We don't want the hash table to try
+             * to free either keys or values.
              */
-            cfg->lpi_cache = g_hash_table_new_full(NULL, NULL, NULL, g_free);
+            cfg->lpi_cache = g_hash_table_new(NULL, NULL);
         }
         cfg->valid = true;
         trace_gicv5_ist_valid(domain_name[domain], cfg->base, cfg->id_bits,
-- 
2.43.0


