Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3A4606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 01:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=spacecubics-com.20260707.gappssmtp.com header.i=@spacecubics-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HW16xhGn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYvq8-0001kX-B9; Wed, 02 Dec 2026 20:42:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xYvq5-0001i8-5X
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 20:42:25 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xYvq0-0004no-UD
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 20:42:23 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-385d8a00598so23816775eec.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 17:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=spacecubics-com.20260707.gappssmtp.com; s=20260707; t=1796262139;
 x=1796866939; darn=nongnu.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bV/0kWhIA7kEmHs2z/95Hce3xDlc9e84KrVMVaEGLzo=;
 b=HW16xhGndlQdgiaGX/NrrgCYYMkdC5ibX3o7tQNmNs6Nlw22uPbb3jvpefOWFsgKts
 8XPlUEw6wXsDx7AC1qXtODDKw0t16KZeisUz1ul0EVIlML57+KlIWOlnmfmDIVHK5O1j
 +yCrirgnXr7qZu+sXxsguTZXOIw/eG2k7nOyl5r4P0TY/GzJ2iAjf/Osco57dvrvGJil
 ZQa64PhN8wKJQoAk1/CzxgUh7wN5MtvlqdIgzbquSbiT/N7G8RTnOcw1DVbbyrhiQ8Db
 07TewxPeMICiTMtwQlYYTyHGpj6SH9mmmj5YtwrK+m4slwpkA9N4w3fWhAI+DTxu+2VD
 NJ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796262139; x=1796866939;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bV/0kWhIA7kEmHs2z/95Hce3xDlc9e84KrVMVaEGLzo=;
 b=ehtM94oTZD2XReHU2s24UoQ/7kahqfKdZyJ94Ekaj44WLjSIectSe+ayS5cphjs/8Y
 a9piyqz3qzvif+Q+niYLSToqD2lWPj7Tgo8VQj/MMOj2Jlcv3dEDCq2vw7Tq9yS73Dw4
 vD7BhS/C0xHxqALvAHvTSsZ0fqIuqpTBGJzQSiNIScGspft1PqcxcPxvz2NAou8HqOaq
 efDl2PqLfx+PwIk25LuTy7/dbJlnObftEqf3ztEUAaWE9EB6lZDX/3UJX0dkxAMulhho
 OUbuXLx/bYN66OFHuR3ZbKhhB/C8JoM5Y4LaKXY4T+ZpbWVLE0e+RZwReayg/Pw+aRZr
 OKww==
X-Forwarded-Encrypted: i=1;
 AL+hErERIbNxukogo9qodvREb59bLiyToLAoRN21WCwJd5LjQF+alFc6Ztx2Ghg+ab+gQY7oVNX3SVQlng==@nongnu.org
X-Gm-Message-State: APuU4Z/N5fIoQcs2F4IPyO6s5uWGjJkWzsuf9DOk846YbB/keAhlJ0rf
 oBl3p2OQkjILHW2aWZO/Oqdq+w971Oau1muL7gpuwe9Ktb9vkK+Rq5AP8zCbPwTW/Zw=
X-Gm-Gg: AZFdTZfj5sbctCxq59iAoSbOUwK8ewo8KQ4NcTeB+73C00bqcV5kub+CTV1/V2H69Yi
 yRdkmgsheufDCR61cXNvNVfUB5fUq7rFf6Ki58FXRiORbm3wZUTdThb4Af+wk+TGBH6Mu3IlXkO
 sjl3Ua8B+D2etdDkPI3xqAYp/m9Oqu+QqmdsbLRGEv5CGfR7TL1Iw9G9f8eWc7+MB2JdsXCEbI7
 VEoIfMDWG9SToBgpE6CbI8Am8cwwFR5G+/hJjIEpnNkcI6LZTbRnkZsNJNZOY6vUfaVAdfqmfEj
 lud3ehYATYU1yZTdC+Cl0nPh6qzelWJltzpKzgQJCgFHnoOAYdojGuRXUoFN0muzXWQcXUnJAYf
 edcxRggVqr1CuutJRkSZJYeiRXYOLkalKvcjGhM2+D8Q62ul+sxPP6ZjJc+DLSpWcu44vPcK3NC
 a+Ni7B14yBaNqmTecHqNhPPsVmXGlPV1C0R457ePwWBxWbYLadwVEYPgfaq94Fy0Upv9mGbux/Z
 pMs3izsziWDj0CgiVC6miUw3wXM+mb7MO0HoRcTS2YSavcBaBDBfT2ie019cnhXockNmhXpgZyA
 g9xf2O6kKGN7FgVeNBkPfZgZBdLKKWNL/dsW4UFFByqqbNCdApVv1tdQKu1p7g1D5d90A6KPbd3
 TNyt57jw=
X-Received: by 2002:a05:7301:6405:b0:36e:aa5c:7851 with SMTP id
 5a478bee46e88-38570355b25mr43956680eec.27.1796262138778; 
 Wed, 02 Dec 2026 17:42:18 -0800 (PST)
Received: from spacecubics.com (58-189-220-39f1.hyg1.eonet.ne.jp.
 [58.189.220.39]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38707b612cbsm67881082eec.4.2026.12.02.17.42.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 17:42:18 -0800 (PST)
Date: Thu, 3 Dec 2026 10:42:12 +0900
From: Maximilian Zimmermann <maxz@spacecubics.com>
To: Alex =?utf-8?Q?Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Subject: Re: [PATCH 3/3] tests/functional/arm: Add SC-OBC Module A1 test
Message-ID: <axDIIrgqCAmHyLx3@spacecubics.com>
References: <20261127-add-scobc-a1-board-v1-0-b572280dcde1@spacecubics.com>
 <20261127-add-scobc-a1-board-v1-3-b572280dcde1@spacecubics.com>
 <87a4mutckx.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87a4mutckx.fsf@draig.linaro.org>
Received-SPF: none client-ip=2607:f8b0:4864:20::132c;
 envelope-from=maxz@spacecubics.com; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> It would be useful to include a manifest/config in the directory and the
> reference hash of the zephyr checkout in case people want to
> re-create/expand the binary.
> 
> But otherwise thanks for providing an image for the board model :-)
> 
> Reviewed-by: Alex Bennée <alex.bennee@linaro.org>

Also added a small README + manifest and config.

