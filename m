Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AC7606A32F
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 22:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxtGlxUl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H3PpKCGp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbQLn-0005yz-8f; Wed, 09 Dec 2026 17:41:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQLk-0005yV-1j
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 17:41:24 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQLi-0007Xw-7N
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 17:41:23 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H9svw3135973
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 22:41:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BH8rcDgS760RGoXC8rOo+FHbzmaXlnmVzIhOQzB65ko=; b=HxtGlxUlQDTDnGqS
 1bAz0BPpdJTcVbKxmL/87Y3FejEwCxQHuAkUO/tVAnOGmiCtF0sI1HmeRE/Mgld/
 ZAxkqwj0DuP2k6dAU8PQ3+XK6qKbkJsMR2rR2uPj8e7RyJ+9LPHzuDAtAKCohhmy
 FKQ+xBAwBnOSo1Hw1PoKDaphNGOmk33opkHx8ElBURI9G90C77IBUBpt6KJA1E5Q
 SaFytClghLOuEk43+Pumh3NMEk5hQvRe/zu5Ri9RUrnmEfx7Cs2OmizCfJUiENVK
 Fz0oxRir0EqKjyGCVX5ZjrCn0grZEJfe6799X62Mx0XerAGulxzjtNxHNRM1qK7Q
 zekJYw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb521adn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 22:41:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3846d5f54c1so1551300eec.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 14:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796856079; x=1797460879; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BH8rcDgS760RGoXC8rOo+FHbzmaXlnmVzIhOQzB65ko=;
 b=H3PpKCGpBu1KYlrv/y8vqFvpOl6J/tAF9GEVjXgB13pnZf2l6LlwCnX9RJTze9aEby
 wxDG8IVi7lRvjJj6g9TnLSa0kXC9TqTNUTu89XsMVvS7DbcjYBicoIGwjgjZoG1Hhj6D
 zRUXw0E9bCB+bpUYmjWdUo1w6Z+FS44e8CGmxcUALu7w8493S36gRIGD9P2tzGfOkU3f
 /2tVPBrUJ86+9b8cD12W56qOUg9eXHUhs0KUgxq5LTaBvsEVXqWkqAY7LY3OCwL+amZ/
 sh5yU0wqH5NdHQca5BKJTC+gCYg4CgcXmodh8fOLvOE2q31lgvxJukDu8TLQCkyuJRp2
 vQQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796856079; x=1797460879;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BH8rcDgS760RGoXC8rOo+FHbzmaXlnmVzIhOQzB65ko=;
 b=jn0AoXk178IZP1N86RZAoJCB7wO2pmwFUq2Gc9XX3Ucb02gqeposLirAhMIO/g6KJa
 Q7lWbXVT1W0hp8+nxJOEnXpdiQE0jICgwCuswi/ElmjuRflZl0SC7BCFRp6uz18ERCOi
 ALFq0dKmdZAcWu2FWV+l8KrXwknc/4blDqQvvL0xr+0Q474Vrj0oHE6vErJASHFwQEx9
 cvXxBXGH3+ga7dl8jFjdKxgmE993CwWsbtgDQgGZ+84aB7Cio+tK3pYDMOrZPQiexTBv
 YBpijGZiyB1LWbiQm/AsLbzjNGeLekLtgzvX43hRw27+y8Hr4iHLgqYeU0n44BCt62f+
 5O7g==
X-Forwarded-Encrypted: i=1;
 AL+hErGWpVhZTHnOD7D8Wdvr4apICt/LlyQ7nnS9rSVn75INPH6MipHfi0/ObRf/7kGNju4sMs0tzKxjlA==@nongnu.org
X-Gm-Message-State: AB4q+uGpPHHdx8mPRzFXsGhELWqkoyhnfoT/78w+Qv0O5QOSrsmWypXU
 eWdyXyQf2K7rd/Rlr6Zxggc/F/Q6ShkstTShT2pNDpiRnptDEOnl/aXZY3hO5vC4CKbkMykfpPK
 KW8XmjYSBCHhpDEMi/ASCo9QQRkLtVF3GX92KVyw1d2mg0YpTt93cPDY=
