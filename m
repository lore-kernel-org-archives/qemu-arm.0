Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76462606A31F
	for <qemu-arm@archiver.kernel.org>; Mon, 28 Dec 2026 12:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8kqjmiY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xi9ud-0005y5-Rp; Mon, 28 Dec 2026 07:33:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <haseebashraf091@gmail.com>)
 id 1xi9uU-0005wq-Mi
 for qemu-arm@nongnu.org; Mon, 28 Dec 2026 07:33:08 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <haseebashraf091@gmail.com>)
 id 1xi9uS-0007rL-J6
 for qemu-arm@nongnu.org; Mon, 28 Dec 2026 07:33:06 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso37681285e9.3
 for <qemu-arm@nongnu.org>; Mon, 28 Dec 2026 04:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798461182; x=1799065982; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b2m8LAVW/JR0PpRYBhQkaToc6CHuoHBWDBMYhTRj22Q=;
 b=j8kqjmiY8h7X+Z8UdZksnIRxxaZYsO7WjTKxzwa5jcKNG9s20dSxj/meYEbmfuUcLV
 slX+a/nzpHqh3xFfGE8Jh8OGAFzaSF4vIsBChKZpDqKxwCXh8G442hJkr+cE6fhgGhNu
 c48BKGX32LHj87j9Jl/zUBTkPmpK0889iqbX5XVj517wfxosC1+EHazHsLL7jP4x2f6G
 ChP/jUX+kPzKU+UZBxLdavgpkZYolG/V1Yl0yBpZyhkHFqvTYkA5SBK5g2bahfD/0nuf
 FT+Zqa037AfQVDEnJSqN8sD7rO+F2iO6rtt7kz1MHBTU2UCzMY60D5rqj/mTOfh58uRh
 Fd9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798461182; x=1799065982;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b2m8LAVW/JR0PpRYBhQkaToc6CHuoHBWDBMYhTRj22Q=;
 b=lBcji1eftcFM0oefFAHxS8n7ap4/+MJu83BVQxYTCOlZNkydphRo1vkpZbE3+KFK1T
 v+QmqBF4u2WPhgl7swJTX2+EjHSM7VgcvClIi/GzFEtSja1L2Ipid+rvSeYepIxQcuGr
 /qGa24iOq42RuA8yPgfnydh0evXTrojModnrcj8IISTvU7Fb01jXLNcQmkICLpzlsgj+
 AWJh0bW0yT7JCsZn3NVEE9HlNt2UtWwE0eY6jnRvwqxECxfVCtE/TlfIpDpBXnt73mMW
 w4bqCWyH4s5h6Y1fbX5nPK2XpuGdHk5hqkfZYDLgObeegc2YatRFZ1K25gy9qOL8D3TC
 XwGA==
X-Forwarded-Encrypted: i=1;
 AL+hErEof6zFUiSCK4ykvKiiiApQz1QlbcouINM7mJoyy/o0dRN/nqsoRCiXNB0E831bvgDP/WDM9XRfKg==@nongnu.org
X-Gm-Message-State: AB4q+uFaUx+Eu2HWHrrefHFEsv091UeRxXyH64pF2Tz9479KhZr0iFfX
 AmhFcLTmqqUCx2390aWx+gJdCRapNTp1NI95ljDhBh5gRuA2Ri3mirLa
X-Gm-Gg: AZFdTZfmig8OWDXd1ljdKZVQGdbvOJxYEazZRjuE8i5xKTtlgTwoxp/5s3zAiUB0VE3
 PTszvS3I3DeVP/8Oqbd282qdlj4MzKXHe+3UEyAX+MxztDe2KUj29GyiZq6qH3HVPwqOD+5g2RA
 gwYOnaOGPVuTpV9nI8K49qy9V1aB5fPYqcTZV9BVCCLbd3HAhszp3DzdEa9mYK74OkEw7d7Ao1X
 Vhgyn9A20mFT+BRcwcewH916yff7iiCJDwZ7dwh2TKUJRDSB85BYizzFjLlO0037U0pDqeEYxs8
 mooMfUHt12XdmCuJAvQ85w1iGpyvMqWhW11BkHmrehL+YigbWxIB5fKSe4lqtUV2wDdaBbpjlUf
 stjvvVwiK4M3FPgz3X5NJ6RoD8QNaqHE6vpEZkyU3sEnaWs+HhbfYyyG7zuAIzAPsoMJKFyFkkS
 xTngAo3DxBiPr6xXLCO9IWk9FpB/j3Hxrx64udkCP0cwiu4QqXZgHmSKzWdQs1XczGnOTF3pE9y
 D+/r6TGPVx6WXzjwTXnAjZkX4NHHsg0LNb2frg56IPCMko0zXYWOykAjxMUPok/aSDLfQoeozCk
 e2wunUPE1p/hDUE+WZ0iB+EuNinQ/QNVT1vos9CuSibP9BxctRoMuCSI/r+mK9O6CxTz9K6mvMq
 gETo9aC27rqqfzHo=
