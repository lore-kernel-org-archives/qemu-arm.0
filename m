Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB30606A31A
	for <qemu-arm@archiver.kernel.org>; Wed, 23 Dec 2026 13:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S9Ktuoq2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xgMT8-0000Xq-RC; Wed, 23 Dec 2026 08:33:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgMT1-0000X7-OS
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 08:33:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgMSz-0008Fr-EL
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 08:33:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798032796;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rezDNvaM3c70x9jUt+UmjxMVYybRnnMFgVMi1h8Do4o=;
 b=S9Ktuoq2HZt6RF7R+eGg8IBdVdsM/J3f4dUe+Y2FqvW4RXn8xgI9+nkgjnPp4y/Sy3NHZN
 RFEFwjiLRDNTfwB+FUM1oUn4LTGVYREGuycwyrqUlH84Lagr1HOY6g4yJrXehBweYoKkRM
 Bh8BDbcHck23NDE1QqdkycfFQoqxNLI=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-328-CP1cd8lXOZuteSykzTnzXg-1; Wed, 23 Dec 2026 13:33:14 +0000
X-MC-Unique: CP1cd8lXOZuteSykzTnzXg-1
X-Mimecast-MFC-AGG-ID: CP1cd8lXOZuteSykzTnzXg_1798032794
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a204f135ffso12549065e9.1
 for <qemu-arm@nongnu.org>; Wed, 23 Dec 2026 05:33:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798032793; x=1798637593;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rezDNvaM3c70x9jUt+UmjxMVYybRnnMFgVMi1h8Do4o=;
 b=Z9cMAlj8Q7XJ+yN3Yt/5Gm1f4L6IK6hIJFo2N/WF7S9gF5ttjA8YTHQo4Ff68J97sG
 Gop7djqKsX9ATuXDbAITY5s3B3uHCJPSzIRcCxs4f8TmrhunxMwLCjKR7e+JTDb9TsGg
 7P8Rgqc/J39hi+YWDDkDyXhXhHKwfAfhhFZjVpIMzy8Ywtl5APcyHdt48l7ECbEyQUVO
 q5adoT4EcMKh+Zrk97aFKlN2L3kA+cBK7qtCeYwFFM+JkQnUVTHGmqEkI83BdEGIGPgV
 8X80jEC0Jl/01osEXf/T4XH2dbup6uX/Qdm3+DoowdKo87qOBr1R7LyrMZyQtn2RASqv
 fxgg==
X-Forwarded-Encrypted: i=1;
 AL+hErGgbrThH1vC9NCFhaPiEBR09YqpBhcs3W0dB9rfgqerUWdmHtqR9IkxjO6FSNelZmD02/vnVNAtrQ==@nongnu.org
X-Gm-Message-State: AB4q+uHZjeaiFpy8FjfWsHNA10u7urW/E1ddMWsunuNhvF3kMgPm80sp
 tgbW+puq2KTezAt1O6dn73ld+548/2ud5R4CPZXt/s8KmgUOR6p9MM2yjiXH+Qa+quFOflyMFaG
 U0Bef5Unfz+mGuZzhCi0NgNOjySwlGIWNaybxrWMz1Yei7Zuvk2ciyg==
X-Gm-Gg: AZFdTZeh4JcVJRHbfjlGBr8ognR3trAKOqGV/i996QgZ97BNjkhUEll0PCWfkcdo8Wk
 zpgJVHKXx3dbFaWl8MrQV4fvIkNRzuM3bLanTmk5LMMi3ERit2esSvXQIEazXA/yr1enLLf9y6y
 E3xp1X2GgQX7czLxL3ybZdebBuLCoqTUVPUnKYCOfIaUpMSZd9HoGI3fBAnhMI2+3xATapMYus+
 ftoFOzMEEpDwF0hqsc+ldPLsieLB9u0VaD5KwQ76tj3HjLKCxKdAWTnsW6AGND+gyXcr/9F6IRV
 ijCzeZXtUHWqBrb43IGMYkddqfU1qR7v/odiOUYB8+IMnifRm1kuqBvcBCldTQVDlnzsUhDdFm7
 LsApqg9LRIHwnTmCNv7idPu9lFxJSmn0hJziRsI1tqne3Rb26QXnKcL+yQARYoPEyhdYiYmjLOx
 Szs9b2YJT+NB/AKQd97dqm/xA+yA==
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id
 5b1f17b1804b1-4bdd20f7c6cmr96351975e9.7.1798032793570; 
 Wed, 23 Dec 2026 05:33:13 -0800 (PST)
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id
 5b1f17b1804b1-4bdd20f7c6cmr96351465e9.7.1798032793118; 
 Wed, 23 Dec 2026 05:33:13 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff4c22bf5sm14569681f8f.54.2026.12.23.05.33.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 05:33:12 -0800 (PST)
