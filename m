Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DAF606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 22:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mX96JWCc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYsgz-0004bd-1f; Wed, 02 Dec 2026 17:20:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYsgw-0004ap-P3
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 17:20:46 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYsgv-00024i-8a
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 17:20:46 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cddac941ed1so6146874a12.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 14:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796250043; x=1796854843; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Kj4aIDDVVDZ1tjy/g7/bLH7aS3i055/mzxN1kfb33zA=;
 b=mX96JWCcWPQ+bBmcuxkLGy7YFOzlqZFCPyhpsXL/aOH2TUJBEB6nZ8Iv+Y4BVUGhEn
 QdmWWAblEVGkU8P9/Gggd3rbLfBWeD1mdvKDkhz9Tm1r2zvOLKpFp4saRXxA3m1Zb8xg
 15X363Ey00HQdvLepAsnRQSQTbfhH1ibwZTo6fWtfHULLDm5ey0EqRr7dkJlhpPjk8c5
 pRr2EYBiUFtZBLwi/XLt2XXdEynoYR17UIjlqCvsoCPLv32Uu+dB5l+6bilq3QDOyhsY
 oZLrcywC+GkN2nXK9/6Yok+QfoGi+ObyQXpByajLHfPOObXB5d4QmHkCsabu976meHdg
 fjYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250043; x=1796854843;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kj4aIDDVVDZ1tjy/g7/bLH7aS3i055/mzxN1kfb33zA=;
 b=YBEmVnibxiGbVQwYYNs3x77ILV5bbApQxBHkVudg+W6HbNZJn0uRU5bw++rKg1woWk
 GPSVBVtqBgKnGtRFhfmu3KzFUb3q0W6c+3ea577/HZYYyVgCMgxWgI+/hLzZpscSb77W
 apRXzP9wz1OWEHedbicHTWQinIYhrfuKx4S5SRi1gnO9bOvb2cGEWJ9MohRsDPxMIKLC
 aTYuJpTe5/oC4AQyGERZ0gVbinLynb3P6RvYCudj22WYd91DNyRtKBNATqFCwGttseTr
 uJOGgahBiflmhEwo6TYwmapEBiosyuFbXnaB0okaDV1w5ifSfmXNNkkk57zJZzc20wTG
 +Tpw==
X-Gm-Message-State: APuU4Z+o+jbaSYbnF9S5LcwimrARhylW5GSq5mgf7GPb5Bely2nX5dVL
 ED796JNyjVGvG5CVi5mrKzsIC0t77tm9OPAJjW34i5DItsS1zc+HTT4eO4w0J+/1ka0=
X-Gm-Gg: AZFdTZe3a+6Sx45NgbsSjEXT0+MskNzUOuRXiLBRAXkeeMzBfEp3DBOIIFZYaREiXco
 R6CU8qgNdCO1ULEAQJi7fUll9S7rXmDegtKLV7tPOE8hc8UDG/BCY0tBPC2zHvRapXRWicGw881
 JDLb46ICnvu7exkhg5ibPDC1sPZKBb4XS8WBNzVVpsxh4VyUVA788muL1GYL1th5PL07nUOPcax
 eAP35HH84uuCKVjx+WyD0N2LpUF67I6gN/FndUf6OfqDDDO+Gcd4fVmLUJZfOrdnpY85PEWMIME
 TVLeCfUzwinEWffoEGQIQc3xIPXa0OHpHwHglNxYhrFN71mZWrm+jPzc3L+E7LnDjVDJOq7JMhL
 OxNGEjE6X6U43/X9WdK3PXKcCBBBaAHTg90ihksLLxubLMh87CjLka4cg4HZzsC5syMGN+h8MGV
 El5WZ9jqHW9ifrovFZDc580uwFt4DTMrfL4UorREIJqm9KKGpqed96R/4jHvZsWX/D1OsqO6etL
 KNRH7bb0AnFh9WyU5BB2AP6hdKr3RDcinBNPjXVcxKxLawR8cTHeKgvGkVO41PDoVK8DPm63VDq
 hf8cKVacTRBmhtqE+zMvROM5vEgHfBfGxCUgAENHKYN6d3hg4nyi1eyuHSrwAJAxYm6dwQ==
X-Received: by 2002:a17:90b:2ecb:b0:3b0:accf:5c66 with SMTP id
 98e67ed59e1d1-3b41c989fecmr37817771a91.49.1796250043109; 
 Wed, 02 Dec 2026 14:20:43 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7878249sm1060107a91.11.2026.12.02.14.20.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:20:42 -0800 (PST)
Message-ID: <470a8ac2-3b40-4d40-aa61-51734ba56b5a@linaro.org>
Date: Wed, 2 Dec 2026 14:20:41 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] linux-user: retry ignored ELF load hints for PIE
 executables
From: Richard Henderson <richard.henderson@linaro.org>
To: Artemii Mashanov <ralerrdirsardx@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, laurent@vivier.eu, deller@gmx.de,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 alex.bennee@linaro.org
References: <20261130225027.115785-1-ralerrdirsardx@gmail.com>
 <20261202135444.34994-1-ralerrdirsardx@gmail.com>
 <748789ed-bd3b-493c-bed0-fcc97c4e872c@linaro.org>
Content-Language: en-US
In-Reply-To: <748789ed-bd3b-493c-bed0-fcc97c4e872c@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x530.google.com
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 14:18, Richard Henderson wrote:
> On 12/2/26 05:54, Artemii Mashanov wrote:
>> On x86_64 hosts that cannot map the preferred AArch64 ET_DYN base,

Finally, please quit sending new patches as replies to old patches.
This breaks tooling that uses lore.kernel.org.


r~

