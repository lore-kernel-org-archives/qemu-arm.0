Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A68606A689
	for <qemu-arm@archiver.kernel.org>; Tue,  8 Dec 2026 18:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B89awU3a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xazzs-00076z-SM; Tue, 08 Dec 2026 13:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xazzk-00076Q-Us
 for qemu-arm@nongnu.org; Tue, 08 Dec 2026 13:32:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xazzb-00021t-JI
 for qemu-arm@nongnu.org; Tue, 08 Dec 2026 13:32:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796754766;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3FIG0mTKIzXOEemxOhA1gZZM2ERy9gWMkesueq8xFWs=;
 b=B89awU3awFrAsvEjGbCxzOx20YKuPVVLkDWeSq55SQI3Ocji+MOyF6PVovQo2MsYqN2kji
 sVlNwhQuaFdFHTpVdv3FJtqsRZNlimOZy5PAJw4mSnHUI0BmqNrS8/a5qa4ZRJfyikXN8p
 WUg0+dPDKA6ZNRIXOSA94o4Ipu3O6+Y=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-397-D9bDGmbRPLu_ZYEurPv93A-1; Tue, 8 Dec 2026 18:32:43 +0000
X-MC-Unique: D9bDGmbRPLu_ZYEurPv93A-1
X-Mimecast-MFC-AGG-ID: D9bDGmbRPLu_ZYEurPv93A_1796754763
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a1fdde384cso253485e9.3
 for <qemu-arm@nongnu.org>; Tue, 08 Dec 2026 10:32:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754762; x=1797359562;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3FIG0mTKIzXOEemxOhA1gZZM2ERy9gWMkesueq8xFWs=;
 b=tdPzrgo0URMwf/5uAIDaosRpzu/SYVvzI9Is+5mh87xgn3sGCXzj2ESP9urweZnycH
 v/EDBPJZId4j3EcAVsMn3B510Q/ihTbI5/AeRuiZFuGRkaw+YjDc0yTLeK6sXIlEMN4S
 F4L+aoUKaUgN7fkLH5XKL+tEgkMPD3dx+sGwxD0PegXSgDe5nrtrZlPeJy1ZPqfPcNLv
 adSUX2MyKIpUkqKSLH6SWaDzNj8skFe4kHP6oLiwhna0wNEys3cRyFlq2kqp3rUap+9Z
 YJe5nFjwAK3+rrKQSyKrxoht7tlPhRYh8RuvD5cE5FovA3jQC4TPlK4+qw7Hq/i/qBmW
 4Qzw==
X-Forwarded-Encrypted: i=1;
 AL+hErGkSeD9xdwNdScMD8Qmif3H3n0TC6wG3nheaiB/JF/sVQEheogzVzukge3uKXWAjMMCR4WUFrLWGQ==@nongnu.org
X-Gm-Message-State: APuU4Z+thQ3qr9y+Lxeh7i/5XHuFedajp38/doVP0dAtE5gnJYLcFOcN
 Bc8ORiOfFRUiErKA6ABCCoPsSMHjN+inJn7Vgr0hPrsUwMrMzwuQEE9Wj+PQuQDUlnZoWah+tUM
 r+UkGsrKwlM7deNONhhsHeZDyVDpe3cORU/U61lQ+1uRJWSJRoNvDZQ==
X-Gm-Gg: AZFdTZf6T9O0yjeNRrRtbsNJBax4yHP5huyjEoKoge4wwMhnum2hpZe10TUchq7AcU2
 mXr+zCShS848KrYREVUO/H9EGjvZImDP1noBENJg38+QRCRg4pyl/zAsMHZd7sBYAlxt1Pi/yFm
 AFZxc6MoE9UWhbMIMSqK/6e2seq76uT/vTU91vl2yhS7ejTAg5QRZfpAXHsur05KyhnRf3Fwy4Y
 Rco3/ttQD87dPeZDcV8tfP3igA1hGIG9P5BsAzIJ2cp6s9bmDaKbt4VJZCZnXVy86pa7x6O7suf
 Ja63JAeTxRw9cFR7+07nVQPs+SE2UCJwdGl8+l1nPGybCQAs0X0Rzry+wL3CaiFvZZaKqWiIBm0
 An7SB/FzVYTHJh/WKAriapxQVJrM34xljzK3GujJFDBbf9LRKMDmm4G/d3mv9DJ87i3LYDHO3Ny
 QQuMkjOfpqBYkk/ew=
X-Received: by 2002:a05:600c:8b28:b0:4bb:6752:8400 with SMTP id
 5b1f17b1804b1-4bc0ed484afmr3700965e9.17.1796754762691; 
 Tue, 08 Dec 2026 10:32:42 -0800 (PST)
X-Received: by 2002:a05:600c:8b28:b0:4bb:6752:8400 with SMTP id
 5b1f17b1804b1-4bc0ed484afmr3700625e9.17.1796754762347; 
 Tue, 08 Dec 2026 10:32:42 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0eca145fsm5183285e9.4.2026.12.08.10.32.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 10:32:41 -0800 (PST)
