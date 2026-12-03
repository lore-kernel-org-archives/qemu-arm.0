Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA1E606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 15:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X+RATl21
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ989-0008MX-56; Thu, 03 Dec 2026 10:53:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ987-0008Lr-AB
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:53:55 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ984-0008Tn-VM
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:53:55 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb6860f867so63955e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 07:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313231; x=1796918031; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3becvjHIyR3AydbTgyP9ZzTzNjw7GxbC4B+4Im23/vY=;
 b=X+RATl21+QT2I1jF37ffIy1BulQSOLQMuMYJEdo55BHgJpP+JfbKyP+H2VZpZ0RcfZ
 QrRpbMf7G1v2yXxKRsPgwtO10/eyiN5LsC3e0KNymhX6Q30vPSKxTZTqTWnp+jCcUwPl
 gahiY4xIIpkhDWax2niKeiainw6H5n5EhZajZ3SYkNo4nyBE8JLyxdS8VMpqHRnQNIxD
 PhDBljudvYlfrvMCH5rZzwK71e/N1cPn0xNokxUNS1eT8LZH0tyYpNsMXm/hNNqi2C/V
 Qh9aedLC/IsEQEVPbtXYx1tIYjJvoWFOQHdc+wtBG7K4YWRCULlrhtZ2zy70uWI6T6UX
 SsVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313231; x=1796918031;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3becvjHIyR3AydbTgyP9ZzTzNjw7GxbC4B+4Im23/vY=;
 b=RDlqnq52zlK0Tf2dLDOyWUDvNAtwiurheaXwpTRkKuMieDaJ4HqPZkTdKFuiGr+UlD
 eUJyFQafLctOHPlZqz34x1O/Ydpb40iFfujjkvyIT2qAX//i98jU9RDFfnScyuI/4a6U
 iwM1DgkfuzVYBiyklj5X4QXx9lAjAsrep9SyBZhuYiZ1NoqbPSju1S2kkThFwutOjFBL
 VdPNv+U2fwNTcsRTf29z+GFuDmjmwHTB8mUP9nQxiIFBsD14JxIFX930dTuueDnKwLWS
 VGJfsiCJ1D4TpjL/56RBuJcpFZASsFLKlLoEslwCATwEhak4Swou1aiVyMGCxsYdgsIl
 Kp+A==
X-Forwarded-Encrypted: i=1;
 AL+hErGkoYodkfTnx2wfo/nwQP67DgNmVtD0BFafeTmGHkjHvXoeUG3gecTzgh4+lYAgOmu+5Vh2MK53ZA==@nongnu.org
X-Gm-Message-State: APuU4Z917uXlSFW5C3IW7mdELAfsbo8F606CPWa7sVG1l3xhPvZbow2k
 kRCfkDYMsLl4jg5Mi288s/fYtxuMF7U4iVoXGDD/6ZO2nXvYHYF7ZO12GY7JW0yjYg==
X-Gm-Gg: AZFdTZfqQLW40qvTwmQVGOHdtfBPtUlIIevPu4rTq44LBP5zyg2kmd/xrqnwf2epbeN
 MpJGIeBr8orq+61VV8+56ufTr64xqjnrOB76JEbJyAVJk7v5SfKvuvVlH9VhdA5Mk9/rMF7mDHS
 5PAMEdSdUH2CyBn/L7h4zrNOdyyI6CYH6lBrnjVo370RbIgDc3eVrwNww2M3o9tfxqhMHFShdyb
 hOf1FxbPXUOnGLPsnRCk8hXffIV2ofO6+gzR26ewiGayl7NtgFfRj/RozJgCv5gH80oZ4/5+L+/
 OpG1Q6ZQurccYgWGrnarSI5iFsMzlzvWos2YPFW5yq4rS1CpI2fAJYk+N6v/oK/TUfJi3B7HQv8
 qUH6jLxcQTmXiu9tCcZ51wPCxXRTVU9GWUm1oF4Eq4/pkT41tAAkNmBO3NrQX6KKLEJZ+bMFSK7
 nEwDuXNrOXyGXn1fGwbqzpuHe4+VafoIVQkzAuWcLjQZ0VOBZnbmmWC5kDSJ8hyT6K1umwc2713
 0x580coQjjnCXe/X2pBVKDfTPiybHiZ/yNYGxydJO7BzpEO+3IX+BlFuKKTWIorqFlJ1Oom0a4Z
 TvQ31NECC5RXXBaj2N3Qzxj5rvitELABfK9YeDgH1stg7MW72wnZ4zIOiC4+1D3ib1+lXw==
