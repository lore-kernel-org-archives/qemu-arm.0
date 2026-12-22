Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A53606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 18:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bFIAnh+l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xg4T5-0004hK-6V; Tue, 22 Dec 2026 13:20:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg4Sw-0004Xg-Qu
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 13:20:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg4Su-00079k-2W
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 13:20:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797963598;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lEw5HrzcxaSvXPZnqZxjcUYIaT4BR9PTM2+rjNzieOc=;
 b=bFIAnh+lF4zvaVI7XFL1lGVEVtVYNoFRoNWKAlLfKnFyIx9wTRhHE+GYlZIBExN22kHSaN
 mz8mkCmY3QSvPCenWNK7XBI5iiLI5vAVJy+opRlczF6jfedQsF7dWIGoX0WL/RztMDVnBk
 DumqrvHS3jIoVkG86ohOsRFJCcGtRL4=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-132-GbwvuoI7MnKWjLZ4ObFwrw-1; Tue, 22 Dec 2026 18:19:55 +0000
X-MC-Unique: GbwvuoI7MnKWjLZ4ObFwrw-1
X-Mimecast-MFC-AGG-ID: GbwvuoI7MnKWjLZ4ObFwrw_1797963595
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4ee9c211e24so649633f8f.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 10:19:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797963594; x=1798568394;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KVFj6afkAM3s4HW7ZVoxoJyvVe71GzraH84VkKDat9I=;
 b=Uy6FJbbzNVUIJIZYSlFinM8Ums0XcyZxSZOVdIq9E55dYn53IATIbiI6ZPfDLICgLs
 3kSnSm8S9rKef3lMkFaA1++4dwtXCRwGhp8QmBZlLs/WG/8bGK3BGixwXfZ2QZKJmL18
 t/4kJ5sgWyykSffWsMM6s4NdSOsiUgLz9phttCIkBzLg8KlWRAzuqtvOQtPA334YQEDi
 OgQO/yw18W8JlrlzWcuRS0WMOjIs0jJamDAUBkR377NaCZQuXyNbWKOKE6shUAZSr/Ob
 Psw1UPBBIAGGd11ia/HqNlHsrZ3U3DlZjX0H17WKQWH71y/WSNLe1gN67RP3tZG0cPee
 b4Gw==
X-Forwarded-Encrypted: i=1;
 AL+hErHCfvDWPeKxsv3EaM2UmNPzRMGfFPMonoqWqyXZ4PvZYClsTEMSbEEcSc5XXs487JjEDemwwGfuzg==@nongnu.org
X-Gm-Message-State: AB4q+uGKJFhRTub665eK4q8ZDMZpZNthvwTw5exgmW1kVvlhN7yz2v/L
 uuQDvSfla+Tuc5pqdxgN+j6yMQQG1zVK/02Mzwx7FeSKxZ2Z5EQ4bmMTschKAKU38YCEi7O1z0p
 +FyF2LfoYaGvCLaZDJeH42HBkAjVIYRU2KvLa/MEgcfv/NYY3RemW1Q==
X-Gm-Gg: AZFdTZfizFa5j+3ehswkMw4PvmZFLbR8xILoeXqOE6GBLqbF7AjYvxOFtau/AFsW0v4
 csCtnyVL/UftmflH7T5WOcdyZpbEbi59I2MtaN8c0Ln4W/zuHKbrAN3NNU/s8VMiz6di8XV+pMK
 oOW8q2kWIsXml5AzHlfvxt0cs9UhoFlkCe425VvsgqJ7FykG1K1LNWUAuo7vy9sY7REfJhkA80s
 V4sa2mKh97FKRWwrNIxKaa24H526LOSqc8PnHq+8gVbby0/8V7t3C+ptHcbKqbPXJX0upMDGE8+
 HULQ66F15608iXgu/IIK8DjznxevSG9cz9AMqWS4a4sRCQXUc8ZVpEFRLdZ/PMmDCKyWC8oLGtd
 k4EbpCF6M3OdmR8LzpNbn7kyqLw+CyqZXTUQFaFR2tSxhnaUy9mwJWNPHatCYIOO5sHQNmh18Pp
 1ALho9nVY8ZRy1KJ6stJEnczZ8new=
X-Received: by 2002:a5d:584b:0:b0:4ef:a35b:8b5e with SMTP id
 ffacd0b85a97d-4effe8b9662mr5924459f8f.42.1797963594483; 
 Tue, 22 Dec 2026 10:19:54 -0800 (PST)
X-Received: by 2002:a5d:584b:0:b0:4ef:a35b:8b5e with SMTP id
 ffacd0b85a97d-4effe8b9662mr5924415f8f.42.1797963593999; 
 Tue, 22 Dec 2026 10:19:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea1423fsm335689f8f.0.2026.12.22.10.19.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 10:19:53 -0800 (PST)
