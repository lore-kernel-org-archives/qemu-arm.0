Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF002606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 18:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GGz3SmE9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdWqS-0003VB-Hl; Tue, 15 Dec 2026 13:01:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdWqK-0003Sc-Oh
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 13:01:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdWqI-0003Do-NV
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 13:01:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797357693;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=nmcbN8xmVulpo9Tmk3hQkknZkpSfPFFXYxcMJo5EzHs=;
 b=GGz3SmE9PTgKAqv7N4fvu+QwHYEJE1SQdJD+0jImb22ZbNP5Vz1i3wKyaK+jEHoPI+Vbgd
 VYflTJrxVqSGcGGgCsrFENNxe/VZxo2yKv1/bb4k+HxanjfSWg7qF5L0n0RlurbqInlgdg
 XrMZnoCS/14XLq8fLGphudKl8O3J5eQ=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-135-Hu5oMWFINu6JXc4_fXGxjA-1; Tue, 15 Dec 2026 18:01:31 +0000
X-MC-Unique: Hu5oMWFINu6JXc4_fXGxjA-1
X-Mimecast-MFC-AGG-ID: Hu5oMWFINu6JXc4_fXGxjA_1797357690
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc2a904758so9501035e9.2
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 10:01:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797357690; x=1797962490;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nmcbN8xmVulpo9Tmk3hQkknZkpSfPFFXYxcMJo5EzHs=;
 b=INg5TEXnmwNsgA1a339VQotKkdQR9YdF4WiuqC8U6vg6o84n92l7s7pu/LZ9kgqn/0
 NHyesY0BeLzA4jxW5lJf4uZOWBiww+sjB17Cxpw3naLAZT3nrRqWnDeEr/Qf6Z+Qqtbr
 cMJ25yWYEwlp/VaSribg5pfjFO+bCYoaiKRkEHrRRw5XVWycHCfP6Zq2Qlu5Wzv3ozb0
 YjhzrKOihQBTq8CkuUUXAGJJIQGc/5OCHSoxw66Ahgd7iA71ACET7YH8/3mK1Qdvyk/1
 aOz8ULgEdcD7vokA+dOw2vA7hwIRAGl0JZ0PJPr0LdZDEOOrN9Bh13/CbjCvNHRIH4j9
 qbAg==
X-Forwarded-Encrypted: i=1;
 AL+hErHi+HOmTR7Ow3Jf0nBKThJcy1Fyqjfdu93nxYitXCpg9KdumaYnCv7Y0qftGH71ZUBiIBiHciTiLg==@nongnu.org
X-Gm-Message-State: AB4q+uGTMPiCipEFGtbIwDXEOTE/f+oRShS19z0hN48GfMSViqH3ZIas
 Omr69XLj11MQ92mYnDmQ8ylbEd4AP/mVmef0YW4knVrz7YZOc0jPQmW+1kPKUqWo5we51ZmY6Jg
 DW1QDZLH04BM40/JaZRI8RZKNdVPcZKkHayrVc2TOxAsjOzM+SmYMig==
X-Gm-Gg: AZFdTZcDQyhEHlYpexveQM/f0S5GLD1q3m2RySSS0eXymKAhSusvHus2aBEUpUoRXSh
 XzGfLeX9ZMRFn4SsFPYfI1NtOETp15GmkBR+yCn2zizK8fZTh/YOKMT+PK8Eq0U9Y0GudmmhZ7J
 2Km44pkgPSgN8YPSOj7QtXxXSBXgLxxhuH406DMLUpzuth7PxmxQKuLintFjAflp6pFU7+fBBB2
 sdPNqdESZaypabt3D5/l6ZZxUGCtUy/03GdW1oWIeTBx4KSrkTTXCY5AHtzunIMA5zbC5SYh0rP
 xsDuo20g0QVPQRvxPDqJJjwe/SW0mxh9HNpdO1qAGCRy3ivzXYwkd7Ep6EcrsD6xC/CpbiuZq2q
 bfCzfEMPfo1pDTu3ZSPymFZVXd4S1/vvte6U3KQhLzogm33oq+Pony75adk8e/pV65tfD4yk8iX
 slV5Uj7ofDbcdtU9lO3Tma21S4rGQ=
