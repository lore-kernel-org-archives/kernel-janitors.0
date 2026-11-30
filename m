Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045147;
	b=mdaD38G2YFsfe7vpVckiWchyajauH8CX1hVYMFMjV61vSnNfBrWDrnynF2UeVvk2s0/v
	 9gjAujnCvz6RU5tYSHW67qNozrWogPppdqKbzbCRH/kRShXCIc7fkK4rKEwBOo+Rd0sBc
	 7wFabvP2sr6ClvuIb7lsT7176dNsxG4a64fPxNH/dmIrYwwb7BgnFg2tj0J57cXaOzGAj
	 ZeOzQF5usHBSkxuJ2zzdtfy3FodwJwl6DGh1zmQ8Tv3y/WZ0EfNnwHgKMRqwhNZnNmhtH
	 RXHXgtU3HIgSIezxssBPlHW/TM6nXr6Dqk8K7NpqkSndh7qS48/qLT1G2hEkf6yz2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045147;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=Nh0oaPWCRJwQZr/2LgtnkzOguxpJkaaS51LB2v0G+04=;
	b=OzQve9WD+i3WGOTMy0ogn2ExQHXLdU0XC4cTsr5wmx1vBG5x1E12Mnu/MConAUu9TLPo
	 fHs29NevDTIfVZlCvHF7nDPIWf7aJIbJ1EgAAjvUkZWRhU31s7yDPGECGjHXx8IvD77r8
	 MBDkDrfb7Jw9VgtbhQiEQr+Cbr2Hx/1tBhPbKG0MQV/np+1Xs+P0pzoGyL4UG1AuwpGSr
	 ZKUqHZICXuzpKeyyLCjItRkbtOCypLk+jesql/LhowLVCUedIKKZu1XfPYnoWw5oKSLaB
	 js2bgfKlvt7a0D5jHgEXXDdSbcpvvSIP0bX8Cr6r7aIl4OboejFsqhPvY59Yb+JlxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Xa8yyr0O;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082B9606A31C
	for <kernel-janitors@vger.kernel.org>; Mon, 30 Nov 2026 13:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 082B9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Xa8yyr0O
DKIM2-Signature:  i=1; m=1; t=1796045143;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:M3wtOqBzxzzVznJIyuPhtzktAqyu
   syb1J7vrSiu6AbipQCOsQJTT//jU9f6mOU1ZENyzERgXGXuCkd2xjltjzNlhciiXeAkbKYh9JDt
   H3Hpc1LT6UTaDfD9oozfGVCkSrTA2fUUDPWX6hEReWqda2qIGSThVsG+5YvrTDGiyQWyYRdrmnG
   +PKtp59xIFc7VbnvXM9QCdW9tSNTDXkNsA3jI1cpXbXeR8RQlHm1QvVoGuOMKxCQMyBttInJHoP
   Z3GbzoCvBIrC4NoKkkCOnPzio4xL/ut8EyvhU5suX4IIfQ97rO4MN70eaZ03LAVK8uPIyCvhArw
   SQ5e6pG50nRGJw==;
Message-Instance:  m=1;
 h=sha256:
   0QEdp5zIcwGmOWojM+pl0iBqsTyPWnRpkmxTlZ5bsKE=:
   Nh0oaPWCRJwQZr/2LgtnkzOguxpJkaaS51LB2v0G+04=,
  sha512:
   KDmQvfJxM7ZjZ3jUyGyfBokDfPd5rUvppV0P4izgsnrZkdqVBDhYU1E/wT9QrGEoqdi6QVhxk9QFTCpt7TX+Ng==:
   sFKIsQhvLKRwGCUV8pwPEE5uxRZENb/J2nR8Ev1SGU1VUFUy3FxJNqBxzfBgF/UjQbtQT7XLs36yre9+b1BJdw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796045117; x=1796649917; i=markus.elfring@web.de;
	bh=Nh0oaPWCRJwQZr/2LgtnkzOguxpJkaaS51LB2v0G+04=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Xa8yyr0OsJLnVZGzRGAJmAWIKs0nfx+EDwUKjsu1ZKCn0cDbg1KXWezfYRJEPGoo
	 D+db1Gov+9yz0+X53CznKgzARkY61k/wh386FEVuFBLlLCPp5aU1HhpeJNZPS4IW4
	 5ttM4PzAH3HEk75mpVTzJkxxA2ejNYmhzM7WdiZUC6U3gr9jSL+1J9F20gDVutUz2
	 Fz5lthGaaszIYD6ZrYlAuvBHUz6ucu2r6MbwL7SSFB4V4F5huw7hWY/ibKU4basT/
	 iYtleDCw0QPEyl79ToN6nQ3rvsPe4F7w5yk7h3EdCYbt4PV9BEP6pZkJSCwLqrB2h
	 rqQCZwiGoA8VtWR3HA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1N947J-1ybDPG1fp1-016vo2; Mon, 30
 Nov 2026 14:25:17 +0100
Message-ID: <f5c0947d-7649-4255-a6d9-77a111feb2de@web.de>
Date: Mon, 30 Nov 2026 14:25:15 +0100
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
To: Julia Lawall <julia.lawall@inria.fr>, cocci@inria.fr
Cc: kernel-janitors@vger.kernel.org, linux-kernel@vger.kernel.org,
 tools@kernel.org
References: <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr>
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:wUcd996VSNKjNd7L2rVpJEAurl4WSbcxLePngRbcMGHr37+DYwt
 wrtfYXawPLB+HbBd08fHCEvDab9ar5a0Sv29A58h3xhZyVxa3dhL0lyFsIeK8RgXd49Seib
 MYvKjJmF82NB1EOtfOKCfNI1y70uLPBcEZNLwKMzZVKOb7wI0cJVCssaooQ/YetaSXyXR4D
 +u9SaxhV5E/X761KnKCGw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:d82QRTmBw8I=;PWiphgIbwI2HbdyNwTAK1udOfna
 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
 kMePjEojHBDtfmeQWA==

> > Macro and function calls for which a return value is not assigned to a=
 variable
> > can be found also by a script (like the following) for the semantic pa=
tch language.
> >
> > @display@
> > identifier i;
> > statement s;
> > @@
> > (
> > *i(...);
> > &s
>=20
> &s seems totally unnecessary.

Can the code for the SmPL asterisk alone represent also a source code sear=
ch
for a call where a variable assignment would be attempted?

Or:
Do you expect to specify the variable assignment exclusion in any other wa=
ys?

Regards,
Markus
