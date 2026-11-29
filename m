Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929520;
	b=hZ9M0s/g+t0b/2/rdVVlN+uYqX+WcLLCMiH5xY7Hd7RVR/KaidJhoSpeoTUOGMwivp9j
	 gjoPW3ey1j6/OcbWeWTFXa1wmeg69n/51Th30FnpIY9imNyldMBAovVRvVjtHUEmUeKBg
	 sY1ofx2Z5DcKdxMBmIS8Wois+JXZcfFturK1sLdQ7+EBYKRegrhMtVGYP5ouS92gRCRQf
	 vY0SEISGsxzpkfoRRJewoSKBLFfs28U0RHLgIj8rO9PcyezI6C2sk5agefbeTAyfXC9NC
	 Oesbo27ludnRjWEllmDvM7MVlrCdiIuFnKrEvXxaXwTrnwIuC5qCZBMe+TXI15FBErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KN2MjU1LMg74XyaU1M5w7o/8xkfxlZSxU+iWydJWEEU=;
	b=C2PJWzcZI756Gj0DwgEnEKLW52pdJbpDg7bvFCiaFvT1t+vEUo9OeLwicvqC0U9XW59s
	 zwVarOWphwfMT305KsR1lud0ztI1ECIJW+InllXh8LWgpjrN87sIXDI5IdkilzOjIgCIS
	 bdS+i3uhFP5p+JYxIKfdyIeamaph533mAwGanUGe3OBEd1PjwE6F3nyJhqRO7TkxjeWOJ
	 1rOveL7ndOi5pGsWFROTg1MGoRvALspiWDm1L16BTxhqDLy2QvOiwidi/ctvY1F0AuJln
	 LBlvRLGJ64pgAS8PNUIwDgN9ummWZlnFl1rNwB81PuzTbDlVu/7GMvzKhG5afE8sNuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFh3Jind;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CAE606A324
	for <kernel-janitors@vger.kernel.org>; Sun, 29 Nov 2026 05:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93CAE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFh3Jind
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71b30ed75a1so5299194eaf.0
        for <kernel-janitors@vger.kernel.org>; Sat, 28 Nov 2026 21:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795929518; x=1796534318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KN2MjU1LMg74XyaU1M5w7o/8xkfxlZSxU+iWydJWEEU=;
        b=aFh3JindhFg4o5oQWsAxOulZgDZCVTkKFO6LITQDs7J+C+ynT28hO4OhcqgjYziOx+
         tfOjI6xnODbtY01tZ4JYdH/lC7unf8nLP7Lb0lXbuoH815u+YM+mba8D8JHjgea0vRx6
         p0an4fmb9S9V3UiP0LlVNZ/BQGB9ozD3cX4UMXbDx7YAnl1UWc1Rsw0DAWud1H162bNB
         f2eEDmAm2FGCc1C4paQ6ciPHCKy1jivQ5YT9xnAZjwyxhWGmSVk74WNCFQzSSA4eC8AX
         1d69dZziOH5AIEEsyqV6Wylmi0vqBMiskv4aiERuvx3Y8whKSNYJP9mfdwYUiK0QyNaJ
         FGAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929518; x=1796534318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KN2MjU1LMg74XyaU1M5w7o/8xkfxlZSxU+iWydJWEEU=;
        b=I6olT+lYV/3D1zba8GXR+5dx+Td22mmw1ZGFT/9I32upIqx2PcECIejELZyDoOzuhb
         aPUQdE+ibhWR8tm15oFvq4jbtniNFEVYFzUiNh1cqMbTPCuOLZY6qaiW1HB77+/qY8Hy
         oEfsRGnEHQor8seBVSh4aiuWTVC++AeW7GA6eS8wPDov+qX4VfL+UVTj9OwESCqdBz4E
         80EaEGshmXXkZ0lri348mxdk3pxUq1dWT68TWTg2ksjRM1cOqEGAotxNl6pUy2XTYgLd
         KIIgc39/fN+IsdCf2R3nAo2fxdBfI5XibxK/8XHEnFZrqAPmIVe2Q3rw0iF7Ntn3DQk/
         ZYow==
X-Forwarded-Encrypted: i=1; AL+hErGgoy8fLLiZX/xsWEobIS4bfefPc6+Z3VMT/asmwJ/BDzblhHU1n19XdRZdaWdVALbBzGF2cVTXE0IL5Wrf3hc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nsR62KtnxcC1sQ9uSRg10LKQRQ3bEcOnMMYU4G4F5e01Bn4Hp
	Zqb+fHzbaakDTsMo2lfPEkQjA0Ww3onXnuQTFiX+BVd/iwnAvtyaHQuQ
