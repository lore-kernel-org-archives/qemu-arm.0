Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCC0606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 16:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gNSeqOoa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xg2NR-0002D0-Jy; Tue, 22 Dec 2026 11:06:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg2NN-0002Cd-Uu
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 11:06:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg2NK-0006ul-Qq
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 11:06:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797955562;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=y3zrlu4oHe1+UQafovP+B2Dyn46fqnoUVicWGTmZOq8=;
 b=gNSeqOoajnr79ey/xjfE5YhHsCW8+3nlBk4269KV15K4E61zhMNQDR1oFsWCOlR99Tbgfk
 d/IxLY+jy1FnjYhLsVtDzh9jW0uPlM3nHlkqBew3XfJxBFfKzjDqJDDXu9+CSwDeKbPap+
 TCQ7lV2wJVfswi0hvltNKUCqKMnFzTc=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-526-PYDlRsZiMNawxRCkWI3r8g-1; Tue, 22 Dec 2026 16:05:59 +0000
X-MC-Unique: PYDlRsZiMNawxRCkWI3r8g-1
X-Mimecast-MFC-AGG-ID: PYDlRsZiMNawxRCkWI3r8g_1797955559
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bdb38a4f5eso7811355e9.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 08:05:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797955558; x=1798560358;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V9JvSuqLNQy5C3AWOe1nfHlu0SxL57agDZjioUi4Wpo=;
 b=MYmJImdEfut8y9pGdoVgAzXZDmDreZKPnYw7s8Uno+B+/obcE653Uz5nZlBsZn4hjH
 QLRZ+tCbYqGXxymWQSkrO1Ctwu0mw05XXZhI1bGElmwmclFXe/IaxeQnt7EJNcsiM4Kc
 N2M1v1aP2NwvZRveZciNMRdjXFHdKdTz9bXbvtWWWFJOoKOjqn/l/z9OWGQe0jTzja8z
 YODhW2gJ/A2oKhrRrLBwR02NJXqDtCPcG5fX97e0A2bBEJSreLqIqAGs8gM5jHYN6/XY
 JyelmLoiRC1jsWgyZRm+AuvttjsLQ1DGXxdoPL9pcTLiKIBF07y6ypXbkX0PI20eWmr3
 XbDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFF8ow/AO7/y4T3qDH7+4BZlCGzNdv8dhl3171eoY8MQzxkgRn01MXALCdxm24Hz1knzMhRkXtI8w==@nongnu.org
X-Gm-Message-State: AB4q+uFKBm57FY9ZxQl3ngncpBBU+StHp43ieYynCUctOAKkF+GUa8TA
 jS8wnTt8bzZJ1taq8b8YB+N7mRn+YAZ1tMVTCf9zMK/i/se+SfdjJaLFgh1q1pAm42LxU+DJYXd
 1UjMpluZeuXk27Wm14oIR4LDitZdZcJHfGnP5M9ACLdVSsD/kQ9bYAg==
X-Gm-Gg: AZFdTZek7+QquTOVZ+H7GXOYJGFH9yFjhPuLCVuchY39gjXCj+wfmehNxNbndtkO8b4
 LYScjFLR6QES/QqpQiIwpnRazqC1ds2DVX1ZcPR/RYXbwdeoogWfmv25NUuMA4CO/PacOe92cGC
 eJ+MMV90zFkoiNBQOO08mhpKVYPyBNGHAqCY+zdFUIXi9CaSZWRVQj6VrNKijc/TXDSAoUxlHYw
 GHnXBlntCypqOa2mXwtFidvYlpRa0TnTI7ZZ79pbAH2IS0Kp368ocbD/N6Ih6CsuqzpRa/vTXbO
 wXrZ5o6WYnwgI/QdFKbQltOoTBVp6OMCFsWFL2by9znUrI94rUwieW4TTcVOKsiLulvpWdq9XQw
 kb3i0vlwnVr8HAWof0vyRjmvFVt1Rd4GgkzSODEEptnPCxAUEFVrG+rkTqRvkqIJP85ZV0IbLFu
 Fb+RzHJq1FZjZL3BMhH3E9xBJdnHo=
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id
 5b1f17b1804b1-4bdcf8b92e8mr51297575e9.10.1797955558473; 
 Tue, 22 Dec 2026 08:05:58 -0800 (PST)
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id
 5b1f17b1804b1-4bdcf8b92e8mr51297145e9.10.1797955558037; 
 Tue, 22 Dec 2026 08:05:58 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm25441504f8f.57.2026.12.22.08.05.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 08:05:57 -0800 (PST)