Message-ID: <b6b8a2cf-eaf8-4b56-aa50-eee2eb17505c@redhat.com>
Date: Wed, 23 Dec 2026 14:33:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: OcMiuFhub2EUyX2KzJ-PI45jO8AOLk3EUyP0jAAgJ3I_1798032794
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit, 

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Hi All,
> 
> Here is v5 of the RFC for named CPU models on Arm64/KVM.
> 
> Based on Eric Auger's customizable host-model series:
> v11: https://lore.kernel.org/qemu-devel/20261203171020.2594683-1-eric.auger@redhat.com/
> 
> Previous v4: https://lore.kernel.org/qemu-devel/20260921123249.1708067-1-khushit.shah@nutanix.com/
> 
> branch: https://github.com/khushit-shah-nx/qemu/tree/rfc-v5
> 
> Background:
> =============================================================
> Currently QEMU only supports -cpu host/max for KVM on Arm64. This blocks
> live migration of VMs between hosts that differ in CPU features.
> 
> This RFC proposes hierarchical named models for Arm64 under KVM. A named
> model is a strict contract of the CPU features exposed to the guest, so
> the same model resolves to the same guest-visible ID registers on any
> capable host. Models can be customized further by overriding individual
> ID-register fields (e.g. SYSREG_ID_AA64ISAR0_EL1_SHA1=0).
Looks in a pretty good shape to me. What needs to be clarified is the mix of legacy composite options and SYSREG options. It is not crystal clear what is allowed in terms of combination and sometimes, the line is blurred between both. 

> 
> On top of the models, this series adds the QMP introspection support on
> Arm that the management layer already depends on for x86:
> `query-cpu-definitions` lists the models a host can run and reports
> blockers for the ones it cannot, `query-cpu-model-expansion` resolves a
> model to its full set of properties, and the new `query-cpu-props-info`
> reports the values the host supports for each property. The aim is feature
> parity with x86 so existing tooling can consume Arm named models with
> little change.
> 
> TL;DR examples:
> =============================================================
>   # Boot a named model
>   qemu-system-aarch64 -cpu grace-v1 -machine virt,accel=kvm ...
> 
>   # Named model with ID-register field override
>   qemu-system-aarch64 -cpu grace-v1,SYSREG_ID_AA64ISAR0_EL1_SHA1=0 ...
> 
>   # -cpu host with ID-register field override
>   qemu-system-aarch64 -cpu host,SYSREG_ID_AA64ISAR0_EL1_AES=1 ...
> 
>   # query-cpu-model-expansion
>         "model": {
>             "name": "graviton4-v1",
>             "props": {
>                 "SYSREG_ID_AA64ISAR0_EL1_AES": 2,
>                 "SYSREG_ID_AA64ISAR0_EL1_SHA1": 1,
>                 "SYSREG_ID_AA64ISAR0_EL1_SHA2": 2,
>                 "SYSREG_ID_AA64ISAR1_EL1_APA": 3,
>                 "SYSREG_ID_AA64PFR0_EL1_SVE": 1,
>                 "sve": true,
>                 "sve128": true,
>                 ...
>             }
>         }
> 
>   # query-cpu-definitions: blockers reporting
>         {
>             "name": "graviton4-v1",
>             "typename": "graviton4-v1-arm-cpu",
>             "unavailable-features": [
>                 "SYSREG_ID_AA64ISAR0_EL1_SM3",
>                 "SYSREG_ID_AA64ISAR0_EL1_SM4"
>             ],
>             "static": false,
>             "deprecated": false
>         }
> 
>   # new query-cpu-props-info: supported values per property
>         {
>             "name": "SYSREG_ID_AA64ISAR0_EL1_AES",
>             "supported-values": [
>                 { "min": 2, "max": 2 },
>                 { "min": 1, "max": 1 },
>                 { "min": 0, "max": 0 }
looks unexpected 

>             ],
>             "type": "number"
>         },
>         {
>             "name": "sve",
>             "supported-values": [ true, false ],
>             "type": "boolean"
>         }
> 
> Changes from v4 -> v5:
>     - Rebased on top of Eric's v11 (hashtable based SYSREG_ props)
>     - Added support for SYSREG_ props to drive vCPU init flags.
>     - Incorporated feedback of v10 review.
>     - Removed neoverse-v2-v2 model.
>     - QMP commands now respects machine options.
> 
> TODOs:
>     - Documentation and qtests.

