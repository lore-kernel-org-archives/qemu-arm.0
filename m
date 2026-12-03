Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAC1606A33B
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 15:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BN/7c9aI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ9BV-000485-R3; Thu, 03 Dec 2026 10:57:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9BR-00047F-Im
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:57:21 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9BP-0002RJ-Jl
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 10:57:21 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bb845433b8so58205e9.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 07:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313438; x=1796918238; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=42zpit4DbTDzfILUBNE+UdmAns0wnwuQhJVkCOnzwTY=;
 b=BN/7c9aIrKzNBNeEGnt3Hf8sG68DV0O7wYw8PeBv3scu7tY3gzqFx9ELbl8DIZ0V/G
 /zXsS9lNLAPtKeHNPNQMp0KYmdZ7XTSxJinmRNPGoXGxdIax5ypfkoKVopup0eMW1q4T
 flLJDTfsoO2Oz9jpXV2OwQjgCM3TQdEXr1Baf6SoHaZDzL3eXPBZYeCgLxGpDo4xfFWp
 di2gie5+HNpDn714P8+1EAZ6+ZtefXBqnkv2YdFSWsQv9AFKHKKsTjlg+Opjmq9TH7vT
 FsWbH6owfrN5uChYtOskmONwaVy1h0jaQzr/760384/EmyfqCjFliv3Y5N7zZLjQ04sO
 ZIYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313438; x=1796918238;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=42zpit4DbTDzfILUBNE+UdmAns0wnwuQhJVkCOnzwTY=;
 b=Y/5uRZDm8Wllhs5axqfxZWPYXn12y0FlckgZvEciWbhE0ezcXZrIoCen5DJUpEWvt0
 LmwABR16pO9V5iKq49SNYZKfAH3di6Pa5hHO9+6QvfgZnBDohdFiO+I4eDj+1GTabEuy
 zCponybwD0Hh4SmjT9Hx1PVj74WoQLt/RsFTQv81At6ourMbeNwaywt7TqJjhyJomz0E
 Q4/vEeDDJx4urXOdG6PQBCA6TBhwE5oFFK807W8V9LKerfVlnhkuLMZeu1qKFE96ARCn
 X8gTOKfmEgy2+BPSZBKBZ/IfvwH7DI2AHApc5FzetjzaiZq/GtjivdTzCeWftHwaPNo0
 rb0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGnte6/X5Ly6WRqNk0GcOlhmAmlUHHDss+lsLtLDZX386qeMBCXUwN+j2Y5eC4OYcAoUztOZnnjKw==@nongnu.org
X-Gm-Message-State: APuU4Z/pdzeAlF2Hal0iqbukZBlptmxTdTqZdeJ+S/s5gn/2na9raOvu
 Vq72dH8r4UzIBBACGoGlqwRU9IigNyrzz2Z7CY6UfnAxOysb5EUok8AScgW8aGbUJRf8l5oMku7
 IFVa3tQ==
X-Gm-Gg: AZFdTZdpAW7ILlOMqsErOGJwzxTN0xZ3rJiKYmUUV5AGNkkKF64UUCP7GJ4r8XNedgG
 bWWSQFaS/RIMYV6CDg5A5Yi8b72yXLqUIMtzyWUEkxS+p3bRuJjy0IBsvhA0ux1bjbUiZ/kYrQm
 m5PLTJEy359qmKA/TFARU9qZsmxvpcZT1ujzxCYOnrXCXrJ2QRrGH0LKDbfB/6JJ9Nkr/KyUgJd
 +1YF+1dM6unl0G7eNuLT0pi49Di4UCpPaa1sfL+OvP93hNr6cECi7T9WTxUc96f420ocs0nhlX6
 /uTGtCMdXJzBtjDnHnjkVP67zjqvVcsCbDckiaS7hecmlgJWmZp2xueH0jUh2B52fpEBh18Jg4j
 oUac7JE18J/4X2kyAgRrVyxHPN5lCwrWAWOo/Om9a8q0Ya9TPFzcVSSTCaewdykCArdBGw8q74N
 ZK07nvbAGTtp5tNE87jUNWqkgymBRMXO/g9mxnxyoSNoWeKIIUv7Pr4+N/DRPDymAhHSDdRMIW8
 /NUNkJS1m3t+207l/YFZW5AcuOTjmvVUcbgHd70xYOlZ+JYDmSGydW+1FsDLwiRr93IPcwu1mvn
 rBFfBmB8qlsi8Wy+zFf6048LHuoKiEd1CH2ONuJSxy7hZse8z7+npWFBVH8cpn7DU4vrTA==
