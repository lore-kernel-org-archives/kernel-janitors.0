Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815437;
	b=a9pWNPBnzZAaBQcXXOwfKrnhwZm0rRY3ZVuWMqbMbUsfUzgvBe8AyFBCQXBwLelXw7kn
	 tklvV6asdVQVRetBtcKh2gyC+FTMwi3GB2XHK29srupxZZFFwgsAZ95HaDRVGC6Q+ElJI
	 84dyb4K32MyOIBqpGSkLYUsWYX/L6R2g1fq36ms8zpaLIE6CC6Fs4q2xJAdcJzubWaP0x
	 4XGUX/ABtCgZlrSQ8FhNQoYhcdnxIF5wHK30PgMiv+mIZYR6QEMGRRhp18WV641dD7xUe
	 ZBaxFCa7MKoqVfL6cKO+TbFwMCUhNlacbSeMyhc/ZAQrQUqv2ke5RWkbgEEqsfT6Zyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815437;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=BOEbQMXSFuZEgTvUekjcgmBi8/MPo7kJDvGaPwFffG8=;
	b=BDnviBb2/ZhHwfJQ6jN/diS4XuXNuzJZeIpOmrxM0CxdFsnO66dssjzHkxbvKfZjSHUz
	 g3QfneuoLHN+M8uUoB9yZNtqqTW9vvoM0WfQPOsB8xpDpVq/8/fbZp2uhcZqX7j0lt6EI
	 zH7uvKj3hSI3UvEbyJnfoMemBpYarPn8Q1w1vSSNW+K0oWn98efSEzXR8sr/uYCb5s/qK
	 rix31QtfnbjTQaAxLHCeWj8iT+G5hAtwpNhLfHZQQv5fvYi2Q/R4TJ+piTgyDz4f4AuIq
	 F6eXzrJhFZGca7OEyJJDfFpzocfoEusn8bS+ZrzzztRUnp2TBDGZRDubVgqhrMB3+RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=IAItI7x0;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F638606A32D
	for <kernel-janitors@vger.kernel.org>; Wed,  9 Dec 2026 11:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F638606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=IAItI7x0
DKIM2-Signature:  i=1; m=1; t=1796815428;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:n0vIWFfy2xpCyfxcQd2leRSb4O6z
   f54fNeXSzevKBeUtNXscgsyKd/7ioUGKjmnAHsZOn+eAr7Ui6ZdN1leTwY4NqOgtt8ix6q42XNZ
   j5AKiBmKBvI4bwspxFip7sv3a3mvAoE5J8ovQPakgNIc8/+s6zIE02rfZ1NGaszBgInz4xGm2Y7
   FYQVmD8crUWJRZQpT0yuIsh+se+7BBfYfQIC6zrmUYGHibQEE/g312T+oRkd+O4GwmGZ3ZoUOLE
   /pWcvkdywADS86usKRNzW+IGhhsSgGCNngxazhRP1jB41LNhU+GuxTKuiZ/Llk5E9HSCLBTotKF
   12tPAuKpVI5Xjw==;
Message-Instance:  m=1;
 h=sha256:
   YgWKAYf1M0C7mVx79UkgqEP5uGkDQgVYJLOBkV401HI=:
   l+K/CZFzlaKVVKNFUSu9i2toq/kDVglJmLF4JKR1npU=,
  sha512:
   gYCsI56ImsAOaU745kcceO/go3simqJD85BCaYNjpCk45PIk79tuo+jFqK2gI0kEaLhh5LyxFGPvQJXqh5LTKQ==:
   WWmoLzGfsrF4e49ujLfKrl6D7KwzrpLeDWey3ftoA06nv1EJpo5gZjZuSjFpdyKHMcgBb3vqQW+Yczn1jfi97w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796815420; x=1797420220; i=markus.elfring@web.de;
	bh=BOEbQMXSFuZEgTvUekjcgmBi8/MPo7kJDvGaPwFffG8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=IAItI7x0jMLeb2g9auEVuevDljUtfBzsZ9lHMKci+I9xWPrFlt4C9QlYkJwN5xRw
	 jux3iY5kTJjHu2CHCmZ4fXdFNjfvII3DaJhadeXnIZINMyBima4F43gm51QIbJmGd
	 1v6sUqnkz/utoLVAzpPmhJkRSYbYLGQ6Yj/oGZkjMN4gS8yCfNSklYsCGW5PFxwi2
	 d7xapXzxVw7TJi+rVkptieFCcBPr+osWVmzwhfke8ypeVSp9YISTf4dzYFqFbmVGz
	 cne6gyWSpnucDaDZ69SUIUKrIO6wXIJRpzpN2pjDZYZZzXfLsXilr4bABnb1ky+YL
	 zHJlOF/U/fRU34QApQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1N79RI-1yVV6l49fA-00sR9J; Wed, 09
 Dec 2026 12:23:40 +0100
