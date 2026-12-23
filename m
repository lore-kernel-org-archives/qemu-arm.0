Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EFB606A31A
	for <qemu-arm@archiver.kernel.org>; Wed, 23 Dec 2026 15:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Vby5GRUJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xgNx8-00043G-F1; Wed, 23 Dec 2026 10:08:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgNx5-00042N-SZ
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 10:08:27 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgNx4-00047N-23
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 10:08:27 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so19202125e9.2
 for <qemu-arm@nongnu.org>; Wed, 23 Dec 2026 07:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798038503; x=1798643303; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nsQed1Zc4ONI79QdOlFRxjjWuKMnl5dvp/qAf4VamUA=;
 b=Vby5GRUJwvx37hWtV1julw1PFmnvmy6LlNxc5U+KH9ug3o5LWb9doT1WJyEzQnvu9I
 oixace6dB7Pbq0zGcZmvRthaFALYEPJFq4m/HdkJ2RLydKaA9BbYVoRABQDVoxwncmxh
 9SQL0p5EEDZ1LXm8Fs9bu49mTAD3pCJM3pw8Noj6Bv9uy6u4PGPqQ3/41EVC932FUA2H
 svFF6Rc2+1QZ28EdhXsSQK0nruscg4YucE9Gulqo9cx9xCD6SucUncNJz8LI0tpL/wGP
 aGTTYyVwp5APcxFnrJTYKmzX6w4Hgl2ROTETnJ3S6Jm1xumQmVPqcCeMP/QWn60g0TRz
 7yuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038503; x=1798643303;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nsQed1Zc4ONI79QdOlFRxjjWuKMnl5dvp/qAf4VamUA=;
 b=oxsm/XtTzeFwobrpGf4MXFn5LehOw2Dxn5lQApvQUpXbrVg1Bsb+N33hH0kg3EqjDY
 pmwzxrJ31gH4XOSZwnmuRyiYv2YWtP/bgxEpeFyfecQXE7QH9MhtFDpOAc0ehFX0M/9L
 ECd9lCIODHghC2ezvm+R15NUwGCPeq/TFBN6f6Zoel2nl0ifcedqGSs0KgTdOSvIUw+H
 BQklFqCeB69ziWBgqRKkrDIaLUCeKFXsB49XwUPBsUTv/PaPeye59wLOyjNJskc+cs4g
 h9ZCFXX35xITKNXzqD05wVj5TmYznI/eXs0g+jwUl2dZs+Mc2Pc9xUaN1ARd782R8Mld
 jwaw==
X-Forwarded-Encrypted: i=1;
 AL+hErGHthOPMdT9+8JxIiFnLDdhCqEo5jZWyk2OaA7eirPZUbF+QOfoOYccr51dP/qbPtGf+EK/XKLmEA==@nongnu.org
X-Gm-Message-State: AB4q+uEoR7a+qsXroLP2F1qsPTMguuGUImV7iNWdcN+Z48sfMzy4D5Qv
 ezrtqLHxdOqBWOJVkhDaZVrVJmxZm9nxuYnSYLn/m3B7mnoWlEBNAQXzFiVmU2VEI1Q=
X-Gm-Gg: AZFdTZdjULYas1XPOR8uRfbd2mf3ADCvwVTmCHPpzijMHpsV6r+tsCyXO+mIXUj1iFM
 MRhJfdan5KwZLem7OyP7xXN2VCQ+0LvH4CH19OF4th7YwMDPAGd9YtrH5SLhla97/SRVChBhbLS
 ojbJh+R41sSojMI6Vo01+sf2mZKiaQ49ifIAfB/hdYhZIlC1NKc1d6H9eM6A4Rts3C25rbOBqit
 S5Z8amS29kbZBAKId595zDya5HCywzLCv3+rLBzWXSCzGFUK3BBhkpgDDnVvBIe4nmoVTZhARMs
 Sxe6AF0mjBoyLH+gQbVsLCfEFAT82BaImB+1Erbqa8BAnaQPcvcoxSwPvLxRcY6r2ZCZzTXaeiX
 3YOq0Loyq/Gz3Zv1SCqRQKvrfHrTcvUsrH8MDRbcdgbgOis+858qqvJwbmxb3flmyRq60tRm6sT
 ckY7aH5jaYTxhSJvz53w0zkr1zuZtTFgNMpyfpI+lO08XmfHV5073dqnJs4PMFyGJt04ZukBbNy
 91MuxRVDnPONZwSLsQcDnmbFUJqsRDF/HH0FSNd/31/ULf2V0aB9u6/J4O11d4uad1h9Xv2q+ze
 H2+W0+z4o85E9fDIsBZ+ddklkrD5D4AfiUteKZXASyrtiHd9la5dgg==
X-Received: by 2002:a05:600d:8:b0:4bd:b2e4:9892 with SMTP id
 5b1f17b1804b1-4bdcf85ea62mr89050435e9.2.1798038502848; 
 Wed, 23 Dec 2026 07:08:22 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:66d4:a5ec:4a17:de30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm389376095e9.13.2026.12.23.07.08.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:08:22 -0800 (PST)
Date: Wed, 23 Dec 2026 15:08:20 +0000
From: Jim MacArthur <jim.macarthur@linaro.org>
To: Eric Auger <eauger@redhat.com>
Cc: qemu-devel@nongnu.org, Eric Auger <eric.auger@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>,
 Gustavo Romero <gromero@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/2] hw/arm/smmuv3: define Root registers and x-root
 flag
