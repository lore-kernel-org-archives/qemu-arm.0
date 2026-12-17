Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98289606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QipyNG5F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKO2-0001we-8G; Thu, 17 Dec 2026 17:55:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBQ-000252-VB
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:55 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBL-0005Vs-Pw
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:40 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so526631b3a.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543514; x=1798148314; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
 b=QipyNG5FsRmF+HhuAiF1Uv6Sbs7Fb87YLF8L5vByVU5yXo6eQe2OOs3DPy8V+yBSWy
 qlR7gxHlKrEhYoIz5HqGLGSyINdLVVVxBnrhU3DbyYtoEuWMbO6Rq2pUaqKWh4EzPJGE
 3LNsYQzjTcEMMhLEmpjJYls89hjqQ1owE+C+2U0yaBqtzyGH+cGZtyvmuuApHLcN52U+
 azidFhSv10ajmWNdTgxzulnH0rHG0BUoifcQPdXi7C6jfVYmArGIkO5XJu0rdn4epcvU
 Lyy7NnxM54BZk5f4wNJ3fB1PH8dVAVONbmW9cAAnc3lcMQ/wl7n4vjN+Yo0EbJUgeJzp
 UE0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543514; x=1798148314;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/mw9MRLyLESc8KIvtqveP6obTMbEMi6oIn8oBDFbEyA=;
 b=RZQ8kPKPEnylp0zu1SR2W5XX3K+w6QW01fRDR8Tr3aKWixLAjT+HdoPSAbQJn9H0Ve
 aVB/12x8RJrcKYDSYT35zMosODwO1mrylYj1Ll3f+CtflXKV3LOJThiNErmzW9tx0QdM
 pO3vvsBI1ovk54ZunsHz5ByAf1tOUPxdv9DED00lcSov6ebDdpQWssyxPVKhP1iTmTYC
 i2YVDdyTfC00MtsB0p5S4t9MQlpR+YJyy0A798RzeHnMPi91aiK4W9m+cWLN7N5N3L+2
 gm2JjJF0nr5p7QbsqHH14puH6HGMghmt5ksz25AM8MkQZ6YS/rdD8+gShgWGVLSghj2U
 FRRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFLqNUV6frR0D0xE9QVXSNnBDmOrlrUkocgyS89TlDOCoFwfB4TUQOvlVnZwIN91i5LGQ1DEDG2qg==@nongnu.org
X-Gm-Message-State: AB4q+uGP0AW/jYDE1f/XQEluEoCooCDz5JqqGWgQ5zbBJ102aeKIuwG8
 QCumtzRd4a6AEP2GdO7sLFKwW79jhdRwRdTtpE8lHmmnqCcA8M/X38blLrXXnHqU6+4=
X-Gm-Gg: AZFdTZfQ/tSY2MovoGrgDEUN+uZ5hnIwRIpEQz8s0EPqdK5itWfNd3vY8fEkFpq7e/S
 2mE8lwon8PeuDvzvtf/u80cGmf6Ie/+hH9N0d8cWx7FfXBVJ4FIGYwjU3KHFa1qZe2eJ5z8aSk9
 J51CnYnPluUcrAV5S4bkjQ/hfivEdXrt+9hTT38Ush6anfqlmRH1DrjI7Bq7m/bsZE7v19g8CWu
 tO6XVODm7TbMlJCwr3Po15WuyEuMrHswHuPh4pmHWu2v4Oo83USJUwexmCTSYZRfgTnv1AI0DPc
 Vem1gl/vvEm4uRnhlpZ5MqqPwtJBW/PAl+FJDHEsXEnmq0k7FRIIiRB2FmeiN4762wMwbtWfNSH
 n3GqpmCkTfB/dWUBvTG3iWndUnQ6GrTgYjKoP6TPMHxOWEpSt6L75nmmswuyGZHvHLKblRiHw7d
 gEv7xljIuy8damxZWN7lnpP13Ql2/vzxtFhh/MC6aBabNMgNNr15EvYRNdeXGGxMluxMOSj+pxF
 KaFafL4sVYsveMm+n3Yx03JZTEFfQc7+UmvjuGAsDyomJJorCnJZ0hQLol7a9cNeRlcxCCDe6Ia
 +CwSPjBdRbLfUlZM6QuDkxRwTswEwp5SB9620jMfKD2viErC9n9SQaZ+qbI09N0HoHqTd1/hwKb
 dCU8CfxDPgU5IsIKBkxArEQ==
X-Received: by 2002:a17:90a:1216:b0:3b3:ff70:4d0d with SMTP id
 98e67ed59e1d1-3b97013dd13mr1933519a91.14.1797543514333; 
 Thu, 17 Dec 2026 13:38:34 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:33 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 19/24] hw/arm/virt: Move virt_flash_create() to
 machvirt_init()
Date: Thu, 17 Dec 2026 15:37:52 -0600
Message-ID: <20261217213757.2945959-20-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x42d.google.com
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


