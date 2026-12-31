Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABB5606A31F
	for <qemu-arm@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BrF7Ql6c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xjO8Y-0002bk-CZ; Thu, 31 Dec 2026 16:56:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8X-0002b4-Qx
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 16:56:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8V-0005Iq-Bs
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 16:56:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754198;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yQZH5zZqooQKs6ize01Wm6IFShiCALckngEpruVVzMY=;
 b=BrF7Ql6cMIYJk5c3NPbFS+x++R0ZpH6c3rO2xy2Klrmm7k7G2haYm/GHK0DVbp3Mstt7n6
 GILamwYBgPN8Y5eRHI4XrfvDNgoe9JnoH3d93DeXmJd7vyAl/Hvuwk5cbbw2tWymI0k9aL
 5Bqar76x6iA5QtsF6InnWoqKaUMK/24=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-624-BkBA1g3uNEGTxRphc3Ngyw-1; Thu, 31 Dec 2026 21:56:37 +0000
X-MC-Unique: BkBA1g3uNEGTxRphc3Ngyw-1
X-Mimecast-MFC-AGG-ID: BkBA1g3uNEGTxRphc3Ngyw_1798754196
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95306fbeb58so119547285a.0
 for <qemu-arm@nongnu.org>; Thu, 31 Dec 2026 13:56:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754196; x=1799358996;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yQZH5zZqooQKs6ize01Wm6IFShiCALckngEpruVVzMY=;
 b=UTqXh7HKq7/ZnO3u48TtmUn86E9E0n8XvNTf2bzDrHJ7odEeiu7j0uBGAK69SM45Y+
 wx0yPxyoyU2bDGF5BGP1PJ6Oax70+6G/QE37EFCjDXb3Mu1XqA7PRLUs9v5GNW+CG0ET
 GEZ860MYocHE28GCENc4OH1r/cF5ECpq48kY5W/ek/2yOG4vZKG89Nm9KzYcgCeDwEC3
 n9zyPXjOXQcw32dyJPhtjezCNzc967Yy55k6rnE50MuTpGf/0wEiZ8/6va7jTHBmidCd
 2tcmb5BUsjGkABTTgmEbXtkyDS2QxrWOKoNOOS34Wa3igTRUKQ20E/omHSZwdpBh5UzR
 1ZKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEYpiF+M695MS++1sXVBlzbApTv9kQA3pyPj5l22d5NGTa5JsVLhHUW3OZRYflGavAwRRNtkskryA==@nongnu.org
X-Gm-Message-State: AB4q+uEzKGgNLAJ8/DLwIMQAk7olPPkDlJvrYMyma2vBA4ekSrXGG7ee
 fPk3pGcSSX58Sb1wX4df8cH3lFU1H8UTRDclbbY2iurBBrvRPtTyvNWqmGhf2NkQ9+EVXMRAzQj
 sAMS4nMw2MNyCktiuNkyPmYv6zcGcFaVjAVyMCcIbb3hec6zB/4h1hO05xonuhA==
X-Gm-Gg: AZFdTZcDGG74OhTV6XHjySE4QLHCISr6pCe6b+7KfH8WxA6WfJtIP852Z+algafzXdT
 GjoUHPSsadp0xy22s+lLsoL9y/Uotfm/vPaTPR6F1WU5f2Q0Ofk4FdDWgk+vh+n0KcccNeQ/VMT
 f3rtOvnAM394mJaB1s8gbkKVtcYVK8zYXu1I0vicvg92uZdSlHBSXE5+/PGl9bEg4iuwz6uXHlx
 FWEUXY0FVeJZmPQsW/zgAA2wIiRgvaMTpqgDJ8thSSXW2EpmIbYso8MZ1BeDxIs6gDqmTuFYGR7
 +v5gmW65zhcXO72BpZ+rr7f2b3QKz3zqtWCoae1nHmVqRygAATTin7E542CRkVemhgx2xSbi7Ew
 OSMy5aVO4TJUMmUEjFjHMgCSDeVpysUwj1udfImvKBpg8WYLLiNxO6ik=
X-Received: by 2002:a05:620a:1714:b0:951:e423:ec29 with SMTP id
 af79cd13be357-9562a6c94bdmr5603681185a.28.1798754196282; 
 Thu, 31 Dec 2026 13:56:36 -0800 (PST)
X-Received: by 2002:a05:620a:1714:b0:951:e423:ec29 with SMTP id
 af79cd13be357-9562a6c94bdmr5603678085a.28.1798754195788; 
 Thu, 31 Dec 2026 13:56:35 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95409e1bb06sm2563853185a.36.2026.12.31.13.56.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:35 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Subject: [PATCH v3 8/9] arm/machine: Move all VMSTATE_VALIDATE() usages into
 post_load