Message-ID: <ayvj5GL1dCNjQSIH@linaro.org>
References: <20261126-jmac-smmu-root-registers-v3-0-b46a8ac59b6d@linaro.org>
 <20261126-jmac-smmu-root-registers-v3-1-b46a8ac59b6d@linaro.org>
 <18b5aaf4-e6bb-4622-899a-bc0c7984e7d5@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18b5aaf4-e6bb-4622-899a-bc0c7984e7d5@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x32a.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 04:22:38PM +0100, Eric Auger wrote:
> > +static MemTxResult smmu_root_writel(SMMUv3State *s, hwaddr offset,
> > +                                    uint64_t data, MemTxAttrs attrs)
> > +{
> For 64b registers don't you want to handle + 4 offsets too? Same for read? Looks strange you don't have any.

While a full implementation is required to support 32-bit reads and 
writes to 64-bit registers, this isn't a full implementation, only being 
accessible if an x-prefix option is supplied. This is why the LOG_UNIMP
message says unhandled rather than unexpected. There are other rules for
accessing these which we don't implement (such as the _FAR registers 
having writes ignored unless FAULT is cleared) which make a complete 
implementation a lot more complicated.

> > +    case A_ROOT_IDR0:
> > +    case A_ROOT_IIDR:
> > +    case A_ROOT_CR0ACK:
> > +        /* RO registers, write ignored */
> > +        return MEMTX_OK;
> > +    case A_ROOT_TLBI_CTRL:
> > +        /* Optional, not implemented. Present if IDR0.RGPTM == 1 */

...

> > diff --git a/include/hw/arm/smmuv3-common.h b/include/hw/arm/smmuv3-common.h
> > index 4609975edf..a8919d5be6 100644
> > --- a/include/hw/arm/smmuv3-common.h
> > +++ b/include/hw/arm/smmuv3-common.h
> > @@ -411,6 +411,36 @@ REG32(EVENTQ_IRQ_CFG2,     0xbc)
> >  
> >  #define A_IDREGS           0xfd0
> >  
> > +/*
> > + * SMMUV3_ROOT_REG_OFFSET is implementation dependent. QEMU fixes this at one
> implementation defined
> it is named Root Control Page in the spec, right? In the prositive can we use the same terminology here?> + * address for now, but this may need to vary at some point to suit actual
> > + * hardware implementations.
> Shouldn't be SMMUV3_ROOT_REG_OFFSET a property then. Why is it set to 0x20000
> Don't we have other pages inbetwee, optional pages, realm?> + */
> > +#define SMMUV3_PAGE_SIZE        0x10000
> > +#define SMMUV3_REGS_SIZE        (2 * SMMUV3_PAGE_SIZE) /* Page 0 and Page 1 */
> I would add mandatory pages> +#define SMMUV3_ROOT_REG_OFFSET  0x20000
> so you decide to put the root ctrl page at 0x20000. This is an arbitrary choice for the layout.

Fair point; SMMUV3_ROOT_REG_OFFSET will be removed and replaced with a 
property for the SMMUv3 in the next patch.

It is, I think, fine to put the Root Control page at offset 0x20000 
though, and this is what sbsa-ref will do. While the Realm pages are 
listed before Root in 6.1, O_REALM can be anything before or after the 
Root Control page by my reading.

> 
> > +#define SMMUV3_ROOT_PAGE_SIZE   SMMUV3_PAGE_SIZE
> ROOT_CTRL_PAGE_SIZE would be clearer I think

Done.

> +
> > +REG32(ROOT_IDR0,            0x0)
> > +    FIELD(ROOT_IDR0, ROOT_IMPL,   0,  1)
> > +    FIELD(ROOT_IDR0, BGTPM,       1,  1)
> > +    FIELD(ROOT_IDR0, RGPTM,       2,  1)
> > +    FIELD(ROOT_IDR0, REALM_IMPL,  3,  1)
> > +    FIELD(ROOT_IDR0, BA_REALM,   22, 10)
> > +
> > +REG32(ROOT_IIDR,             0x8)
> > +REG32(ROOT_CR0,             0x20)
> > +REG32(ROOT_CR0ACK,          0x24)
> > +REG64(ROOT_GPT_BASE,        0x28)
> > +REG64(ROOT_GPT_BASE_CFG,    0x30)
> > +REG64(ROOT_GPF_FAR,         0x38)
> > +REG64(ROOT_GPT_CFG_FAR,     0x40)
> > +REG64(ROOT_TLBI,            0x50)
> > +REG32(ROOT_TLBI_CTRL,       0x58)
> > +REG64(ROOT_GPT_BASE2,       0x60)
> > +REG32(ROOT_GPT_BASE_UPDATE, 0x68)
> > +REG32(ROOT_GPCBW,           0x70)
> this one is 64-bit> +

Good spot, thank you!

> >  /* Commands */
> >  
> >  typedef enum SMMUCommandType {
> > diff --git a/include/hw/arm/smmuv3.h b/include/hw/arm/smmuv3.h
> > index d39fe8850b..a8b354438c 100644
> > --- a/include/hw/arm/smmuv3.h
> > +++ b/include/hw/arm/smmuv3.h
> > @@ -34,6 +34,18 @@ typedef struct SMMUQueue {
> >       uint8_t log2size;
> >  } SMMUQueue;
> >  
> > +typedef struct SMMUv3RootRegBank {
> > +    uint32_t idr0;
> > +    uint32_t iidr;
> > +    uint32_t cr0;
> > +    uint32_t cr0ack;
> > +    uint64_t gpt_base;
> > +    uint64_t gpt_base_cfg;
> > +    uint64_t gpf_far;
> > +    uint64_t gpt_cfg_far;
> > +    uint64_t gpt_base2;
> > +} SMMUv3RootRegBank;
> > +
> so we add some regs in the state but we don't update VMStateDescription. What about migration?>  struct SMMUv3State {

As per the previous email, I've now done migration support and this will 
be in the next patch series.

Thanks again for the review.

Jim

