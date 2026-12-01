Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F4F606A322
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NiThL7sc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYScf-0001bR-S9; Tue, 01 Dec 2026 13:30:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYScb-0001b1-8z
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:30:33 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYScZ-00042Z-JF
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:30:32 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso6680635e9.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796149830; x=1796754630; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gC/blw/WIqpzGH3ffQLfkoUAx2LgAOusTsr15/sv1nc=;
 b=NiThL7sc7WiSSVsjEjOtNSVXhF6TFI4yL2Gz/Cv2vqcWjaFtD91ATR9Nl2H9M6DAUO
 BZ02JxqehDtEGW8P6+JnqDd+UA8koutMLS2l057DOoiyDlY54rpIrKr4+jEcUIJEDu2y
 ii8KiwdXHqq0i/cxT0q4Gl7ireMrfCsB215UtsmUd9lO56s6I7LdiUSaRuz6xc/40Xpf
 lEeNyUIySffMjAloEwJ8fZZBNI0YpRWZprTflsI6/tgY7XcxF06myyXGAP5B+KFQxmY/
 W01y1yFAkrygw0mR2REkCOX9uWDY2QxumvAXMR6jxD3/B/dkEfHsvUakrVT+ydxoQAHP
 JVbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796149830; x=1796754630;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gC/blw/WIqpzGH3ffQLfkoUAx2LgAOusTsr15/sv1nc=;
 b=V8NhbN3WXbhK+ldn/pmp32dMSo2DL0ynnyqy5f+Rz1OOE2kc2pkx/80sNfWbqMiOZd
 pmtjIZjQcFgPDN9QCFC96FQJZXRcCpeN16OV64aotujf3Ub1b0esHO/pr7SoTmdwr2ln
 OIAvtp2TBY7G3lWwueFZNGaf0uDNqB5k2sWGHKlY7ELCYX+6pL4guWTxZa8gwQgqrfhc
 dUnlV2BIWz4Yk2Yt7c+5oyhNO9NVqMOm0v6IZLtnJ5HDuBZCyWarPg70ACW3puINkbHu
 og4srJ7oddl+BYPOEp+IeEb2ekC8pbH5k8rogdWnFXNop9j4ukk78IjR9O3uHn9a8Usj
 81Nw==
X-Forwarded-Encrypted: i=1;
 AL+hErFmB6B1EgLd6SW4eAsDSUeJbDHxkkjQkm1ZmHV7frN8nuzH0UqFyJF1TdrUbrmjMPgOiEUE6KZkTQ==@nongnu.org
X-Gm-Message-State: APuU4Z8fFURHyobaCDFbQkggV23G1v/STFihVUKVPsGIWpzHS84g9c/x
 1qJMkgwPn64hx86f2YV06WZaxIVFbeEKlaSREhtb5rD98LbduKHJpgXSKrsELsZvvuA=
X-Gm-Gg: AZFdTZeNTdBqtu2+XWjSkq/mDLAjif+LSUHPxOLxjKq9s4AZ6KRqyV/cDViqM3Z2X62
 qFDtxh5XXWFFaUYeDRZ2K4gpJiLWGiHBI0GsgPDQtiBATuSs4Ld9UgwpUD9PTMeAzMP1J18GTT6
 NluyEhI2RALR54xChtKx8LoaAkYBTf4Am9fLDUQZwKn24PreEhy+CLduqXXOoQuUBD7xRDea/F9
 2CL9IBMfPjltqA/yGSM+v+34pZcxQZeM+mZEa7jvkx3IZ2cZ9MC72OO8ZrhKM5miGgrCEgOnZ0U
 PutWfntZ6qAt4Z7GkMa+BxrSY0eItQnwipAy7F8oiMnTPOCt3/TUDuRGr7kT8FB+VqryMVQUaKb
 CY2eguisRTcv1fA62CXUelkE12YZiEfTu7LOSzjTTVMqcxoS6ELa8jMq0i7nEhCIR0/7cuWNdZE
 +P1Avw2vf/O5da6qX7jkYLyddGpZH+nvEfE2JlxLyFscqaLC3VHLk9Yn42TER7uMt9IJgcAOfZQ
 F7ZNU4wNpNYyQEzY3/5FsUnRkeckIZtpqwiRAF1bzjReSUMbvBJkvzi55vRSv0jED55Pox66jeW
 3ViVBPt7Iy7lMx4TL+OINLxLJTrFxDam
X-Received: by 2002:a05:600c:198b:b0:4bb:c483:ec99 with SMTP id
 5b1f17b1804b1-4bbc483edcfmr152598695e9.4.1796149829863; 
 Tue, 01 Dec 2026 10:30:29 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:98ce:7668:4de0:ee9c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbab390cf5sm607301055e9.7.2026.12.01.10.30.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:30:29 -0800 (PST)
Date: Tue, 1 Dec 2026 18:30:27 +0000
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
Subject: Re: [PATCH v6 20/35] hw/arm/smmuv3: Fix ATC invalidation command
 checks
Message-ID: <aw8SQ_jOLX4k7aUn@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161915.3647430-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161915.3647430-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x32a.google.com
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

On Sun, Nov 15, 2026 at 12:19:15AM +0800, Tao Tang wrote:
> Report CERROR_ILL for CMD_ATC_INV when SMMU_IDR0.ATS is zero, before
> checking the target SID or whether the issuing interface is enabled.
> 
> When ATS is advertised, ignore the command if SMMUEN is clear in the
> issuing command queue's register bank, as required by IHI 0070G.b,
> section 4.5.1. Use the queue's sec_sid for this check while retaining
> the Non-secure target for both Non-secure and Secure command queues.
> 
> Fixes: dadd1a0809b1 ("hw/arm/smmuv3: Queue helpers")
> Fixes: f7f5013a55a3 ("hw/arm/smmuv3-accel: Add support for ATS")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> ---
>  hw/arm/smmuv3.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 98e45e33082..716520d5eb8 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1669,9 +1669,20 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              break;
>          case SMMU_CMD_ATC_INV:
>          {
> -            SMMUDevice *sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
> +            SMMUDevice *sdev;
>  
> -            if (!sdev || !smmuv3_ats_enabled(s)) {
> +            if (!smmuv3_ats_enabled(s)) {
> +                cmd_error = SMMU_CERROR_ILL;
> +                break;
> +            }
> +
> +            /* Check SMMUEN for the issuing command queue's security state. */
> +            if (!smmu_enabled(s, sec_sid)) {
> +                break;
> +            }
> +
> +            sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
> +            if (!sdev) {
>                  trace_smmuv3_unhandled_cmd(type);
>                  break;
>              }
> -- 
> 2.34.1
> 
Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>



