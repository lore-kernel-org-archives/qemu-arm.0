Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B113606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 12:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZdMJ4pWv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdS2K-00069m-1U; Tue, 15 Dec 2026 07:53:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdS2I-00069T-83
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 07:53:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdS2G-00071h-BL
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 07:53:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797339218;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xtnEszGheg6kCBPb5su/jvDIe9QIGF4tJ6g6d5JV/N4=;
 b=ZdMJ4pWv31q74twClOpJQK//vRr224y0/Ic++FSG+zW6gpH1dAluy8riZWmYDn8kLp6BwV
 RvdL8qg4sW+lKyTPk9zzx7nip+Xy2SgdVcp1Xxz/HexRDEJV2kCXq5wMNRQduICy8oMpT9
 /5826IqMWR+oowJVWQmHwROij/Xi/cY=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-452-iRHhWP3sNReh2KRhWsvSQQ-1; Tue, 15 Dec 2026 12:53:36 +0000
X-MC-Unique: iRHhWP3sNReh2KRhWsvSQQ-1
X-Mimecast-MFC-AGG-ID: iRHhWP3sNReh2KRhWsvSQQ_1797339215
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-389f9f0bdaaso2109470eec.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 04:53:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797339215; x=1797944015;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xtnEszGheg6kCBPb5su/jvDIe9QIGF4tJ6g6d5JV/N4=;
 b=i4FH7Ju2yuDTzEauzifrhKp7MBL50/KNS2kZUMfYYsF88lrmBnsVl1VieV0hUZy5/2
 owbt7p715fopQx4ziM31lz+fCZBoZ0TO1zON8rou6Gegq1jMeGRJl9wXwo4d0/ZJjB+J
 KNkyrozLULS/4YB48jpaW9s06ozp9scSgCZ3DX0oNkHCVp5W5d/SJpxiM8LjKnkn6CfO
 oovRh94nRT623Ba7MEOWVaalHgTT0eF7QVTlnPAOZSPQZycGZv23Ll6Rvlcf081FBbRI
 DOZGxZR/4NDeoJE19J8kZJ1AfHEhKlv+MCyU2Y3oPi+IQnS2BVyXDumcFBDKiyEfrDcA
 UC0g==
X-Forwarded-Encrypted: i=1;
 AL+hErFzrO1gYZBjmCN4/kD3CldSA2G3hl3YUwQYwZJl/anW7l0UaJALeyAnK7UR6XSiifhjxL8/jvwg3Q==@nongnu.org
X-Gm-Message-State: AB4q+uERr/xmDKLYfxLned8QOxLucH0beRCtQsAgkmF055M4FBAiif+c
 0YC+LcRBru31KPdh6TXiXoXjtDX183sifsBFjUh+t8mURx8hjIG9jkbYaDTkKGYUcHHfCW9Ig06
 GfPQwpCGaN/I7PrZiOn6Mp1KGrSCh3m/RlR7YpjAaCaWLdVnniLg34g==
X-Gm-Gg: AZFdTZerocXVoCkDAmiSQJCQqIgrxzP6d6pc6j+dyworEsbs1Lcm6BlGZ+gPUUY/yda
 yOrG8P8zqOnWxyf65PRhvH04K1Wts4K8/4zpqSIMm9ZOcfM4TKPWYKUGxx5vPjZ05L8vt1spTj6
 QzKzbJ5eqOjFUfRekQUup6Oyd6+i47VwYSk2S9Ew0OQVQuVcZwXe8DNpic9/5gxxRBtOvlmC3uv
 3pQUTg+zpzElmYAkN3wMqMwWndb5bMlb/kNRWO+9AUxtpNefndz3rq++/QeM94JslljcAFQvEfo
 aHAkty9VQTi/gE2hypR/beqCn5MeSTn7S9xpw521ftwGlaSjU0tfk2HgIrM4NoIbqgN1dm+BBHx
 KEpMbHBgbp5X1LJ5MyeAje9zP+IUmNmsWt0YMOWXsOeJEM5iz0jUigR0=
X-Received: by 2002:a05:7300:2d08:b0:387:4b50:f0e7 with SMTP id
 5a478bee46e88-389fc97c606mr12346235eec.32.1797339215106; 
 Tue, 15 Dec 2026 04:53:35 -0800 (PST)
X-Received: by 2002:a05:7300:2d08:b0:387:4b50:f0e7 with SMTP id
 5a478bee46e88-389fc97c606mr12346203eec.32.1797339214549; 
 Tue, 15 Dec 2026 04:53:34 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419cb30dsm4421053eec.5.2026.12.15.04.53.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 04:53:34 -0800 (PST)
Date: Tue, 15 Dec 2026 07:53:32 -0500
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
Message-ID: <ayE4TG5YLDsm96Mo@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
 <ayBUFcXusABEyP6X@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <590391b6-a17a-4786-8180-d6f21c28950c@nvidia.com>
 <960a1570-54ac-4a83-a751-35b18f520794@maciej.szmigiero.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <960a1570-54ac-4a83-a751-35b18f520794@maciej.szmigiero.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: xoFKvygUd_kK00ZkbSiNaOYKujArPaK8k2i6npDWKVg_1797339215
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

On Tue, Dec 15, 2026 at 01:03:17PM +0100, Maciej S. Szmigiero wrote:
> > Hi,
> > 
> > Sorry, I've been busy with other stuff and couldn't follow all the details, so please bear with me.
> > 
> > Indeed, device state transition can be a delicate flow in FW, so I can imagine it'd be useful to have an option to run it serially for debug/testing purposes.
> > If you want to drop the prepare_cb() from notifier core, maybe we can implement a VFIO-only serial flow through the notifier->async()? E.g., a lock internal to VFIO?
> 
> I guess you mean using the whole new VFIO device state change framework and its
> threads but having a serialization interlock around actual changing of state
> operation done by these threads?
> 
> This would still use mostly the new code and new VM state change handler ordering,

IMHO keeping the ordering as legacy code, maintained together with new
ordering might be an overkill to QEMU.  We either should choose to keep it
to be conservative, or change it, likely not keeping both.

> so wouldn't be optimal from debugging/regression checking perspective.
> 
> I think we should just keep the existing prepare_cb() functionality.
> After all, it's already there and does not conflict with the new async notifiers.

IIUC the prepare_cb() is a separate question, even if keeping prepare_cb()
we may change the depth ordering for VFIO against other devices.

For prepare_cb() on its own, I think what Avihai suggested sounds like a
good idea?  If we think random FW may break with concurrency, a conditional
mutex sounds like a good fit and low maint burden (and if Cédric agrees
too).

Thanks,

-- 
Peter Xu