X-Received: by 2002:a05:600c:a5a9:b0:49f:ddcf:45b7 with SMTP id
 5b1f17b1804b1-4bbe1eeb4e8mr557605e9.10.1796313437503; 
 Thu, 03 Dec 2026 07:57:17 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm86674015e9.5.2026.12.03.07.57.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:57:16 -0800 (PST)
Date: Thu, 3 Dec 2026 15:57:13 +0000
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
Subject: Re: [PATCH v6 19/35] hw/arm/smmuv3: Keep accelerated invalidation
 Non-secure-only
Message-ID: <axGRWbjBIhjYm50k@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-10-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-10-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=smostafa@google.com; helo=mail-wm1-x333.google.com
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

On Sun, Nov 15, 2026 at 12:17:53AM +0800, Tao Tang wrote:
> The accelerated backend supports only the Non-secure programming
> interface. Filter configuration and TLB invalidations by their target
> SEC_SID in the command handlers before calling the backend. Keep the
> backend APIs unchanged.
> 
> A legal ATC invalidation still targets Non-secure streams when issued
> from a Secure command queue. Continue forwarding Non-secure stage-1
> CMD_TLBI_NH_ALL to the host.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> ---
>  hw/arm/smmuv3.c | 21 ++++++++++++++-------
>  1 file changed, 14 insertions(+), 7 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 93d5b900806..98e45e33082 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1493,7 +1493,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              }
>  
>              trace_smmuv3_cmdq_cfgi_ste(sec_sid, ssec, sid);
> -            if (!smmuv3_accel_install_ste(s, sdev, sid, errp)) {
> +            if (ssec == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_install_ste(s, sdev, sid, errp)) {

IIUC, the accel mode (smmuv3_accel_install_ste()) only runs with KVM
and the secure stuff(SMMUv3, memory) would only be used with TCG so
that condition should never happen and this patch can be dropped.

Thanks,
Mostafa

>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1513,7 +1514,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>  
>              trace_smmuv3_cmdq_cfgi_ste_range(sec_sid, ssec,
>                                               sid_range.start, sid_range.end);
> -            if (!smmuv3_accel_install_ste_range(s, &sid_range, errp)) {
> +            if (ssec == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_install_ste_range(s, &sid_range, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1541,7 +1543,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>  
>              trace_smmuv3_cmdq_cfgi_cd(sec_sid, ssec, sid);
>              smmuv3_flush_config_by_sec_sid(sdev, ssec);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, sdev, errp)) {
> +            if (ssec == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, sdev, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1568,7 +1571,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              trace_smmuv3_cmdq_tlbi_nh_asid(sec_sid, asid);
>              smmuv3_inv_notifiers_all(bs, sec_sid);
>              smmu_iotlb_inv_asid_vmid(bs, asid, vmid, sec_sid);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
> +            if (sec_sid == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1596,7 +1600,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              trace_smmuv3_cmdq_tlbi_nh(sec_sid, vmid);
>              smmuv3_inv_notifiers_all(bs, sec_sid);
>              smmu_iotlb_inv_by_sec_sid(bs, sec_sid);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
> +            if (sec_sid == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1616,7 +1621,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              trace_smmuv3_cmdq_tlbi_nsnh(sec_sid, target_sec_sid);
>              smmuv3_inv_notifiers_all(bs, target_sec_sid);
>              smmu_iotlb_inv_by_sec_sid(bs, target_sec_sid);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
> +            if (target_sec_sid == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> @@ -1630,7 +1636,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              }
>              smmuv3_range_inval(bs, &cmd, SMMU_STAGE_1, sec_sid,
>                                 queue_stage2_supported);
> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
> +            if (sec_sid == SMMU_SEC_SID_NS &&
> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
>                  break;
>              }
> -- 
> 2.34.1
> 

