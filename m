Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9793E606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 12:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iP7wZLqb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZRxb-0005po-1W; Fri, 04 Dec 2026 07:00:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZRxY-0005m6-L0
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 07:00:16 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZRxW-0007Fl-Ba
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 07:00:16 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c527383d51eso15762066b.0
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 04:00:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385612; cv=none;
 d=google.com; s=arc-20260327;
 b=RA+myrL6hiile0u2eR+fq2B1t7AlNu1+O191x9aOlu1dMEUX+TYoMGhDnF/CMUKpBM
 je3thKofkMktH8TfojQtb4YPVZAp+MnoP6mije7L3fZD6Aj8TrxVPcoZsfiTHteuBATW
 k6O7gy4kU4MyJuaMNPtzjOSSKfB7v/QhJyOMWPsgjTzMf1g+ReHhukasZFt5TEOCKlPB
 ltoYBxO16hRVHw0lVmS5M86OyTKAFC00g1pdLeArr92kXZh6Ju7khE+SMCTk25ln8Lcp
 cR+zRBB1t1Oe+41MV6m5n0GplygoSE/zhGIf1R4+gT1WbCzRDRmL5UfbQc1lD/KBCxM8
 DSuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ZaG9eRG5h8XYg07Cj6Z9bv2yvmJDfszDjxHf6dxLwdc=;
 fh=9npi7wNZpdsG8jHzzeUBK6ZQwtkE1G/YSqWItyqtB88=;
 b=oDLVDcw3P7QMLMea396Ye9F5YM22USh+59D1Pvzkj4PpzdefnZCbxonH5EvQz5Eh+7
 Jz/Adx+WzvhPi5zcJG0HSngdTlhcGnEOlXFZ9052sr92Qa9qEquBxk/gJ1nHbg7z7tnq
 BBz3ow7eDOVPd112J2KjNNPYOLyXz39OzCeYnkTP+k5myKnXc4AFDO2ohgQ50KVDK2TN
 nhDj+ctxlvRb9PH5LH7LRa3t9VSngMO7MWsyNbyM6Y8r15iar4aSvwIJhkt1ljKAyQS3
 JzkDXShU2OD/lrkG2piQhyvSB+3sJC9n13a9Yy7yYXoIDPn0hX8EfJDowSoAOUtl0+Y4
 Z+Bg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796385612; x=1796990412; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZaG9eRG5h8XYg07Cj6Z9bv2yvmJDfszDjxHf6dxLwdc=;
 b=iP7wZLqb4DmLWlesYbWeA2sTpRIBOjR5VIFs/lCHTJsD+004n3aQhCCj6A+409TVfv
 PTnyYl29qVKLs/KJMXkSSm1Ffq8dQyBmjML33I1t/hyVw7aEd26izxWLpI9sam7Z8l9E
 IOJrK7uIOKFa6QYHhFNpugeJvVXHaEszvmGu2gx4OL5IZ4j4RQvl8XtyFnRrU7teD3ZR
 2tDI5mr39YAh4rIVeg54Jw0Pa80dgt3p7mARxGvqzQMyP316c05dbzNGMAWGJfNLy+Zi
 tI9+XXU2CzqjBlgSxN8DqL5/Jb7tp7iRSzZ7naXQSHxPZznhkCr2DJVrrLi9MRpEfEAK
 TYSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796385612; x=1796990412;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZaG9eRG5h8XYg07Cj6Z9bv2yvmJDfszDjxHf6dxLwdc=;
 b=X7M1dd3vKwIloGXzb3aVNTL6n+jSpaNruNbEOzTnQo8iWMPYdxq4G5hkZsOPGTAHaR
 +SG9YkOOXzSLtqCwnH2Em1xLQ52USurIxE/F2LDSsFqkJt708Tc3Bqc18judVL9BgwCY
 K8aLzvFpdKwQCztvNdHGeAI6eKGQ4uX/R3Y2+woLzqYOsEccJwvNEVeW9gCTQD/RIrKj
 RpaNT0Hyd1dgVBPESg4Wgt3tJKDhSL8f4b9x2tewtaZAaJZ8QAhwnuEk6KV8+TZwZOuF
 gbktqYgOCuIYf+hcaeljFifUcL/0j3/a0gKAqufqPcDxEd2Dp8433OKJc/whmZGtujp8
 qDVw==
X-Forwarded-Encrypted: i=1;
 AL+hErFXapEiBAiP3Qot7uVU/5WpRuCQtU74xbC2K7PpFvTVcN5NcMCZakDi4AQRnybdtzhF6F383S+JUw==@nongnu.org
X-Gm-Message-State: APuU4Z9nDgtGdLpv4XQo5ixGNP6GiWCZ9tCLY39BjjxZmZVU/OMJ55Xk
 XQNcucOOOAkKzfW0ZyrayCjFiMPIjkHGbpwtVxeWSug5BzpwhA9lA6Ec1LERLysPWvbjHoqPr5G
 0peJrMdak8eLsQnsjCK5wks17C3Q6L5A=
