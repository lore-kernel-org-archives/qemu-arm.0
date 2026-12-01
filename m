Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA58F606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 14:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hHDyP4h2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOcl-0008A1-OW; Tue, 01 Dec 2026 09:14:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYOck-00087p-Ay
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:14:26 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYOci-0005XS-Hn
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:14:26 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso110107055e9.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796134463; x=1796739263; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IlG6NQDMGQ+xHW0UEg8BX7tTGECoH83nS+aDeaDh5kU=;
 b=hHDyP4h2R3MvA5pL09L2GmZkh/072bsAuX/O7OefNioroDyTDq8bK55vXNZOmEECDi
 ERL3FVYMGM3o5izBRITn8rg9BR/V7ap869M/aoIDghGwsPlNSyXOd3bnLtOCIeDVVuNx
 ZRmuqHPt8iE1Uu/0lPcAqQMlUjz/g2YJNq4iIgWvhkiA5h1RtSKIGdYe7EU0F8Mh7enB
 rIRc2JixbgJ09wurpLSEt504HTh1FeIQ27RY4dbdS+5B90z1OpNvfWCFN/redWQQrD4V
 7LlVpktiv+D7VpBxfu+ARKA5sjZbsKAg0dYXcvpUUjfMJeJQMRp7m1DJAfgWM0eueWRU
 l+Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134463; x=1796739263;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IlG6NQDMGQ+xHW0UEg8BX7tTGECoH83nS+aDeaDh5kU=;
 b=SpLE5LsiPH532QGC0KKHl/n2jA9v/7Xrdo/dTZcq6Yp4QueoS7i+cOoagv7jiYWadB
 +X58kB/Pp3CY8NWeITFzzYx9h462+Va/5SwQCdvR0voB8L7PZyTldZCsRbCgtm2/Me9b
 JXHZcL5UluAr8sBrr/aBHf5TD7smPmQ3f98e5UPj95ZRtPTwdkFs7IEcbatRV91uQEFU
 WJYUZAPFpPn6IHG3YFZpy819zHYk58FYZ4IAXCVCwHKCzbgWYpNApkigGB4SZ8uVWuRX
 VWtxrWeUhka3+afWdeQVfUv7wJqBdUWTxQblekU8q3Awp71k9LbusFJ7ne4s0EP+WBN8
 tJgg==
X-Forwarded-Encrypted: i=1;
 AL+hErHrUqHEQCuGkz8Q6o4OXXJHFwrbFLkt4ABojZ9zuF73kksNLaErwIk/CP7NC3r6af5P8jIEcMwfOw==@nongnu.org
X-Gm-Message-State: APuU4Z9ooc8IzzITz1TqAxei4Q6Zg13cYBGD2wAGl3sMgcL0H7TIWMvi
 EP8ewkWsmmay8Spe/x8NpvenUuu65IbniLdb7q7zK6K6FlPoc/d/ukNhNx5vIT+TCCY=
X-Gm-Gg: AZFdTZe/WFn7KHvybPhoXvvMF6xt+pSzj/LkeoQAD1/l6pfIMeVcW7MoopgAwmydIhb
 JjmGJsORAql7QHdyb7pCZABHPirjIlx5EFqRjGYBOhHqkGQNFK4LZo701NA96ciYI55MsGA0Vzi
 rEUbs3KtFZ5Trt9zOScDjc8bVGkzhDyJLAdiNfCWZ0dgvXBv4rvDwvuNWoVV9td292knmS5KVkV
 CDkaCsdvY02Kcw0mzziQGmbcLsP1cDWRgXUdo+iZDhHBy7Lr2fRcSNGorSzbsw06HA4Bh8sVEU3
 LFuDF5BnNDFYcKElZtV4Lv9SR+lW9nkR2WOzCJbXNPOxe/qUA9mZRCR+HBPb8G0f2Un9+GyJ3h/
 ofVdoxybhDF/HsNzzbYRPfFnGuWJLVe7MCGMbCq/X+HjYm5DnVJic1u0XDhwWlt1K5cKG3oEwZT
 g09KIn2GD9tvxI3a9hIKh03hXUk/Cz82IO4/YyIiXIpwSjGklxNjnDNi6LuFB5NMfD/u3B4+w9f
 vySRHAOZ2Gri5g9y8ApBshEgAC4UN1ebF1uv1Bu03RSSWBfY0TaX2wzYhlGb81fDZg5aKm8pWFd
 akE7HVu2YYITfBK/Itg+Al1v9HCArMk=
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id
 5b1f17b1804b1-4bb8880fe46mr737075815e9.11.1796134462590; 
 Tue, 01 Dec 2026 06:14:22 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:98ce:7668:4de0:ee9c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442995sm1074192905e9.2.2026.12.01.06.14.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:14:22 -0800 (PST)
Date: Tue, 1 Dec 2026 14:14:20 +0000
From: Jim MacArthur <jim.macarthur@linaro.org>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>
Subject: Re: [PATCH v6 19/35] hw/arm/smmuv3: Keep accelerated invalidation
 Non-secure-only
Message-ID: <aw7WPMIoIprOyJOr@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-10-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-10-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x32c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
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

Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>


