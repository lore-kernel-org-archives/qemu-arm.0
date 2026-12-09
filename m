Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C880606A32F
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 11:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lI0fb0ig
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbGBs-0006Tj-1X; Wed, 09 Dec 2026 06:50:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xbGBr-0006TT-Es
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 06:50:31 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xbGBh-0007Jp-57
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 06:50:22 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb845433b8so41515e9.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 03:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796817019; x=1797421819; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ArYjN2lKIt5oDBFkFQvJ5zhhIg0Vm6T7aoJCRjp6XI4=;
 b=lI0fb0igcyWOu59Zqlm3N4VqO60JAD1ipP8EXR8cz65ymhvoZh+oyBk5XkcDCGiJXd
 CdLvs5tkIDgIe581EVWfqu8ypLYqDpOkdxIlqNgpC5W7CBUswAUDomfWTkopDYujqjgt
 euRNc40Tc0hcxWh8mKJjM+unXe5asQBAIviwePPjC6uvIID64sFQvfMw+SqIcikMMMTu
 BcvWypTdp+u+ftxWkHHEFZWkBVi6Cyatrs7p34Iz31uRT4jsuJt81tQO5L8rkFvBm6FH
 xK+HEzajyrwUIy9+C1NBHV21EpVLbEyASit0azADdPsegphcPzm7hpivAzZGYbsHSAN0
 FUfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796817019; x=1797421819;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ArYjN2lKIt5oDBFkFQvJ5zhhIg0Vm6T7aoJCRjp6XI4=;
 b=PliVwM4+PA92CgrTFDv0WonbDnmJAQxleEOY/25KrsMmzNwMuT4AapnmXl+Jx9pmpN
 F8St5ydkChC+ssC/JK3juZ4oQNRV3dZJoPGocMcyjjY9sW9iMyQphYziwjpCfmgC5ygO
 SNXoP1Rj/30z28sMMLIk5MW0DDZzkECrdQybHCjj+64cyPjSEXBl2XEz7IlGctdCwwDP
 hnpAFBR+y2eOuWGFcxjikIYIf6y4AMiwNRr5vV4TX2RgsBY2I77RczMDPgMT8OSbK6F+
 UBVLc96zwDXInkaVtmGBaHDvFgcMDIk12PbRMVeWmx7Ukp7mQWfdodiHIZ7zNFTCwoU+
 gTPA==
X-Forwarded-Encrypted: i=1;
 AL+hErE52hkXtW/+yIXghw0qJcph6RfqDpFAYXb3OaPob1D8yxTB7aU3Dqooc+0LKvH4aUr4SLRBNFv/hQ==@nongnu.org
X-Gm-Message-State: APuU4Z/ZT681Lb6OAsoFDqGvwcHQMLYkHFXHWxryL8iP0gXmFvPwt3dW
 jSubkJ5K8J/xhGzH1zGORMl3Boykz+tyhng3kRVkaJiRq3KVAVJ+rsJQNftXw+uHxw==
X-Gm-Gg: AZFdTZdp3ZNUrfx6J0cyA4S0j5dYxh/vqkEAKmmVRno8Coq3YATsP4MgGyMCj3izqAp
 j4PRam+vcVdanW8d+Kjjw6if86MLLJ+RrjfmJmAUe7Zd4Rz/OnWe0z69n2myNgd0TmCpCqMeX9j
 Khrp605hLXZSiiPo6rt6CewdTMeFOpnE8cVOYBtd6EMxwv1wtQsq1d60QSavLJsV6adQD0TyS1U
 HR4tANqJETlqTn+9WO36bW5iprLD+QNMC8ppANXEWd28u2UoLwRNG12fm86ebXCypKg8JOnyKuB
 d7N0zKeNZCs8OmuT1Y3unczoSuLi9oWGcM2s/kreqBaVL0UXR4l2ykhdEM/dyMiPRWW0q98vJJ2
 7DrHc0m4TuZeP51SF/ok9+Ec3rDvtgSS+Q4429v7GbdqYsRJ581nc2X18jBSiOZlknW8S6fxC9U
 4tL14EX2sY0dOu93yFi2Va8SbwEN5xW0FP30pglBco9qe/ZzzFuWcbCrauUYPCUZpAue92KPK0W
 da5YQ1dlgu+D33vFqOaHMs5GCLlSoI9pYF6Ie2dgImbJoEAVy3PcBTElDAXYyvfzfrws/kMydsL
 H2KzQ6/w+VBmZ/Lz8FA1bWtalZe5SgZeaT9sRYfm24jw8M9VMpTTK4aZxxPdnXW0iSjG18OSpY0
 29VoAqZdltfb/mQ2xPNaYKhuAQeVeKdIrBxSX
