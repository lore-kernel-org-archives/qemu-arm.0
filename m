Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6444E606A323
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=SqIaY+GN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=maO6se6qHLvLru8LdWtPDjJYXCxrKLMzOLv1IOtYwFU=; b=SqIaY+GNzkgWTQhEa6s5/6
	mpQ83iURw/J/6u8K9jH2I1vQTPZlK7vr4t31bfvwghqGy5Q042DKa+jhFNgkJck+r5Y5pJu7PwxwX
	XFLrQoDr15JDaU+gFGZiCTbMbwR7bIvnHHat0287Ywc6s3YmI1ptLI9yUqonmqq+Vh5DTwK30VelG
	XAamfN0eQcAAV0OxBDA+7SM2Gef2Awlg2RlpvdLPyflx8Ma5sjkbk0T+VTMtwg+05TZ2Xz3rKkJvv
	LH0kUveLACPxCfqdBuVVQTCquJ/yiSakzacsJWmC8sNfIgyGVKEYA/BzraebkbAjWjeryM4oJEnSc
	0QmrFJP3buVQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMIP-0003tn-GC; Wed, 09 Dec 2026 13:21:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHx-0003hF-F8
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:13 -0500
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHv-0003iY-Hn
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:13 -0500
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so9904145e9.3
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840470; x=1797445270;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=maO6se6qHLvLru8LdWtPDjJYXCxrKLMzOLv1IOtYwFU=;
 b=KIYW8B0hgfVTBTJd6fGExSWe8E+bqsb0WbLwUJLeyaiyRKJBlItbavHfrVh2/zj6sD
 t7V2JHGp9F1IoFwn4t2ADoIwy5lbYAwHLQOuLctza7v4TnIPcc/oZJzHjBc40D5tHAUU
 SmqBW0O3s+UBlooP60X8ELDcobyRPvUVXv8pFjl9NfRXYO80Ougv7B6TQaDlJDVW7rGW
 x6q6R4sQrBgSf1sEuHRQy/UfKa3IkLh7RmbxEJLyRM0NcJ4vXLO0UftJYC/mDiVVyrRI
 Vud+BRbwLWwhvgNFuctNdi1wCp8BOF8YtH6hrRF/GteiI55xYMt0DXgEB9xp5syHKRQT
 QErA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZYhUlBXWrkHzO/oLpcjOjYutF2E9Vq3u/a4k/C6f1ikGM0g7bNHERIQdbNbRB3R9rssP7LEOu9g==@nongnu.org
X-Gm-Message-State: APuU4Z9mz7X+dBOY7Mtdcvr6PhO5MGXjzm6NJlERkkUFdDyK0vATSpKo
 ocda8zjGkwR7UsJIh9GDu3JckQeiWORDqzgeaJ2QTmeyqGKJUCOGg843
X-Gm-Gg: AZFdTZcGEzdcGzqUkOng8jbZeQPW+f4gKgrddiRUOTATvQOcHc72+iJScd6rxh4kv4S
 /5bFYXhYeOqoL7h5oNESzQAiSd9qiFGb9JzQusrcOznNKxd7G108gOZ119wckcvhx0eHmw8fPHj
 Pe4tIPDSu1Ty6cLuInTWtnBZX1OzhEU5E4QCuL9mLZ+vEd5rWAjT5OvOWCtOK4YibmsmlDvuqTb
 h8F4BO0UiPQU7g8U7wKk5VoDxZEHmCaEgvNfeBfyy+SxHExGFqyrizwAjUPIkJ4VcMCwfTXYHRG
 MJ8+Ckp92Ah0vrM6A+qTYfnyWdZVHy6vfavOeNJy/QK/MG0AfmafI/0UtciWHQqOJaDIulhPu9F
 4Ui/Tub8CuAuxP0SsRvNSPBs2AN+ZQdmY9yNKjramSl1iqa+rHF4VyE9jP5NuadViBL065alR4/
 90becoJj8YWGHWoHBiDKXcHpGNE2ctSXB1UI659+g1bOiElP9jdpOif5Ny9wqkCmwrWzbNoxsUW
 70DeDjI4LmVt2+p/0rslYuQCIMmjZq4tjuloGGG2NcWohbdo76DMdjQjwiuRnZroYdoCovWFaVu
 MjTbCFfU61wlzjLfLiAiiXtoP8BDoC6WxSOmevs5TTjDyZV+RH77qKQ4MSo4ey4=
X-Received: by 2002:a05:600c:e556:20b0:4bb:d968:7cd6 with SMTP id
 5b1f17b1804b1-4bc0ed14aa5mr46782415e9.8.1796840469982; 
 Wed, 09 Dec 2026 10:21:09 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f233bc1sm64061015e9.3.2026.12.09.10.21.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:09 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 11/27] hw/gpio/pca9552.c: split pca954x_initfn() into gpio
 and led implementations
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534684000.40792.21@free.fr>
In-Reply-To: <20261208170322.2021845-12-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-12-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.42; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f42.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
Reply-to:  Emmanuel Blot <emmanuel.blot@free.fr>
From:  Emmanuel Blot via <qemu-arm@nongnu.org>
Sender: qemu-arm-bounces+qemu-arm=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:08 +0000, Mark Cave-Ayland wrote:
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>

nit: the function being split is pca955x_initfn(), not pca954x_initfn().

Emmanuel.