Date: Thu, 31 Dec 2026 16:56:19 -0500
Message-ID: <20261231215620.2067480-9-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231215620.2067480-1-peterx@redhat.com>
References: <20261231215620.2067480-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tWwGALkVIG8Oa7dEm93PIMLsONyHwU43EZzUnjhM8tk_1798754196
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To pave way removing VMSTATE_VALIDATE(), move all four such uses into a
post_load hook instead.

Cc: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-arm@nongnu.org
Signed-off-by: Peter Xu <peterx@redhat.com>
---
 target/arm/machine.c | 92 +++++++++++++++++++-------------------------
 1 file changed, 39 insertions(+), 53 deletions(-)

diff --git a/target/arm/machine.c b/target/arm/machine.c
index 98c5b991a5..09d4959bb6 100644
--- a/target/arm/machine.c
+++ b/target/arm/machine.c
@@ -407,14 +407,6 @@ static const VMStateDescription vmstate_m_faultmask_primask = {
  * just non-secure, we transfer both banks here rather than putting
  * the secure banked version in the m-security subsection.
  */
-static bool csselr_vmstate_validate(void *opaque, int version_id)
-{
-    ARMCPU *cpu = opaque;
-
-    return cpu->env.v7m.csselr[M_REG_NS] <= R_V7M_CSSELR_INDEX_MASK
-        && cpu->env.v7m.csselr[M_REG_S] <= R_V7M_CSSELR_INDEX_MASK;
-}
-
 static bool m_csselr_needed(void *opaque)
 {
     ARMCPU *cpu = opaque;
@@ -429,7 +421,6 @@ static const VMStateDescription vmstate_m_csselr = {
     .needed = m_csselr_needed,
     .fields = (const VMStateField[]) {
         VMSTATE_UINT32_ARRAY(env.v7m.csselr, ARMCPU, M_REG_NUM_BANKS),
-        VMSTATE_VALIDATE("CSSELR is valid", csselr_vmstate_validate),
         VMSTATE_END_OF_LIST()
     }
 };
@@ -590,18 +581,6 @@ static bool pmsav7_needed(void *opaque)
            !arm_feature(env, ARM_FEATURE_V8);
 }
 
-static bool pmsav7_rgnr_vmstate_validate(void *opaque, int version_id)
-{
-    ARMCPU *cpu = opaque;
-
-    /*
-     * Check MPU_RNR in-bounds. If no MPU, we still migrate this field
-     * but number of regions == 0 and MPU_RNR is RAZ/WI so also 0
-     */
-    return cpu->env.pmsav7.rnr[M_REG_NS] < cpu->pmsav7_dregion ||
-        (cpu->pmsav7_dregion == 0 && cpu->env.pmsav7.rnr[M_REG_NS] == 0);
-}
-
 static const VMStateDescription vmstate_pmsav7 = {
     .name = "cpu/pmsav7",
     .version_id = 1,
@@ -614,7 +593,6 @@ static const VMStateDescription vmstate_pmsav7 = {
                               vmstate_info_uint32, uint32_t),
         VMSTATE_VARRAY_UINT32(env.pmsav7.dracr, ARMCPU, pmsav7_dregion, 0,
                               vmstate_info_uint32, uint32_t),
-        VMSTATE_VALIDATE("rgnr is valid", pmsav7_rgnr_vmstate_validate),
         VMSTATE_END_OF_LIST()
     }
 };
@@ -695,31 +673,6 @@ static const VMStateDescription vmstate_pmsav8 = {
     }
 };
 