Message-ID: <f7fefe7c-6704-4981-b06b-bbb351f9b540@redhat.com>
Date: Tue, 22 Dec 2026 17:05:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 00/20] kvm/arm: Introduce a customizable aarch64 KVM
 host model
To: Khushit Shah <khushit.shah@nutanix.com>,
 Eric Auger <eric.auger@redhat.com>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>
Cc: "eric.auger.pro@gmail.com" <eric.auger.pro@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 Shaju Abraham <shaju.abraham@nutanix.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>,
 "armbru@redhat.com" <armbru@redhat.com>, "mbawa@redhat.com"
 <mbawa@redhat.com>, "cohuck@redhat.com" <cohuck@redhat.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <1AC3E9C1-279F-404A-8282-A23D5A13B4B0@nutanix.com>
 <45cf5f3e-7203-4bcc-a512-b8631b43749f@redhat.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <45cf5f3e-7203-4bcc-a512-b8631b43749f@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bt44XfnbSyPGPYwpGUmeaQSLqXP-4OTxv7GDM59WLBM_1797955559
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 3:38 PM, Eric Auger wrote:
> Hi Khushit,
>=20
> On 12/21/26 11:51 AM, Khushit Shah wrote:
>>
>>
>>> On 3 Dec 2026, at 10:38=E2=80=AFPM, Eric Auger <eric.auger@redhat.com> =
wrote:
>>>
>>> !-------------------------------------------------------------------|
>>>  CAUTION: External Email
>>>
>>> |-------------------------------------------------------------------!
>>>
>>> This series enhances the current host KVM model with capability to
>>> set writable ID reg fields.
>>>
>>> Since v6.7 kernel, KVM/arm allows the userspace to overwrite the values
>>> of a subset of ID regs. The list of writable fields continues to grow.
>>> The feature ID range is defined as the AArch64 System register space
>>> with op0=3D=3D3, op1=3D=3D{0, 1, 3}, CRn=3D=3D0, CRm=3D=3D{0-7}, op2=3D=
=3D{0-7}.
>>>
>>> The end goal is to get more flexibility when migrating guests
>>> between different host hardware. This series is a prerequisite for
>>> aarch64 named vcpu models.
>>>
>>> QEMU retrieves the writable ID fields from KVM UAPI and
>>> match them against a generated description of ID regs and their
>>> named fields that stem from AARCHMRS Registers.json file.
>>> Current description is based on latest 2026-03 edition.
>>> The content of the generated files was compared against kernel
>>> linux/arch/arm64/tools/sysreg file. It is not straightforward
>>> to have unit tests for python scripts as there are many cases for
>>> field extraction.
>>>
>>> For each writable named field a uint64 property is created
>>> following the "SYSREG_<REG>_<FIELD>" naming convention. REG and
>>> FIELD names are those described in ARM ARM Reference manual.
>>>
>>
>> Hi,
>>
>> I would like to start a discussion on whether we should introduce only
>> writable properties, or both writable and non-writable properties.
>>
>> I believe properties for all fields should be exposed, for the
>> following reasons:
>>
>> - These properties give us the host-exposed values for those fields,
>>   which is required for the end goal of this series (which I assume is
>>   to enable migration across similar hosts, such as across kernel
>>   versions). Without verifying the complete ID register view exposed
>>   to the guest, I am not sure how that can be accomplished.
> wrt that argument, the question is do we want people to migrate between d=
ifferent HW with the host model or do we encourage them to use named vcpu m=
odels instead?
> Some background:=20
>=20
> Enhancing the host model with SYSREG capabilities was motivated by bringi=
ng an infrastructure to tweak what is tweakable and understand what is twea=
kable.=20
> Historically we have had a lot of pain understanding what was blocking wh=
en migrating between different hosts. Then we added useful traces about blo=
cking idregs and with latest qemu you now have the list of blocking regs an=
d this series brings the capability to understand whether they are tweakabl=
e and overwrite them.=20
>=20
> Effectively it does not allow to read all IDREG values and I understand t=
his is a problem for getting the full picture, which is currently targeted =
by the named vcpu models.
>=20
> Personally I am fine with both solutions but I would like to collect othe=
r feedbacks before adding more bits in this series which already lacks revi=
ews.
>=20
> If we expose all IDREG fields, then we need to incorporate your "[RFC PAT=
CH v5 19/21] qmp: add query-cpu-props-info command" in this series because =
we must provide a way to understand what is writable (currently this is ach=
ieved by exposing only what is writable). =20
>=20
> At the moment I counted 410 writable ID reg fields versus 449 in total.=
=20