potentially there are also functional tests:

tests/functional/x86_64/test_cpu_model_versions.py
> 
> Thanks,
> Khushit
> 
> Khushit Shah (21):
>   target/arm: expose SYSREG_ props for REVIDR_EL1 and AIDR_EL1
>   target/arm/kvm: enable writable implementation ID registers
>   target/arm/kvm: read all ID registers from KVM
>   target/arm: expose all ID register fields as properties
>   target/arm: let SYSREG_ props drive KVM vCPU init features
>   target/arm: skip creating SYSREG_ properties for few ID registers
>   target/arm/kvm: handle writeback to DCZID_EL0
>   target/arm: introduce named CPU model infrastructure
>   target/arm: fix SVE finalize for named CPU models
>   target/arm: disable PMU support for named CPU models
>   target/arm: add arm-v9.0-a-v1 named CPU model
>   target/arm: add neoverse-v2-v1 named CPU model
>   target/arm: add graviton4-v1 named CPU model
>   target/arm: add grace-v1 named CPU model
>   target/arm: fail named CPU models on unknown non-zero feature ID regs
>   target/arm/qmp: allow named CPU models on cpu-model-expansion
>   target/arm/kvm: compute host-supported values for ID register fields
>   target/arm: report 0 as supported for ID fields gated by vCPU init
>     flags
>   qmp: add query-cpu-props-info command
>   target/arm/qmp: implement query-cpu-props-info for KVM
>   target/arm/qmp: hook blockers in query-cpu-definitions
> 
>  hw/arm/virt.c                                 |   6 +
>  qapi/machine.json                             |  86 +++
>  .../update-aarch64-cpu-sysreg-properties.py   |   9 +
>  stubs/meson.build                             |   1 +
>  stubs/qmp-cpu-props-info.c                    |  12 +
>  target/arm/arm-qmp-cmds.c                     | 185 +++++-
>  target/arm/cpu-idregs.h.inc                   |   2 +
>  target/arm/cpu-models-stubs.c                 |  19 +
>  target/arm/cpu-models.c                       | 604 ++++++++++++++++++
>  target/arm/cpu-models.h                       |  40 ++
>  target/arm/cpu-sysregs.h                      |   2 +-
>  target/arm/cpu.c                              |  16 +
>  target/arm/cpu32-stubs.c                      |  10 +
>  target/arm/cpu64.c                            | 258 ++++++--
>  target/arm/internals.h                        |   4 +
>  target/arm/kvm-stub.c                         |  13 +
>  target/arm/kvm.c                              | 242 ++++++-
>  target/arm/kvm_arm.h                          |  41 ++
>  target/arm/meson.build                        |   2 +
>  tests/qtest/qmp-cmd-test.c                    |   1 +
>  20 files changed, 1473 insertions(+), 80 deletions(-)
>  create mode 100644 stubs/qmp-cpu-props-info.c
>  create mode 100644 target/arm/cpu-models-stubs.c
>  create mode 100644 target/arm/cpu-models.c
>  create mode 100644 target/arm/cpu-models.h
> 
Thanks

Eric

