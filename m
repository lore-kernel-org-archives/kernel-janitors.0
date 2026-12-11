Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.12.242.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008780;
	b=jbUdO0y/hj1yZfy9q24nfNPULL8U5A/m2Lq2/F6OrY+LrMx6S/FYVa6SkSlLW09kWAvW
	 sQaepTX3Kk6yz+/fh9E4qjhRWgxNXvgnbDsu/NoBvNjU0jm0gcp+JC2zqak8qaLHkElQR
	 Dd6vqBXyLLbpubtI04bQjbheqFfk45LWCjQNt1apPJcsVj4d5hf9XfYltMzZ71wRbumEi
	 3UjTzYeZr97WwWrkBESbXEdXaciZ2B3GIE152JyziUf4AW194wWSa/B8HxP+9nYVAAtXJ
	 29CBtPXH2Xx55/JL2JyHnYkkYmvPrA/jhapmRFl43ArUgyKv5KoIPP3OxCR6vOl41kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008780;
	h=DMARC-Filter:Received:DKIM-Signature:X-ME-Helo:X-ME-Auth:X-ME-Date:
	 X-ME-IP:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oeqtgx92B3bGlJTtkEN5ZmSfOf2y0tx/dLb6oOfKtT8=;
	b=bUsN3oCRPoyAx2aUAu9Mksa2Zja+RY76/HaL4wud0JWzen44pPTBTvHhkCMHu9y8rGwd
	 hqu1pWIk8Ca5wxJ8l9+L90m4ws0OYisoxc/dsQtTo6omo2wM1xOXBuQDieuqnwUjRERve
	 eecZTcJyMinGFAgyykAPZC5Hrn2Vo/yO4KgllYmPuU3Hc8WqABzPtqmtClZe9SNIMekb+
	 x0qV0zOUlBwBh1CmYwUNR07DpA2+/t5Ks2wLuyKzGHcsqd7wvtXsiVuPFbM6HssfQndur
	 NSMYrt21HWTWDs70TS8ml/zQnnp/1Avm0FkS3TJAIjDXqvENw29OKBCBYWaLAR4lLAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wanadoo.fr;
	spf=pass smtp.mailfrom=wanadoo.fr;
	dkim=pass header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b="mcVcJZ/G";
	arc=none smtp.remote-ip=80.12.242.72
Received: from smtp.smtpout.orange.fr (smtp-72.smtpout.orange.fr [80.12.242.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5B6606A33E;
	Fri, 11 Dec 2026 17:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5B6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=mcVcJZ/G
Received: from device-42.home ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id c44QxmnwFxvp9c44QxQ8pm; Fri, 11 Dec 2026 18:06:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1797008771;
	bh=oeqtgx92B3bGlJTtkEN5ZmSfOf2y0tx/dLb6oOfKtT8=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=mcVcJZ/GqpvMvVODi111YRco5L2EfrY6J6sY7B9Uazs7zJt372zQ1fbtVTU3t2Y3M
	 W/qp4Bhb6yuRflxVuxeWzH6sf0uAI6Z7cJR18HxkGE5EyP2pky4odrTJBTCmRlQkLN
	 pZx24WSXYsOBeEd+WK0iepen5Vfhm7xwEVRxIyTASBCO42vGB6P74L6oGtBh1Leply
	 liUht7XQo0071rnVuboEjnOnxaLsYrff2LUzRgj0f+DX4nJLIEm/7reGUSFX0d44ys
	 F3lf9rQbxs+8hHdGJRdvmIF5hi0WYAeltyEceYkD7BqvcegXMCKkKPc77i2MfKgRep
	 iXzxKauvjwYPw==
X-ME-Helo: device-42.home
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Fri, 11 Dec 2026 18:06:11 +0100
X-ME-IP: 2a01:cb10:785:b00:9f13:a1ff:dc18:901b
From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Andrei Simion <andrei.simion@microchip.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] ASoC: atmel: Constify struct snd_kcontrol_new
Date: Fri, 11 Dec 2026 18:03:30 +0100
Message-ID: <8ea5bf4f9d7c5866877d820590b311541f37776b.1797008569.git.christophe.jaillet@wanadoo.fr>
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

'struct snd_kcontrol_new' is not modified in these drivers.

Constifying these structures moves some data to a read-only section, so
increases overall security, especially when the structure holds some
function pointers.

On a x86_64, with allmodconfig:
Before:
======
   text	   data	    bss	    dec	    hex	filename
  32739	  11424	    192	  44355	   ad43	sound/soc/atmel/mchp-spdifrx.o
  25972	  10416	    128	  36516	   8ea4	sound/soc/atmel/mchp-spdiftx.o

After:
=====
   text	   data	    bss	    dec	    hex	filename
  33507	  10656	    192	  44355	   ad43	sound/soc/atmel/mchp-spdifrx.o
  26260	  10128	    128	  36516	   8ea4	sound/soc/atmel/mchp-spdiftx.o

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
---
Compile tested only.
---
 sound/soc/atmel/mchp-spdifrx.c | 2 +-
 sound/soc/atmel/mchp-spdiftx.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/atmel/mchp-spdifrx.c b/sound/soc/atmel/mchp-spdifrx.c
index e37470165717..761ae02fdddc 100644
--- a/sound/soc/atmel/mchp-spdifrx.c
+++ b/sound/soc/atmel/mchp-spdifrx.c
@@ -884,7 +884,7 @@ static int mchp_spdifrx_rate_get(struct snd_kcontrol *kcontrol,
 	return ret;
 }
 
-static struct snd_kcontrol_new mchp_spdifrx_ctrls[] = {
+static const struct snd_kcontrol_new mchp_spdifrx_ctrls[] = {
 	/* Channel status controller */
 	{
 		.iface = SNDRV_CTL_ELEM_IFACE_PCM,
diff --git a/sound/soc/atmel/mchp-spdiftx.c b/sound/soc/atmel/mchp-spdiftx.c
index 0406a11caf7d..cce01e9e2c22 100644
--- a/sound/soc/atmel/mchp-spdiftx.c
+++ b/sound/soc/atmel/mchp-spdiftx.c
@@ -664,7 +664,7 @@ static int mchp_spdiftx_subcode_put(struct snd_kcontrol *kcontrol,
 	return changed;
 }
 
-static struct snd_kcontrol_new mchp_spdiftx_ctrls[] = {
+static const struct snd_kcontrol_new mchp_spdiftx_ctrls[] = {
 	/* Channel status controller */
 	{
 		.iface = SNDRV_CTL_ELEM_IFACE_PCM,
-- 
2.56.1

