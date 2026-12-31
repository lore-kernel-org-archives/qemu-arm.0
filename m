Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307F4606A31F
	for <qemu-arm@archiver.kernel.org>; Thu, 31 Dec 2026 20:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H1XLcJlt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xjNAa-0008Ba-Vd; Thu, 31 Dec 2026 15:54:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjNAY-0008B9-W6
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 15:54:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjNAX-0001RA-Cm
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 15:54:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798750480;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=i4CGomHYciSkskfDHcKJ86tEVZhxR6B9Fud36D/GMIM=;
 b=H1XLcJltZBiNo4vhiJrlDyjEKOZdllEZIQO6GXTtgX8k+ZLuUraoIy/batxPGo1IOWilyD
 J8ZwZeNrpYGOKMqXY0FcyIVkzRbf8taYITzZryvwUUPfpaF0Qblf7WSDnGWPiFV0NK2487
 3jPcXmSI6NnoBHd5uP3TT+dtMoRrDzg=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-145-3C-vPMIZOCK8P8V8RMjrIg-1; Thu, 31 Dec 2026 20:54:38 +0000
X-MC-Unique: 3C-vPMIZOCK8P8V8RMjrIg-1
X-Mimecast-MFC-AGG-ID: 3C-vPMIZOCK8P8V8RMjrIg_1798750478
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-952cd9b0194so1642123485a.0
 for <qemu-arm@nongnu.org>; Thu, 31 Dec 2026 12:54:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798750478; x=1799355278;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i4CGomHYciSkskfDHcKJ86tEVZhxR6B9Fud36D/GMIM=;
 b=vgC58WdTSTXfTZIzqVDpPFWPHtXIF6adXMpVEHguCY8mjzTRGPw2lAbPh80xJj77ga
 5zlX0HMjEzYyWn7e8yLtUqPucVrqhvwANpeb2flt7bbw6GIveMk2rXT9Ijc1gijCKTEI
 oUMUMxw/BhEfhenuqqSYd8q+W0aNZdTQ5uzbZCmWgxjCmfKncMsjueHjuEuZENemHqwz
 AhHIfmQC62QuIsLwdZOUTv5ACHwEsrfnygw7LnIKo4a6+H0qemgWHXEarlwPhe7K3qAz
 mw8OcpaEHbcDazfFhS1DhRfh+k+UeyPAVpsdKwYWJZswfiEtxyID4maooNXQsdFl9USY
 bA1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEpZdGjvM/s1yPQs141+MnayguNsfYsFllEzag4QWzoQsJWxTTcJlNGRvH95ZhVoSRA+eHQiTCz7A==@nongnu.org
X-Gm-Message-State: AB4q+uFfPXa5Tt4vKJVAmENp8JS5IQ6SmA1DMMAOJ/2qex5WI4jgk4gm
 VOfrCpjW20v9RAmry8+BIaBYOuYkm3uTplt9FB/7oJkfPchDAcWhfNv1JQXfyZFFvEzDoL0WXLf
 7FQ30v07nfG2T2v9yRU7qv2D2vXzsFRPoPlER6AiewZWs8cZnkgtuhg==
X-Gm-Gg: AZFdTZe8lODOqg7GZbtA+Ty2ElhnUnMNp9W4z4BPx5nQxovNrN5MjTRVB99rp2k5axR
 7MpgQpzYbfx9iJzFnZM7oo0uXYFD7j2ymgHoXlMYmdpmpmrEdRzWpAkMLjMQPqtcQUPheMr4cr7
 L9Io7MM6TqluysylxAeMd4g/LT483IVFKlwlk1s/uL5jsGmGDV/TiBr/1aGt0ZT7dbOV1LkEpYJ
 3fqmleBdkP3HVDym8dDyk1HvKzVYThIJU4gTim9EXUgaPaoYTmnPow7YUc+1hVPbDPfhJ72Uy7V
 7j242MkFwHoJSlWrHPEDZ0HCKBh5sK7TFMwq9DnU8vNHYKrScvBzaIV9Ej6zkXF3A8LZotv0ile
 O3wQlFEviO5oj4zzJLduF5LH7LhdUpK9yUXy0aIVsAbyC5FQna6Sp87w=
X-Received: by 2002:a05:620a:31a1:b0:939:6de9:4cff with SMTP id
 af79cd13be357-9562c7c84e6mr5714263885a.45.1798750477794; 
 Thu, 31 Dec 2026 12:54:37 -0800 (PST)
X-Received: by 2002:a05:620a:31a1:b0:939:6de9:4cff with SMTP id
 af79cd13be357-9562c7c84e6mr5714261085a.45.1798750477263; 
 Thu, 31 Dec 2026 12:54:37 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9249900e86esm274404736d6.12.2026.12.31.12.54.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:54:36 -0800 (PST)
Date: Thu, 31 Dec 2026 15:54:35 -0500
From: Peter Xu <peterx@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Fabiano Rosas <farosas@suse.de>, qemu-devel@nongnu.org,
 Juraj Marcin <jmarcin@redhat.com>, Gavin Shan <gshan@redhat.com>,
 qemu-arm@nongnu.org
Subject: Re: [PATCH for-12.0 v2 8/9] arm/machine: Move all VMSTATE_VALIDATE()
 usages into post_load
Message-ID: <azbBC1hvrKvrJ8Nk@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261126231631.3392756-1-peterx@redhat.com>
 <20261126231631.3392756-9-peterx@redhat.com>
 <87pkvqqtlm.fsf@suse.de>
 <CAFEAcA_By1BDLuZKaSVyKKwefe2KBaTf_4+tHMu_AORxOpWp7A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAFEAcA_By1BDLuZKaSVyKKwefe2KBaTf_4+tHMu_AORxOpWp7A@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: r2LZyQMVpIo2ddESBtTH5qkQhHEp6qojmke40M8NDR8_1798750478
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:50:49PM +0000, Peter Maydell wrote:
> > > +    /*
> > > +     * Check MPU_RNR in-bounds. If no MPU, we still migrate these fields
> > > +     * but number of regions == 0 and MPU_RNR is RAZ/WI so also 0
> > > +     */
> > > +    valid = env->pmsav7.rnr[M_REG_NS] < cpu->pmsav7_dregion ||
> > > +        (cpu->pmsav7_dregion == 0 && env->pmsav7.rnr[M_REG_NS] == 0);
> > > +    if (!valid) {
> 
> I'm not really a fan of this use of an intermediate bool, especially
> with a generic name like "valid" and that we reuse later. Either
> the condition is simple enough to do inline in the if(), or else
> it's complicated enough to factor out into a function. I would
> just put the condition in the if().

Will do.

-- 
Peter Xu

