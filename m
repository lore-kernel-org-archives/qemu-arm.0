Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA93606A31A
	for <qemu-arm@archiver.kernel.org>; Thu, 24 Dec 2026 10:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ijfkc/CD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xggDH-0000on-WD; Thu, 24 Dec 2026 05:38:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xggDG-0000oD-32
 for qemu-arm@nongnu.org; Thu, 24 Dec 2026 05:38:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xggDE-00069n-6P
 for qemu-arm@nongnu.org; Thu, 24 Dec 2026 05:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798108698;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3HvrQHK+8/Y7zHUnyCMO6ZRLQXQ/AMzzL4vi6brLEyM=;
 b=ijfkc/CDn8LKnK6Y7K4kz/ier+hIgwcZ4UnS5j+I7taZO4FTBFsQKSQK7BeBr0yJDWnU6b
 zc0bZKZbgZY5RMb2IVVuWrKvKIZIZi4U3dEw8iRFidAAksfASycBM3C8RdXkzTfzoFI3O0
 UiKlu/NEXXKiKnPr/B6Rhg/YX5lnM7w=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-212-qKfWZ_I4OPSNhuk9wXencg-1; Thu, 24 Dec 2026 10:38:14 +0000
X-MC-Unique: qKfWZ_I4OPSNhuk9wXencg-1
X-Mimecast-MFC-AGG-ID: qKfWZ_I4OPSNhuk9wXencg_1798108693
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bde266c90aso8143935e9.2
 for <qemu-arm@nongnu.org>; Thu, 24 Dec 2026 02:38:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798108693; x=1798713493;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3HvrQHK+8/Y7zHUnyCMO6ZRLQXQ/AMzzL4vi6brLEyM=;
 b=rd5tUW9UU652SloNe6F02IWot4lL6xCyCYqZHFB6jUIZ9R0RzIUwvA5JtnIKbZ/Zv0
 Ov7CkKBEuE+vumEoPkcUH8uy2/mH7qso8+Ug2uy+deR7wR7Nzn5TUAmiRZR+E07fur76
 LadpfAEQ8Z6MYyFDFWq6GMCLXBey6Sa8QaYvzevU7LhlvhjX7DCkgt5Rkc6dPhUP2oai
 wtxiMdRAFGgyVYwYCSXtQsdph7khF/rNxsvBBqI7jKq1j36oEzRsK/aM7Bt2W9TRLx3G
 J3G5N4RnYTEUSPLohOEPko7eaqi8Z/K1aw0FrU9jQgvA84gcTofpTPtnZ1WcBMcJ7aQ2
 03Sw==
X-Forwarded-Encrypted: i=1;
 AL+hErGLoNhyK9vhZyAPKuQtiMErOQ2j0slFz5jx6aGFZUz3bipYVIBF6Ykv3+fd7viMSWnm8SHcZnMaYg==@nongnu.org
X-Gm-Message-State: AB4q+uHkHPi1swYgAtbuG6JaYduYkuj8Otn9UyX9nlX1EuFlkMeekx3O
 u+C3mXy6O2GLQ+DItcTTy0LJyThcpWWaKm3Zx/O+Ezqz9kItWYuwKWb6kRJnD17mH1ligmc3ImH
 zDjpBIREgO64k3jNzYlA9pygu9KhPXeEINJhJpX9NtYIyA/8Tcfkn4g==
