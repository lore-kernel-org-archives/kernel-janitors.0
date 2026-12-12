Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.12.242.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097238;
	b=jBFfHdOni+T/M3IX5mrehzcqU8SxuH8FsWgLnIfK59UZP9MZTxtNx9IIDpPmODWO30x8
	 RG0cgZ0ZNIW3hgMTc51sRjGDMFcsVmbLgXmA6lL+A2lYLIUJU5K5HpLksFYSeGB3+Qry2
	 GRcuiyejFP2Wn1C3OgDHogcBHYvAuH4FewqLmqNw3B4AqNt0IV+4X/z+z3p97nUiIz+k7
	 apSGm6YZ/tZrzckEunPTEipE3evlMrNkzlSnpuMT/PqjPiuB7ztm9jLJRy9XuhH9xReBs
	 0r4q8GLtXFwigOGwS5BeBBZah+Fme+DNuy+SWTCmHE02CdCx4XXauLItrUfEFZgPMfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097238;
	h=DMARC-Filter:Received:DKIM-Signature:X-ME-Helo:X-ME-Auth:X-ME-Date:
	 X-ME-IP:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SA2Iu6bx3Z18dJQ7deKzkJyFrKBacE6GPV2RQlt9y8o=;
	b=fl1RI1qabFBChg1+MCc6NN3Uc436Z98CG2kRlgYmMQwO51HTmO1kdlsbJKD4byP0sM06
	 DqKwkWjWNvebsWggM4rpXGzjtoZ7BtwDxWPgvXxufxBPOFLslVO1jNwrRKJYtgcCENRC6
	 qpsD23EKNwCXLFe6Df43/6TSv2oNau0suIlb7qgHjXS1n4jhnkaNqH2qZL7XWa2IKmjsx
	 MKi0UOBDk57/P7a89XUmS6XTmdKdcebBMJCw0M0PI+kLqv4ew59YvP38BjU/NP5g2GmnN
	 A+oC7CjJ3BwcX0umfG4Uirf8UACtfbipGTffHp+FGLfTDpBBMVpIiO2QJ0JU8YyJ97A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wanadoo.fr;
	spf=pass smtp.mailfrom=wanadoo.fr;
	dkim=pass header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=gN5SIYzB;
	arc=none smtp.remote-ip=80.12.242.74
Received: from smtp.smtpout.orange.fr (smtp-74.smtpout.orange.fr [80.12.242.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C23F606A31A;
	Sat, 12 Dec 2026 17:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C23F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=gN5SIYzB
Received: from device-42.home ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id cR5AxDIvnnXwPcR5AxX7da; Sat, 12 Dec 2026 18:40:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1797097228;
	bh=SA2Iu6bx3Z18dJQ7deKzkJyFrKBacE6GPV2RQlt9y8o=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=gN5SIYzB8UlqXhM9Y7rzjdrWnwFq59BjNjKgAfC1d9c54rPsQZVjJegjTVzCFp83/
	 tZBW1xSLslp0VuClGkxbXo6X9r+ayi/M3PzJhB87NNOeQ+6qan2FuLOyZfL+1hGzgJ
	 viFG64AZX1LX9oZ2kQvMrR7PipMbqdu6R/C5HXn8oTO8oTi2f9gZ2QRX9uIoRLJd/B
	 vym/7C/Q+Mg6zysZH7bVL6XK43OtN59KmZuRhoaYP7nrOjOb7QLiiKfBwlDKWhUFuE
	 jpgCqlpqV988+FXh7phQymicn7Ck8piRYqGVYdG0e90m5fnVl8PNcxBaG+Tp2GeCxj
	 3c94skcgsfigw==
X-ME-Helo: device-42.home
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Sat, 12 Dec 2026 18:40:28 +0100
X-ME-IP: 2a01:cb10:785:b00:9f13:a1ff:dc18:901b
From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
To: Ming Qian <ming.qian@nxp.com>,
	Zhou Peng <eagle.zhou@nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	linux-media@vger.kernel.org
Subject: [PATCH] media: amphion: Constify struct vpu_inst_ops
Date: Sat, 12 Dec 2026 18:40:15 +0100
Message-ID: <61bc20c9258bca9ddd8d964e6197c9939f21ea87.1797097197.git.christophe.jaillet@wanadoo.fr>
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
  96168	  19184	     64	 115416	  1c2d8	drivers/media/platform/amphion/vdec.o
  57253	  10056	    128	  67437	  1076d	drivers/media/platform/amphion/venc.o

After:
=====
   text	   data	    bss	    dec	    hex	filename
  96392	  18960	     64	 115416	  1c2d8	drivers/media/platform/amphion/vdec.o
  57477	   9832	    128	  67437	  1076d	drivers/media/platform/amphion/venc.o

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
---
Compile tested only.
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