Message-ID: <920dbb55-2d41-4e12-b5a5-da3bef89020e@web.de>
Date: Wed, 9 Dec 2026 12:23:30 +0100
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-GB, de-DE
To: linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Jaroslav Kysela <perex@perex.cz>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Sugar Zhang <sugar.zhang@rock-chips.com>, Takashi Iwai <tiwai@suse.com>
Cc: sashiko-reviews@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
 kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>,
 Michal Simek <michal.simek@amd.com>
From: Markus Elfring <Markus.Elfring@web.de>
Subject: [PATCH v3] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:kSv+Ed6PMb06IF94W51wE/L2Lyvtlm6FmWN9bLz+U5WSqQcM11x
 VrUJ5c+JgYIUhJbiiwjKnRMvz+Xsyb7hQx+x93CGbZunMB1hHoCkGCbjzj7GwGa4G786Syf
 LmWfvS+guCvAwusFqarpS3vjCeiAuU+8Fr2zQL6Wwfojma3TsO6rWBXgsAVWw3zJJ0J9mVm
 aoRtRUKW8jZiTvu/vQryA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Vg1MdOJXNeA=;zL8KtqeI2CAwvk/ZudQdPhblG6z
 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
 kuYu2g30PAcg3Pk

From: Markus Elfring <elfring@users.sourceforge.net>
Date: Wed, 9 Dec 2026 12:10:31 +0100

Use a devm_clk_get_enabled() call once more instead of keeping duplicate
source code.

Delete a clk_disable_unprepare() call on an error handling path
and in the implementation of the function =E2=80=9Crockchip_pdm_remove=E2=
=80=9D.

The source code was transformed by using the Coccinelle software.

Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>
=2D--

V3:
Omit the variable =E2=80=9Cpdm=E2=80=9D in the implementation of the funct=
ion =E2=80=9Crockchip_pdm_remove=E2=80=9D
finally because it is not needed any more after the proposed source code a=
djustment.

V2:
* Heiko St=C3=BCbner requested to respin the change approach. It should be=
 rebased on
  the commit 0b520393790001a1cc82afd2c7e904ec74e46e77 ("ASoC: rockchip:
  rockchip_pdm: Fix unbalanced clk disable in remove") from 2026-12-04.

* The message recipient selection was extended.


 sound/soc/rockchip/rockchip_pdm.c | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockch=
ip_pdm.c
index cc057b47b4d0..e60cd99a7905 100644
=2D-- a/sound/soc/rockchip/rockchip_pdm.c
+++ b/sound/soc/rockchip/rockchip_pdm.c
@@ -617,14 +617,10 @@ static int rockchip_pdm_probe(struct platform_device=
 *pdev)
 	if (IS_ERR(pdm->clk))
 		return PTR_ERR(pdm->clk);
=20
-	pdm->hclk =3D devm_clk_get(&pdev->dev, "pdm_hclk");
+	pdm->hclk =3D devm_clk_get_enabled(&pdev->dev, "pdm_hclk");
 	if (IS_ERR(pdm->hclk))
 		return PTR_ERR(pdm->hclk);
=20
-	ret =3D clk_prepare_enable(pdm->hclk);
-	if (ret)
-		return ret;
-
 	pm_runtime_enable(&pdev->dev);
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret =3D rockchip_pdm_runtime_resume(&pdev->dev);
@@ -656,21 +652,14 @@ static int rockchip_pdm_probe(struct platform_device=
 *pdev)
 		rockchip_pdm_runtime_suspend(&pdev->dev);
 err_pm_disable:
 	pm_runtime_disable(&pdev->dev);
-
-	clk_disable_unprepare(pdm->hclk);
-
 	return ret;
 }
=20
 static void rockchip_pdm_remove(struct platform_device *pdev)
 {
-	struct rk_pdm_dev *pdm =3D dev_get_drvdata(&pdev->dev);
-
 	pm_runtime_disable(&pdev->dev);
 	if (!pm_runtime_status_suspended(&pdev->dev))
 		rockchip_pdm_runtime_suspend(&pdev->dev);
-
-	clk_disable_unprepare(pdm->hclk);
 }
=20
 static int rockchip_pdm_suspend(struct device *dev)

base-commit: 0b520393790001a1cc82afd2c7e904ec74e46e77
=2D-=20
2.56.1

