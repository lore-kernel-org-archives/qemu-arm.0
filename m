Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D552606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DEDXt+/E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO7L-0006qR-Lm; Wed, 09 Dec 2026 15:18:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO60-0005OF-Ik
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:17:02 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5y-0001ln-NE
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:17:00 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so8740825ad.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847417; x=1797452217; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
 b=DEDXt+/EVeoygy+KCITNN1tMJ/NLSiVqo56vX9zaI56TH0HNVSVuc6pG+mE5eDuC1K
 syusmgv6BFtWei1Y9AurV++09QAZfs2TISSmI4035x+Gj6jdNMZ0OKTloLm8hyKI4pas
 b5UUbUT7WI1rtareYV9EmU3TiLUPZGa3rwevzfGq06zeSZyqg9Ut8UsVU2/igEuRvSLK
 Tx3Pi7tEPsWVqPcSQCCKHcU/XqR+oH+xbIpMrJMtzvWgBPrmz8qfhZf+4MhASkpCTI42
 FqqYi60u/SIP/koWJ/E27rFd49UVlbBiFLVAj4Bn+vrI6PU+tObH0HjSQEODsjPSr3rm
 9xsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847417; x=1797452217;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
 b=Qn3mWdm/okzEyaMfoHtd/vYW1wpopUSUnXbu8u6XTYWxADdEKnB7fxmrZAf5cqEYy+
 ECEy/DlevF6E4pmzXeBrK9WGXb82+6L8YhXOO/yh4JpFPUY9ws85NUYcfg011xvgSLfM
 vLaaVjfWZJvrsDycMRmEe0Pm1ttgcpQiTtUh04OBCe01eFR3j2vvq31pM5Lp/M+hpApl
 JAeG93xMOZTJP+z5+VlUPMwt0PYTfLMLbtLtThXwB7emnn+XaBqFfWrPXFCQIhYbdnxp
 9NOcSmuBXWyLQUGUP4q1z8dfhxgA84BQGQKoL3srv+gJ5EXM39fKxEiXvzuA+cKRo4Ww
 RsCg==
X-Forwarded-Encrypted: i=1;
 AL+hErGuN3fhbkPs7AIDLvSH5eMlTOS0qLhDbWknAefPJw69TOwwbrmQMweliKTz40DBFVgJbDqrkYsLRw==@nongnu.org
X-Gm-Message-State: AB4q+uEFjbsJ/I1oOL+L1MIhdNlRA4oDiFbgk7O15J9WCy7Wg7FOPOI4
 QxfvDl324nthdpg+GjgQDGQuyY0VCqh1QUZPe2G8oV8bhGMkp37hOOgMY2zYS02pq/g=
X-Gm-Gg: AZFdTZdipw6xyhuXsQhhBfwkBBgC/wRUZsPJ2/sHx3suGBaqywFZJwRq78pKBbJVdqS
 YinrVc6SnhFZFzcFoqMvSnfdvsQ4TMXJ6cDOf9Uqk4cOJ9sVloRfl89FrSaSve/6Vq8gdncvHwf
 ldgVwjjRmmYjaTENg2B5axRz73ohOfSSpJUJtGZ2jF+A5AD7SZV5JgqZ9Ap1eOnJQxdVAFq0H2c
 ShRRhQb/bR7oEhf7P1eVMFM+hcSI5kop8WdLI6c/SPH5K5R5uvcc+QNBbkn4cyO8jseCdMZjmhJ
 ULC80ektojQJtyY0L5NKuFBePqVysRscf/k/AA4nBtzQCHauMTJVHgjsjGp+OrISOO2LAQ8xlwb
 KGXKG/R/mYM2BGfzzY4RHavia3Yw5U+ax9rz+PK+U07Ky83FPDFUJ4at61OuJso8uN0j+ZNI7L0
 xp/msa54WOZl2nodv+VchQSR1UsBwZrZIdsfZqleOWKb0762t7wvRWJlaXpdTuqBRk0ekoAPJv3
 gJrQXTOMILOYwTfLzGGMpgwZ7nxStAubHbhEHM/fZnp+qCfxK9WQh5r5YkZN1kKKFXmooTrN5gJ
 GRFfdxugtQR4g7FmJK63rA9Z8FmEQt7y4HInYTIv26rfRvELR0iGS74=
X-Received: by 2002:a17:903:22c3:b0:2e8:18ca:5f46 with SMTP id
 d9443c01a7336-2f42c559480mr38796725ad.14.1796847417386; 
 Wed, 09 Dec 2026 12:16:57 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:57 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 19/24] hw/arm/virt: Move virt_flash_create() to
 machvirt_init()
Date: Wed,  9 Dec 2026 14:16:22 -0600
Message-ID: <20261209201627.358877-20-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x629.google.com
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

For confidential VMs we'll want to skip flash device creation.
Unfortunately, in virt_instance_init() the machine->cgs member has not
yet been initialized, so we cannot check whether confidential guest is
enabled. Move virt_flash_create() to machvirt_init(), where we can
access the machine->cgs member.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 9d53ed4d51ca..f1ca233a1566 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -2922,6 +2922,8 @@ static void machvirt_init(MachineState *machine)
     unsigned int smp_cpus = machine->smp.cpus;
     unsigned int max_cpus = machine->smp.max_cpus;
 
+    virt_flash_create(vms);
+
     possible_cpus = mc->possible_cpu_arch_ids(machine);
 
     /*
@@ -4444,8 +4446,6 @@ static void virt_instance_init(Object *obj)
 
     vms->virtio_transports = NUM_VIRTIO_TRANSPORTS;
 
-    virt_flash_create(vms);
-
     vms->oem_id = g_strndup(ACPI_BUILD_APPNAME6, 6);
     vms->oem_table_id = g_strndup(ACPI_BUILD_APPNAME8, 8);
     cxl_machine_init(obj, &vms->cxl_devices_state);
-- 
2.53.0