X-Gm-Gg: AZFdTZc0DyA/e2fpxI7QWCnTCP85ZNQqU1PoqHyG8FSlMrXAYs9Ha2DAkwAujw0lydK
 p+2SEoM6w2173vdbhQUlrwc7H99DRqYjX40NIO4lpY7b5sTajXZ8LSplpg1mnd2dNW/L05Lxz1m
 bnZ5udxiaSqON6c/JgeDy/dhW5Id7jkxnR7bD9PTiQeiOPb0c7oi0VsTgclnNn1ek52yBkgiO0B
 Rr2lcKa8/ziOPdoxV2Zt9mpKsIVv5HD/TibB73VJhB8Ek1hmdAIF7EZ4ox5Gaxlbnfyyo0VNaaf
 Hiw7LR0Tq0dCuIDzHb5xTbMbQWRXZvQq3WbmCzCzfairy52N/iRF/i1oOq94phhkfbni9p6d2uo
 k0xaLNZdcp9lbUjGd5zrVTbUrNmjjUEyUWcxt+J/yW1xsID61I0ST1OduJL21uipAReEUfWWPMY
 O6dzLI4nFEl7sQfLMjbLi15vmO8MYud+0NfncLNNtNUA==
X-Received: by 2002:a05:693c:40c2:b0:387:43db:4d5 with SMTP id
 5a478bee46e88-389bc42d827mr4521789eec.2.1796856079221; 
 Wed, 09 Dec 2026 14:41:19 -0800 (PST)
X-Received: by 2002:a05:693c:40c2:b0:387:43db:4d5 with SMTP id
 5a478bee46e88-389bc42d827mr4521749eec.2.1796856078505; 
 Wed, 09 Dec 2026 14:41:18 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef97905sm11578638eec.16.2026.12.09.14.41.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 14:41:17 -0800 (PST)
Message-ID: <20d611f8-582c-4c97-9acd-8bd739dccba6@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:41:16 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/5] tests/functional: Add a test for the PCIe Endpoint
 devices
To: Manivannan Sadhasivam <mani@kernel.org>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
 <20261204-pcie-ep-emulation-v2-5-ce3b3a393e7f@kernel.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261204-pcie-ep-emulation-v2-5-ce3b3a393e7f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: dYginrOLWblsUAt7SNBV5fuQ7IvqEPnW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX0BvXYHeE9Xxq
 N0BuiM3YZk3e5i//wjtA8136OxyLofikRLLn1ygUNL5Buc8L/W7jbqzKk7Q62DthVOBlf4fnkgY
 QKuugXYG1TnUStPbfbUVpdEZY/GO1OwpmIjdhx02QXdSHIKDIfleKjR4TlE/FJWJWj5pfw6yfjL
 Q+5kR2i1F+dnaxZLHViKtodsINnB0O51S2koVe/514hUoQZOk9+qBhkSmZHeoA/1EAAkhx1w/sk
 Z4BUQgIvVQ8l/lmRLead5HQoQFH2pi9l9OzRjWbCJKObxK962mgHjenIEs0eNUv7Xyq29LxY5L3
 LRMviwJbKh4fEg0CT4aTBCfZOLEv/BrEP5wIeo1bvTd3uwcxb7iMnSdDSDRatQ3+MetMAQQ3fAG
 mLCrjcOjFBX8zoz/xsZdTO8tnqTitpbSL9sVBPtTy83rVgoCTdV7KYucsp7eW7A2CEoPS5Kb93T
 R7AaO7UbYIkIhoyIyZw==
X-Proofpoint-ORIG-GUID: dYginrOLWblsUAt7SNBV5fuQ7IvqEPnW
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19d910 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=pzEuzWWT3O85Eq0F744A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX0sSEyLDklJ/i
 Bo1scDmWHlIJzkPdrWV+0r0mJQZ08cq46ZtEiuN0OY4AS/yzgMhH20FalfRP0FQ+n+NX3pavkgZ
 WNKJGp0lh4tr9AKoSJ+cp7joV+yC1Xo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090086
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/2026 5:02 AM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Boot a single aarch64 guest that drives both ends of an emulated PCIe
> link. The Endpoint Controller driver binds to pcie-ep-ctrl, a
> pci_epf_test Function is built through configfs, and starting the link
> makes the controller hotplug that Function onto a Root Port of the same
> machine. The same kernel then enumerates the Function as an ordinary PCI
> device, binds the pci_endpoint_test host driver to it, and the kernel
> selftest exercises the BARs and the memcpy data path across the link.
> 
> The guest kernel and root filesystem are a hosted artifact, because the
> Endpoint Controller driver that programs this device is not upstream
> yet. The script that builds both from pinned sources lives at
> https://github.com/Mani-Sadhasivam/qemu-ep-stack.
> 
> Subtests that cannot pass are excluded so that the run is deterministic,
> leaving the six BAR tests, the consecutive BAR test and the three memcpy
> transfers.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  MAINTAINERS                              |   1 +
>  tests/functional/aarch64/meson.build     |   2 +
>  tests/functional/aarch64/test_pcie_ep.py | 114 +++++++++++++++++++++++++++++++
>  3 files changed, 117 insertions(+)
> 

Works as expected.

Tested-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Regards,
Pierrick