Message-ID: <59fe3047-01b9-46a1-99aa-eb8be77498e2@redhat.com>
Date: Tue, 22 Dec 2026 19:19:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 11/21] target/arm: add arm-v9.0-a-v1 named CPU model
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-12-khushit.shah@nutanix.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-12-khushit.shah@nutanix.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VmxT2QqRk1P6JKM5sIpjVW0Vxi3qfo1d46XdqxRZTOQ_1797963595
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add a KVM-only named CPU model for the Armv9.0-A baseline, following
> DDI0487 revision M.c. The property list is the architecture-mandated
M.c is not the latest

> ID-register field view.
>=20
> Pointer authentication is omitted because a v9.0-A core may implement
> any PAuth algorithm.
>=20
> Named models start from a zeroed ID-register view, so features whose
> "not implemented" encoding is non-zero (for example TGran64=3D0xF,
> DoubleLock=3D0xF) are set explicitly.

I think you must lsit here all the stuff that are not strictly mandated by =
v9.
granules are part of it but there are also a bunch of stuff that depends on=
 Fp+AdvSIMD
So you assume this model has this later. This needs to be documented.=20

>=20
> The model is not realizable on its own; implementation-defined fields
Do you enforce somewhere it is not realizable? I think it should.

> such as CTR_EL0.{CWG,ERG} and ID_AA64DFR0_EL1.CTX_CMPs still have to be
> supplied on the command line. However, this provides a useful baseline
but anyway it is not realizable, so no need to mention the above

> for upcoming reference core models.
>=20
> Final ID register state requested from KVM for "arm-v9.0-a-v1":
> [  0] AIDR_EL1                 =3D 0x0000000000000000
> [  1] CLIDR_EL1                =3D 0x0000000000000000
> [  2] CTR_EL0                  =3D 0x0000000080008000
> [  3] DCZID_EL0                =3D 0x0000000000000000
> [  4] GMID_EL1                 =3D 0x0000000000000000
> [  5] ID_AA64AFR0_EL1          =3D 0x0000000000000000
> [  6] ID_AA64AFR1_EL1          =3D 0x0000000000000000
> [  7] ID_AA64DFR0_EL1          =3D 0x000000f000101009
> [  8] ID_AA64DFR1_EL1          =3D 0x0000000000000000
> [  9] ID_AA64DFR2_EL1          =3D 0x0000000000000000
> [ 10] ID_AA64FPFR0_EL1         =3D 0x0000000000000000
> [ 11] ID_AA64ISAR0_EL1         =3D 0x0221100010210000
> [ 12] ID_AA64ISAR1_EL1         =3D 0x0000011100211002
> [ 13] ID_AA64ISAR2_EL1         =3D 0x0000000000000000
> [ 14] ID_AA64ISAR3_EL1         =3D 0x0000000000000000
> [ 15] ID_AA64MMFR0_EL1         =3D 0x00000111ff000000
> [ 16] ID_AA64MMFR1_EL1         =3D 0x0000000000211000
> [ 17] ID_AA64MMFR2_EL1         =3D 0x1001001100000011
> [ 18] ID_AA64MMFR3_EL1         =3D 0x0000000000000000
> [ 19] ID_AA64MMFR4_EL1         =3D 0x0000000000000000
> [ 20] ID_AA64PFR0_EL1          =3D 0x1101000010110011
> [ 21] ID_AA64PFR1_EL1          =3D 0x0000000000000001
> [ 22] ID_AA64PFR2_EL1          =3D 0x0000000000000000
> [ 23] ID_AA64SMFR0_EL1         =3D 0x0000000000000000
> [ 24] ID_AA64ZFR0_EL1          =3D 0x0000000000000000
> [ 25] ID_AFR0_EL1              =3D 0x0000000000000000
> [ 26] ID_DFR0_EL1              =3D 0x0000000000000000
> [ 27] ID_DFR1_EL1              =3D 0x0000000000000000
> [ 28] ID_ISAR0_EL1             =3D 0x0000000000000000
> [ 29] ID_ISAR1_EL1             =3D 0x0000000000000000
> [ 30] ID_ISAR2_EL1             =3D 0x0000000000000000
> [ 31] ID_ISAR3_EL1             =3D 0x0000000000000000
> [ 32] ID_ISAR4_EL1             =3D 0x0000000000000000
> [ 33] ID_ISAR5_EL1             =3D 0x0000000000000000
> [ 34] ID_ISAR6_EL1             =3D 0x0000000000000000
> [ 35] ID_MMFR0_EL1             =3D 0x0000000000000000
> [ 36] ID_MMFR1_EL1             =3D 0x0000000000000000
> [ 37] ID_MMFR2_EL1             =3D 0x0000000000000000
> [ 38] ID_MMFR3_EL1             =3D 0x0000000000000000
> [ 39] ID_MMFR4_EL1             =3D 0x0000000000000000
> [ 40] ID_MMFR5_EL1             =3D 0x0000000000000000
> [ 41] ID_PFR0_EL1              =3D 0x0000000000000000
> [ 42] ID_PFR1_EL1              =3D 0x0000000000000000
> [ 43] ID_PFR2_EL1              =3D 0x0000000000000000
> [ 44] MIDR_EL1                 =3D 0x00000000000f0000
> [ 45] MPIDR_EL1                =3D 0x0000000080000000
> [ 46] MVFR0_EL1                =3D 0x0000000000000000
> [ 47] MVFR1_EL1                =3D 0x0000000000000000
> [ 48] MVFR2_EL1                =3D 0x0000000000000000
> [ 49] REVIDR_EL1               =3D 0x0000000000000000
> [ 50] SMIDR_EL1                =3D 0x0000000000000000
>=20
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ------------------
> Changes from v4 -> v5:
> - Stopped setting the value 0, as that is the default.
> - Reordered MMFRx.
> - Removed TGRAN4 default.
> - Updated header comment to explain non-zero default not-mandatory
>   field settings.
> - Added SYSREG_MIDR_EL1_Architecture 0xF, which should be true for all
>   Armv9.0 plus.
> - WRPs and BRPs are now set to architecturally valid minimum value (1),
>   instead of 0 (previously).
> - Removed ID_AA64MMFR4_EL1 from Armv9.0, as the register is introduced
>   later in the architecture and all implementation of Armv9.0 will have
>   this register as RES0.
>=20
> Note: I am torn on whether to keep some default Granularity size and
> PAuth algo. or not. On one hand Arm ARM mandates "some" implementation
> but it is really the "cores" choice on what to implement. Currently,
> these values are kept at "not implemented" defaults.
>=20
> TODO: document named CPU models.
yep, You shall document models in a file similar to docs/system/cpu-models-=
x86.rst.inc

