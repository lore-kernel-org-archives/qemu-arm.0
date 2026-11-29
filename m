Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869D8606A323
	for <qemu-arm@archiver.kernel.org>; Sun, 29 Nov 2026 12:54:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xXeQ8-0001wv-Vr; Sun, 29 Nov 2026 07:54:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bp@alien8.de>) id 1xXTld-0000m2-2f
 for qemu-arm@nongnu.org; Sat, 28 Nov 2026 20:31:50 -0500
Received: from mail.alien8.de ([2a01:4f9:3051:3f93::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bp@alien8.de>) id 1xXTlb-0001yE-24
 for qemu-arm@nongnu.org; Sat, 28 Nov 2026 20:31:48 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
 by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8783140E01F2; 
 Sun, 29 Nov 2026 01:31:31 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
 by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
 with ESMTP id gi_CGWn2x8c5; Sun, 29 Nov 2026 01:31:28 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest
 SHA256) (No client certificate requested)
 by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id E7D3540E0140;
 Sun, 29 Nov 2026 01:31:18 +0000 (UTC)
Date: Sat, 28 Nov 2026 17:31:15 -0800
From: Borislav Petkov <bp@alien8.de>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: helpdesk@kernel.org, Tony Luck <tony.luck@intel.com>,
 Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>,
 Markus Armbruster <armbru@redhat.com>, qemu-arm@nongnu.org
Subject: [PATCH] MAINTAINERS: Switch to new ras-tools ML  (was: [PATCH]
 MAINTAINERS: Remove linux-edac)
Message-ID: <20261129013115.GAawuAY1pLVOxJqe8e@fat_crate.local>
References: <20260629230756.GCakL6zDDd_g8DIeGD@fat_crate.local>
 <akN99Ov2ngf2BwbG@redhat.com>
 <20260630192154.GBakQXUjMfaPrpc6-u@fat_crate.local>
 <20260703152529.GBakfUaQdmKSLZfqrt@fat_crate.local>
 <20260707095119.4d1107af@foz.lan> <20260707100003.74d18e79@foz.lan>
 <20260707194418.GDak1XEuwUK0K8Xh6f@fat_crate.local>
 <20260710073326.03f40a8e@foz.lan>
 <20261110025449.GGavKHedulqXnOjuzo@fat_crate.local>
 <20261128-married-shrewd-junglefowl-3fae96@toolbx>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261128-married-shrewd-junglefowl-3fae96@toolbx>
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a01:4f9:3051:3f93::2; envelope-from=bp@alien8.de;
 helo=mail.alien8.de
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 29 Nov 2026 07:54:17 -0500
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 02:21:29AM -0500, Konstantin Ryabitsev wrote:
> On Mon, Nov 09, 2026 at 06:54:49PM -0800, Borislav Petkov wrote:
> > Forwarding to helpdesk@
>=20
> Sorry it took so long -- this kept getting lost. The good news is that
> ras-tools@lists.linux.dev is now a list and is ready to go:
>=20
> https://lore.kernel.org/ras-tools/

Thanks Konstantin, much appreciated.

Here's an updated patch:

---
From: "Borislav Petkov (AMD)" <bp@alien8.de>
Date: Fri, 3 Jul 2026 08:19:53 -0700
Subject: [PATCH] MAINTAINERS: Switch to new ras-tools ML
MIME-Version: 1.0
Content-Type: text/plain; charset=3DUTF-8
Content-Transfer-Encoding: 8bit

The commit

  4c5e70b9a427 ("MAINTAINERS: update HEST maintainership entries")

added a linux kernel mailing list (linux-edac) which gets CCed
automatically with qemu patches. This is absolutely confusing and it
should not happen. Qemu should have its own ras mailing list where stuff
like that goes. And now that it does, switch to it.

Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Markus Armbruster <armbru@redhat.com>
Cc: "Philippe Mathieu-Daud=C3=A9" <philmd@oss.qualcomm.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
---
 MAINTAINERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e001a85ee3b..0a8afb4460ae 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2371,7 +2371,7 @@ F: docs/devel/testing/acpi-bits.rst
=20
 ACPI/HEST/GHES
 M: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
-L: linux-edac@vger.kernel.org
+L: ras-tools@lists.linux.dev
 L: qemu-arm@nongnu.org
 S: Maintained
 F: hw/acpi/ghes.c
@@ -2380,7 +2380,7 @@ F: docs/specs/acpi_hest_ghes.rst
=20
 ACPI/HEST/GHES/ARM processor CPER
 M: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
-L: linux-edac@vger.kernel.org
+L: ras-tools@lists.linux.dev
 S: Maintained
 F: hw/acpi/ghes_cper.c
 F: hw/acpi/ghes_cper_stub.c
--=20
2.53.0

--=20
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