-static bool s_rnr_vmstate_validate(void *opaque, int version_id)
-{
-    ARMCPU *cpu = opaque;
-
-    /*
-     * Check MPU_RNR in-bounds. If no MPU, we still migrate this field
-     * but number of regions == 0 and MPU_RNR is RAZ/WI so also 0
-     */
-    return cpu->env.pmsav7.rnr[M_REG_S] < cpu->pmsav7_dregion ||
-        (cpu->pmsav7_dregion == 0 && cpu->env.pmsav7.rnr[M_REG_S] == 0);
-}
-
-static bool sau_rnr_vmstate_validate(void *opaque, int version_id)
-{
-    ARMCPU *cpu = opaque;
-
-    /*
-     * Check SAU_RNR in-bounds. If no SAU regions are implemented,
-     * we still migrate this field, but number of regions == 0 and
-     * SAU_RNR is RAZ/WI so also 0
-     */
-    return cpu->env.sau.rnr < cpu->sau_sregion ||
-        (cpu->sau_sregion == 0 && cpu->env.sau.rnr == 0);
-}
-
 static bool m_security_needed(void *opaque)
 {
     ARMCPU *cpu = opaque;
@@ -749,7 +702,6 @@ static const VMStateDescription vmstate_m_security = {
         VMSTATE_VARRAY_UINT32(env.pmsav8.rlar[M_REG_S], ARMCPU, pmsav7_dregion,
                               0, vmstate_info_uint32, uint32_t),
         VMSTATE_UINT32(env.pmsav7.rnr[M_REG_S], ARMCPU),
-        VMSTATE_VALIDATE("secure MPU_RNR is valid", s_rnr_vmstate_validate),
         VMSTATE_UINT32(env.v7m.mpu_ctrl[M_REG_S], ARMCPU),
         VMSTATE_UINT32(env.v7m.ccr[M_REG_S], ARMCPU),
         VMSTATE_UINT32(env.v7m.mmfar[M_REG_S], ARMCPU),
@@ -761,7 +713,6 @@ static const VMStateDescription vmstate_m_security = {
         VMSTATE_VARRAY_UINT32(env.sau.rlar, ARMCPU, sau_sregion, 0,
                               vmstate_info_uint32, uint32_t),
         VMSTATE_UINT32(env.sau.rnr, ARMCPU),
-        VMSTATE_VALIDATE("SAU_RNR is valid", sau_rnr_vmstate_validate),
         VMSTATE_UINT32(env.sau.ctrl, ARMCPU),
         VMSTATE_UINT32(env.v7m.scr[M_REG_S], ARMCPU),
         /* AIRCR is not secure-only, but our implementation is R/O if the
@@ -1184,6 +1135,45 @@ static bool cpu_post_load(void *opaque, int version_id, Error **errp)
     trace_cpu_post_load(cpu->cpreg_vmstate_array_len,
                         cpu->cpreg_array_len);
 
+    /*
+     * The checks below are done unconditionally, even though the fields
+     * they look at live in subsections that the source may not have sent.
+     * That is safe because an unsent field keeps its reset value of zero,
+     * and zero passes all of these checks.
+     */
+    if (env->v7m.csselr[M_REG_NS] > R_V7M_CSSELR_INDEX_MASK ||
+        env->v7m.csselr[M_REG_S] > R_V7M_CSSELR_INDEX_MASK) {
+        error_setg(errp, "CSSELR is invalid");
+        return false;
+    }
+
+    /*
+     * Check MPU_RNR in-bounds. If no MPU, we still migrate these fields
+     * but number of regions == 0 and MPU_RNR is RAZ/WI so also 0
+     */
+    if (!(env->pmsav7.rnr[M_REG_NS] < cpu->pmsav7_dregion ||
+          (cpu->pmsav7_dregion == 0 && env->pmsav7.rnr[M_REG_NS] == 0))) {
+        error_setg(errp, "rgnr is invalid");
+        return false;
+    }
+
+    if (!(env->pmsav7.rnr[M_REG_S] < cpu->pmsav7_dregion ||
+          (cpu->pmsav7_dregion == 0 && env->pmsav7.rnr[M_REG_S] == 0))) {
+        error_setg(errp, "secure MPU_RNR is invalid");
+        return false;
+    }
+
+    /*
+     * Check SAU_RNR in-bounds. If no SAU regions are implemented,
+     * we still migrate this field, but number of regions == 0 and
+     * SAU_RNR is RAZ/WI so also 0
+     */
+    if (!(env->sau.rnr < cpu->sau_sregion ||
+          (cpu->sau_sregion == 0 && env->sau.rnr == 0))) {
+        error_setg(errp, "SAU_RNR is invalid");
+        return false;
+    }
+
     /*
      * Handle migration compatibility from old QEMU which didn't
      * send the irq-line-state subsection. A QEMU without it did not
@@ -1431,10 +1421,6 @@ const VMStateDescription vmstate_arm_cpu = {
         &vmstate_vfp,
         &vmstate_m,
         &vmstate_thumb2ee,
-        /* pmsav7_rnr must come before pmsav7 so that we have the
-         * region number before we test it in the VMSTATE_VALIDATE
-         * in vmstate_pmsav7.
-         */
         &vmstate_pmsav7_rnr,
         &vmstate_pmsav7,
         &vmstate_pmsav8,
-- 
2.56.0


