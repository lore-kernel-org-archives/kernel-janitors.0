Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632588;
	b=eUjoOrIoS9ZXPgKP5wbnkEqWU4S5lGVSz1At1GvMdvBqCs5cvjuTnUbaZMocZX3vGblY
	 BR/oq+QLcqNLRo3iVtW7WrQ6UbTvRTHZRPuF2R5/QcUYMbbsYA7Am3KVRLwwVWWR3yR7V
	 zHGDuEFnODfNNkAio6j5fKliTvF7Q1acQJdB2PUGPAINpQrrBV1aHw/c2dBcHs8KVUAq3
	 5udFumlGM6SqFFWyR2tuvO3VySO03eY5Wkm1qZUDW0EGARed0o5rSBiUICXM1HFbr5A/8
	 qIKSfLvTW2OUVn8R474CQHx9mx+yzJicrLnME1WzHKIOcoGchE2ZxBzujTz3nAug2QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632588;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=srvBc8IUKaSTqGrprwd5JWwqR51DqFKiN6aUZH4N+pI=;
	b=yLriCRyu27RUhjK5ueBcL5vkHXsx2uhLvCRgrQBFkIqruTnfq1Ix77BG+Aui2zObV06E
	 bw6ZQFJytVOK0Wppj+9dDnTF+hDpro/8lkF7JGYMi68qawmS6RV0Z8FVZK3CvqpgRb89s
	 UEgzoEz8y8ovGjXSVLCeBhBQEou4S+xawiAg9dH11mqKriEnnZ32/jbdXWQ5KKCLW3ctb
	 vALI9C9PccO5mIOKFGxg+jx3W5vxII89GLQGwy9cs8xAdUSkquNoYIfCe0rD96Lpk/sWC
	 Zvno4t+EWarxvya/RwFP03NSDo/5WMk2tEMzueIxflC02vnY+QLxE9uGV7SNfqao9dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=jnEap16Z;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26020606A322
	for <kernel-janitors@vger.kernel.org>; Mon,  7 Dec 2026 08:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26020606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=jnEap16Z
DKIM2-Signature:  i=1; m=1; t=1796632585;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:VchJy0m+WI5+eSWCCqMK5eTJtbUm
   FfTIkQa6CMf5YI94aur79XLf+M5SnrM+6dDf8zFx2Wcm/CromyDNfxtk7f+08jTiZDIKZbBxtxo
   VyhvPo17FThqV6Or4s+LSc1XyNelhrzOn23WCgrWzO2j+sVr+dP63KtWRfdrUBz7qaPllYENQx5
   mnvLcn8MraWD3F54krFuCDbmRqqcYTp0IqHtaf7SYYjTsQT+nquZxNnuQbtulYkkxHjYVkcyuHv
   yzry6Qp5z5UoxeR+jeLxDJkM9ln+JP7Oxr51THPCQ0gsFsALCEyvZQ0d6Yzc/JX95CRYaUCZtw3
   rUks9cRNE2txDQ==;
Message-Instance:  m=1;
 h=sha256:
   jBx6cbA4pWmtwaNMAeNXFFZJPXy+ThlD7lc9rHG+Bfk=:
   srvBc8IUKaSTqGrprwd5JWwqR51DqFKiN6aUZH4N+pI=,
  sha512:
   WPW/Z4TQlym9ANnzQy4miZv7w0qy434vvgGtmTGPm47nKp+bOOorvdQSqx5DugO3Gnwvv8kXpAbjZVlUUhDo6Q==:
   j/kT8+WMDqemKYf7e7ATcEesjTGZ00rnVjZSLXwu8huQ47DsKYyOE3R8Pz7mXBXoyBviVP1b/ThZOUSdJQYTMw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796632575; x=1797237375; i=markus.elfring@web.de;
	bh=srvBc8IUKaSTqGrprwd5JWwqR51DqFKiN6aUZH4N+pI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=jnEap16Z9mpAX+X+txViv9B+ptAEJEA/9MYsgsDccImgdqR8WLIyyQNBZmR3X3lD
	 TbUyTQjkT+7Zx6n9tunlPkDooOp7aqJeHYj2AVCH1gizMYvb8Pw4C4A12VorAyw3a
	 ucR859QymVHBTPOPYHKHve3TRVgj948EEKWYQBwAD3eb4WiFtCTyzN9slh7tqHosN
	 hjnwQyRk1ugeVimA1Azp9n8hQ6CjFafQSv/GVQouxP84nSvr8VFeYj74rhpmMF8Lh
	 ezWOWPPmz/VxYpE300s4Hzfh42gOlt/8EZBJJsXtgmT9h9nnx1rUyC6uAysR9RA8L
	 w1bKYtcliFYSsj5jmg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1N9LIc-1yUd3507aW-00snqu; Mon, 07
 Dec 2026 09:36:15 +0100
Message-ID: <dbe48f5d-e2eb-4646-9887-1f7d43a38331@web.de>
Date: Mon, 7 Dec 2026 09:36:12 +0100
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
Subject: Re: [v9 3/4] mtd: rawnand: Add Cortina CS7542 controller support
To: Richard Weinberger <richard@nod.at>, Fil Dunsky
 <filipp.dunsky@gmail.com>, linux-mtd@lists.infradead.org,
 devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Vignesh Raghavendra <vigneshr@ti.com>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
 <82937e33-6051-48c7-8fdb-5a20c2549b96@web.de>
 <mxczrsgc.6a6ea406-2766-4423-a05d-43b92e3f044b@nod.at>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <mxczrsgc.6a6ea406-2766-4423-a05d-43b92e3f044b@nod.at>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ST59ZuOn5EIp4MfYz11j3TpuAqNOJmkKeymFybyy8o9a1JwvpG2
 cmJ7aPEHwVQ/FPkXrqwknn1sorxzx/KTbTh/So1kgNNveU+Itfmbm//X4QSWur1U/WhOLmq
 CMyCurjTmX7gI9iut38qnRV7eFD5JRLtRBJF55tBG5Q9KkjTEEfEDh/ErWkH58Mws3CeofJ
 Y9VfmsbEld1UHrZXZIKYg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:BAnUu7Jb2WA=;7oa8dm5pT/SM4oLpHHdHD6O+U84
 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
 TYpYc5UFX6C0=

> To quote Google AI Overview on him:
> Markus Elfring is a prolific Linux kernel contributor whose patches and =
mailing list messages are widely ignored=E2=80=94and explicitly filtered o=
ut=E2=80=94by maintainers like Greg Kroah-Hartman (Greg KH) due to repetit=
ive, low-value submissions and uncooperative communication.
The change acceptance is still evolving somehow through the years.
https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/log/?q=
t=3Dauthor&q=3DElfring

Regards,
Markus
