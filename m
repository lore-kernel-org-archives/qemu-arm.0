Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06D7606A33F
	for <qemu-arm@archiver.kernel.org>; Wed, 23 Dec 2026 16:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EB4+kOkY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xgPAN-0003uC-R4; Wed, 23 Dec 2026 11:26:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgP9x-0003ru-EF
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 11:25:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgP9t-00081s-Qu
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 11:25:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798043136;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=V4hbzhmcTdvF1vVJBDH3yS0HdipEn4HviKcz94RFlJ0=;
 b=EB4+kOkY1o9V21NO20s03hKvYv+OGod/aP+j2FHY7FmLKuNjb2ZBwzKQ7Kgns81ycGA8pE
 Q/j9nE+qQVNFi4+bMUAXcB5j4i1h2V8ZxWuzjJ3omk7yrtIAGMK8od2BB4qiHIsq/2KAXB
 SBjwIZyroxE3wWXfV9OWux6i/NmYYjQ=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-414-0AdocbS4N7yRuihgF2Lvfw-1; Wed, 23 Dec 2026 16:25:34 +0000
X-MC-Unique: 0AdocbS4N7yRuihgF2Lvfw-1
X-Mimecast-MFC-AGG-ID: 0AdocbS4N7yRuihgF2Lvfw_1798043133
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bdb51e27f4so16226845e9.0
 for <qemu-arm@nongnu.org>; Wed, 23 Dec 2026 08:25:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798043133; x=1798647933;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V4hbzhmcTdvF1vVJBDH3yS0HdipEn4HviKcz94RFlJ0=;
 b=YYplqBjCC+fKDy1EeayGyvXrLe6/A6w0YuTPMmruACKSlK9qBKyJoz5t4zxz3UaK8z
 nt5RuRZkP6i3/xUy4nSDl0QBytryVup+Fq2P/R3VYmyueb54wQSi2NGfUOrNuCW+lgJg
 Hl743SaDaG6vUFH169aq6RsQ9EQ1eHbd8FCRK1zXPR3+Chdx2Sj2GrfZ0SHL0WGlpB0X
 +4VvTLE568AdkOSkmJEdD5y41Y3qKR+RZbIAwdLXDz62wgAb4GHrZIMfqUyWeOifwL/6
 7P8mk3rDFYp2TXO9yQbVS7hCAZNxu36cCXMnBBUFlklH3ehRsJ4li0sL57RxqfWN6fOX
 IhTg==
X-Forwarded-Encrypted: i=1;
 AL+hErHVKZQbCBLLcLcuCofmECYCct1xHqSXs2g8FQJtNAoCfd67ffomDzpzZsYirsNblPUYR9MxJVTEqA==@nongnu.org
X-Gm-Message-State: AB4q+uGJT1vQbH2Dhy865z9CzEh6JI4vCU5tPKkpa6AEpk/cINYgN1hz
 CPCY5D4LeC/u/+IoQf0hb1C+YXEtxqSy7OoPZAgQj9XWPj0LWNIwAxmVQGPsMMz8DkiKjy6vIAx
 VpJTX7TSqyPMUZZGMUPKLuDAS+D6grYYfEFL22iPWRQ3J8qXjm7RM5g==
X-Gm-Gg: AZFdTZfL1Ubry1/lyQ+UPt4P0LYk8rc3yI1v1GmptEiAdz7TNTil2EKxt2PQCVxDrHo
 bfUfpwqn8+U8xf5AQ31CJAWaAdiJMbUJaBRcOPI7bRXK5EBJF4I3kgHtAz3SWUuclZAnQ7hrlpE
 cVkjCHgXrK7uL9CFxUwqWiu2KEcyDYf2tDVl57AXUNoInE7szJQ0O4gJDcl/lzDUzngX6xSjrnp
 G1+0tkKxk85aErmaD6zO2BRrWKkeBl9Gl3qpXXXAh56zXGzcm/gyG12tz+AvZ3QzkIEBAoqZV6L
 g05FiwO/e3ezCSOdQxPlBahRYrDB7EhOvTPuDtmJeTi8k8g+IhabJxRo46erBtLdaB/M56CLof+
 Id/FC4BdkXThLkYvFP/etdaEHBJVAAGn1+3F9Hh6IeIH9UFzOyMo42/vju/BieEfUPaGEmom+pD
 MwgW3TIMH1PmojcWNOvCYJvaqGEg==
