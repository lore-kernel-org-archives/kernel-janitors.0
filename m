Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086482;
	b=w9YICpEdYnpPR5VHCAenAGVjsoL/Mvch8Ziy/Q7bRb0gc9KuFn2qYGji0WHUetaQlxnT
	 zWfDt9I6H3dkiKTNnIJX5wbDoHvGhnSSZAKLZNdB7aKzNBxBB1OoKG2nK+gPq/nBiCJIE
	 sper4BxcKV6o8nv34pGzFERWoJl5PoRHSTP6g0fBqQR9rtpB7ttYSqoL/BIDH2o1iiaO4
	 mTX5SzjxgsEG3rJi5yanMJwPNU5ipjv2mAxmCrnquOvh63/hTQXjK56IFsnqCgd9kc+mj
	 hBbghxrhWzKN786qmkOHIkzdY2oF6OWjaTosd7rJz5y7azG4lHTGMeiDEh94QlZ7H+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086482;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qr2O6BXUmKd2N4KAKdYPFb1p/cd5ouoS/546VxN7AYk=;
	b=bwsEiIUuehD30XUrD+B/JwT723q0ODHBOJazBU/3/P4eAd0yStcO3l8BP1uWM7QZswG3
	 SE9x33zw8un3WrMH17HDm3c8WexNKHJvhWMByAIYyvcooWns+vP+wN5QBNQV6fLIwly5S
	 l9e8gKvjK8tj0hJKukWv3LAi08HOdPOtKZwONwOdfShcUuOe0sZwbPiC5gyIxFnqYz/6j
	 vateSb7K3I3ub7T8eApB5dNk6MxOL+lEdlkLPXzBMMAPLL+1lxWdATUianUoeKEtbBJeO
	 FxdJ4EMvN/094P+HUnbHC5woMrGGmBSwtitYIQH4LCrMZ1x4ncIzt0LOTHcwO5JFQTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SOV0eMIa;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458E8606A6B7;
	Sat, 12 Dec 2026 14:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458E8606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SOV0eMIa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Qr2O6BXUmKd2N4KAKdYPFb1p/cd5ouoS/546VxN7AYk=;
  b=SOV0eMIaivrgGjnB7mZpuaHf+Fw/Fc3h6eZhXOzQR9P3wWPPJ5tzpg7v
   zha8Kc/094gNMgvYxTIch10mxibDRG5kKAKcPYlMH5DRh3+P0sizfTh/e
   UvH/EPrQveiXqPxhZQGK4Xr5bXY8hDNI56f0a+Zw81+g7EKTxGuPmuFbY
   k=;
X-CSE-ConnectionGUID: bAKy6KEtRx+C9NWKUpChgw==
X-CSE-MsgGUID: JsKAcl+5RBeNsKvfhZfSZQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=Julia.Lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,96,1794870000"; 
   d="scan'208";a="310190764"
Received: from i80.paris.inria.fr (HELO i80.paris.inria.fr.) ([128.93.102.196])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 15:41:18 +0100
From: Julia Lawall <Julia.Lawall@inria.fr>
To: Shenghao Ding <shenghao-ding@ti.com>
Cc: kernel-janitors@vger.kernel.org,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: tas2783A: use non-devm function
Date: Sat, 12 Dec 2026 15:41:14 +0100
Message-Id: <20261212144114.2612701-1-Julia.Lawall@inria.fr>
X-Mailer: git-send-email 2.39.5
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

Tas_init is called from the end of the probe function.
snd_soc_register_component is the last potentially failing call that
tas_init makes, so the devm function doesn't provide any value for the
probe function.  The remove function, tas_sdw_remove, calls
tas_remove, which calls snd_soc_unregister_component before destroying
some mutexes.  This introduces the risk of a second call to
snd_soc_unregister_component due to the devm register function.  It
seems that in normal circumstances, this second call should be safe,
because snd_soc_unregister_component searches for something to
unregister and does nothing if it doesn't find anything.  Still, it
doesn't seem desirable to use a devm function with an ordinary
unregister function.  So drop devm_ and preserve the remove order.

Problem found using Coccinelle.

Fixes: 4cc9bd8d7b32d ("ASoc: tas2783A: Add soundwire based codec driver")
Signed-off-by: Julia Lawall <Julia.Lawall@inria.fr>

---

Not tested.  Another solution would be to keep the devm function and
drop the unregister function, but that would change the order with
respect to the mutex destroy, so the current patch seems like the
safer option, with only a small amount of added code.

 sound/soc/codecs/tas2783-sdw.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index 0dcc0e64b963..3b66543a7ea9 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -1119,10 +1119,10 @@ static s32 tas_init(struct tas2783_prv *tas_dev)
 	s32 ret;
 
 	dev_set_drvdata(tas_dev->dev, tas_dev);
-	ret = devm_snd_soc_register_component(tas_dev->dev,
-					      &soc_codec_driver_tasdevice,
-					      tas_dai_driver,
-					      ARRAY_SIZE(tas_dai_driver));
+	ret = snd_soc_register_component(tas_dev->dev,
+					 &soc_codec_driver_tasdevice,
+					 tas_dai_driver,
+					 ARRAY_SIZE(tas_dai_driver));
 	if (ret) {
 		dev_err(tas_dev->dev, "%s: codec register error:%d.\n",
 			__func__, ret);

