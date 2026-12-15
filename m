Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D08606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 15:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hn5fuZxq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdU1t-0003HW-TJ; Tue, 15 Dec 2026 10:01:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdU1q-0003FX-Ir
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 10:01:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdU1p-0008IZ-6X
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 10:01:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797346880;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6x87CFn26rQLtfIqVelGVNei2wutZenCHY+4c92KrjQ=;
 b=hn5fuZxqOORpUj5nlWn0Sp2Sd3lwNWieJAGR1G2V/6UbLt0vcnMOpZ8zeUStw6tUkTDih9
 q+kfPVG0CxfoJc2NVMnKmS3SwwDSPXmgTIWwXNkk2c8P/uebQlmBp4WOV8Y3xqcHmGqfsx
 xMd7vz0qoKFfgrXfA0aO2ubYlmeBbh0=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-302-BvmCw8v6MKqbGdfDizTlzQ-1; Tue, 15 Dec 2026 15:01:08 +0000
X-MC-Unique: BvmCw8v6MKqbGdfDizTlzQ-1
X-Mimecast-MFC-AGG-ID: BvmCw8v6MKqbGdfDizTlzQ_1797346866
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-375bac6bd21so906562eec.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 07:01:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346866; x=1797951666;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6x87CFn26rQLtfIqVelGVNei2wutZenCHY+4c92KrjQ=;
 b=AtWcWigV72I4HXU3AqSOdy9NYwGMvVCTGaXsyAFGoa7WossDKPDKfjP9kVCGPiRFiI
 HCSlCd0eltdhERXgaHPbp0slHq+qTWvnnVwn8nPTjCZZu/pnNLpwpZTll0FbUEd2d5dG
 7hKU1NmpiaAw4EZPjWqZOiWtdMkNUy2RCgmBw9bvaa5GVM1es9Me/nTT5+4ibQoqwhDR
 b8Y4i1t0z3VuVDmx0MVfk0OLtF3nBM5N1ct7IaeQQkB05WP8lLILMULIoeAwjq1qBavs
 eoztGOmkCnRUqzdkHn0awix6TUlVVIbrYHpbQHA/pS70kHXMembbKQN6T6EzqQ8EsQqe
 lIww==
X-Forwarded-Encrypted: i=1;
 AL+hErHV9SQwDAX0p1akmTpjoEn6r+gpviGp9bcFvPgw79bnmlco3DMdyoyjMjSnJJNZ5NsANH7vertB3A==@nongnu.org
X-Gm-Message-State: AB4q+uEQu3L/ilQRh1RZl0FhCHC5F8LNzxr2eSJdXxw5xjXLj9U14bcf
 xzB2sbghFS78lQr5ObF8n/LpMgn/CQpBToD+XzUpCc7drajlU6LgsUa4126ObLog7QUAauAATCt
 pGOgtHLh4Y3H0GsfbfBzManElCQBih1Vopgwzs1XLADsxARG5svLGJQ==
X-Gm-Gg: AZFdTZeg4JSUh/mhHngNgbcJxPk+wEfpT62FE2KLrJ/GrbYkT0IpWSwnY43HCenvlkz
 dXOn3OVIYBgjxgPaBoe3ByezF8nQrGOlwYfSkze+jbeMXXDen1uuRtYpLnEAYZ1izDZ4ma69ys6
 ow6rb+XllLv35jqFHgpx8iaWXjfa4EYKpMmHejUZChsXZu2AKuaApIDx1Af2zhq6Kg1IwIfOkHV
 smTaqV6m3ZcLr7suYzyce6GlkVaFXRxdHO8Z3hbuB4iihjAQqgZFvfCjicEQPSkHTtzuEudodjF
 t7NyzYcGf4d+yKOKfEDS5S+lp7w61d9dTYiBkAWhFlRCyW23MO7Qax8mfvzEZnvVghY9BbAgQdw
 I6bGVOif64jLvKkdV2crkQnzUm46yzJIEU5x0jJLQZM9vhz4MPxxBTA6W
X-Received: by 2002:a05:7300:da12:b0:389:f4b7:eb47 with SMTP id
 5a478bee46e88-38a3eca21admr2349494eec.16.1797346865723; 
 Tue, 15 Dec 2026 07:01:05 -0800 (PST)
X-Received: by 2002:a05:7300:da12:b0:389:f4b7:eb47 with SMTP id
 5a478bee46e88-38a3eca21admr2349452eec.16.1797346865083; 
 Tue, 15 Dec 2026 07:01:05 -0800 (PST)
Received: from localhost ([2605:8d80:6a22:5fe0:29f5:f68d:248f:c211])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419ffe03sm5569672eec.13.2026.12.15.07.01.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:01:04 -0800 (PST)
Date: Tue, 15 Dec 2026 10:01:02 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Avihai Horon <avihaih@nvidia.com>, Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-devel@nongnu.org,
 Narayana Murty N <nnmlinux@linux.ibm.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
Subject: Re: [PATCH v2 07/13] runstate: Start/stop interrupt controllers
 before/after ordinary devices
Message-ID: <ayFWLittVsRrMQhy@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
 <ayBUFcXusABEyP6X@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <590391b6-a17a-4786-8180-d6f21c28950c@nvidia.com>
 <960a1570-54ac-4a83-a751-35b18f520794@maciej.szmigiero.name>
 <ayE4TG5YLDsm96Mo@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <2828fb7a-23b5-434c-bb00-10daa4e8935e@maciej.szmigiero.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <2828fb7a-23b5-434c-bb00-10daa4e8935e@maciej.szmigiero.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bHH5ImKjAuG6RFUzRjgSK4T22fBzr2VEy7vRi1zbmYg_1797346866
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:47:41PM +0100, Maciej S. Szmigiero wrote:
> The new code is doing the actual state change by calling the old
> vfio_vmstate_change_prepare() and vfio_vmstate_change() VM state change handlers
> anyway so if prepare_cb() was kept implementing the old way in VFIO is just
> matter of registering these two VM state change handlers via
> qdev_add_vm_change_state_handler() as the old code did.
> So it shouldn't be a maintenance burden.

I think it's better if possible to replace prepare_cb() with the new API,
so prepare_cb() is not needed anymore.

IMO maintaining both prepare_cb() and the current priority (or depth) is an
existing burden on its own; it's not obvious how they correlates in the
current code base.

Thanks,

-- 
Peter Xu

