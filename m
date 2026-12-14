Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886E1606A31D
	for <qemu-arm@archiver.kernel.org>; Mon, 14 Dec 2026 20:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N4quJQTf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdCq2-0007Cs-B7; Mon, 14 Dec 2026 15:40:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdCq1-0007C9-Dy
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 15:40:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdCpy-0006pK-75
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 15:40:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797280796;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=bqVsB2yjslzWX4olDf1GiCr5L0sc6PEQPKhMAQkkFSg=;
 b=N4quJQTfoQvur6l/eYkIrq8ey80AbsNNV2JlsG4TwM6I6XP2DfeE3FFOd1/nD7wd96fPwO
 AxPtv4kyk9OXPJXQaA2TYEeSYcoG+x+RWyiYTziGN54FRCC5Yef5HafAjQxlEOnsDpS0/S
 pjO2KGRs+s4OoCaxolB80pgfS/VOIzk=
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com
 [74.125.82.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-2-UuycvMGYMRuGmX7fhIm0Tw-1; Mon, 14 Dec 2026 20:39:54 +0000
X-MC-Unique: UuycvMGYMRuGmX7fhIm0Tw-1
X-Mimecast-MFC-AGG-ID: UuycvMGYMRuGmX7fhIm0Tw_1797280793
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5d5e0a8cdso24721c88.0
 for <qemu-arm@nongnu.org>; Mon, 14 Dec 2026 12:39:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797280793; x=1797885593;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bqVsB2yjslzWX4olDf1GiCr5L0sc6PEQPKhMAQkkFSg=;
 b=tj8WlZZp7YUFpKS7XNZ090PfY7muRUw+2CiWWuSAIx3fWd+0l2cBNb0faxAqY0PvVQ
 R+/dUI+cWDnYgLumWGrpUX7gyebJwjLQ8qN5CZMemtkG/H++kwPTm1EgDpFheeOInc7G
 V1nciicsrWR7bdg6MDY4HxTIesv8Tc9PTBBf8vRUgdYLPd2gi1vRSWrM+OZ4YiGEZWnU
 +plWTpJ7zZMIJSp1FxuOqxN/lIORTi4qop7V8Zz6rN5fcgBDlFY1AwuDffTQHSu1GO+4
 v5M47dYBtgwfLbXlW+uvU9oINVnjfADqhpcF+ad05K6HU+sov3wbteWgsyvYhRIB3B0l
 4KQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHW7gO5URQgyFrdl+z8Et2nJUc0HvN+NCKIrc64Xsx31yWsD2UPnOOXcACUoTHfSP/L6I2dBxpY0A==@nongnu.org
X-Gm-Message-State: AB4q+uEm6VPlfd9WG4Rx9s7e4EmOLKoU8g8DvupYzwA/PzabyKNLSSyB
 8dJp8f92wequuo07Q0h10Fqr9b+MJceSScI2rrWz7PJtMr5aLyuCiJkpeRUXy/xwQVZXJ/6OO/H
 HeiWfOAM5+I9pZIsFtAd08S7Xe0DCytdDKhEzp03KG4S5C7QpZao0ww==
X-Gm-Gg: AZFdTZcipQ+BEEgfTArMRLro+l7pcVdc1ZQseyJmDOa+dzCIqh0cwmdupQ58EK2g1gB
 JFj2UFj5UQPcej5Ro+sXjvjW7FUez5NsKAdxtOsbXP44Nuk+LSxiqdEnN/ZIx4gO1/TGKi6zn+k
 467p4HItcsYu9n7AjfejjYeXBK8zKdt1/e29wX1kYpYP8VfMM8PTmc4jPFTVmKvt40Q8bDBA9HJ
 k4LnhQOQSLJ2l1R2AtMpYvqzGgBq9TO0VUwn+aLrCgFageg/J+WnTZlt8wt4ynsiixg39/etn4v
 FIEghi6VULi/r1wXBjET90ks3MEhIbt5TGzwnFNR0mlM/vxX/E55AHXFMZNP861SuzgD5j3R2Gr
 QgUSJR5k6CFWev5Rv+N2M5fY1cMhebC7OvnBpQsYE3QwM
X-Received: by 2002:a05:7301:1f01:b0:389:ab49:60cf with SMTP id
 5a478bee46e88-389fc98a332mr8063741eec.30.1797280792964; 
 Mon, 14 Dec 2026 12:39:52 -0800 (PST)
X-Received: by 2002:a05:7301:1f01:b0:389:ab49:60cf with SMTP id
 5a478bee46e88-389fc98a332mr8063690eec.30.1797280792073; 
 Mon, 14 Dec 2026 12:39:52 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f772f97asm30622854eec.28.2026.12.14.12.39.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:39:51 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:49 -0500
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
Message-ID: <ayBUFcXusABEyP6X@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: NDvomxRDH0s_rnxGz6QGEUCzdvax-ernkNZtn2RvpR8_1797280793
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:19:45PM +0100, Maciej S. Szmigiero wrote:
> On 8.12.2026 22:25, Peter Xu wrote:
> > On Fri, Oct 23, 2026 at 09:16:18PM +0200, Maciej S. Szmigiero wrote:
> > > @@ -813,8 +803,12 @@ int kvmppc_xive_connect(SpaprInterruptController *intc, uint32_t nr_servers,
> > >       memory_region_add_subregion_overlap(&xive->tm_mmio, 0,
> > >                                           &xive->tm_mmio_kvm, 1);
> > > -    xive->change = qemu_add_vm_change_state_handler(
> > > -        kvmppc_xive_change_state_handler, xive);
> > > +    xive->change_start = qemu_add_vm_change_state_handler_prio_full(
> > > +        kvmppc_xive_change_state_start, NULL, xive,
> > > +        VM_CHANGE_STATE_PRI_HIGH, VM_CHANGE_STATE_DEPTH_XIVE);
> > > +    xive->change_stop = qemu_add_vm_change_state_handler_prio_full(
> > > +        kvmppc_xive_change_state_stop, NULL, xive,
> > > +        VM_CHANGE_STATE_PRI_NORMAL, VM_CHANGE_STATE_DEPTH_XIVE);
> > 
> > So this is one example I start to question myself, on why we needed this if
> > we have the depth info.  I meant, why we still need to specify two
> > different priorities for a same type of device.  We shouldn't.
> > 
> > The depth is exactly the info needed to solve this ordering problem.
> > 
> > I believe it is because we do priority-first approach, which makes sense
> > when we only think about VFIO and its trick on threadify the state
> > transition.  But then it stops making a lot of sense here.. and then it
> > also makes these changes very weird, requiring different PRIORITY passed
> > into vmstate handlers, and split start/stop.
> > 
> > So I'm exploring if we can still make it depth-first, then such issue
> > should go away.  At least, avoid specifying different priorities.
> > 
> > If we go back and think about the VFIO problem, it's fundamentally not
> > about priority, it's about asynchronous.
> > 
> > So I have another thought.  I apologize if I'm asking different things
> > during review, but essentailly I'm thinking with you together to figure out
> > the right approach, and it looks like the problem isn't that trivial to
> > notice what is right upfront..
> 
> Figuring out all possible ordering dependencies between various VM state
> change handlers for this v2 took quite a bit of work...

Thanks for looking into all these.  I hope most of the hard works were not
really wasted, because the next version needs to be done on top of the same
understanding, which was the most important findings.

> 
> Hopefully this new overall design will turn out to be the final one.

Let's try to discuss more thoroughly before doing anything.

> 
> > 
> > So... How about we don't introduce priority at all, but instead this?
> > 
> >    (1) Provide async support for vmstate notifiers
> > 
> >    It means, when an notifier->async is set, vm_state_notify() will create a
> >    thread, let it run, and move on running all the rest notifiers with the
> >    same depth, then before moving to the next depth, join() all the async
> >    notifier threads.  We should likely declare that no BQL is allowed or it
> >    doesn't make sense doing async at all (and vm_state_notify holds it).
> > 
> >    (2) Merge VFIO's prepare_cb() and cb() into one async notifier
> > 
> >    In the notifier, it needs to do the trick I mentioned while discussing
> >    with you on v1, roughly:
> > 
> >    [1] https://lore.kernel.org/qemu-devel/ah86Z0r5sMnxwgo-@x1.local/
> > 
> >    There, sem can't work because we don't have the main thread doing SYNC,
> >    so we need N vfio threads sync itself, start with moving to P2P, all wait
> >    on vfio_p2p_done_event, then moving to PRECOPY_STOP together.
> > 
> >    With this, we can also drop the prepare_cb() completely from the notifier
> >    core when doing this, similarly like what this series do, but without
> >    introducing a new priority concept: just do it in the same notifier with
> >    the sync trick above [1].
> 
> Unless I missed something we still need prepare_cb() (or its equivalent of
> HIGH priority) for implementing the old non-parallelized
> (x-migration-parallel-states=off) mode for benchmarking/debugging/working
> around bugs here and there.

Can we drop it directly and compare between branches?  It would be good to
hear from Avihai on this if he can comment.  It was a nice debug feature if
trivial, but not justified to keep the notifier API only for that if the
concurrent approach is always better.

> 
> > 
> >    (3) We need to enable special depth variables similarly as what you
> >    proposed
> > 
> >    Perhaps starting with throttling qdev_get_dev_tree_depth() to only allow
> >    returning 1<=depth<1000, then we can reuse anything <=0 and >=1000.  Then
> >    we should define:
> > 
> >    - IRQ chips, etc. to use -1/-2/... as you suggested
> > 
> >    - VFIO may need to stick with some constant depth to make sure when
> >      different vfio devices exist at different pci depth they got properly
> >      ordered, say, all with depth 0 enforced (or -1,-2,... but needs to be
> >      lower than irq chips)
> 
> This assumes that there won't ever be need to strictly order VFIO devices
> against VFIO devices at different qdev depths (besides making sure that for any
> two VFIO devices in the system their second state transitions will only start
> after their first state transitions finish) - since their qdev depth will now
> be effectively ignored.
> 
> Or thet we won't need to strictly order in the qdev tree depth VFIO devices
> against non-VFIO devices that have VM state change handlers.
> 
> To be fair, these two observations should not cause problems in the current
> QEMU code AFAIK - just making sure that the trade-offs with respect to future
> enhancements are noted.
> 
> Also, there are still handlers registered without explicit depth (so
> effectively at depth 0) - I presume these should still be ordered with
> respect to VFIO so VFIO should really be at depth 1.

The question is whether those depth=0 notifiers need to be ordered at all.

I had this impression that they're depth=0 only because they never cared.
But it's a good question asked now.  So IMO one way is we ignore them until
needed.

Now thinking again, if the initial problem was only about iothread and so
only that scsi bus & device depth matters:

https://lore.kernel.org/qemu-devel/20190620173709.14753-4-stefanha@redhat.com/

Then I wonder if we can assume that most of the rest do not care, and then
we can also explicitly define the depth always, even including the iothread
problem, where we can define depth for the scsi bus and scsi device.

The point is to avoid a mixture of definition of depth to be either one of
(1) qom depth, (2) custom.

We could break things if some silent dependency introduced after Stefan's
depth work, but then we trying to maintain old behavior forever will also
be a burden to QEMU.  I actually now slightly prefer doing it the right way
we think.

If so, it'll be clearer IMO, comparing to hard-coding depth for VFIO, which
I'd confess is another way of hack that I proposed before..

> 
> > 
> >    - backends (net, audio, etc.) to be 1000
> 
> For the net backend, this will reverse the ordering versus the virtio(-net)
> handler.
> Looks risky, so net handler may need to go between the VFIO depth and qdev
> base depth - so if VFIO will be at depth 1, net will be at depth 2 and qdev
> depths will then start at depth 3.

This sounds more like the depth isn't the best solution, and I wonder if we
can just define the depth completely and avoid using QOM depth.

Let me loop in Stefan in case he would like to comment.

Thanks,

> 
> There are also some handlers that currently use 0 but will probably need
> moving to 1000 too as they may do DMA: USB EHCI, virtio-rng...
> 
> But this all can be done.
> 
> > 
> > Thanks,
> > 
> 
> Thanks,
> Maciej
> 
> 

-- 
Peter Xu

