Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1077606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 16:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJZU4FT1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdVYk-0006qR-9e; Tue, 15 Dec 2026 11:39:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYX-0006nJ-N0
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 11:39:14 -0500
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYW-0007WU-3k
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 11:39:13 -0500
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-1b6202bd026so442841c88.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 08:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797352751; x=1797957551; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=IJZU4FT106Jo92gxxfGhyp6Xc2rUYQj/6GeLAnCAmMBNrQJuw4TgopOymKOzMITa0Q
 aD8DcJ9VrPhR58q2NkSX6B6reknpLEgJc+TRgKeND36yxsEG3C+L5++P06lU9t4EvtOB
 fXAiSYyrRSJ0UxRVklHyqIcdvUiUlZHA/4TL6WJLo24STAKr83nVngr3SrGTtAFjFvmQ
 /94CWbMpJeMAI76hiHwWOzTLIcdmFjG27auC4vQ17vwu6IfbQSrT6+iL//32ap7AxfbP
 2kx0u8RY0SyQBNjxLmG8pz7S3uEIzLErhmicY5iy4bb8unYJLkTd1TNUPRD81NKJ38Kb
 oZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352751; x=1797957551;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=tzht8fxaML1guG+HpU1KIi/Dz3mo4E+Jm9cXAoOvaxvWu8qeJAGer/b+ZHvAvkxkfl
 D1IhcqTHIG/QUes5RwBY4NQMcqZK+DExV5XaKy7AH6lZ/FBVjoQzuI8BfdrefHRoODZO
 esdRZx1+3GGuRO52leHgeTpQ7Ew8BALu9jYhFyoU8abDn59arA5ONaT42Auajn9whR8x
 eA0kBsBNIMEBH2zGfPziyLiRI/CI7e9JqJB5QUgjAI+OKAVpR3Z4TYrmC3zI9Nv3nVcN
 yUgdwAlvy9vriUP+atFqUuriwBtfxxNauoje9d21X2+AWg9MAP1Kl9yGGK3CfyWSXI4M
 gZUw==
X-Gm-Message-State: AB4q+uFdugbHAGd2sNPKd+RN6FCHfJd7fPbeAyxd37713zosAhqjz6FD
 YaKwQpgA/09ynIc6Dee4zXMlKtnFvkovTTUwOP7c31/wVX8D0Z2gY2iL+5sRS/ft
X-Gm-Gg: AZFdTZdm6vYsBNMtvWYK1joJeXUoD8CUp+i1q+3SIrnp+/vpI5UhgF2bem53uOS5nV2
 th40namvcCxuJInajir/ITbVGfHbM97vfQn3ncOCPBPMo+GgFEl0/n6qZnWFV59/c9ZfJ86vk/Y
 twpOQ/Cs09xnD1rL07RFHFZhuG9qC0t0fwP92QxoGTvWaeV9mMlsKMYqd6HK17q1AXgnHo8//bV
 VbqkKHQ4CqpIBkMqAtvUD/dsv+Zo5pHKhIFdzRhhvLPaLYOYNVLYbt9PTnvAIe5ygeg+bUkd3R4
 Sgb4ysLqSGRKQ0Ss4JFS8Nlcm0WOWSGQ6iv4oIvcMFtEcId9N2q1kwmraq6rWUBVCBZn8IMAZ92
 g9uRqCA451Aiih8DhLM6ofsudPJFAnxFBoDOMOEmvV95LaKT+iiiem7UpnUjkSh/0RJQpgaOhKu
 gcP/SWqTyZiI17AW2669e/1Q8GKFsn59gwVc6f1Q2/GyT37VvyDqqkX398uNqhwlG1WDVqhvTDi
 kU4StHRQFAPVnPCzTKzOuMyThtB1MANm5JIxDmKHwPqQuOyzNL/wU0aux1Q41mzyIDj/Ah15a3H
 dU5x6XHM1UXrWkiLmg0dcZI5
X-Received: by 2002:a05:7022:b19e:20b0:1b7:841a:d75 with SMTP id
 a92af1059eb24-1b7841a1346mr2291034c88.4.1797352750538; 
 Tue, 15 Dec 2026 08:39:10 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm4772788c88.6.2026.12.15.08.39.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:39:10 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH] hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR
 and GICR_INMIR0
Date: Wed, 16 Dec 2026 00:39:09 +0800
Message-ID: <179735274944.3405724.10508894989413725972@gmail.com>
In-Reply-To: <20261203111104.3402089-1-boxzxd@gmail.com>
References: <20261203111104.3402089-1-boxzxd@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::122c;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x122c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Friendly ping for 12.0 when the freeze lifts -- happy to rebase if needed.

Thanks,
Xudong