X-Received: by 2002:a05:600c:8b82:b0:4bd:c852:6e51 with SMTP id
 5b1f17b1804b1-4bdcf8df3e5mr329134585e9.30.1798461182503; 
 Mon, 28 Dec 2026 04:33:02 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2bab3baesm299542675e9.9.2026.12.28.04.32.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 04:33:02 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Peter Maydell <peter.maydell@linaro.org>,
	qemu-arm@nongnu.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
 Eric Auger <eric.auger@redhat.com>, Marc Zyngier <maz@kernel.org>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Khushit Shah <khushit.shah@nutanix.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, qemu-devel@nongnu.org,
 kvm@vger.kernel.org
Subject: [PATCH v4 3/3] tests/functional: Add nVHE-only EL2 tests for aarch64
 virt
Date: Mon, 28 Dec 2026 17:32:43 +0500
Message-ID: <20261228123243.560011-4-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228123243.560011-1-haseebashraf091@gmail.com>
References: <20261228123243.560011-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=haseebashraf091@gmail.com; helo=mail-wm1-x334.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Run the kvm-unit-tests smoke test with vhe=off, once with the default
accelerator and once with KVM, and check that the guest kernel
initialized its hypervisor in nVHE mode.  The KVM test is skipped when
the host kernel cannot limit EL2 to nVHE.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
v4:
 - Keep the existing nvhe/vhe tests unchanged, add vhe=off tests for
   the default accelerator and for KVM, with a dmesg check.

 tests/functional/aarch64/test_kvm.py | 30 ++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/tests/functional/aarch64/test_kvm.py b/tests/functional/aarch64/test_kvm.py
index c977e8c6d2aa..079717b9f214 100755
--- a/tests/functional/aarch64/test_kvm.py
+++ b/tests/functional/aarch64/test_kvm.py
@@ -30,7 +30,7 @@ class Aarch64VirtKVMTests(LinuxKernelTest):
     # base of tests
     KUT_BASE = "/usr/share/kvm-unit-tests/"
 
-    def _launch_guest(self, kvm_mode="nvhe"):
+    def _launch_guest(self, kvm_mode="nvhe", vhe=None, accel=None):
 
         self.set_machine('virt')
         kernel_path = self.ASSET_KVM_TEST_KERNEL.fetch()
@@ -39,8 +39,13 @@ def _launch_guest(self, kvm_mode="nvhe"):
         kernel_command_line = (self.KERNEL_COMMON_COMMAND_LINE +
                                f"console=ttyAMA0 kvm-arm.mode={kvm_mode}")
 
+        if accel:
+            self.vm.add_args("-accel", accel)
         self.vm.add_args("-cpu", "max")
-        self.vm.add_args("-machine", "virt,gic-version=3,virtualization=on",
+        machine = "virt,gic-version=3,virtualization=on"
+        if vhe:
+            machine += f",vhe={vhe}"
+        self.vm.add_args("-machine", machine,
                          '-kernel', kernel_path,
                          '-append', kernel_command_line)
         self.vm.add_args("-smp", "2", "-m", "320")
@@ -50,6 +55,8 @@ def _launch_guest(self, kvm_mode="nvhe"):
         except VMLaunchFailure as excp:
             if "does not support providing Virtualization" in excp.output:
                 self.skipTest("accelerator has no virtualization support")
+            elif "KVM_CAP_ARM_EL2_E2H0" in excp.output:
+                self.skipTest("host KVM cannot limit EL2 to nVHE")
             else:
                 self.log.info("unhandled launch failure: %s", excp.output)
                 raise excp
@@ -65,6 +72,13 @@ def _smoketest_kvm(self):
         ec_and_wait(self, f"{self.KUT_BASE}/selftest-vectors-kernel", self.OK_CMD)
         ec_and_wait(self, f"{self.KUT_BASE}/selftest-vectors-user", self.OK_CMD)
 
+    # The guest kernel must run its hypervisor in nVHE mode
+    def _check_nvhe_mode(self):
+        ec_and_wait(self, "dmesg | grep -Eq "
+                    "'Hyp (nVHE )?mode initialized successfully' && "
+                    "! dmesg | grep -q ' VHE mode initialized'",
+                    self.OK_CMD)
+
     def test_aarch64_nvhe_selftest(self):
         self._launch_guest("nvhe")
         self._smoketest_kvm()
@@ -73,5 +87,17 @@ def test_aarch64_vhe_selftest(self):
         self._launch_guest("vhe")
         self._smoketest_kvm()
 
+    def test_aarch64_nvhe_only_selftest(self):
+        self._launch_guest("nvhe", vhe="off")
+        self._check_nvhe_mode()
+        self._smoketest_kvm()
+
+    def test_aarch64_nvhe_only_kvm_selftest(self):
+        # Under KVM, vhe=off makes QEMU request KVM_ARM_VCPU_HAS_EL2_E2H0
+        self.require_accelerator("kvm")
+        self._launch_guest("nvhe", vhe="off", accel="kvm")
+        self._check_nvhe_mode()
+        self._smoketest_kvm()
+
 if __name__ == '__main__':
     LinuxKernelTest.main()
-- 
2.47.3


