Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2028606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 21:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W175SZP0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdZrJ-0007Fs-OC; Tue, 15 Dec 2026 16:14:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdZrB-00075x-DT
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 16:14:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdZr8-0007Nr-Ql
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 16:14:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797369278;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=UHh52J2b4J9rwBI3I8Li+ihRImLkaJepiSMpyS1l4Ug=;
 b=W175SZP0M/DVbRANeUc5ZLQwFy1R/8sJRiflzR6fMDPoU2vvFYVnCoySRjm/bjF2o/BoZK
 OpSVuzb85/aPnzCU68TiUU4IamVppYP2+Awe5FZy1Ac4RQrGXYrrNmFmhNkEWMz9jlGUQP
 b0Nxs4rYH/AamnJe2YQ7WsFm3FrCLwk=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-526-3lCS-8abNg6pgzwelod08Q-1; Tue, 15 Dec 2026 21:14:35 +0000
X-MC-Unique: 3lCS-8abNg6pgzwelod08Q-1
X-Mimecast-MFC-AGG-ID: 3lCS-8abNg6pgzwelod08Q_1797369275
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38a489564e1so832994eec.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 13:14:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797369275; x=1797974075;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UHh52J2b4J9rwBI3I8Li+ihRImLkaJepiSMpyS1l4Ug=;
 b=Q8PHAUCaEqZ5dwmdXCiZjECTkUZv+o9cx975swqsTwplbcSBOEexfV6Hz4JoenxJ4W
 iD7JZCQmsLVm6sa1951H2P3BIXGDjoYdAtbLhAkmDM0x67cUbVkiCDsiGqpY/5aYN7rr
 qK+1+MQnMZx4d/FlUGm6Go35LPDb5XldgErX1N1v1njNSvlJFveuvFB44bHN95py9icX
 7usITmGfHP65AWEJhhPFpN9bS9CfBoOOiBgS689P2CvNStf6t6UZxtk39woLHqIiXMyu
 wR+BQ+D0Q48Dax2aDjzNMokRUGTHshXEKQ6cAa3/eucdNQkXKxca3+NTGdFwGVuuw6sx
 TNKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHAg5qM3pm8sMQxjh4FouV973FIFARO88MhFwa1X74OSv2NiVfJXUvnJSCWzQhNz71sixpO/WfbuQ==@nongnu.org
X-Gm-Message-State: AB4q+uHzxEE1z2rmdEd5WuoLgpMVzJO3AZrl8082WWPMvGod/4MzMN6L
 IUzGmFXVhIc5d/41oGtHmJQX+F0Be5r0rL4TFXBnrrRhhFmc4AxKm2B8omaOI5BC/NA7fXi12WV
 QZjcyN7WIlw/lM89uivmsmtL35wtDaZAc0slAPbmARMioJ+lbLny3ig==
X-Gm-Gg: AZFdTZd0ZiR+xSOpslwY7E3zsQxoWI2bVW+fdwZoYwpVB0baL+RiO+VU/NQomVVcM73
 ajtyzCzDyOrOzfJvb57f+scaPpPO6Q8OR2xqQPLPVLwpWMKw4RZIuZo8AVvvcbCrj/zOy3R8PCJ
 vylLuR4rZUo2lY7QNHpF1x+AX3qPT+nTuLa/DvS+qAiYGIfkNNRJmmc3Il5ae/i8+ikzynm/oK2
 jJt/zIVnksBLgcLDEy6Sxt3SOQ9TkRw58gNtiSRL4dawQ5a+Au13d7ukrpzRtJZpuDnCKtlCe1S
 Q3MOJ7Koc+/R4BoptF9lckwfIJ+3SQK50KqTKA9PUUm5ycXs+TF+FOSEIWIAbWfWlIYVNZwanDN
 lT18stktuy9EaShIOSoFa9PbwgEUEKQrVvDHalLYm+EcpQgY3+mnobO4=
X-Received: by 2002:a05:7300:a2c5:b0:386:c6e4:5732 with SMTP id
 5a478bee46e88-38a53f19093mr814981eec.3.1797369274392; 
 Tue, 15 Dec 2026 13:14:34 -0800 (PST)
X-Received: by 2002:a05:7300:a2c5:b0:386:c6e4:5732 with SMTP id
 5a478bee46e88-38a53f19093mr814934eec.3.1797369273718; 
 Tue, 15 Dec 2026 13:14:33 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9fa2sm7714606eec.9.2026.12.15.13.14.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 13:14:33 -0800 (PST)
Date: Tue, 15 Dec 2026 16:14:30 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>,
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
Message-ID: <ayGttgslFsC_iA2l@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
 <ayBUFcXusABEyP6X@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <48b05bd3-4cf9-4714-aaef-66471c32fd2d@maciej.szmigiero.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <48b05bd3-4cf9-4714-aaef-66471c32fd2d@maciej.szmigiero.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: SLXBQqGxOQbExHO-J8zk1AJfz4aWjSA7X2FPB4jWaCA_1797369275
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

On Tue, Dec 15, 2026 at 03:47:32PM +0100, Maciej S. Szmigiero wrote:
> > The question is whether those depth=0 notifiers need to be ordered at all.
> > 
> > I had this impression that they're depth=0 only because they never cared.
> > But it's a good question asked now.  So IMO one way is we ignore them until
> > needed.
> 
> I think depth=0 handlers do not care about ordering with respect to other
> depth=0 handlers.
> 
> But the same can't be said about ordering wrt to positive depth handlers -
> I think certainly handler like net does care about ordering with respect to
> virtio-net (besides the DMA started/stopped by depth=0 handlers ordering
> requirement vs VFIO devices).

