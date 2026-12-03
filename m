Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345AC606A32D
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 15:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YuEXaSmm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ97T-0007TM-1e; Thu, 03 Dec 2026 10:53:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ97I-0007Fc-PK
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:53:08 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ97H-0004kY-2z
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:53:04 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb5b33e2ffso43385e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 07:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313180; x=1796917980; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3NwSe/W0cDVQeK+7bEKYLbqIZIBiXwlvIHdtRIsH/cU=;
 b=YuEXaSmm1te7tkZDQt28QgAS9Ao7bbTBy71bSgdigjYKsx7VA15Huj7gJ4lE0md/iC
 ShviHLmJju2DQtf1L5dV/lRzYjlvG8/oIp92MvrgpzOMtOBya6moPwbZk3mRO0AIDGZY
 i9pGeoE+4nlpH0ZM0auoG8XDx8CS/2o1dqhb+PSRrT1DGg7fc8UfPTfRsrMxxDXyG0W3
 1YcsDwBGBKDB6XrVwOvJMlRWOSv3R2g6nRtD/Csv2xQZM12Ed2XyX4SiE8TiWULbY8NY
 RP12VurS9anP7yK0boWTqMwvdD38S6hI1Sa6g8Jpn/mMfyYslb3k1Bvcp/6Zvjf3rGH8
 qT6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313180; x=1796917980;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3NwSe/W0cDVQeK+7bEKYLbqIZIBiXwlvIHdtRIsH/cU=;
 b=yrQ776fFpR6p84mgK8AAoiP3Cu/+MR3brou5SpCZd2oz/H+4lue/cfCufbBkwXoBuc
 XJN3Sqv7dpiloqjuzmVcMlb9N5lmq+6dimWkZMRAld5JcQb/oRTNmQQ3v/73FzHVa6p3
 xt+LXJOc6VnDBJJn8sPb0+RphOa89DhqdLmQGwJOeYqS5NMoAiDOtpw8Z+Vx5bA4SghN
 e8q2TjUEZXPJKRQCwc+mnkZh+7ps7XK9vKQJdMQhFz5mYHybyiD47FJ063vLf3YjpO1h
 y9TFtp10tDGP8kkh3XigC8R8daP+BnSR0c3iPoQA8xAKjsoyurR526v+faez4HkQpqWh
 7wVw==
X-Forwarded-Encrypted: i=1;
 AL+hErFomTeail6CVrnq6o8oXWZertrpJt4IHNY8Y5kKOPJnCxLgXtZDqyFnarwHuidkAmRw7YwVUVKjYQ==@nongnu.org
X-Gm-Message-State: APuU4Z/IK2KNF1zuISdz37/zAw8/qiUmi1I9+Sa8HmaU4dKKVG8xKSYf
 ivoffNwKCh4bfG78lAP9LovySV11jxwgDa/tFjuZOsa5nO70Q56hlq2sicRmXzj08w==
X-Gm-Gg: AZFdTZcGxrCzNjUxATiUfiT0voGGzHVz2fIINrWEmZNy9Gwo9u7rcgA2eQT37ZJNE5w
 BRq2Zo8poQjAJYfwEArM7eSFoEREi6y9tjfElTFJC2VUgH7+6wL7cIVM5RkgGO1/JmNuuJUhMWn
 Rtvbcp5nMcpB/1DA2PLLMP9rE5b+LGsVVM8OhdAhDCJ6KrwjadC6Z010/cXEKDM6rrG4qSmf20W
 GmA6SZwYQ36k039aY4eqfKu9aARpk6NpFZe3CE5bO883CJHdE6gHArKg7ODVox495Ck6aTLpMjz
 vGV8Vhz9eouslhcN9hJsCgI/aYn5d8M2KICOR3AF8LFl/XcHk5mWOO+tWJIqs0S5IVA3/QdK84Z
 Zj2bi3TWTj1BqiuF+6Jbu2237cUuH6jm0saf2uqLw0RCH5wI7i7EWjnvkFaHimhIgRHJr6j2SCp
 y7yplM9PNunZeVvWHhFrPOPId4+jI6VnpvtrZNAPNr6xKTbMtLXvXUClguZgWfwsUrzY/Eoa89e
 3FTBHtSN4szQ1Rda7QJM4tVRMK94+kdbNYQYqz8WNB5KPVrTqWcEfpO7u9pLekzgDXqoSooILUs
 UyR03w+OzrOYA96u4G87M0eK4XgjGsHIkZfGVxf/sKt4LWD2iR04Et1CwCn3iTPbrWYhQA==
X-Received: by 2002:a05:600d:a:b0:4a1:d2f2:9fbd with SMTP id
 5b1f17b1804b1-4bbe21b7993mr961485e9.0.1796313179460; 
 Thu, 03 Dec 2026 07:52:59 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906e4ce6sm790300935e9.4.2026.12.03.07.52.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:52:58 -0800 (PST)