X-Received: by 2002:a05:600c:8692:b0:4bd:d4b4:caf with SMTP id
 5b1f17b1804b1-4bdd522ffa5mr53645015e9.11.1798043133359; 
 Wed, 23 Dec 2026 08:25:33 -0800 (PST)
X-Received: by 2002:a05:600c:8692:b0:4bd:d4b4:caf with SMTP id
 5b1f17b1804b1-4bdd522ffa5mr53644675e9.11.1798043132818; 
 Wed, 23 Dec 2026 08:25:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46c0163sm275671575e9.3.2026.12.23.08.25.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 08:25:32 -0800 (PST)
Message-ID: <17625ecc-5638-4227-88fc-2ab2c8633e1d@redhat.com>
Date: Wed, 23 Dec 2026 17:25:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 21/28] hw/pci: Add sec-sid property to PCIDevice
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
 <20261215100056.3409411-1-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215100056.3409411-1-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mDRrKmnDBNuIFxi2GeFLF7fmJ1f2A0OhS1kczshz2lU_1798043133
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 11:00 AM, Tao Tang wrote:
> Arm SMMUv3 uses a SEC_SID (StreamID Security state) to determine the
> security state of the programming interface that controls a transaction.
> The architecture explicitly states that the association between a device
> and its SEC_SID is a system-defined property, not something derived from
> the physical address space.
> 
> We need a way to represent this system-defined SEC_SID for PCI devices
> if we want to implement SMMU's Secure state. So that SMMUv3 can select
> the correct register bank and configuration when handling their streams.
> 
> This patch adds a new char *sec_sid field to PCIDevice, together with
> a "sec-sid" QOM property. The property is intended to carry the
> platform-defined SEC_SID for the device; for now only Non-secure and
> Secure security states are supported.
> 
> Use a string property and validate it in pci_qdev_realize() before
> registering the device. Accept only the case-sensitive strings
> "non-secure" and "secure" when the property is set.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> ---
>  include/hw/pci/pci_device.h |  3 +++
>  hw/pci/pci.c                | 14 ++++++++++++++
>  2 files changed, 17 insertions(+)
> 
> diff --git a/include/hw/pci/pci_device.h b/include/hw/pci/pci_device.h
> index 5cac6e16886..6e6c49fdd19 100644
> --- a/include/hw/pci/pci_device.h
> +++ b/include/hw/pci/pci_device.h
> @@ -187,6 +187,9 @@ struct PCIDevice {
>      uint32_t max_bounce_buffer_size;
>  
>      char *sriov_pf;
> +
> +    /* Arm SMMU SEC_SID */
> +    char *sec_sid;
>  };
>  
>  static inline int pci_intx(PCIDevice *pci_dev)
> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> index 57072590b11..7b6b4509e5f 100644
> --- a/hw/pci/pci.c
> +++ b/hw/pci/pci.c
> @@ -107,6 +107,13 @@ static const Property pci_props[] = {
>      DEFINE_PROP_STRING("sriov-pf", PCIDevice, sriov_pf),
>      DEFINE_PROP_BIT("x-pcie-ext-tag", PCIDevice, cap_present,
>                      QEMU_PCIE_EXT_TAG_BITNR, true),
> +
> +    /*
> +     * System-defined, statically configured SEC_SID for this PCI device, used
> +     * by Arm SMMU. Only support "non-secure" and "secure" security states.
> +     */
> +    DEFINE_PROP_STRING("sec-sid", PCIDevice, sec_sid),
> +
>      { .name = "busnr", .info = &prop_pci_busnr },
>  };
>  
> @@ -2287,6 +2294,13 @@ static void pci_qdev_realize(DeviceState *qdev, Error **errp)
>      bool is_default_rom;
>      uint16_t class_id;
>  
> +    if (pci_dev->sec_sid && strcmp(pci_dev->sec_sid, "non-secure") &&
> +        strcmp(pci_dev->sec_sid, "secure")) {
> +        error_setg(errp, "Invalid sec-sid value '%s'; "
> +                   "expected 'non-secure' or 'secure'", pci_dev->sec_sid);
> +        return;
> +    }
> +
>      /*
>       * capped by systemd (see: udev-builtin-net_id.c)
>       * as it's the only known user honor it to avoid users