X-Received: by 2002:a05:600d:8643:10b0:4b6:c939:3bfe with SMTP id
 5b1f17b1804b1-4bbe1ebcfdfmr611765e9.8.1796313231073; 
 Thu, 03 Dec 2026 07:53:51 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2c8csm86118288f8f.2.2026.12.03.07.53.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:53:50 -0800 (PST)
Date: Thu, 3 Dec 2026 15:53:46 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 16/35] hw/arm/smmuv3: Scope configuration invalidation
 by SEC_SID
Message-ID: <axGQivyVIj4YxvX2@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-7-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-7-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=smostafa@google.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.099, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:17:50AM +0800, Tao Tang wrote:
> Configuration cache entries are keyed by device and SEC_SID, but command
> invalidation must also select the matching security state.
> 
> Add SEC_SID-aware configuration cache invalidation helpers and use the
> command queue state and command SSec field when processing CFGI commands.
> Keep full-cache invalidation available for operations that require it.
> Include the issuing and target SEC_SID values in the affected traces.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> ---
>  include/hw/arm/smmu-common.h |  5 +++
>  hw/arm/smmu-common.c         | 82 +++++++++++++++++++++++++++++++++++-
>  hw/arm/smmuv3.c              | 18 ++++----
>  hw/arm/trace-events          |  9 ++--
>  4 files changed, 100 insertions(+), 14 deletions(-)
> 
> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
> index 8e971c28093..49b86cede47 100644
> --- a/include/hw/arm/smmu-common.h
> +++ b/include/hw/arm/smmu-common.h
> @@ -280,7 +280,12 @@ void smmu_iotlb_inv_ipa(SMMUState *s, int vmid, dma_addr_t ipa, uint8_t tg,
>                          uint64_t num_pages, uint8_t ttl,
>                          SMMUSecSID sec_sid);
>  void smmu_configs_inv_sid_range(SMMUState *s, SMMUSIDRange sid_range);
> +void smmu_configs_inv_sid_range_by_sec_sid(SMMUState *s,
> +                                           SMMUSIDRange sid_range,
> +                                           SMMUSecSID sec_sid);
>  void smmu_configs_inv_sdev(SMMUState *s, SMMUDevice *sdev);
> +void smmu_configs_inv_sdev_by_sec_sid(SMMUState *s, SMMUDevice *sdev,
> +                                      SMMUSecSID sec_sid);

Now smmu_configs_inv_sdev() and smmu_configs_inv_sid_range() are
dead code.

Would it make sense to keep those and pass sec_id as an argument
instead of adding new functions? (also keeping trace points as is)

Thanks,
Mostafa