Date: Thu, 3 Dec 2026 15:52:54 +0000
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
Subject: Re: [PATCH v6 15/35] hw/arm/smmuv3: Limit IOMMU notifications to
 Non-secure targets
Message-ID: <axGQVtSxeJhNB1Kh@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-6-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-6-tangtao1634@phytium.com.cn>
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
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:17:49AM +0800, Tao Tang wrote:
> IOMMU notifiers are supported only for Non-secure devices. Add a wrapper
> for full invalidation notifications and filter range notifications by
> the target SEC_SID before walking the registered notifier list.
> 
> Keep the underlying common notifier helpers unchanged. Command handlers
> can then select whether to notify according to the invalidation target.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>

Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  hw/arm/smmuv3.c | 27 +++++++++++++++++++++------
>  1 file changed, 21 insertions(+), 6 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index f7ca3859bc2..ce00461210b 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1307,10 +1307,16 @@ static void smmuv3_notify_iova(IOMMUMemoryRegion *mr,
>  /* invalidate an asid/vmid/iova range tuple in all mr's */
>  static void smmuv3_inv_notifiers_iova(SMMUState *s, int asid, int vmid,
>                                        dma_addr_t iova, uint8_t tg,
> -                                      uint64_t num_pages, int stage)
> +                                      uint64_t num_pages, int stage,
> +                                      SMMUSecSID sec_sid)
>  {
>      SMMUDevice *sdev;
>  
> +    /* IOMMU notifiers are supported only for Non-secure devices. */
> +    if (sec_sid != SMMU_SEC_SID_NS) {
> +        return;
> +    }
> +
>      QLIST_FOREACH(sdev, &s->devices_with_notifiers, next) {
>          IOMMUMemoryRegion *mr = &sdev->iommu;
>          IOMMUNotifier *n;
> @@ -1324,6 +1330,14 @@ static void smmuv3_inv_notifiers_iova(SMMUState *s, int asid, int vmid,
>      }
>  }
>  
> +static void smmuv3_inv_notifiers_all(SMMUState *s, SMMUSecSID sec_sid)
> +{
> +    /* IOMMU notifiers are supported only for Non-secure devices. */
> +    if (sec_sid == SMMU_SEC_SID_NS) {
> +        smmu_inv_notifiers_all(s);
> +    }
> +}
> +
>  static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>                                 SMMUSecSID sec_sid)
>  {
> @@ -1352,7 +1366,8 @@ static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>      if (!tg) {
>          trace_smmuv3_range_inval(sec_sid, vmid, asid, addr,
>                                   tg, 1, ttl, leaf, stage);
> -        smmuv3_inv_notifiers_iova(s, asid, vmid, addr, tg, 1, stage);
> +        smmuv3_inv_notifiers_iova(s, asid, vmid, addr, tg, 1, stage,
> +                                  sec_sid);
>          if (stage == SMMU_STAGE_1) {
>              smmu_iotlb_inv_iova(s, asid, vmid, addr, tg, 1, ttl, sec_sid);
>          } else {
> @@ -1376,7 +1391,7 @@ static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>          trace_smmuv3_range_inval(sec_sid, vmid, asid, addr, tg,
>                                   num_pages, ttl, leaf, stage);
>          smmuv3_inv_notifiers_iova(s, asid, vmid, addr, tg,
> -                                  num_pages, stage);
> +                                  num_pages, stage, sec_sid);
>          if (stage == SMMU_STAGE_1) {
>              smmu_iotlb_inv_iova(s, asid, vmid, addr, tg,
>                                  num_pages, ttl, sec_sid);
> @@ -1530,7 +1545,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              }
>  
>              trace_smmuv3_cmdq_tlbi_nh_asid(sec_sid, asid);
> -            smmu_inv_notifiers_all(&s->smmu_state);
> +            smmuv3_inv_notifiers_all(bs, sec_sid);
>              smmu_iotlb_inv_asid_vmid(bs, asid, vmid, sec_sid);
>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
> @@ -1561,7 +1576,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>          }
>          case SMMU_CMD_TLBI_NSNH_ALL:
>              trace_smmuv3_cmdq_tlbi_nsnh();
> -            smmu_inv_notifiers_all(&s->smmu_state);
> +            smmuv3_inv_notifiers_all(bs, SMMU_SEC_SID_NS);
>              smmu_iotlb_inv_all(bs);
>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
> @@ -1590,7 +1605,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              }
>  
>              trace_smmuv3_cmdq_tlbi_s12_vmid(vmid);
> -            smmu_inv_notifiers_all(&s->smmu_state);
> +            smmuv3_inv_notifiers_all(bs, SMMU_SEC_SID_NS);
>              smmu_iotlb_inv_vmid(bs, vmid, SMMU_SEC_SID_NS);
>              break;
>          }
> -- 
> 2.34.1
> 

