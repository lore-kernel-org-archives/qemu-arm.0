Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65965606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 13:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaDyqaWp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1Xy-0005Pj-2y; Mon, 30 Nov 2026 08:35:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY1Xv-0005Nf-Mb
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 08:35:55 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY1Xt-0005NI-Kv
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 08:35:55 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67db89857abso10687353d50.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 05:35:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045752; cv=none;
 d=google.com; s=arc-20260327;
 b=dvs9B9EfoB3nF2tQakD24HflMlA7JK5TlJFle7YBrLy+14/5kqKn2lrUb16IX4yXnm
 vRVy67+zs7hUy0kVoV7fsp2KEx7sBjHSw2lLMQ3pDlk9QU4hKDQMLZNZ7PPltIDbOiIx
 ZANAtWh6JqnrWH5JJ6gT3bPDC2SZkqNvK2yKMh0qBqaYLSV1GtTiJr5kD/RKWUpOzbAN
 t+Ix9x+gCl7Ia+zWj2K/WQZ+3O8WCndIz0USjBfPugEaZ6ME5wigNpUCBKIsqQIj9a/O
 nVCtVvwS+U1yu9P/n5Pb59WAlBoJQAPkZcSIE7y802udTmYxPqzbiUs0mb3xJdJHtdM3
 f1GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2g0aAde4uTaPzVWRaL3XjlkRyaWA9qmoWQBEkPPX5wM=;
 fh=7paCbergCPmgwgxs8F4saukfDXxbDLCMl+LQfrBiD3Q=;
 b=plbSLN/YKrYwxlAiMLglwPXtwbf3wcRN6RMGdGjh8Wy/Xaju9VQXy/aYOHQrk4x37p
 RnhCDzGu+GPOHNcCEYhAQ6U9XBORci2lLqO58iTMAvOw3x+1fN56KgxBt6AXFHj/jpky
 emvmlyWfBz12qBw1zj9YeYf6O5cgdgglpa6+WUDdBsIg0iBIXytVRhSw0dtSUqSTscs7
 qLfBJ6/6eXjrgbxxW2jX8GPh2ewRmKWaPw50BdPXYDdz3FWkzLd3AyARXk7LFebd0/rM
 a7FO4YVXj7xBlJ7pakCurlaNY9dyv5VCARFFXMTznSCk3PGJF87HsmXDE78WTbRLns7c
 InOw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796045752; x=1796650552; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2g0aAde4uTaPzVWRaL3XjlkRyaWA9qmoWQBEkPPX5wM=;
 b=jaDyqaWpuati/I1qAPKaXIa4q1ti4LRI096JfQEyNH67PL8bD61ePR0xfvV0HEdbLj
 7cP30bjc4dn2Y8rT8Wg+UiKRzmtLch29h9C40vPDyzqDRTJ4cfqFNFf6GL4qmpWA1obp
 criTzsphONYS9hEX9eEbBiBDH3Yr3PEGSSvLS1AGFcWjshsPebm3Iu8Gx86OOj+pd6RD
 pIg+BrN/Vy+fmFP0HiEjVm3RfU1idwaBUggoHnXU2FaqJs7Lv+UgMUSQnqoSik0Tulh4
 Z/jdv6zj/RqQAm4jaSqAcyTE1Euvwya2T+LjnwaB0fs27OQ7aeuY/hE5gywSN5NASK3f
 VZ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045752; x=1796650552;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2g0aAde4uTaPzVWRaL3XjlkRyaWA9qmoWQBEkPPX5wM=;
 b=eV0hkX/hc3n6yQZPPuGGUEqh3O3SxKfA1ulhHefOwxBetaRBExTK4qGdi5qbao60m3
 03/97JkzV2jE28ZqK9Y7rDY2hXWB8obRwJpO8dNqNlReUXtABObgxX0OFsM69/hY9xs5
 2Ecti8ToiEx+49aMZ96Ce8FCJo6Y8Gl0kpUBHgMo0SjLYCqUyVPxGHOjBd7fT3qdrRZB
 Z/O44IdoRYsLE4j9fvkiGiDnPMCHACNIiTImEKlS01WiK++PloYQ49KzXOP/eUZ8Qcyg
 wyYlIj9KmTkSCj61Mbgb2XnEq/NWrEONFhK9TAK4f4TwGlGA7vCQyhIT/UvdcSW3OGkD
 haZA==
