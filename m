Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.12.242.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094851;
	b=WO73i0tZIGHtrPG4R/FUzMGXuVGTcHpcC6MNsKTr8ILOxk+9XtNKGv73tFgB1kwJBfr8
	 OAsj1K6WVsvY05TpYgiPy061TmFF+PQ124p4L64rrDprRi6mb5vKo6u02j4xjNWNQ2HX6
	 OxFxRLiYPFfB8GyAr0XkSZySVw33EL1mvLg6LseuD+GJgHovYTQhFgCqmhm9v03Ak3RoQ
	 XRA16cRBj6hQNZyCAstbbO80XpHWQr65FHz5l7UuyliMih3fh3C2PrQVkAAQtDeBlbU29
	 q/uL10yZAk8UcbjFs8ftG5EpgKIKWsdIVgNKHd9tY0Hl+QU4IGSAGsGFxBAkVSazZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094851;
	h=DMARC-Filter:Received:DKIM-Signature:X-ME-Helo:X-ME-Auth:X-ME-Date:
	 X-ME-IP:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SEzdcg1fj0C129rQLTzC5MopgTJ2beDG1OtBSP+oS2s=;
	b=TVeTv3hpAl/anrjVAr7fzHAFmCnDii1qqLlg1RqI3ose865uDIVf8AiBTzlOLmiM5XuY
	 RSgBXTc7LC+OzYp6uL44QSMADRLmMFFkoI8H1vRklWwSt/tOi2gJLl2gua9GPok5zOlqM
	 NKkiGNwDHakHbQZ8MQD74dYr1G4ZMRWaEXm2ub5LObMHhtJ6DiW7xAywCJpQO1RAzXV0e
	 uCF4AWWwCDOPHzgRl5RR0sFG8EuzODvMCE8p+hwXxkaI0V/7XeqVYKLuewdBI3SVkPBss
	 DfDn5gFfP9NXRpVi4Nu4GLzaihwnOa4NWmPF8P+AK2Eg+QQxgoxjTiYO6Adpo0IF5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wanadoo.fr;
	spf=pass smtp.mailfrom=wanadoo.fr;
	dkim=pass header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=T4e1Nx38;
	arc=none smtp.remote-ip=80.12.242.67
Received: from smtp.smtpout.orange.fr (smtp-67.smtpout.orange.fr [80.12.242.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8BA606A329;
	Sat, 12 Dec 2026 17:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8BA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=T4e1Nx38
Received: from device-42.home ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id cQSgxXFtr2DFtcQSgxwTDO; Sat, 12 Dec 2026 18:00:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1797094843;
	bh=SEzdcg1fj0C129rQLTzC5MopgTJ2beDG1OtBSP+oS2s=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=T4e1Nx38nkIm64lP4d7NR4tqkeE1LBSNh10rz0G2rUmDbyNek1TgOwcpYlJLE7swq
	 MhVH4YjPVDGFeFQbmlJ9cU0PEBBwE1JsCpzlrY6dKVDCT0l0oQbmbGSLvjt70RsFSz
	 lV/ijRU7YImKZ6pTps6i1bLJ2tSA2yNRUBZ/VWUaQow4auP6a6gZ4o+as//x7vIkpS
	 pfn4Oo4uDJQLFzNC79hiBaK5SNw13hpIA1sMmNuNSfOxyBbuBeXjcvGwCyOCRgSt1v
	 zmWxYclzvYN3uYpeXhKb6jbZS+qycxB//s/cScsvKvxUPFCqh6rgZAnfylmAHGJEqQ
	 jh01dFQsQ4ADw==
X-ME-Helo: device-42.home
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Sat, 12 Dec 2026 18:00:43 +0100
X-ME-IP: 2a01:cb10:785:b00:9f13:a1ff:dc18:901b
From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
To: Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] soc: ti: wkup_m3_ipc: Constify struct wkup_m3_ipc_ops
Date: Sat, 12 Dec 2026 18:00:36 +0100
Message-ID: <2adcf82e84fde6bfebbf6385942a0f81d715a0eb.1797094807.git.christophe.jaillet@wanadoo.fr>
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

'struct wkup_m3_ipc_ops' is not modified in this driver.

Constifying this structure moves some data to a read-only section, so
increases overall security, especially when the structure holds some
function pointers.

On a x86_64, with allmodconfig:
Before:
======
   text	   data	    bss	    dec	    hex	filename
  17387	   6208	    128	  23723	   5cab	drivers/soc/ti/wkup_m3_ipc.o

After:
=====
   text	   data	    bss	    dec	    hex	filename
  17483	   6112	    128	  23723	   5cab	drivers/soc/ti/wkup_m3_ipc.o

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
---
Compile tested only.
---
 drivers/soc/ti/wkup_m3_ipc.c | 2 +-
 include/linux/wkup_m3_ipc.h  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/ti/wkup_m3_ipc.c b/drivers/soc/ti/wkup_m3_ipc.c
index eb6074a67ba3..d015571f18e1 100644
--- a/drivers/soc/ti/wkup_m3_ipc.c
+++ b/drivers/soc/ti/wkup_m3_ipc.c
@@ -551,7 +551,7 @@ static void wkup_m3_set_rtc_only(struct wkup_m3_ipc *m3_ipc)
 		m3_ipc_state->is_rtc_only = true;
 }
 
-static struct wkup_m3_ipc_ops ipc_ops = {
+static const struct wkup_m3_ipc_ops ipc_ops = {
 	.set_mem_type = wkup_m3_set_mem_type,
 	.set_resume_address = wkup_m3_set_resume_address,
 	.prepare_low_power = wkup_m3_prepare_low_power,
diff --git a/include/linux/wkup_m3_ipc.h b/include/linux/wkup_m3_ipc.h
index 5e1b26f988e2..e079728cf2ef 100644
--- a/include/linux/wkup_m3_ipc.h
+++ b/include/linux/wkup_m3_ipc.h
@@ -37,7 +37,7 @@ struct wkup_m3_ipc {
 	struct mbox_client mbox_client;
 	struct mbox_chan *mbox;
 
-	struct wkup_m3_ipc_ops *ops;
+	const struct wkup_m3_ipc_ops *ops;
 	int is_rtc_only;
 	struct dentry *dbg_path;
 };
-- 
2.56.1