X-Gm-Gg: AZFdTZcTnK1ALPtnXFQopjAZ+i/5Dg/HW9UzyRFF53BBuYbr9Ck/m44YBA1EgWY0lpt
 Ylfv3juL3UIjdCMWNLe67n2DoSB7cnvDp/tfSO72nv/9cBx7mtFVDC0o/YDpWU2SVp5LNxNljiV
 RniSCFW/qTuPIjr4MVGh42IwIees+PgS+4Ku1lSt5L+btaAYdbRgp4LuHeVPOyjdEibag20778B
 rw9pSF7UeJ82xgfhCZliZJJKRaWj9w7389Mk5r9XD/V2I7n6q9CSVhWGWkbHcPso/kdcTLxrbFg
 qg3+7kZ7btZ1WDOCjd/VAuNsZKmnBvEfRHJXsGgqXfgVrszPvM4dsFXXFiRQQlNwXkQMQLu+ebR
 qnyhv6CJTwrFwz9vuC24ca4RX37OZGbb3N94qUqiTpi3pEM3OuSCwIUYOJlZ9HzRMYSuMaJflFC
 E+/nVHJiYQKA==
X-Received: by 2002:a17:906:9fd1:b0:c52:58b1:aae4 with SMTP id
 a640c23a62f3a-c5258b1ab7amr198831766b.21.1796385612110; Fri, 04 Dec 2026
 04:00:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
 <axKllCZsUBNNq7Sm@redhat.com>
In-Reply-To: <axKllCZsUBNNq7Sm@redhat.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 4 Dec 2026 05:59:59 -0600
X-Gm-Features: Aa3M54ppeS0JSdEMgFbFOJP6GEJ4b3tY2mxh2tr_gm-tAghfyQ8PQXLUHXIh510
Message-ID: <CAHDi9tosT_r8LT9zk6YLtn50-HJ4R_Ji42aQtnyFxkdYccfEGA@mail.gmail.com>
Subject: Re: [PATCH 0/6] hw/misc: Convert Xilinx and PCI/generic devices to
 Resettable interface
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x631.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Thank you for the review and feedback.

I apologize for sending such a large volume of patches in a short window
without coordinating on the list before. I will hold off on sending the
remaining tail of dependent patches until the current patches are
processed. I understand if maintainers need time or prefer to leave
these for later. Whenever reviews come in, I will be around and happy to
follow up, address feedback, or resend as needed.

About how the patches were created: I did not use an unsupervised LLM
agent to generate or push commits. I used Python scripts and LLM
assistance to help analyze the tree and draft the boilerplate changes,
while inspecting each file individually to verify its QOM hierarchy,
parent reset behavior, internal reset call sites, and the phase
semantics (such as IOMMU exit phases, parent phase chaining, and soft
reset paths). Every patch was also built locally and verified with
scripts/checkpatch.pl before sending.

Thank you again for your time. Going forward, I will pace submissions
more slowly and discuss any cleanups on the list first.

Best regards,
Alejandro

El vie, 4 dic 2026 a la(s) 5:35=E2=80=AFa.m., Daniel P. Berrang=C3=A9
(berrange@redhat.com) escribi=C3=B3:
>
> I now count on the order of 460 patches sent in the space of a week,
> which of course matches the number of deviecs not using Resettable
> yet. None the less this is a huge volume to drop on the QEMU in such
> a timeframe.
>
> Please be aware that the most limited resource we have in the QEMU
> project is maintainer review time, and this cleanup is going to
> have a notable impact on that.
>
> If you're going to do such *giant* cleanups in a project, please
> communicate the intent before sending patches, to understand if
> the benefits of a cleanup are going to outweigh the review costs
> from the POV of maintainers.
>
> Finally, can you confirm *how* you have created these patches ?
>
> Did you do the conversions manually yourself, or use an automated
> tool like coccocinelle to do an automated deterministic conversion,
> or use an LLM agent to do a automated non-deterministic conversion ?
> Knowing the approach taken influences the level of attention that
> reviewers will need to put into the patches.
>
> On Fri, Dec 04, 2026 at 05:43:23AM +0000, Oscar Alejandro S=C3=A1nchez Lu=
cero wrote:
> > Convert Xilinx Versal/Zynq, PCI test/shared-memory, and LED devices in
> > hw/misc/ from the deprecated device_class_set_legacy_reset() API to the
> > three-phase Resettable interface by implementing the hold phase.
> >
> > Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.c=
om>
> > ---
> > Oscar Alejandro S=C3=A1nchez Lucero (6):
> >       hw/misc/xlnx-versal-cfu: Convert to Resettable interface
> >       hw/misc/xlnx-zynq-ddrc: Convert to Resettable interface
> >       hw/misc/iommu-testdev: Convert to Resettable interface
> >       hw/misc/ivshmem-pci: Convert to Resettable interface
> >       hw/misc/led: Convert to Resettable interface
> >       hw/misc/pci-testdev: Convert to Resettable interface
> >
> >  hw/misc/iommu-testdev.c   | 7 ++++---
> >  hw/misc/ivshmem-pci.c     | 7 ++++---
> >  hw/misc/led.c             | 7 ++++---
> >  hw/misc/pci-testdev.c     | 7 ++++---
> >  hw/misc/xlnx-versal-cfu.c | 7 ++++---
> >  hw/misc/xlnx-zynq-ddrc.c  | 7 ++++---
> >  6 files changed, 24 insertions(+), 18 deletions(-)
> > ---
> > base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> > change-id: 20261204-misc-resettable-xilinx-pci-8544f5b18208
> >
> > Best regards,
> > --
> > Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> >
> >
> >
>
> With regards,
> Daniel
> --
> |: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
> |: https://libvirt.org          ~~          https://entangle-photo.org :|
> |: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|
>