X-Received: by 2002:a05:600c:178a:b0:4b6:c939:3bfe with SMTP id
 5b1f17b1804b1-4bc0f770e55mr233665e9.8.1796817019024; 
 Wed, 09 Dec 2026 03:50:19 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com.
 [35.189.192.250]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f47ee30sm20344125e9.4.2026.12.09.03.50.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:50:18 -0800 (PST)
Date: Wed, 9 Dec 2026 11:50:11 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Eric Auger <eauger@redhat.com>
Cc: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 28/35] hw/arm/smmuv3: Implement SMMU_S_INIT register
Message-ID: <axlAc3_uMOV4WfSh@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161944.3648321-1-tangtao1634@phytium.com.cn>
 <axHaBrROQp16-43y@google.com>
 <aec48a85-315f-4d61-9993-f8e3af214cb8@redhat.com>
 <aabbacea-80eb-4dd5-a333-2d90445360d9@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aabbacea-80eb-4dd5-a333-2d90445360d9@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=smostafa@google.com; helo=mail-wm1-x330.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.178,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.299, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:40:09AM +0100, Eric Auger wrote:
> 
> 
> On 12/9/26 10:35 AM, Eric Auger wrote:
> > 
> > 
> > On 12/3/26 10:07 PM, Mostafa Saleh wrote:
> >> On Sun, Nov 15, 2026 at 12:19:44AM +0800, Tao Tang wrote:
> >>> Implement read/write handlers for the SMMU_S_INIT Secure-only register.
> >>>
> >>> Writing INV_ALL provides a mechanism for software to perform a global
> >>> invalidation of ALL caches within the SMMU, including IOTLBs and
> >>> configuration caches across all security states.
> >>>
> >>> The MMIO dispatcher decodes the target register bank from the offset and
> >>> normalizes Secure-window offsets by subtracting SMMU_SECURE_REG_START
> >>> before switching on the bank-local offset. S_INIT is a Secure-only
> >>> register and its A_S_INIT constant is an absolute Secure-window offset,
> >>> so the handler matches it using A_S_INIT - SMMU_SECURE_REG_START and
> >>> rejects accesses through Non-secure banks.
> >>>
> >>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> >>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> >>> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> >>> ---
> >>>  hw/arm/smmuv3.c     | 37 +++++++++++++++++++++++++++++++++++++
> >>>  hw/arm/trace-events |  1 +
> >>>  2 files changed, 38 insertions(+)
> >>>
> >>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> >>> index 97a8663349e..5c3d8b4bd98 100644
> >>> --- a/hw/arm/smmuv3.c
> >>> +++ b/hw/arm/smmuv3.c
> >>> @@ -402,6 +402,23 @@ static int smmu_get_ste(SMMUv3State *s, dma_addr_t addr, STE *buf,
> >>>  
> >>>  }
> >>>  
> >>> +static void smmuv3_invalidate_all_caches(SMMUv3State *s)
> >>> +{
> >>> +    SMMUState *bs = &s->smmu_state;
> >>> +    QEMU_LOCK_GUARD(&s->mutex);
> >>> +
> >>> +    trace_smmuv3_invalidate_all_caches();
> >>> +
> >>> +    /* Clear all cached configs including STE and CD */
> >>> +    if (bs->configs) {
> >>> +        g_hash_table_remove_all(bs->configs);
> >>> +    }
> >>> +
> >>> +    /* Invalidate all SMMU IOTLB entries */
> >>> +    smmu_inv_notifiers_all(&s->smmu_state);
> >>> +    smmu_iotlb_inv_all(bs);
> >>> +}
> >>> +
> >>>  static SMMUTranslationStatus smmuv3_do_translate(SMMUv3State *s, hwaddr addr,
> >>>                                                   SMMUTransCfg *cfg,
> >>>                                                   SMMUEventInfo *event,
> >>> @@ -2005,7 +2022,21 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
> >>>      case A_EVENTQ_IRQ_CFG1:
> >>>      case A_EVENTQ_IRQ_CFG2:
> >>>          return MEMTX_OK;
> >>> +    case A_S_INIT - SMMU_SECURE_REG_START:
> >>> +        if (reg_sec_sid != SMMU_SEC_SID_S) {
> >>> +            goto unhandled;
> >>> +        }
> >>
> >> Do we need these checks? Can't that be handled in smmuv3_reg_is_raz_wi()
> > 
> > Spec says: "This register is present only when SMMU_S_IDR1.SECURE_IMPL == 1. Otherwise, direct accesses to
> > SMMU_S_INIT are RES0."
> 
> 
> sorry I meant on the read path. On the write path, some check is needed

Sorry, my reply was poorly written, we need the checks, but these should
be consolidated in one place, which was smmuv3_reg_is_raz_wi() before
this patch which open codes another version in smmu_writel() so my
suggestion is to add a case in smmuv3_reg_is_raz_wi() and remove this.

Thanks,
Mostafa

> 
> Eric
> 
> > 
> > so I don't think we need it at all
> > 
> > Besides
> > Reviewed-by: Eric Auger <eric.auger@redhat.com>
> > 
> > Eric
> > 
> > 
> >> instead. Otherwise:
> >> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> >>
> >> Thanks,
> >> Mostafa
> >>
> >>> +        if (data & R_S_INIT_INV_ALL_MASK) {
> >>> +            /*
> >>> +             * Complete synchronously, including when SMMUEN is set. Root
> >>> +             * and GPC are not implemented; GPCEN must gate this operation
> >>> +             * when that support is added.
> >>> +             */
> >>> +            smmuv3_invalidate_all_caches(s);
> >>> +        }
> >>> +        break;
> >>>      default:
> >>> +    unhandled:
> >>>          qemu_log_mask(LOG_UNIMP,
> >>>                        "%s Unexpected 32-bit access to 0x%"PRIx64" (WI)\n",
> >>>                        __func__, offset);
> >>> @@ -2186,6 +2217,12 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
> >>>      case A_EVENTQ_IRQ_CFG2:
> >>>          *data = 0;
> >>>          return MEMTX_OK;
> >>> +    case A_S_INIT - SMMU_SECURE_REG_START:
> >>> +        if (reg_sec_sid != SMMU_SEC_SID_S) {
> >>> +            goto unhandled;
> >>> +        }
> >>> +        *data = 0;
> >>> +        return MEMTX_OK;
> >>>      default:
> >>>      unhandled:
> >>>          *data = 0;
> >>> diff --git a/hw/arm/trace-events b/hw/arm/trace-events
> >>> index 4130d16fad5..143f91a03e2 100644
> >>> --- a/hw/arm/trace-events
> >>> +++ b/hw/arm/trace-events
> >>> @@ -67,6 +67,7 @@ smmuv3_cmdq_tlbi_s12_vmid(int vmid) "vmid=%d"
> >>>  smmuv3_notify_flag_add(const char *iommu) "ADD SMMUNotifier node for iommu mr=%s"
> >>>  smmuv3_notify_flag_del(const char *iommu) "DEL SMMUNotifier node for iommu mr=%s"
> >>>  smmuv3_inv_notifiers_iova(const char *name, int asid, int vmid, uint64_t iova, uint8_t tg, uint64_t num_pages, int stage) "iommu mr=%s asid=%d vmid=%d iova=0x%"PRIx64" tg=%d num_pages=0x%"PRIx64" stage=%d"
> >>> +smmuv3_invalidate_all_caches(void) "Invalidate all SMMU caches and TLBs"
> >>>  smmu_reset_exit(void) ""
> >>>  
> >>>  #smmuv3-accel.c
> >>> -- 
> >>> 2.34.1
> >>>
> >>
> > 
> 

