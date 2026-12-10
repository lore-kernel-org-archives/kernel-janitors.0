Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906192;
	b=og9UV5hOqgOq7r4kowqESDOa/JGqSW+6jA8/WzvQziBr6fdxV/sFzJAO3nLs/mz72Cke
	 Xn3u2HMKZFQPK6jhOSPjkPnHF0t1yX4E1UjitaLEDE3bRYyM+rZllEQB/XiyKb031T8pA
	 km831Elo4wp/86qTRFEGdBQRB1XgFDZwgs4HheJU5B9bRGB8+8YKZcf1X14Qvy7wfn2pW
	 txXc2nqHzUV0eZlM/VQMDkEc1dBoJoYwHV+6Pwnk8TY/a6VLLfmk6tnsoAGTS5h5Pl9IL
	 Htw+zki2qmN3WPXCuvQg8wI2GB3uUrMhWzpnm5IKxgvt//aSouiy1raJ9clW3pR/cOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906192;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=gr7/xBqYtw/G2qe+t+XvOUxfkE3/Gkr5/HkhLpO6RB8=;
	b=KV1MHQfMnXjVCqNuEHtv/82g9L1JwYXSPw1tOKsYg0Pxlf9EdMV+Q6TAsvw7Z3uShA0t
	 +Rr9IxfRvFdHV8qFIf4H8HQ0h5I1j7Y3rQ1lf6SAYLqLkm09cgdqgZPdXQ0NopH5ALr56
	 40Vy9SURAf7ZhxmAjxm+9C34wrxoAP+a9NTqSaEZAsBNXzsw7LzEDHWx7/e8l8nNZ0mOn
	 smgVJaHfyOFzH9qG0/ZWTPW2sfyXUwnfvNlvrIr+JarWy+WHSBgo668ERuLrcIkaqS0rK
	 LlGv++AXpq3MmgJW/E3oi842jawBbWqfivubMuRNx9CQKOHVX3ZUEvA9Bo6GmX7heAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=qkn335Eo;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096A0606A31A
	for <kernel-janitors@vger.kernel.org>; Thu, 10 Dec 2026 12:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=qkn335Eo
DKIM2-Signature:  i=1; m=1; t=1796906189;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:mDwKAFP1AdyVU73TeKpDjXCVxFNF
   hU+mH/6n6XErJX0g3h5zOlvDoJBoOe3UK8DWb90eGjevNkAsluwxnCxLEwKYGSHF1lXF1zFT2Hj
   g2bz8gtgOkAnumjtRKtQl1iumivC8vpYIrZ0NGPzJhCvtar067eXF5Abj5M1PLG1+CHQIacyIp+
   g8A0/erkZEl6b12D4JrrZPid36jtpYexrqEM+LfKFZ61Dgs+kBtM4j0BK6pra4mryJAAHM9waMV
   Lx2T7TZZN04TxG5Z3gdwYVSvSrVfMkp2zOhZBwi3qNt1S0dHTBDwyG119e5xyl+OGl5UkaGq/4y
   NhZipU1PsoaF4w==;
Message-Instance:  m=1;
 h=sha256:
   HhP6kFXvVXccJ7vFvNcYW49gO+PMC3wyU3VQl4ZWJcw=:
   gr7/xBqYtw/G2qe+t+XvOUxfkE3/Gkr5/HkhLpO6RB8=,
  sha512:
   jqF/5ichSeIsf4P644qKOmgrCtmks0giqplNAQXbpXzXXyvPsEPXdk+6+EfCOqcA86EoMSCIKe836xR4h4B2Uw==:
   8DyH9bOShLzq9aW2cFunW3MpMWwzvSUuTHwWzOcGg0buy+1MMU5MZArRbZxcxRxcACNQu4LhOIjKwXfpveujEg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796906101; x=1797510901; i=markus.elfring@web.de;
	bh=gr7/xBqYtw/G2qe+t+XvOUxfkE3/Gkr5/HkhLpO6RB8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=qkn335Eo9CwH/HQpUHlvpCOhgOuk1hBcFXPJNb7HLYW/nUzVn2d4nHM4XQYqVJYR
	 H3eaNxRccNMNR8aOpDGdkvjWQ74F676Ew0jUfyCj1wpl5bUQlBq8hdJRBJf4/ii/O
	 7amH+7QmGGsgX4m3Fv+GTSDvh/lIvqtCwsV8cV1WuvI/DtZj2RDZqWSlVjzW/TpeT
	 YF1f6K34SsYGIlKSja4CMoZhfzqptg3WTxVrpK/LF0HWLV/+h0INK3zyexT4RGwqg
	 0nb8QuY4KCZFkGIoZVcvECiG5n/al36u8JUS+SyN/+afEQQdnwNgjfSjFo4RN9cAH
	 A9vPnLhX1wtf3zRLdQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1Mmhnu-1yK4mZ13m2-00huLq; Thu, 10
 Dec 2026 13:35:01 +0100
Message-ID: <96f31a16-efc6-4e14-9ebb-2b05d41be4bd@web.de>
Date: Thu, 10 Dec 2026 13:34:58 +0100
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
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261209172634.330445-2-festevam@gmail.com>
Subject: Re: [PATCH v7 2/2] mfd: mxs-lradc: Convert to devm_clk_get_enabled()
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261209172634.330445-2-festevam@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:vXCCiCdM+N9TlOWpgcExgvxiWVfj0nbtmGRRN38kBB6WOwnK/ZG
 eSUG7t2p7jCqWdRqJ/RLHpc3SID06z5T1DTCT5KaA7f428UgH+zE0UwuHtMVFBCbpN3oEOx
 vcnt2b3FstraQT/zDP0GlYh7bRaJ1wlOPv4JEmx5b3wRrHrptLjiqjkqfAR68r5oQj3mAOy
 9285ThQLxusmFGW9NeVow==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:T+7yfO+J0l4=;ZtNNedxaGVojPwY/g9IQp4fB4Hh
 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
 Fu8L2yszp7VMpfvuaAoBL1Nw/b+Dy30mG


> The LRADC clock is acquired with a managed helper but enabled and
> disabled manually.
>=20
> Acquire the LRADC clock with devm_clk_get_enabled() instead of a bare
> devm_clk_get() followed by a manual clk_prepare_enable(), so it is
> prepared/enabled for the device lifetime and released on unbind.
>=20
> This conversion makes the code simpler.


Is it still required to store the clock pointer within the data structure?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/mfd/mxs-lra=
dc.h#L150-L164

Would a local variable become sufficient after the proposed source code tr=
ansformation?
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/mfd/mxs-lradc.c#L=
126-L231

Regards,
Markus
