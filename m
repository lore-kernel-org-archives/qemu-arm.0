Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E127606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 18:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MeKXv+7W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdWrV-0004Hp-JV; Tue, 15 Dec 2026 13:02:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdWrT-0004HZ-Pn
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 13:02:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdWrR-0002Xt-6I
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 13:02:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797357768;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KRBjfkLqZ0SEuI9PGJZ7FpAWsJKWc99XLmaRgYgD26w=;
 b=MeKXv+7Wu3lPvp9jAHzAYpLiu9Ya7rVmYrqx+SIINnwCgUlDSRfyUyZPPglJjGNQhjMFmL
 0HTBtPlz7ptxXYjnNQrJ/bZIJXNUGKSvjQrViEMSZO1dV6aIaI2ETcaxlW7SytTa0C7nzc
 lQlnLeAnEXcgJLc/jA3MbjuFQ1NRrj8=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-472-xSLVQAAKNkOKr-NMNTkZBg-1; Tue, 15 Dec 2026 18:02:44 +0000
X-MC-Unique: xSLVQAAKNkOKr-NMNTkZBg-1
X-Mimecast-MFC-AGG-ID: xSLVQAAKNkOKr-NMNTkZBg_1797357763
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bd7eb04b46so8449435e9.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 10:02:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797357763; x=1797962563;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KRBjfkLqZ0SEuI9PGJZ7FpAWsJKWc99XLmaRgYgD26w=;
 b=W9buomqiimrpF5H3yk2NkVMxMakzijaxh8jd0N7xK+17LNyYa5ivRKWCgLNinJAQd3
 Ta+sFia/EV8MVHKpFH0NtFGVgV2gP7W11ZecG2TnuXD9sa3QEmdTeqkC0i0fkbLcX5o+
 zaRKQeTPAQFqlMkjDjUXdynUPOHs4GRwiocVXXevcPDNzkz/O8Zqx8smHbwQN3OoMgAf
 eV3bYpUPo7ou6HtFC2rj5FcT/Xz4I4I03OPnr3RmWA2Wsc2F3bnpiyRubKSWhY6cNiA3
 XFiwY2IeBNiEMGqgxJBpYZmUZXqMKF6Ydo9vBMmclWXDnb3+fjsebKYiNc+GKFrUhFeF
 aFeg==
X-Forwarded-Encrypted: i=1;
 AL+hErGl7udw2m+Frx22uscJWZzj7y7x0xglh66/ymZ4a6YK5QcxF7oRNFEhJC32nC5fP5V1eoluYyZTNg==@nongnu.org
X-Gm-Message-State: AB4q+uFRJuE0NWaZM5L10o1TqKhE7AFn666QQk3qnogPu59qcz1jPkSQ
 IGUPFMn7ErDmkjIMP6UsVqSRPggtD8KTeQmPBqirtSVsOUi3oTBBLfQkUN2qrxHIymo2pNTxYZu
 b9L2oFR3jEWZwcdhjQdhETHrtYrVYvUtD7k/Qbcbcvs4Zv+RR7GoozA==
X-Gm-Gg: AZFdTZdMlNrHILvzYCmFrpQZ6SaBmPp9GdWuZy+SdE/tgCy5iSm2Wl4gF0RME2VSOfu
 UzLppcuaTdlyMw6PzWCIbZk7SZXSmmsAJkvVyh/syC6jXYTzUdTOliQ0CPu0rrMo4SpzbV3pZum
 LBN51rO1Y4IQKpYXUGhvNoIjWUz4EFICStDj5t0Wc9JprOjTNrYuwVXnOGqleoC/xL3l5wgROgu
 UuRqyG7b/zvI9ZXSVD5dkoLN5EkqTAkGjUIR6pd3AjyFN0WKKc5Of98wUcdWZ1iLBKFdZd1nNzH
 YD1B4N1+jYpXcyBikHGa6uLN6prOPx30JBssxT8+2ts+Cag1XsI2jzHkniCViiETQ6R+hGm8MC4
 CNd9ltqNWQ3wz9lgRQ6kFS+R+hIThGsAVGgVkEI/Op4K/sWRmy+WigyIc53KQQvK1bh7NAi/8ie
 Y2wgziGNf0pZPpihqgofLbjSP0hLw=
X-Received: by 2002:a05:600c:492f:b0:4bd:8fb0:86b7 with SMTP id
 5b1f17b1804b1-4bd92cd0ae2mr372515e9.11.1797357763401; 
 Tue, 15 Dec 2026 10:02:43 -0800 (PST)
X-Received: by 2002:a05:600c:492f:b0:4bd:8fb0:86b7 with SMTP id
 5b1f17b1804b1-4bd92cd0ae2mr371965e9.11.1797357763048; 
 Tue, 15 Dec 2026 10:02:43 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9281aa29sm3968945e9.0.2026.12.15.10.02.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 10:02:42 -0800 (PST)
Message-ID: <ba46ad7c-4fc5-4325-9bb2-95b5fcb6836a@redhat.com>
Date: Tue, 15 Dec 2026 19:02:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] hw/arm/smmuv3: Fix CMD_ATC_INV and register accesses
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: lh_zcMvYNf31nQJxPdKOo3EVm-N2CaEsroAgGwkZ0Dc_1797357763
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

On 12/15/26 4:43 AM, Tao Tang wrote:
> Hi all,
> 
> I've split patches 20-25 out of the v6 Secure SMMUv3 series [1].
> These changes apply to the existing SMMUv3 model and can be merged
> independently. I've kept all changes related to Secure state in the
> Secure SMMUv3 series.
> 
> The first patch fixes the checks for CMD_ATC_INV. The remaining patches
> handle MSI configuration registers when MSI is unsupported and guard
> writes to CR2, the stream table registers and the queue registers.
> 
> I'll send v7 of the Secure SMMUv3 series on top of these patches.
> GitLab CI passed on the full v7 branch, including these six patches [2].

This prerequisite series of fixes have collected reviews. Please consider pulling it.

Thank you in advance

Eric

> 
> Best regards,
> Tao
> 
> [1] https://lore.kernel.org/qemu-devel/20261114154623.3599750-1-tangtao1634@phytium.com.cn/
> [2] https://gitlab.com/TaoTang/qemu/-/pipelines/3197207573
> 
> Tao Tang (6):
>   hw/arm/smmuv3: Fix ATC invalidation command checks
>   hw/arm/smmuv3: Make GERROR_IRQ_CFG registers RES0 without MSI
>   hw/arm/smmuv3: Ignore CR2 writes while the SMMU is enabled
>   hw/arm/smmuv3: Guard stream table register writes
>   hw/arm/smmuv3: Guard command queue register writes
>   hw/arm/smmuv3: Guard event queue register writes
> 
>  include/hw/arm/smmuv3-common.h |   3 +
>  hw/arm/smmuv3.c                | 151 +++++++++++++++++++++++++--------
>  2 files changed, 118 insertions(+), 36 deletions(-)
> 
> 
> base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746