X-Gm-Gg: AZFdTZcBvGO2acMmjwTf7EnIuN2jLodvjiy+1Lem6rncSYsEWsBVHdzVBjjzX2dA/H4
 YpY4FnCIPGY23SXDTcmL/Rn1eVHr5KlGmxlukloMARFhPBCqmvDGwuwK9NejyHqyKQNAxg7xrfk
 udjsr1Zrg78K1DgKwlIgwUpm8a9VkvTGTIajwG00mMY5KfZ+zgxaOOGTK5uIoXWYEkVNslizFkk
 1+o36Sn210X4CCEYihwpoRpH89jAQloJmT3KMq+bPHXZdXA16pbmOioSedr0KqluwK8F6aReruc
 iHMzf2mP0AWmn3piZrzvh2BX9c+lybs5LrTfIzqYs7kZnUCutC2DlsSwmvod//B/cs4HZ/2ALfJ
 +2WVq7tNKiockp2HzcKNqbnxL60dgkla2iplcSobDY7khIRMddrFaJCvUb1Lem7xuDbkxQ+vxNY
 PjRQcSLV/VDE6miD3sLp0f67TPOQ==
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id
 5b1f17b1804b1-4bdd38b448cmr142382385e9.30.1798108693489; 
 Thu, 24 Dec 2026 02:38:13 -0800 (PST)
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id
 5b1f17b1804b1-4bdd38b448cmr142382045e9.30.1798108693083; 
 Thu, 24 Dec 2026 02:38:13 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm15022891f8f.10.2026.12.24.02.38.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 02:38:12 -0800 (PST)
Message-ID: <60289c3c-6001-4ec8-a9d3-04898aa4f5a5@redhat.com>
Date: Thu, 24 Dec 2026 11:38:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 22/28] hw/pci: Validate existing devices when attaching
 an IOMMU
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
 <20261215100144.3410560-1-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215100144.3410560-1-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: PSBkRPQ5P5D00HemvDO6b7iPbcRBCkQZHoBBipmJtBk_1798108693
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

Hi Tao,

On 12/15/26 11:01 AM, Tao Tang wrote:
> A PCI device registered before the IOMMU skips supports_address_space().
Pls add this can happen with arm-smmuv3 user created devices