X-Gm-Gg: AZFdTZeOW+NbRCHR14MJLR6j/8PssqdR8UgUs3Q0/fg4qjtr3kp093bTTMIn1HvcDBV
	wBc98YwN8St1mw64+eNFKDBUs611l9CSaqWryul9XXYAXTrlxT1ohrI9xzK8d0XqEU2vLS/uyAJ
	n2aDel8AZuoelH+FvavHoMk+FhGrIyKjORP+JkvnzPOKjO9bImnnQMwVlXT1kMtVEnmL3S8MF5Z
	hLyiovZeKujVXIylUSxoNPKTmG21yK/U3h4BMDTViAcVRvuL9JRRjqSBtndcw98IlU4eL+SfrA3
	LmAY1rpB1t/YOgiZt9VAl94sfqXQ+A8CxBv0fLAT4usJ5LQSIsmLeHk9nm1CPlNSkOP+4oeIYy+
	Xoa6hCIoA2bVZGXzRQRYwRlFdZnaLxuXetmc6YyknDuEWQb5Qr2cl7KIOxsm5L7PSw7kEyb4B/l
	DLvlyqFyZmpZVElfNsGAJpdxUyuoO9KgduYA+J9W5H9INjTQSG/mOYe3q/htIMijIg011b2XAJi
	DgiXrpfR7MR4mtuxQ2Gza4KsgeZoHXExIuC8VDZH633HQNhIsPxJTedOrVK26yNoDMuLcoS9er9
	CIM/3Hv7fy8zvaITOGKBbASUfoA=
X-Received: by 2002:a05:6820:808:b0:71b:1653:93cf with SMTP id 006d021491bc7-71b394d5f46mr26504875eaf.51.1795929518508;
        Sat, 28 Nov 2026 21:18:38 -0800 (PST)
Received: from localhost.localdomain ([107.192.152.67])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380e5472sm21007101eaf.14.2026.11.28.21.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:18:37 -0800 (PST)
From: John Ho <jckmail23@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com,
	kvm@vger.kernel.org
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	John Ho <jckmail23@gmail.com>
Subject: [PATCH] KVM: SVM: Replace stale references to svm_ir_list_add in comments
Date: Sun, 29 Nov 2026 05:13:39 +0000
Message-ID: <20261129051339.93508-1-jckmail23@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Replace stale references to svm_ir_list_add() with avic_pi_update_irte().

Commit c3d591c91f9c99a35f8cf80d28ea689214a1acf3 ("KVM: SVM: Take and
hold ir_list_lock across IRTE updates in IOMMU") removed and folded
svm_ir_list_add() into avic_pi_update_irte(). As such,
svm_ir_list_add(), referenced by the changed comments, no longer exists
as a function. Its functionality, including usage of ir_list_lock to
ensure up-to-date entry information, is mirrored in avic_pi_update_irte().

Based on kvm-x86/next branch.

Signed-off-by: John Ho <jckmail23@gmail.com>
---
 arch/x86/kvm/svm/avic.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb5..acce9ba11d6e 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -1063,9 +1063,9 @@ static void __avic_vcpu_load(struct kvm_vcpu *vcpu, int cpu,
 	/*
 	 * Grab the per-vCPU interrupt remapping lock even if the VM doesn't
 	 * _currently_ have assigned devices, as that can change.  Holding
-	 * ir_list_lock ensures that either svm_ir_list_add() will consume
+	 * ir_list_lock ensures that either avic_pi_update_irte() will consume
 	 * up-to-date entry information, or that this task will wait until
-	 * svm_ir_list_add() completes to set the new target pCPU.
+	 * avic_pi_update_irte() completes to set the new target pCPU.
 	 */
 	raw_spin_lock_irqsave(&svm->ir_list_lock, flags);
 
@@ -1126,8 +1126,8 @@ static void __avic_vcpu_put(struct kvm_vcpu *vcpu, enum avic_vcpu_action action)
 	 * Take and hold the per-vCPU interrupt remapping lock while updating
 	 * the Physical ID entry even though the lock doesn't protect against
 	 * multiple writers (see above).  Holding ir_list_lock ensures that
-	 * either svm_ir_list_add() will consume up-to-date entry information,
-	 * or that this task will wait until svm_ir_list_add() completes to
+	 * either avic_pi_update_irte() will consume up-to-date entry information,
+	 * or that this task will wait until avic_pi_update_irte() completes to
 	 * mark the vCPU as not running.
 	 */
 	raw_spin_lock_irqsave(&svm->ir_list_lock, flags);
-- 
2.56.1