Message-ID: <dd51ff9e-cb2d-4e93-a711-60339d9b9d4b@redhat.com>
Date: Tue, 8 Dec 2026 19:32:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 25/35] hw/arm/smmuv3: Guard event queue register writes
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161937.3648060-1-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114161937.3648060-1-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tgR4Ex0CyZ0vwjMWcAfPV2BKrhm8ehpddqKuQlkgMu0_1796754763
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:19 PM, Tao Tang wrote:
> EVENTQ_BASE and EVENTQ_PROD can currently be modified while the event
> queue is enabled. Ignore these writes while EVENTQEN is set, using the
> model's synchronous enable and acknowledgement state.
> 
> Mask reserved EVENTQ_BASE bits and update the queue size when writing
same remark, you do not change anything regarding the queue size in this patch, don't you; so no use to talk about that> its low half. Use the high-half mask for writes to EVENTQ_BASE + 4.
> 
> The model does not advertise MSI support. Make EVENTQ_IRQ_CFG0/1/2 read
> as zero and ignore writes, including accesses to both halves of CFG0.
> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Besides
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Eric> ---
>  hw/arm/smmuv3.c | 49 ++++++++++++++++++++++++++++++++++++++-----------
>  1 file changed, 38 insertions(+), 11 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index e5f057113e1..138ca178a1a 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1775,14 +1775,19 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>          }
>          return MEMTX_OK;
>      case A_EVENTQ_BASE:
> -        bank->eventq.base = data;
> +        if (smmuv3_eventq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "EVENTQ_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        bank->eventq.base = data & SMMU_QUEUE_BASE_RESERVED;
>          bank->eventq.log2size = extract64(bank->eventq.base, 0, 5);
>          if (bank->eventq.log2size > SMMU_EVENTQS) {
>              bank->eventq.log2size = SMMU_EVENTQS;
>          }
>          return MEMTX_OK;
>      case A_EVENTQ_IRQ_CFG0:
> -        bank->eventq_irq_cfg0 = data;
>          return MEMTX_OK;
>      default:
>          qemu_log_mask(LOG_UNIMP,
> @@ -1927,6 +1932,13 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          bank->cmdq.cons = data;
>          break;
>      case A_EVENTQ_BASE: /* 64b */
> +        if (smmuv3_eventq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "EVENTQ_BASE write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_QUEUE_BASE_RESERVED;
>          bank->eventq.base = deposit64(bank->eventq.base, 0, 32, data);
>          bank->eventq.log2size = extract64(bank->eventq.base, 0, 5);
>          if (bank->eventq.log2size > SMMU_EVENTQS) {
> @@ -1934,26 +1946,32 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          }
>          break;
>      case A_EVENTQ_BASE + 4:
> +        if (smmuv3_eventq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "EVENTQ_BASE + 4 write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
> +        data &= SMMU_QUEUE_BASE_RESERVED >> 32;
>          bank->eventq.base = deposit64(bank->eventq.base, 32, 32, data);
>          break;
>      case A_EVENTQ_PROD:
> +        if (smmuv3_eventq_enabled(s, reg_sec_sid)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "EVENTQ_PROD write ignored: register is RO\n");
> +            return MEMTX_OK;
> +        }
> +
>          bank->eventq.prod = data;
>          break;
>      case A_EVENTQ_CONS:
>          bank->eventq.cons = data;
>          break;
> -    case A_EVENTQ_IRQ_CFG0: /* 64b */
> -        bank->eventq_irq_cfg0 = deposit64(bank->eventq_irq_cfg0, 0, 32, data);
> -        break;
> +    case A_EVENTQ_IRQ_CFG0:
>      case A_EVENTQ_IRQ_CFG0 + 4:
> -        bank->eventq_irq_cfg0 = deposit64(bank->eventq_irq_cfg0, 32, 32, data);
> -        break;
>      case A_EVENTQ_IRQ_CFG1:
> -        bank->eventq_irq_cfg1 = data;
> -        break;
>      case A_EVENTQ_IRQ_CFG2:
> -        bank->eventq_irq_cfg2 = data;
> -        break;
> +        return MEMTX_OK;
>      default:
>          qemu_log_mask(LOG_UNIMP,
>                        "%s Unexpected 32-bit access to 0x%"PRIx64" (WI)\n",
> @@ -2012,6 +2030,9 @@ static MemTxResult smmu_readll(SMMUv3State *s, hwaddr offset,
>      case A_EVENTQ_BASE:
>          *data = bank->eventq.base;
>          return MEMTX_OK;
> +    case A_EVENTQ_IRQ_CFG0:
> +        *data = 0;
> +        return MEMTX_OK;
>      default:
>          *data = 0;
>          qemu_log_mask(LOG_UNIMP,
> @@ -2107,6 +2128,12 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
>      case A_EVENTQ_CONS:
>          *data = bank->eventq.cons;
>          return MEMTX_OK;
> +    case A_EVENTQ_IRQ_CFG0:
> +    case A_EVENTQ_IRQ_CFG0 + 4:
> +    case A_EVENTQ_IRQ_CFG1:
> +    case A_EVENTQ_IRQ_CFG2:
> +        *data = 0;
> +        return MEMTX_OK;
>      default:
>          *data = 0;
>          qemu_log_mask(LOG_UNIMP,