> Check the devices routed to the new IOMMU, including those on child
> buses, and restore the old routing if the association fails.
> 
> Keep the existing per-bus entry point and apply its routing boundary
> before checking devices. Let other users opt in to the same checks.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> ---
>  include/hw/pci/pci.h | 14 ++++++++++++
>  hw/pci/pci.c         | 52 ++++++++++++++++++++++++++++++++++++++++----
>  2 files changed, 62 insertions(+), 4 deletions(-)
> 
> diff --git a/include/hw/pci/pci.h b/include/hw/pci/pci.h
> index 359331102fd..e80c867dfa3 100644
> --- a/include/hw/pci/pci.h
> +++ b/include/hw/pci/pci.h
> @@ -877,6 +877,20 @@ int pci_iommu_unregister_iotlb_notifier(PCIDevice *dev, uint32_t pasid,
>   */
>  void pci_setup_iommu(PCIBus *bus, const PCIIOMMUOps *ops, void *opaque);
>  
> +/**
> + * pci_setup_iommu_checked: Attach an IOMMU and check existing devices
> + *
> + * @bus: the #PCIBus being updated
> + * @ops: the #PCIIOMMUOps
> + * @opaque: passed to callbacks of the @ops structure
> + * @errp: error handle
> + *
> + * Return true on success. On failure, restore the previous routing,
> + * set @errp and return false.
> + */
> +bool pci_setup_iommu_checked(PCIBus *bus, const PCIIOMMUOps *ops,
> +                             void *opaque, Error **errp);
> +
>  /**
>   * pci_setup_iommu_per_bus: Initialize specific IOMMU handlers for a PCIBus
>   *
> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> index 7b6b4509e5f..a835cc05b2a 100644
> --- a/hw/pci/pci.c
> +++ b/hw/pci/pci.c
> @@ -151,14 +151,19 @@ static void pci_set_master(PCIDevice *d, bool enable)
>      d->is_master = enable; /* cache the status */
>  }
>  
> -static bool
> -pci_device_supports_iommu_address_space(PCIDevice *dev, Error **errp)
> +static bool pci_device_supports_iommu_address_space(PCIDevice *dev,
> +                                                    PCIBus *target,
> +                                                    Error **errp)
>  {
>      PCIBus *bus;
>      PCIBus *iommu_bus;
>      int devfn;
>  
>      pci_device_get_iommu_bus_devfn(dev, &iommu_bus, &bus, &devfn);
> +    /* During attachment, check only devices routed to the new IOMMU. */
I would prefer you add some doc comment before the function. This new @target parameter must be explained. Also it looks to be optional. 
Anyway the "check only devices routed to the new IOMMU" is not really understandable to me outside of this specific context. 

If I understand correctly this new param allows to restrict the check devices that belong to the specific @target bus. 

But since the IOMMU is attached to a root bus, all of them should be attached to that IOMMU, so I don't think this extra param is needed.

> +    if (target && iommu_bus != target) {
> +        return true;
> +    }
>      if (iommu_bus && iommu_bus->iommu_ops->supports_address_space) {
>          return iommu_bus->iommu_ops->supports_address_space(bus,
>                                  iommu_bus->iommu_opaque, devfn, errp);
> @@ -1487,7 +1492,7 @@ static PCIDevice *do_pci_register_device(PCIDevice *pci_dev,
>      pci_dev->config_write = config_write;
>      bus->devices[devfn] = pci_dev;
>      pci_dev->version_id = 2; /* Current pci device vmstate version */
> -    if (!pci_device_supports_iommu_address_space(pci_dev, errp)) {
> +    if (!pci_device_supports_iommu_address_space(pci_dev, NULL, errp)) {
>          do_pci_unregister_device(pci_dev);
>          bus->devices[devfn] = NULL;
>          return NULL;
> @@ -3349,6 +3354,42 @@ void pci_setup_iommu(PCIBus *bus, const PCIIOMMUOps *ops, void *opaque)
>      bus->iommu_opaque = opaque;
>  }
>  
> +static bool pci_check_iommu_devices(PCIBus *bus, PCIBus *target, Error **errp)
> +{
> +    PCIBus *child;
> +
> +    for (int i = 0; i < ARRAY_SIZE(bus->devices); i++) {
> +        PCIDevice *dev = bus->devices[i];
> +
> +        if (dev &&
> +            !pci_device_supports_iommu_address_space(dev, target, errp)) {
> +            return false;
> +        }
> +    }
> +    QLIST_FOREACH(child, &bus->child, sibling) {
> +        if (!pci_check_iommu_devices(child, target, errp)) {
> +            return false;
> +        }
> +    }
> +    return true;
> +}
> +
> +bool pci_setup_iommu_checked(PCIBus *bus, const PCIIOMMUOps *ops,
> +                             void *opaque, Error **errp)
why do you need to expose it in the header?

> +{
> +    const PCIIOMMUOps *old_ops = bus->iommu_ops;
> +    void *old_opaque = bus->iommu_opaque;
> +
> +    pci_setup_iommu(bus, ops, opaque);
> +    if (ops->supports_address_space &&
> +        !pci_check_iommu_devices(bus, bus, errp)) {
> +        bus->iommu_ops = old_ops;
If I understand correctly this reverts pci_setup_iommu() settings.
To me you can jest reset iommu_ops and iommu_opaque to NULL

It is not allowed to have an IOMMU plugged on top of another one.

> +        bus->iommu_opaque = old_opaque;
> +        return false;
> +    }
> +    return true;
> +}
> +
>  /*
>   * Similar to pci_setup_iommu(), but sets iommu_per_bus to true,
>   * indicating that the IOMMU is specific to this bus. This is used by
> @@ -3367,8 +3408,11 @@ bool pci_setup_iommu_per_bus(PCIBus *bus, const PCIIOMMUOps *ops,
>          error_setg(errp, "An iommu is already attached to this bus");
>          return false;
>      }
> -    pci_setup_iommu(bus, ops, opaque);
>      bus->iommu_per_bus = true;
> +    if (!pci_setup_iommu_checked(bus, ops, opaque, errp)) {
> +        bus->iommu_per_bus = false;
then I Think I would idrectly flatten pci_setup_iommu_checked() code here and only set bus->iommu_per_bus = true at the end, on success.

> +        return false;
> +    }
>      return true;
>  }
>  
Thanks

Eric