IIUC this is fine.  Note that before Stefan's work at [1] below, there's no
depth concept at all, it means the virtio_init() vmstate handler and the
net one were both using the same depth.

> > Now thinking again, if the initial problem was only about iothread and so
> > only that scsi bus & device depth matters:
> > 
> > https://lore.kernel.org/qemu-devel/20190620173709.14753-4-stefanha@redhat.com/

[1]

> > 
> > Then I wonder if we can assume that most of the rest do not care, and then
> > we can also explicitly define the depth always, even including the iothread
> > problem, where we can define depth for the scsi bus and scsi device.
> > 
> > The point is to avoid a mixture of definition of depth to be either one of
> > (1) qom depth, (2) custom.
> 
> I'm not sure I fully understand what's your proposal here - as you wrote above,
> there's need for ordering between SCSI device handler and its parent SCSI
> controller/bus handler (like virtio-scsi).
> So some kind of "depth" mechanism is necessary for these.

Yes.  What I was proposing is still relying on the depth, but do not mix
use QOM depth and custom depth, but stick with custom depth always.

> 
> Then there's VFIO ordering dependency vs IRQ controllers and DMA-producing
> devices.

True.

> 
> Then there's a ordering dependency of global net handler and virtio-net.

I assume not true on this one, as discussed above.

> 
> That's not necessary an exhaustive list - one of the issues there is that
> finding such dependencies reliably isn't easy.

The same reasoning should apply here: all notifiers before Stefan's work
used to have totally no ordering, depth wasn't even there.  So I don't
worry too much on this yet, unless you have an explicit reason to.

Said that, there is one qdev_add_vm_change_state_handler() that needs
special care I think (virtio_blk_device_realize), it has one line comment:

    /*
     * This must be after virtio_init() so virtio_blk_dma_restart_cb() gets
     * called after ->start_ioeventfd() has already set blk's AioContext.
     */
    s->change =
        qdev_add_vm_change_state_handler(dev, virtio_blk_dma_restart_cb, NULL, s);

So IIUC it needs to happen after virtio_init()'s handler.

> 
> > We could break things if some silent dependency introduced after Stefan's
> > depth work, but then we trying to maintain old behavior forever will also
> > be a burden to QEMU.  I actually now slightly prefer doing it the right way
> > we think.
> > 
> > If so, it'll be clearer IMO, comparing to hard-coding depth for VFIO, which
> > I'd confess is another way of hack that I proposed before..
> 
> If don't want to hardcode depth for VFIO then let's just use its native qdev
> depth with HIGH/MEDIUM/LOW handler priorities...

We need to hard-code VFIO.

So here is a rephrased proposal, with more explanations below.

The native qdev depth doesn't work for VFIO otherwise when VFIO devices put
under different levels will report different depths.  We need them to
report the same thing to do proper concurrency with two stages.

We need to drop the API, qdev_add_vm_change_state_handler(), because the
QOM depth is enough for the two block layer requirements, but it's not
enough for VFIO and the rest because they need not only order between
directly attached devices (which QOM depth guarantees, say, bus / devices
under it) but also globally too (which QOM depth doesn't gurarantee
anymore).

And, the goal is to remove prepare_cb() along the way too, the same VFIO
depth is required to support async and finally drop prepare_cb().

Firstly, I think we can drop qdev depth completely and still covering the
two known depth orders.  The two known depth orders are all covered by the
existing user of the API qdev_add_vm_change_state_handler():

  - Stefan's original commit 1a8c091c4ea5db in 2019, which requires depth
    of scsi_dma_restart_cb() to be higher than virtio_init().

  - Stefan's latter commit a937f8e8577b in 2022, which requires depth of
    virtio_blk_dma_restart_cb() to be higher than virtio_init().

So the idea is to have exactly one scheme, an explicit set of levels, no
qdev tree depth anywhere.  Something like:

    typedef enum VMChangeStateHandlerDepth {
        VM_CHANGE_STATE_DEPTH_IRQ       = -300, /* this can be multiple */
        VM_CHANGE_STATE_DEPTH_VFIO      = -200,
        VM_CHANGE_STATE_DEPTH_BUS       = -100,
        VM_CHANGE_STATE_DEPTH_DEVICE    = 0,    /* default, all uses 0, rather than QOM depth */
        VM_CHANGE_STATE_DEPTH_BACKEND   = 100,
    } VMChangeStateHandlerDepth;

And since we don't mix use QOM depth, we can even start with zero or
anything, not negative.  Doesn't matter now.

VM start goes low to high, stop goes high to low, as today.

Above should explain the depth design.

For async: we still need support of it to get rid of prepare_cb().  Now
with all VFIO devices under the same level, we can define the async logic
as discussed previously, so that we join() all the async work after
traversing all the handlers at the same depth.  Then in the async handler
for VFIO, we do the trick I mentioned to synchronize between VFIO handlers,
moving P2P to STOP_COPY, then report to join()s.

Then if we plus what Avihai suggested on the debuggability, we'd add a
mutex controlled by a vfio flag, serialize async tasks only for VFIO's,
default off.

Please review above to see if it makes sense to you.

Thanks,

-- 
Peter Xu

