Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118649;
	b=SQOM++MAFOEt3KtzCU76huWZDQ4TmXBYKWBNpvAyq9Osew1F6wIMV52Ol049D/MsrDj7
	 KM2Uau3/uWAnOzqM8MXaTWeeqO3cOVDroNHhdoOW3fgMYtjR/rK9VxICCNXH2G5zaA62u
	 trptC6fE6cirfs3DsPl/c/HaRTAHLlg2TYpqAnGCwtRS74XaGbXlnRaGbm3NIBqj5vaqc
	 1/VTz84cGtjXCUTIP7+0C1rLTJj35IAjGaFGB3VZPD/XEjDR7zv2QHhuG27ysxvTQ2yvB
	 8fwql/jxxMZf3x7B6IUSLtFVY7IhG09TH0CFhzEy9ez/3kub7BEVI8cFFsNRNaZuyRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118649;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=SweNGSXXXdBQhoVw0ukdltdTzGUUdYSA1jZv688cmzI=;
	b=W+F6YdIr/pGR5DEblnPLsVQbMOG2Ro/iFwiPwhL5DlSlzC3HV49kJGDImgYoq6NzlOJo
	 HKQtAPE10kRJmhqJTuEzCziJjUg0GRUXtPDEOs4jnL3gUlY2Gv6bbXfkFWlL5wIuOPeTw
	 cRPDNERvNSj/agt5O9P9ByKkELnFeOuYG3uwpJLqlPU0Py1AIL5T5LFs8bWFlfwBchgrf
	 wkjCn4r+486fbcokMjglyWr/SK1j9dhecRFxt19WzRyCTVThxyCXQQzqENpjRjoPlPMIE
	 paeHYfjQH0WIQcY4O7u26g0ff9WcrmxSTrKxLHlAiDXDBXB0DvPU3lG2lyjPOpyQfSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jqy2/R6L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323BE606A325;
	Sat, 12 Dec 2026 23:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqy2/R6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9163F1F01564;
	Sat, 12 Dec 2026 23:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797118648;
	bh=SweNGSXXXdBQhoVw0ukdltdTzGUUdYSA1jZv688cmzI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jqy2/R6L6bzV//rfUU7+w1KNWCLSpPFIYE9FpomlyVzqY+ZCJbEkbrbO9NSydr95R
	 DsHafWOiH6UH9feWRZP/lrWrC6eTUYFlK4aaTx8a1/TpvXkEegnESthhNBixv8vd41
	 iwih37F0r7+0PrCwV+ptV6lXc+9kTW/b3qXKDa+G5Vyqtc+gv/iSqiMdUA8TRXZGnE
	 QgKedW6HLU171dpQrk+lHw4+rV2d+g1GzXrhQ2nbWQ4f/FEIToH9bVJJH0MP45sDBH
	 NBA9iEEBzCMD+8s+3iKFbRiQBXIsmHLDTmPyq5iu4FGf6hl79MrRBoQ59yW7vU0eGv
	 cw7qz6Sg8JEzQ==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 654FA37E4D61; Sat, 12 Dec 2026 23:37:26 +0000 (GMT)
Date: Sat, 12 Dec 2026 23:37:26 +0000
From: Mark Brown <broonie@kernel.org>
To: Julia Lawall <Julia.Lawall@inria.fr>
Cc: Shenghao Ding <shenghao-ding@ti.com>, kernel-janitors@vger.kernel.org,
	Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: tas2783A: use non-devm function
Message-ID: <4387b10b-a9c0-4172-8549-17cb4efaaf0d@sirena.org.uk>
References: <20261212144114.2612701-1-Julia.Lawall@inria.fr>
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Mjp3bqXLFMOF7kHG"
Content-Disposition: inline
In-Reply-To: <20261212144114.2612701-1-Julia.Lawall@inria.fr>
X-Cookie: snafu = Situation Normal All F%$*ed up


--Mjp3bqXLFMOF7kHG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 03:41:14PM +0100, Julia Lawall wrote:
> Tas_init is called from the end of the probe function.
> snd_soc_register_component is the last potentially failing call that
> tas_init makes, so the devm function doesn't provide any value for the

This doesn't apply against current code, please check and resend.

--Mjp3bqXLFMOF7kHG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax3atgAKCRAv73Ows9A4
ibFoAQCQu4cmXCMi5X2nWWRqhZueG6TmJToOHB+DgBu66CPEXQEAxbj26vZWtfTu
Log5nAihVl8CNnoUOevCIsjzoKROUwQ=
=WSwT
-----END PGP SIGNATURE-----

--Mjp3bqXLFMOF7kHG--
