Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903232;
	b=F3J2QFxz1+/f8uLpqnIVvReQ9m6SIhwXzlXOhPJSK+qKQLuOqmEdCkUh8g6PRnGphPnF
	 yW4ax38/CjOPULgmsRvWN9LWfy3su5MDSoi4BS4etHdFc8t5i/DwUM2XGJOWliwwqh/1H
	 xOEIsqOjs1tVrnNc+Zk09jR9LNk+V4b4n1bN/MLtbP0nqknb5yWBZarDRmo1bVrThdpsN
	 dAJ7mHpUeN25IDmrlH/KRsllf43n4MQZ7XVMy1w3OVWlF803AvZ6Jz8TcBewW+zFFLxD3
	 cPiAe5Lj3LLbRRYnIAQQdbuIMfLwSENpdTOJZUh5AA2rXbWzpayiv0H0PXKK7hNBGCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903232;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=yUzWkP3wNI0ZkleR8Bzjw6f4eUB1bS+tXmexJuwjl7Y=;
	b=gtPsp3Tcz0muaUKOzFif2NrXY0qd22BCeA9BuN9gIUUDiHFQmfj+sa6eNqMwNOyGy2r/
	 K9ykNAGz9B8w7TKaR0D621GS3ZNirC/JRnBx1eLE5vbWOV6fP8/wvYnB+MKNdteuLo5df
	 MNhwP1AeMq3YYAxIfYPAkH89CAYRZIHMwSKolhzH1kFJhi0g6saSkTg+uFqiwLa7m0VXh
	 fztK7cPHvDs6Dckxz/Dvf1RbbCimeb+Bs/qzBr3vsMOd9JUSMIII9eeKiTyfhWV/6UTki
	 SKd5E9RDsWtV9XT97EYC7BPuXTDXuNqVwcBxLBgQe+uySunBYvdxixbm5e8RamXwd2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Ca9KO4rc;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C037D606A31A
	for <kernel-janitors@vger.kernel.org>; Thu, 10 Dec 2026 11:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C037D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Ca9KO4rc
DKIM2-Signature:  i=1; m=1; t=1796903224;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:FC1/I0PbmHLJzGY/IyKwFQcvNRUR
   /3Ryd5vvLJhmqMW46WDt5DDJSRoR/xA/A3FK7zM/nPRXPZTzKJhScnV3kOflJobvseFetzOODXt
   jHP2UHzZiCpxcUMP/FBqcU3Hyyo++OyPicm5ICw5ofbrq9QizzFhUq3G+bnVB3JRcfXGPbrdaQ0
   ZbR76yd2epZ2dTy9FcMTp8yGqpvNg0wNd4DXZbDy6YsZ9ufZ/u17lqqFLZESQLvDmQJjnnDgTnj
   cbH9RalyMNzNVGwJCYEEuVScC6Y1eqTkpsiBB5a1z5PqpFcfvGSB7BXE5po4YmAUWihNTDm8M19
   NJ0YY7lZsdjqjA==;
Message-Instance:  m=1;
 h=sha256:
   B/GIaXgtHneeUdrCEhRIRfH1rwYYLu5iOgqjisEZtgY=:
   d/XwjprJrarfU+l/zUaqBZI+Wc7sN5hmM9viy2r3+Ug=,
  sha512:
   7XTa/8sNBTL81PU/M1DMxeCetnPdmalbx9+Dj6IKvqlrnJwaN9VqnXA1qNE2VNkhPB+cITO8HWwnoL4Sy4z9lg==:
   LT0kVpEM7N9QS1Erxs3NwMhwL5JJSffQk+jA0uj+6juEe1SlS2yXR/cm90Lp1B/wBwr4PBfhqWQc9udnVnxVgg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796903206; x=1797508006; i=markus.elfring@web.de;
	bh=yUzWkP3wNI0ZkleR8Bzjw6f4eUB1bS+tXmexJuwjl7Y=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Ca9KO4rcN0dZF+jf5gFvLmdiKTLaeoCsCZFLSCXui664+AC9eeLrvGOj4edc5POo
	 xon/3/5tA+065xp9dWG3TYZN4dSBfj9T5HbwwopqW9/deVN9TanFQGHPl83t2lmIm
	 DSvrC5v2Udys+qnHxhiIo/ztHKUWWbYqK6Qo6zyWWAVFKFht/kcoqsKsq9V0VIkUU
	 eTg0Gwfw5XmqvYciKiUAIRATFBtvng5/+pY8TIKIA9OVQp8sBR4EId21789737qK5
	 QG2df5NYOqu+4lrL1CqjlOVrc+gooMRb6XsLsPME6ISmlD75Wae4s1ub87XAx1ISv
	 llD/eO9vqwxUZh8lbg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1Mq1CA-1yEYFw022k-00cQ63; Thu, 10
 Dec 2026 12:46:46 +0100
Message-ID: <b331668c-c9da-4c41-8c60-1e43e7a42a6a@web.de>
Date: Thu, 10 Dec 2026 12:46:36 +0100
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
To: Fabio Estevam <festevam@gmail.com>, mfd@lists.linux.dev,
 imx@lists.linux.dev, Lee Jones <lee@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andy@kernel.org>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Frank Li <Frank.Li@nxp.com>, Jonathan Cameron <jic23@kernel.org>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 Julia Lawall <julia.lawall@inria.fr>
References: <20261209172634.330445-2-festevam@gmail.com>
Subject: Re: [PATCH v7 2/2] mfd: mxs-lradc: Convert to devm_clk_get_enabled()
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261209172634.330445-2-festevam@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GKP8EKJlEgMiGySZ8Tg0TtozYYF88lEkOq+0gTIyg6nqYs+BQW4
 nXWtS+ReEq04qtzCDuTX0ZRBKLxkpMuvPsJNcH3rJt73CCZoOhUpbA58lzssZeIFBH1fu1s
 BU1ipuMtJz3KIs1OxSlKmscsJkIj19F9Y2K3wFHrU47KutU4RAVQsgzvRcixwb8subXxVka
 NY7NT95sfyDRZoF6K7mGQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:I7WKp0hStlo=;17+M44CmufRNGFv0ATK2+/juESZ
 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
 gJ0=

=E2=80=A6
> This conversion makes the code simpler.
=E2=80=A6
> +++ b/drivers/mfd/mxs-lradc.c
> @@ -160,17 +160,10 @@ static int mxs_lradc_probe(struct platform_device =
*pdev)
>  	if (IS_ERR(lradc->base))
>  		return PTR_ERR(lradc->base);
> =20
> -	lradc->clk =3D devm_clk_get(&pdev->dev, NULL);
> -	if (IS_ERR(lradc->clk)) {
> -		dev_err(dev, "Failed to get the delay unit clock\n");
> -		return PTR_ERR(lradc->clk);
> -	}
> -
> -	ret =3D clk_prepare_enable(lradc->clk);
> -	if (ret) {
> -		dev_err(dev, "Failed to enable the delay unit clock\n");
> -		return ret;
> -	}
> +	lradc->clk =3D devm_clk_get_enabled(dev, NULL);
=E2=80=A6

Under which circumstances would you care more to use the local variable =
=E2=80=9Cdev=E2=80=9D
in the implementation of the function =E2=80=9Cmxs_lradc_probe=E2=80=9D in=
 consistent ways?
Can development interests grow for adjusting further source code places?
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/mfd/mxs-lradc.c#L=
126-L231

Regards,
Markus