As reported by Khushit, those figures are actually for named vcpu models wh=
ich expose most of all ID reg fields except a few of them (CLDIR_EL1, CCSID=
R1/2_EL1, GMID_EL1, MPIDR_EL1, SMIDR_EL1, GIC, ...). Sorry for the noise.

As of now host model exposes 158 writable fields through SYSREG_* props, ou=
t of 449 named fields.

Thanks

Eric


>> - For named CPU models, we need properties for all fields to define
>>   the full ID register view. It would be inconsistent to expose these
>>   properties for named CPU models but not for the host model.
> Well I don't know whether it is inconsistent. Those are different models.=
 Nevertheless I checked on x86 and it seems named vcpu models and x86 host =
do have the same props which goes in favour of unification> - No extra veri=
fication effort is needed, as KVM will reject any
>>   unsupported value anyway.
>> - Some fields are not writable, but their values are determined by
>>   vCPU init flags (sve, pauth, ...). Not exposing these fields would
>>   require separate non-SYSREG properties for each of them.
> agreed. But that's again another feature we add the prereq series and I w=
ould like to collect more reviews/opinions about it because it makes the co=
existence of both legacy composite options and SYSREG props more complex an=
d besides you I did not receive much feedback about the preferred strategy.
>=20
> Peter, Richard, any opinion?
>=20
> Thanks
>=20
> Eric>=20
>> I=E2=80=99d love to hear your thoughts on this.
>>
>> Thanks,
>> Khushit
>>
>>> SYSREG properties are applied at the end of the initialization
>>> chain, after legacy composite options (sve, pauth, ...). They
>>> do not substitute to them because legacy options do more than
>>> just changing the value of ID registers. They may also interact
>>> with KVM to init the vcpu with specific features or set some
>>> VM capabilities. SYSREG properties just affect the corresponding
>>> ID register field. Some checks are performed to make sure their
>>> value is not inconsistent with legacy composite options.
>>>
>>> The list of SYSREG properties can be retrieved through the qmp
>>> monitor using query-cpu-model-expansion. They return the current
>>> value for the corresponding field. The qmp command also allows to
>>> test  setting new values. In static mode, they are tested at qemu
>>> level only, against field length, arch enum values if any and
>>> consistency with legacy composite options. With full expansion,
>>> the values are tested against KVM using a scratch vcpu initialized
>>> with the right legacy composite property values.
>>>
>>> Connie & Eric
>>>
>>> This series can be found at:
>>> https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__github.com_eauge=
r_qemu_tree_arm-2Dcpu-2Dmodel-2Dv11&d=3DDwIDAg&c=3Ds883GpUCOChKOHiocYtGcg&r=
=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86yrVmSMkBp0&m=3DvKZgRGCE9pPJYwhPBrJ8Wj96=
Jrd4ElwIB6JGO1u-Tt4fPazug2k1wRG--qilGM2r&s=3Ds7njRZYpMxKdCzJNHMqfW6xHjDoo5V=
gerStpDb1f6CQ&e=3D=20
>>>
>>> History:
>>> --------
>>> v10 -> v11:
>>> - rebase on top of v11.2 since some prerequisite patches
>>>  landed there
>>> - cpu->isar.idregs are no more initialized from max scratch
>>>  vcpu and they reflect the values from the vcpu initialized
>>>  with the proper vcpu init features.
>>> - kvm_arm_override_idreg_field replaced by kvm_arm_set_idreg_field
>>>  which takes a vcpu directly and returns the applied value (re-read)
>>> - reordering of getter and setter
>>> - we do not hide non yet writable props that are known to conflict
>>>  with legacy composite options
>>> - removal of writable-only stuff because it does not belong to
>>>  that series and anyway supporting props for non writable fields
>>>  requires other setters
>>>
>>> v9 -> v10:
>>> addressed all Khushit's comments/suggestions. Here is the
>>> list of main changes.
>>>
>>> - MIDR, REVIDIR, MPIDR storage move (this may be sent as a
>>>  separate prerequisite series)
>>> - rebase on demux register handler that has just landed
>>>  - update the json extractor accordingly
>>> - Generate conditional enum values
>>> - reorganize script patches to have the generated header
>>>  in the same patch which is much easier to maintain
>>> - New macro to encode arch enum value and ValueRanges which
>>>  gives a much more compact header. Also enabled to remove
>>>  check-patch error
>>> - Put a maximum of code in cpu64.c instead of kvm.c to
>>>  pave the way for other acceleration support. Also
>>>  changed the consistency check handling by skipping potential
>>>  new props that are known to collide with legacy composite options
>>> - add writable_only param to pave the way for exposing all fields
>>>  as props
>>> - fixes in the qmp expansion code
>>>
>>>
>>> Cornelia Huck (3):
>>>  target/arm/kvm: Retrieve writable ID reg map
>>>  arm-qmp-cmds: introspection for ID register props
>>>  arm/cpu-features: Document ID reg properties
>>>
>>> Eric Auger (16):
>>>  target/arm/cpu-sysregs.h.inc: Update with automatic generation
>>>  arm/cpu: Add infra to handle generated ID register definitions
>>>  target/arm/cpu-idregs.h.inc: Generate with script
>>>  target/arm/cpu-idregs.h.inc: Generate enum values
>>>  target/arm/cpu-idregs.h.inc: Generate reserved fields
>>>  target/arm/cpu-features.h: Remove SEBEP and TME
>>>  arm/kvm: Sync isar.idregs[] with all writable host ID regs on vcpu
>>>    init
>>>  target/arm/cpu64: Add properties for writable IDReg fields
>>>  target/arm/kvm: Implement SYSREG property getter
>>>  target/arm/cpu64: Introduce arm_cpu_apply_sysreg_props
>>>  target/arm/kvm: Introduce kvm_arm_set_idreg_field helper
>>>  target/arm/kvm: Apply SYSREG props
>>>  target/arm/kvm: Add consistency checking for SYSREG props
>>>  target/arm/kvm: Implement SYSREG property setter
>>>  target/arm/cpu64: Add helper to test SYSREG props against a scratch
>>>    vcpu
>>>  target/arm/kvm: Introduce kvm_arm_create_init_scratch_vcpu()
>>>
>>> Shaju Abraham (1):
>>>  target/arm/cpu_idregs: Generate tables for Arm64 ID registers and
>>>    fields
>>>
>>> docs/system/arm/cpu-features.rst              |  111 +-
>>> target/arm/cpu-features.h                     |    2 -
>>> target/arm/cpu-idregs.h                       |   78 +
>>> target/arm/cpu.h                              |    7 +-
>>> target/arm/kvm_arm.h                          |   22 +-
>>> target/arm/cpu-idregs.h.inc                   | 1549 +++++++++++++++++
>>> target/arm/cpu-sysregs.h.inc                  |   10 +
>>> target/arm/arm-qmp-cmds.c                     |  160 +-
>>> target/arm/cpu-idregs.c                       |   93 +
>>> target/arm/cpu.c                              |    5 +-
>>> target/arm/cpu64.c                            |  324 ++++
>>> target/arm/kvm-stub.c                         |   16 +
>>> target/arm/kvm.c                              |  208 ++-
>>> scripts/aarch64_sysreg_helpers.py             |  118 ++
>>> .../update-aarch64-cpu-sysreg-properties.py   |  331 ++++
>>> scripts/update-aarch64-cpu-sysregs-header.py  |   59 +
>>> target/arm/meson.build                        |    1 +
>>> target/arm/trace-events                       |    9 +
>>> 18 files changed, 3069 insertions(+), 34 deletions(-)
>>> create mode 100644 target/arm/cpu-idregs.h
>>> create mode 100644 target/arm/cpu-idregs.h.inc
>>> create mode 100644 target/arm/cpu-idregs.c
>>> create mode 100644 scripts/aarch64_sysreg_helpers.py
>>> create mode 100644 scripts/update-aarch64-cpu-sysreg-properties.py
>>> create mode 100755 scripts/update-aarch64-cpu-sysregs-header.py
>>>
>>> --=20
>>> 2.56.1
>>>
>>
>=20