X-Received: by 2002:a05:600c:e40b:b0:4bc:2600:b6e6 with SMTP id
 5b1f17b1804b1-4bd8c4fb212mr47179975e9.31.1797357689772; 
 Tue, 15 Dec 2026 10:01:29 -0800 (PST)
X-Received: by 2002:a05:600c:e40b:b0:4bc:2600:b6e6 with SMTP id
 5b1f17b1804b1-4bd8c4fb212mr47179595e9.31.1797357689399; 
 Tue, 15 Dec 2026 10:01:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aef2adsm221674735e9.4.2026.12.15.10.01.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 10:01:28 -0800 (PST)
Message-ID: <486e1d1e-8e85-40d0-bef9-6e418231f27b@redhat.com>
Date: Tue, 15 Dec 2026 19:01:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] hw/arm/smmuv3: Guard command queue register writes
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>
 <20261215034315.2845346-6-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215034315.2845346-6-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Mgwr8HALMbZtswS3u070UnL5ggjl2I5KlBl51X8wGJQ_1797357690
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 4:43 AM, Tao Tang wrote:
> Ignore writes to CMDQ_BASE and CMDQ_CONS while CMDQEN is set. This is
> permitted in SMMUv3.1 and earlier and required in SMMUv3.2 and later.
> 
> Mask reserved CMDQ_BASE bits on 64-bit writes and writes to either
> 32-bit half. Use the high-half mask for writes to CMDQ_BASE + 4.
> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>

Reviewed-by: Eric Auger <eric.auger@redhat.com>
> ---
>  include/hw/arm/smmuv3-common.h |  1 +
>  hw/arm/smmuv3.c                | 30 ++++++++++++++++++++++++++++--
>  2 files changed, 29 insertions(+), 2 deletions(-)
> 
> diff --git a/include/hw/arm/smmuv3-common.h b/include/hw/arm/smmuv3-common.h
> index d6f506cc668..e4dea9ea3de 100644
> --- a/include/hw/arm/smmuv3-common.h
> +++ b/include/hw/arm/smmuv3-common.h
> @@ -412,6 +412,7 @@ REG32(EVENTQ_IRQ_CFG2,     0xbc)
>  #define A_IDREGS           0xfd0
>  
>  #define SMMU_STRTAB_BASE_RESERVED       0x40FFFFFFFFFFFFC0
> +#define SMMU_QUEUE_BASE_RESERVED        0x40FFFFFFFFFFFFFF
>  
>  /* Commands */
>  
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index f3e77098f6c..5a606e9abc9 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1625,7 +1625,13 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>          s->strtab_base = data & SMMU_STRTAB_BASE_RESERVED;
>          return MEMTX_OK;
>      case A_CMDQ_BASE:
> -        s->cmdq.base = data;
> +        if (smmuv3_cmdq_enabled(s)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "CMDQ_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        s->cmdq.base = data & SMMU_QUEUE_BASE_RESERVED;
>          s->cmdq.log2size = extract64(s->cmdq.base, 0, 5);
>          if (s->cmdq.log2size > SMMU_CMDQS) {
>              s->cmdq.log2size = SMMU_CMDQS;
> @@ -1744,13 +1750,27 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          }
>          break;
>      case A_CMDQ_BASE: /* 64b */
> +        if (smmuv3_cmdq_enabled(s)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "CMDQ_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_QUEUE_BASE_RESERVED;
>          s->cmdq.base = deposit64(s->cmdq.base, 0, 32, data);
>          s->cmdq.log2size = extract64(s->cmdq.base, 0, 5);
>          if (s->cmdq.log2size > SMMU_CMDQS) {
>              s->cmdq.log2size = SMMU_CMDQS;
>          }
>          break;
> -    case A_CMDQ_BASE + 4: /* 64b */
> +    case A_CMDQ_BASE + 4:
> +        if (smmuv3_cmdq_enabled(s)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "CMDQ_BASE + 4 write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_QUEUE_BASE_RESERVED >> 32;
>          s->cmdq.base = deposit64(s->cmdq.base, 32, 32, data);
>          break;
>      case A_CMDQ_PROD:
> @@ -1758,6 +1778,12 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          smmuv3_cmdq_consume(s, &local_err);
>          break;
>      case A_CMDQ_CONS:
> +        if (smmuv3_cmdq_enabled(s)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "CMDQ_CONS write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
>          s->cmdq.cons = data;
>          break;
>      case A_EVENTQ_BASE: /* 64b */

Eric