X-Forwarded-Encrypted: i=1;
 AL+hErEVCeOetsT6golKh9+iivsIIajkDTPjdYX8WdR0DVV4Hiji2i1aOp7CC7qgHPhM2FzAlzyZ/lLELg==@nongnu.org
X-Gm-Message-State: APuU4Z8I6nnIGNrZRPV5MOwDHOW9qWZw64L9SCGCgmt3Km/LQeHl0/Ba
 xXL0arNBA9s1W9ITJJQ/NVRJ4uzYFMdoUeOrEjyJV+V5EbN9nZq+Q3PbMex3VM9u4iRsYfrZ4pr
 TRZswoGN9yGyutNcGXZ72MYavVC66kqU=
X-Gm-Gg: AZFdTZc0CPzHsriLOoslb/tXU8Wn1V7w/LXpWKgH6go8R4uSTPGjaouTOosF5f62cNU
 63QbMNaxlTMZEo8AJuLgicINHZ+mfUwSkzOCuJAvGH2A/fsw7CMty2vYQJXZPAXcUoRuYI57W9U
 BpCSsCCa+gvv15uvyZk7HZk1cFbh2DVqAl0koRkvG8OAExDc/lGbWPBSr8a3OuZSHz0rvQycewz
 AfzMmty4HvuyRdMxSvunwZoQmaezwTTG6TXMQ3QVohofSDk9N41ExsfHSKNGHC+6GnnFW2uiDsz
 vmO4EP/9xhgDZsLZh1SXE2nrlCAmaWsYExNvx1wBCfxFAwVMsWQH5fJZehm4duUIeb73jZpwCu6
 nMxocM4OHuZqE6MAe1KYNJ7tEznXgkRkvgv0SZulWzKMaqJ1YH/d2RrIlpCYiLdam1u4=
X-Received: by 2002:a05:690e:1289:b0:67d:a676:262d with SMTP id
 956f58d0204a3-67df451c606mr14842464d50.148.1796045752159; Mon, 30 Nov 2026
 05:35:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
 <db45bc71c29a9011781a6e983ad89255d15f9e91.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
In-Reply-To: <db45bc71c29a9011781a6e983ad89255d15f9e91.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 21:35:40 +0800
X-Gm-Features: Aa3M54rA-HTTbkY-DwBR1YgxSueuZiDW8a_mWjTztFmfoqHZaqP-PX5XA3ccDGE
Message-ID: <CAEUhbmU5YRkFs7nrM_q33GF6ccMpV4Zmvy7=Qvjb86kzjFVipg@mail.gmail.com>
Subject: Re: [PATCH v2 03/20] target/arm: report SMCCC v1.1 support
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org, 
 kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 bin.meng@processmission.com, tangtao1634@phytium.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM Yifan Wang <w-yf22@mails.tsinghua.e=
