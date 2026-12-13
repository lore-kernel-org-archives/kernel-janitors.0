Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.12.242.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156263;
	b=c0GQMNvE77NUXPBMM7UjeIeL7aNHMM8O4cSwqWTWUO/X3AM7IS0ecKpRIRUWvgund9B+
	 nXCzGIHaDELnxj8FhZt/No6DQSXFoeO83IvMPAte2Pv0bHkzLPbvvtBKot445Z9ma3+cM
	 /U1XmYhUmlw6NuLPq58cJN7nmp2SYoWZnGE7Hiwv9HJQAdd/+7BR4P4wNSz/1xtGv27Gl
	 zwWwgDvJvjf+tICrZtcu70rOXZRIGM/8dnz7ASuLqAdufCkfUkqsxq2i9rB6Qc7JZ1my+
	 uzdFPhneOF9lD57arKYaSHKnpZDtnccct+TrhWxyGofkirlLu8OA16LfTVmynEQdHYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156263;
	h=DMARC-Filter:Received:DKIM-Signature:X-ME-Helo:X-ME-Auth:X-ME-Date:
	 X-ME-IP:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TwbE6PuAnLp/GJVaEK0s3gtAAC6HqPCysKDFP3TPfeY=;
	b=xyGuE0enwvi5ciQzugGekMGEyr2OSlhMOUmRA1oGr8uSpIRa8j1E9+mk7j5o5zldBN5N
	 tbANezTWES9BX+qLtjaYwbtb7PtSCOviWoC4R0yJq1slUSFEbaQLMO2zqu3Oxc06DW4Q+
	 Gc9/lV3D3vwASBDeYI0dz6zgVCGSY0Pnd9MfgVEA5GWmFsbdMRA/NFOV8kfdbUFUwQYAI
	 M5TavQe73qC5F3jnX3k4s7U3Pr0Uv9x1++7kXSv5ImBizpn6UaJpouwuHyUe9mnkU7IaP
	 8oL2Ye5j7BFIEbi2JffxwuCzUSsU0S2ZD6WXieeRB3y+6k6AryQCtpNz9HzCOjXkjkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wanadoo.fr;
	spf=pass smtp.mailfrom=wanadoo.fr;
	dkim=pass header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=NFZLvT3o;
	arc=none smtp.remote-ip=80.12.242.72
Received: from smtp.smtpout.orange.fr (smtp-72.smtpout.orange.fr [80.12.242.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D187D606A327;
	Sun, 13 Dec 2026 10:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D187D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=NFZLvT3o
Received: from device-42.home ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id cgRBxxSzyx3ghcgRBx0U35; Sun, 13 Dec 2026 11:04:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1797156253;
	bh=TwbE6PuAnLp/GJVaEK0s3gtAAC6HqPCysKDFP3TPfeY=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=NFZLvT3oOWLKwljid1WrIf3CdKkWzDaxKxTlRzKSQpzRJXXWL87GEI78b34b075E7
	 /0+H1heD6wkUZ0ombfcAnH/9RYve1dXCUvP3GjLb6xau1neFlKymDNUoUPHR0D7S/q
	 1Cc0073fTxPbs5nfoPXFCbK83vTBqOSwzaLqzuMqiIQXVpEbVPKryHtUaHKgXpHifd
	 hAcCGBORS4iV0jhc3oUdtGiSwg2N8/E4RL2ygRCU2/Zp7v0+5pM9XSM1tgWhqi+rJ8
	 AvqUp16RCsinEz4SqS7jucWqBuJ/sI2pn49aTUd1T/q1gPJMcZOVRalE2nBknpD7rD
	 ixNzle7EHTIWA==
X-ME-Helo: device-42.home
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Sun, 13 Dec 2026 11:04:13 +0100
X-ME-IP: 2a01:cb10:785:b00:9f13:a1ff:dc18:901b
From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
To: Ming Qian <ming.qian@nxp.com>,
	Zhou Peng <eagle.zhou@nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	linux-media@vger.kernel.org
Subject: [PATCH v2] media: amphion: Constify struct vpu_inst_ops
Date: Sun, 13 Dec 2026 11:03:59 +0100
Message-ID: <afb720c9218bc79ddd8d964e6197c9909f24ea87.1797097197.git.christophe.jaillet@wanadoo.fr>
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

'struct vpu_inst_ops' is not modified in these drivers.

Constifying these structures moves some data to a read-only section, so
increases overall security, especially when the structure holds some
function pointers.

On a x86_64, with allmodconfig:
Before:
======
   text	   data	    bss	    dec	    hex	filename
  96168	  19184	     64	 115416	  1c2d8	.../media/platform/amphion/vdec.o
  57253	  10056	    128	  67437	  1076d	.../media/platform/amphion/venc.o

After:
=====
   text	   data	    bss	    dec	    hex	filename
  96392	  18960	     64	 115416	  1c2d8	.../media/platform/amphion/vdec.o
  57477	   9832	    128	  67437	  1076d	.../media/platform/amphion/venc.o

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
---
Compile tested only.

Changes in v2:
  - Shorten paths in the 'size' output to please checkpatch and patchwork

v1: https://lore.kernel.org/lkml/61bc20c9258bca9ddd8d964e6197c9939f21ea87.1797097197.git.christophe.jaillet@wanadoo.fr/
---
 drivers/media/platform/amphion/vdec.c | 2 +-
 drivers/media/platform/amphion/venc.c | 2 +-
 drivers/media/platform/amphion/vpu.h  | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/amphion/vdec.c b/drivers/media/platform/amphion/vdec.c
index 75808482d090..1d8c2da58c5d 100644
--- a/drivers/media/platform/amphion/vdec.c
+++ b/drivers/media/platform/amphion/vdec.c
@@ -1878,7 +1878,7 @@ static int vdec_get_debug_info(struct vpu_inst *inst, char *str, u32 size, u32 i
 	return num;
 }
 
-static struct vpu_inst_ops vdec_inst_ops = {
+static const struct vpu_inst_ops vdec_inst_ops = {
 	.ctrl_init = vdec_ctrl_init,
 	.check_ready = vdec_check_ready,
 	.buf_done = vdec_buf_done,
diff --git a/drivers/media/platform/amphion/venc.c b/drivers/media/platform/amphion/venc.c
index 2ba4ae20f829..8b89d1ff76e4 100644
--- a/drivers/media/platform/amphion/venc.c
+++ b/drivers/media/platform/amphion/venc.c
@@ -1242,7 +1242,7 @@ static int venc_get_debug_info(struct vpu_inst *inst, char *str, u32 size, u32 i
 	return num;
 }
 
-static struct vpu_inst_ops venc_inst_ops = {
+static const struct vpu_inst_ops venc_inst_ops = {
 	.ctrl_init = venc_ctrl_init,
 	.check_ready = venc_check_ready,
 	.input_done = venc_input_done,
diff --git a/drivers/media/platform/amphion/vpu.h b/drivers/media/platform/amphion/vpu.h
index bfd171a3ded4..780fe9251599 100644
--- a/drivers/media/platform/amphion/vpu.h
+++ b/drivers/media/platform/amphion/vpu.h
@@ -256,7 +256,7 @@ struct vpu_inst {
 	unsigned long cmd_seq;
 	atomic_long_t last_response_cmd;
 
-	struct vpu_inst_ops *ops;
+	const struct vpu_inst_ops *ops;
 	const struct vpu_format *formats;
 	struct vpu_format out_format;
 	struct vpu_format cap_format;
-- 
2.56.1

