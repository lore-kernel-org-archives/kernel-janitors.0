Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082047;
	b=X6B+fHvjajtyqo22jUTWaEBBg2tTc8jtVPAKr278uzMi0/kkQfpf+MI+TTLyOwEgvpXz
	 s9rCO7nxEui/66AOcmRVTcKA8CAiCvCv9bKp2wSjIrOdAQO0BSLyW7oO/YNWYvSsAkVef
	 ii7rEYWkCyohAOv9X7NOwBPfB7aQNzXC/S9Ma23LptmtwXIE0H7Y5kxIOGo+fQFkkXSPA
	 HUc/HNdutfObu/7REU6yfbjpSBuS8+g6KxIv7dq5HSBQKCHQrWWWF5vwngdDqfwAyVCiv
	 WZBNhA3+xIuk1d6Um18HAgb5QUrDhMji8gQcrcz3xyAPxMroRAbUmV6zntm03FfK4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082047;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+EBTWIeYkdlza4UQXiABRH1OEQ4eob2No/z4ThUJA70=;
	b=TosUceeN4b9iCCvHU8k7uJoKwQiid/T1rgagwXO4S10g83fh711Df8w5B1lG2gkYQXn3
	 4eZtNCXqv68ijXiq/whvW3zB5Z4dj/qhNcfKTx9UjWJK00H8e0iRfwnd5W9gux2RkW3bc
	 ylwltN4ctRVBAx7mWoPbWBp+Csf6yiJHvJZcgj+66zgW0oP5gXRGXY+l9qciQdxIDQcR2
	 4PgHaOD4ToNy+zwDdqVeO1ii6D33Ba9Vu+DExelYL2RDp/+D3R+5tMwn0XRWmu1165Ht9
	 xzZnzw9l8jH+GGdj6dpZwSSiLrsq3WFGBvYaGZPDidmnf2qGnvJncUgjWvzq8aU0JDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=CPZ6WP5v;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0580D606A31A;
	Sat, 12 Dec 2026 13:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0580D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=CPZ6WP5v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+EBTWIeYkdlza4UQXiABRH1OEQ4eob2No/z4ThUJA70=;
  b=CPZ6WP5vzl/AyUlY7TjufYQ34mzoIOj3WOuAlKgSCW0XiV7mzJRnKn+E
   CzD8qHTyCraYhwGlfVt4SVp2uoLE0yUErq5yhZCXhGFZjLcKgBiojlmf7
   7sTuH+gp4wQh2hKk4wVTz5s2VBpkrkiruOHpwDNWnlU2JtbfR+YWJO7xm
   A=;
X-CSE-ConnectionGUID: RKmouK3oTzuTJCyxZgU2bg==
X-CSE-MsgGUID: npAotpgnS6mAYo2jBNiVKg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=Julia.Lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,96,1794870000"; 
   d="scan'208";a="165493483"
Received: from i80.paris.inria.fr (HELO i80.paris.inria.fr.) ([128.93.102.196])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 14:27:18 +0100
From: Julia Lawall <Julia.Lawall@inria.fr>
To: Daniel Mack <daniel@zonque.org>
Cc: kernel-janitors@vger.kernel.org,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: mmp-sspa: add missing clk_puts
Date: Sat, 12 Dec 2026 14:27:11 +0100
Message-Id: <20261212132711.2610198-1-Julia.Lawall@inria.fr>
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

In the non-OF case, two clocks are gotten without using devm functions.
Add the corresponding clk_put error handling code, analogous to the
remove function.

Problem found using Coccinelle.

Fixes: fa375d42f0e5 ("ASoC: mmp: add sspa support")
Signed-off-by: Julia Lawall <Julia.Lawall@inria.fr>

---
 sound/soc/pxa/mmp-sspa.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/sound/soc/pxa/mmp-sspa.c b/sound/soc/pxa/mmp-sspa.c
index 8219464e4384..9c6baf496e03 100644
--- a/sound/soc/pxa/mmp-sspa.c
+++ b/sound/soc/pxa/mmp-sspa.c
@@ -520,8 +520,8 @@ static int asoc_mmp_sspa_probe(struct platform_device *pdev)
 
 		sspa->sysclk = clk_get(NULL, "mmp-sysclk");
 		if (IS_ERR(sspa->sysclk)) {
-			clk_put(sspa->audio_clk);
-			return PTR_ERR(sspa->sysclk);
+			ret = PTR_ERR(sspa->sysclk);
+			goto err_sysclk;
 		}
 	}
 	platform_set_drvdata(pdev, sspa);
@@ -542,12 +542,20 @@ static int asoc_mmp_sspa_probe(struct platform_device *pdev)
 	ret = devm_snd_soc_register_component(&pdev->dev, &mmp_sspa_component,
 					      &mmp_sspa_dai, 1);
 	if (ret)
-		return ret;
+		goto err_reg;
 
 	pm_runtime_enable(&pdev->dev);
 	clk_prepare_enable(sspa->audio_clk);
 
 	return 0;
+
+err_reg:
+	if (pdev->dev.of_node)
+		return ret;
+	clk_put(sspa->sysclk);
+err_sysclk:
+	clk_put(sspa->audio_clk);
+	return ret;
 }
 
 static void asoc_mmp_sspa_remove(struct platform_device *pdev)