du.cn> wrote:
>
> From: Chao Liu <chao.liu@processmission.com>
>
> Guests use the SMCCC version call to select the conduit for firmware
> services such as SCMI.  QEMU reports PSCI 1.1 but rejects the SMCCC
> version call, so a guest running with the SMC PSCI conduit never
> initializes SMCCC and cannot use SCMI over SMC.
>
> Advertise SMCCC 1.1 through PSCI_FEATURES and the SMCCC version call.
>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>  target/arm/kvm-consts.h |  5 +++++
>  target/arm/tcg/psci.c   | 15 +++++++++++++++
>  2 files changed, 20 insertions(+)
>
> diff --git a/target/arm/kvm-consts.h b/target/arm/kvm-consts.h
> index 9fba3e886d..ab64c91888 100644
> --- a/target/arm/kvm-consts.h
> +++ b/target/arm/kvm-consts.h
> @@ -88,6 +88,11 @@ MISMATCH_CHECK(QEMU_PSCI_0_2_FN64_CPU_ON, PSCI_0_2_FN6=
4_CPU_ON);
>  MISMATCH_CHECK(QEMU_PSCI_0_2_FN64_MIGRATE, PSCI_0_2_FN64_MIGRATE);
>  MISMATCH_CHECK(QEMU_PSCI_1_0_FN_PSCI_FEATURES, PSCI_1_0_FN_PSCI_FEATURES=
);
>
> +/* SMCCC architecture calls. */
> +#define QEMU_SMCCC_VERSION_FUNC_ID                0x80000000
> +#define QEMU_SMCCC_ARCH_FEATURES_FUNC_ID          0x80000001
> +#define QEMU_SMCCC_VERSION_1_1                     QEMU_PSCI_VERSION_1_1
> +
>  /* PSCI v0.2 return values used by TCG emulation of PSCI */
>
>  /* No Trusted OS migration to worry about when offlining CPUs */
> diff --git a/target/arm/tcg/psci.c b/target/arm/tcg/psci.c
> index d8e01df762..81ca2fbb44 100644
> --- a/target/arm/tcg/psci.c
> +++ b/target/arm/tcg/psci.c
> @@ -95,6 +95,20 @@ void arm_handle_psci_call(ARMCPU *cpu)
>      case QEMU_PSCI_0_2_FN_PSCI_VERSION:
>          ret =3D QEMU_PSCI_VERSION_1_1;
>          break;
> +    case QEMU_SMCCC_VERSION_FUNC_ID:
> +        ret =3D QEMU_SMCCC_VERSION_1_1;
> +        break;
> +    case QEMU_SMCCC_ARCH_FEATURES_FUNC_ID:
> +        switch ((uint32_t)param[1]) {
> +        case QEMU_SMCCC_VERSION_FUNC_ID:
> +        case QEMU_SMCCC_ARCH_FEATURES_FUNC_ID:
> +            ret =3D 0;
> +            break;
> +        default:
> +            ret =3D QEMU_PSCI_RET_NOT_SUPPORTED;
> +            break;
> +        }
> +        break;
>      case QEMU_PSCI_0_2_FN_MIGRATE_INFO_TYPE:
>          ret =3D QEMU_PSCI_0_2_RET_TOS_MIGRATION_NOT_REQUIRED; /* No trus=
ted OS */
>          break;
> @@ -177,6 +191,7 @@ void arm_handle_psci_call(ARMCPU *cpu)
>      case QEMU_PSCI_1_0_FN_PSCI_FEATURES:
>          switch (param[1]) {
>          case QEMU_PSCI_0_2_FN_PSCI_VERSION:
> +        case QEMU_SMCCC_VERSION_FUNC_ID:
>          case QEMU_PSCI_0_2_FN_MIGRATE_INFO_TYPE:
>          case QEMU_PSCI_0_2_FN_AFFINITY_INFO:
>          case QEMU_PSCI_0_2_FN64_AFFINITY_INFO:
> --

This is exactly what I have met when I added Phytium E2000Q [1]
support previously.

My understanding is that SMCCC v1.1 support is being added so that the
kernel can use SCMI over SMC, with QEMU providing the firmware
services. On real RK3588 hardware, these services are normally
provided by TF-A BL31, whereas this series boots without running BL31.

Patches 4 and 14 appear to follow from that choice: patch 4 allows
machine models to register handlers for vendor SMC function IDs, and
patch 14 uses that mechanism to implement the RK3588 SCMI Base and
Clock protocols inside QEMU.

I suggest a BL31 boot path should be added so that BL31 provides these serv=
ices.

[1] <20260908104159.1621764-1-bin.meng@processmission.com>

Regards,
Bin