>  /* Unmap the range of all the notifiers registered to any IOMMU mr */
>  void smmu_inv_notifiers_all(SMMUState *s);
>  
> diff --git a/hw/arm/smmu-common.c b/hw/arm/smmu-common.c
> index 9c172fbb765..f6ad89208ac 100644
> --- a/hw/arm/smmu-common.c
> +++ b/hw/arm/smmu-common.c
> @@ -303,6 +303,16 @@ static gboolean smmu_hash_remove_by_vmid_ipa(gpointer key, gpointer value,
>             ((entry->iova & ~info->mask) == info->iova);
>  }
>  
> +typedef struct SMMUConfigInvRangeInfo {
> +    SMMUSIDRange sid_range;
> +    SMMUSecSID sec_sid;
> +} SMMUConfigInvRangeInfo;
> +
> +typedef struct SMMUConfigInvSdevInfo {
> +    SMMUDevice *sdev;
> +    SMMUSecSID sec_sid;
> +} SMMUConfigInvSdevInfo;
> +
>  static gboolean
>  smmu_hash_remove_by_sid_range(gpointer key, gpointer value, gpointer user_data)
>  {
> @@ -314,7 +324,26 @@ smmu_hash_remove_by_sid_range(gpointer key, gpointer value, gpointer user_data)
>      if (sid < sid_range->start || sid > sid_range->end) {
>          return false;
>      }
> -    trace_smmu_config_cache_inv(sid);
> +    trace_smmu_config_cache_inv(config_key->sec_sid, sid);
> +    return true;
> +}
> +
> +static gboolean
> +smmu_hash_remove_by_sid_range_sec(gpointer key, gpointer value,
> +                                  gpointer user_data)
> +{
> +    SMMUConfigKey *config_key = (SMMUConfigKey *)key;
> +    SMMUConfigInvRangeInfo *info = (SMMUConfigInvRangeInfo *)user_data;
> +    SMMUDevice *sdev = config_key->sdev;
> +    uint32_t sid = smmu_get_sid(sdev);
> +
> +    if (config_key->sec_sid != info->sec_sid) {
> +        return false;
> +    }
> +    if (sid < info->sid_range.start || sid > info->sid_range.end) {
> +        return false;
> +    }
> +    trace_smmu_config_cache_inv(config_key->sec_sid, sid);
>      return true;
>  }
>  
> @@ -325,6 +354,23 @@ void smmu_configs_inv_sid_range(SMMUState *s, SMMUSIDRange sid_range)
>                                  &sid_range);
>  }
>  
> +void smmu_configs_inv_sid_range_by_sec_sid(SMMUState *s,
> +                                           SMMUSIDRange sid_range,
> +                                           SMMUSecSID sec_sid)
> +{
> +    SMMUConfigInvRangeInfo info = {
> +        .sid_range = sid_range,
> +        .sec_sid = sec_sid,
> +    };
> +
> +    g_assert(sec_sid < SMMU_SEC_SID_NUM);
> +
> +    trace_smmu_configs_inv_sid_range_by_sec_sid(sec_sid, sid_range.start,
> +                                                sid_range.end);
> +    g_hash_table_foreach_remove(s->configs, smmu_hash_remove_by_sid_range_sec,
> +                                &info);
> +}
> +
>  static gboolean smmu_hash_remove_by_sdev(gpointer key, gpointer value,
>                                           gpointer user_data)
>  {
> @@ -334,7 +380,25 @@ static gboolean smmu_hash_remove_by_sdev(gpointer key, gpointer value,
>      if (config_key->sdev != target) {
>          return false;
>      }
> -    trace_smmu_config_cache_inv(smmu_get_sid(target));
> +    trace_smmu_config_cache_inv(config_key->sec_sid,
> +                                smmu_get_sid(target));
> +    return true;
> +}
> +
> +static gboolean smmu_hash_remove_by_sdev_sec(gpointer key, gpointer value,
> +                                             gpointer user_data)
> +{
> +    SMMUConfigKey *config_key = (SMMUConfigKey *)key;
> +    SMMUConfigInvSdevInfo *info = (SMMUConfigInvSdevInfo *)user_data;
> +
> +    if (config_key->sdev != info->sdev) {
> +        return false;
> +    }
> +    if (config_key->sec_sid != info->sec_sid) {
> +        return false;
> +    }
> +    trace_smmu_config_cache_inv(config_key->sec_sid,
> +                                smmu_get_sid(info->sdev));
>      return true;
>  }
>  
> @@ -343,6 +407,20 @@ void smmu_configs_inv_sdev(SMMUState *s, SMMUDevice *sdev)
>      g_hash_table_foreach_remove(s->configs, smmu_hash_remove_by_sdev, sdev);
>  }
>  
> +void smmu_configs_inv_sdev_by_sec_sid(SMMUState *s, SMMUDevice *sdev,
> +                                      SMMUSecSID sec_sid)
> +{
> +    SMMUConfigInvSdevInfo info = {
> +        .sdev = sdev,
> +        .sec_sid = sec_sid,
> +    };
> +
> +    g_assert(sec_sid < SMMU_SEC_SID_NUM);
> +
> +    g_hash_table_foreach_remove(s->configs, smmu_hash_remove_by_sdev_sec,
> +                                &info);
> +}
> +
>  void smmu_iotlb_inv_iova(SMMUState *s, int asid, int vmid, dma_addr_t iova,
>                           uint8_t tg, uint64_t num_pages, uint8_t ttl,
>                           SMMUSecSID sec_sid)
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index ce00461210b..41fa7271d8d 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -998,12 +998,13 @@ static SMMUTransCfg *smmuv3_get_config(SMMUDevice *sdev, SMMUEventInfo *event,
>      return cfg;
>  }
>  
> -static void smmuv3_flush_config(SMMUDevice *sdev)
> +static void smmuv3_flush_config_by_sec_sid(SMMUDevice *sdev,
> +                                           SMMUSecSID sec_sid)
>  {
>      SMMUv3State *s = sdev->smmu;
>      SMMUState *bc = &s->smmu_state;
>  
> -    smmu_configs_inv_sdev(bc, sdev);
> +    smmu_configs_inv_sdev_by_sec_sid(bc, sdev, sec_sid);
>  }
>  
>  /* Do translation with TLB lookup. */
> @@ -1472,12 +1473,12 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>                  break;
>              }
>  
> -            trace_smmuv3_cmdq_cfgi_ste(sid);
> +            trace_smmuv3_cmdq_cfgi_ste(sec_sid, ssec, sid);
>              if (!smmuv3_accel_install_ste(s, sdev, sid, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> -            smmuv3_flush_config(sdev);
> +            smmuv3_flush_config_by_sec_sid(sdev, ssec);
>  
>              break;
>          }
> @@ -1491,12 +1492,13 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              sid_range.start = sid & ~mask;
>              sid_range.end = sid_range.start + mask;
>  
> -            trace_smmuv3_cmdq_cfgi_ste_range(sid_range.start, sid_range.end);
> +            trace_smmuv3_cmdq_cfgi_ste_range(sec_sid, ssec,
> +                                             sid_range.start, sid_range.end);
>              if (!smmuv3_accel_install_ste_range(s, &sid_range, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> -            smmu_configs_inv_sid_range(bs, sid_range);
> +            smmu_configs_inv_sid_range_by_sec_sid(bs, sid_range, ssec);
>              break;
>          }
>          case SMMU_CMD_CFGI_CD:
> @@ -1518,8 +1520,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>                  break;
>              }
>  
> -            trace_smmuv3_cmdq_cfgi_cd(sid);
> -            smmuv3_flush_config(sdev);
> +            trace_smmuv3_cmdq_cfgi_cd(sec_sid, ssec, sid);
> +            smmuv3_flush_config_by_sec_sid(sdev, ssec);
>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, sdev, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
> diff --git a/hw/arm/trace-events b/hw/arm/trace-events
> index 8a14daa9252..ea525a81b3f 100644
> --- a/hw/arm/trace-events
> +++ b/hw/arm/trace-events
> @@ -24,7 +24,8 @@ smmu_iotlb_inv_vmid(int sec_sid, int vmid) "IOTLB invalidate sec_sid=%d vmid=%d"
>  smmu_iotlb_inv_vmid_s1(int sec_sid, int vmid) "IOTLB invalidate S1 sec_sid=%d vmid=%d"
>  smmu_iotlb_inv_iova(int sec_sid, int asid, uint64_t addr) "IOTLB invalidate sec_sid=%d asid=%d addr=0x%"PRIx64
>  smmu_configs_inv_sid_range(uint32_t start, uint32_t end) "Config cache INV SID range from 0x%x to 0x%x"
> -smmu_config_cache_inv(uint32_t sid) "Config cache INV for sid=0x%x"
> +smmu_configs_inv_sid_range_by_sec_sid(int sec_sid, uint32_t start, uint32_t end) "Config cache INV sec_sid=%d SID range from 0x%x to 0x%x"
> +smmu_config_cache_inv(int sec_sid, uint32_t sid) "Config cache INV sec_sid=%d sid=0x%x"
>  smmu_inv_notifiers_mr(const char *name) "iommu mr=%s"
>  smmu_iotlb_lookup_hit(int sec_sid, int asid, int vmid, uint64_t addr, uint32_t hit, uint32_t miss, uint32_t p) "IOTLB cache HIT sec_sid=%d asid=%d vmid=%d addr=0x%"PRIx64" hit=%d miss=%d hit rate=%d"
>  smmu_iotlb_lookup_miss(int sec_sid, int asid, int vmid, uint64_t addr, uint32_t hit, uint32_t miss, uint32_t p) "IOTLB cache MISS sec_sid=%d asid=%d vmid=%d addr=0x%"PRIx64" hit=%d miss=%d hit rate=%d"
> @@ -52,9 +53,9 @@ smmuv3_translate_success(const char *n, uint16_t sid, uint64_t iova, uint64_t tr
>  smmuv3_get_cd(uint64_t addr) "CD addr: 0x%"PRIx64
>  smmuv3_decode_cd(uint32_t oas) "oas=%d"
>  smmuv3_decode_cd_tt(int i, uint32_t tsz, uint64_t ttb, uint32_t granule_sz, bool had) "TT[%d]:tsz:%d ttb:0x%"PRIx64" granule_sz:%d had:%d"
> -smmuv3_cmdq_cfgi_ste(int streamid) "streamid= 0x%x"
> -smmuv3_cmdq_cfgi_ste_range(int start, int end) "start=0x%x - end=0x%x"
> -smmuv3_cmdq_cfgi_cd(uint32_t sid) "sid=0x%x"
> +smmuv3_cmdq_cfgi_ste(int sec_sid, int ssec, int streamid) "cmdq_sec_sid=%d ssec=%d streamid=0x%x"
> +smmuv3_cmdq_cfgi_ste_range(int sec_sid, int ssec, int start, int end) "cmdq_sec_sid=%d ssec=%d start=0x%x - end=0x%x"
> +smmuv3_cmdq_cfgi_cd(int sec_sid, int ssec, uint32_t sid) "cmdq_sec_sid=%d ssec=%d sid=0x%x"
>  smmuv3_config_cache_hit(uint32_t sid, uint32_t hits, uint32_t misses, uint32_t perc) "Config cache HIT for sid=0x%x (hits=%d, misses=%d, hit rate=%d)"
>  smmuv3_config_cache_miss(uint32_t sid, uint32_t hits, uint32_t misses, uint32_t perc) "Config cache MISS for sid=0x%x (hits=%d, misses=%d, hit rate=%d)"
>  smmuv3_range_inval(int sec_sid, int vmid, int asid, uint64_t addr, uint8_t tg, uint64_t num_pages, uint8_t ttl, bool leaf, int stage) "sec_sid=%d vmid=%d asid=%d addr=0x%"PRIx64" tg=%d num_pages=0x%"PRIx64" ttl=%d leaf=%d stage=%d"
> -- 
> 2.34.1
> 