> ---
>  hw/arm/virt.c           |  3 ++
>  target/arm/cpu-models.c | 91 +++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 94 insertions(+)
>=20
> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
> index 0b11f7e328..a36c1561c9 100644
> --- a/hw/arm/virt.c
> +++ b/hw/arm/virt.c
> @@ -4153,6 +4153,9 @@ static GPtrArray *virt_get_valid_cpu_types(const Ma=
chineState *ms)
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-n2")))=
;
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("max-v9")));
>      }
> +    if (kvm_enabled() && target_aarch64()) {
> +        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1")=
));
you should explain the versioning scheme somewhere (-v1). Also on x86 I thi=
nk there are aliases on the latest. For instance GraniteRapids whereas ther=
e are -v1 and -v2.
> +    }
>      if (target_aarch64()) {
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a57")));
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index fcc7a06c36..7095913534 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -39,7 +39,98 @@
>  /* Maximum inheritance depth for named CPU models. */
>  #define ARM_NAMED_CPU_MODEL_MAX_DEPTH 16
> =20
> +/*
> + * Most of Arm ARM's mandated Armv9.0 features.
> + *
> + * PAuth and one usable granularity size is not implemented even though
Neither PAUTH nor any granularity size is set, although mandated, since ...

> + * mandated as they should be decision of the core to choose the
> + * specific implementation.
> + *
> + * Fields/Features that are not mandatory, but has a non-zero
> + * "not-implemented" value needs to be set here with their
> + * "not-implemented" value, as we do not want to expose those features.
> + * Such fields are commented with "not mandatory" in the code.
> + */
> +static const ArmModelPropValue arm_v9_0_a_v1_props[] =3D {
> +    /* ID_AA64PFR0_EL1 */
> +    /* only FEAT_AA64EL0 (Armv9.0) */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_EL0", NUM, 1),
> +    /* only FEAT_AA64EL1 (Armv9.0) */
while EL1 is not permitted to be !=3D 1, there is no requirement on EL0 whi=
ch can be 1 or 2 per v9.

> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_EL1", NUM, 1),
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_RAS", NUM, 1), /* FEAT_RAS (Armv8=
.2) */
this does not look sufficient.=20
FEAT_RAS and FEAT_RASv1p1 are both unconditional (v8Ap4 && RAS =E2=87=92 RA=
Sv1p1)
RASv1p1 needs RAS>=3D2 or (RAS=3D=3D1 && PFR1.RAS_frac>=3D1)

> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_DIT", NUM, 1), /* FEAT_DIT (Armv8=
.4) */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_CSV2", NUM, 1), /* FEAT_CSV2 (Arm=
v8.5) */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_CSV3", NUM, 1), /* FEAT_CSV3 (Arm=
v8.5) */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_FP", NUM, 1), /* FEAT_FP16 */
> +    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_AdvSIMD", NUM, 1), /* FEAT_FP16 *=
/
> +
> +    /* ID_AA64PFR1_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64PFR1_EL1_BT", NUM, 1), /* FEAT_BTI (Armv8.=
5) */
> +
> +    /* ID_AA64MMFR0_EL1 */
> +    /*
> +     * Although any one Granularity size should be implemented, it is
> +     * really the cores's choice to choose one.
> +     */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran64", NUM, 0xF), /* not mand=
atory */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran4", NUM, 0xF), /* not manda=
tory */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran16_2", NUM, 1), /* not mand=
atory */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran64_2", NUM, 1), /* not mand=
atory */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran4_2", NUM, 1), /* not manda=
tory */
> +
> +    /* ID_AA64MMFR1_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_HPDS", NUM, 1), /* FEAT_HPDS (Ar=
mv8.1) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_LO", NUM, 1), /* FEAT_LOR (Armv8=
.1) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_PAN", NUM, 2), /* FEAT_PAN2 (Arm=
v8.2) */
> +
> +    /* ID_AA64MMFR2_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_UAO", NUM, 1), /* FEAT_UAO (Armv=
8.2) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_CnP", NUM, 1), /* FEAT_TTCNP (Ar=
mv8.2) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_TTL", NUM, 1), /* FEAT_TTL (Armv=
8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_AT", NUM, 1), /* FEAT_LSE2 (Armv=
8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_IDS", NUM, 1), /* FEAT_IDST (Arm=
v8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_E0PD", NUM, 1), /* FEAT_E0PD (Ar=
mv8.5) */
> +
> +    /* ID_AA64MMFR4_EL1 */
> +    /* RES0 on hardware, arm-v9.0 predates ID_AA64MMFR4_EL1 */
> +
> +    /* ID_AA64DFR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_DebugVer", NUM, 9), /* FEAT_Debug=
v8p4 (Armv8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_DoubleLock", NUM, 0xF), /* not im=
plemented */
> +
> +    /* CTR_EL0 */
> +    /* FEAT_IVIPT: VIPT cache impl. (Armv8.0) */
> +    MODEL_PROP("SYSREG_CTR_EL0_L1Ip", NUM, 2),
v9 mandates 2 or 3. This arbitrary choice, along with ID_AA64PFR0_EL1_EL0 n=
eeds to be documented and deviates from the actual definition of the named =
model> +
> +    /* ID_AA64ISAR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_CRC32", NUM, 1), /* FEAT_CRC32 (=
Armv8.1) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_Atomic", NUM, 2), /* FEAT_LSE (A=
rmv8.1) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_TS", NUM, 2), /* FEAT_FlagM2 (Ar=
mv9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_TLB", NUM, 2), /* FEAT_TLBIRANGE=
 (Armv8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_RDM", NUM, 1), /* FEAT_RDM (Armv=
9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_DP", NUM, 1), /* FEAT_DotProd (A=
rmv9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_FHM", NUM, 1), /* FEAT_FHM (Armv=
9.0 & FP) */
> +
> +    /* ID_AA64ISAR1_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_LRCPC", NUM, 2), /* FEAT_LRCPC2 =
(Armv8.4) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_FRINTTS", NUM, 1), /* FEAT_FRINT=
TS (v9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_FCMA", NUM, 1), /* FEAT_FCMA (Ar=
mv9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_JSCVT", NUM, 1), /* FEAT_JSCVT (=
Armv9.0 & FP) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_DPB", NUM, 2), /* FEAT_DPB2 (Arm=
v8.5) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_SB", NUM, 1), /* FEAT_SB (Armv8.=
5) */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_SPECRES", NUM, 1), /* FEAT_SPECR=
ES (Armv8.5) */
> +    /*
> +     * FEAT_PAuth is mandated by Armv8.3 but is excluded here as referen=
ce
> +     * core can choose to implement any PAuth algorithm (APA/API/APA3).
> +     */
> +
> +    MODEL_PROP("SYSREG_MIDR_EL1_Architecture", NUM, 0xF), /* probe ID re=
gs. */
> +
> +    MODEL_PROP_END,
> +};
> +
>  static const ArmNamedCpuModel arm_cpu_models[] =3D {
> +    {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
>      {NULL, NULL, NULL}
>  };
> =20
Thanks

Eric

