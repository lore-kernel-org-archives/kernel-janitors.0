Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827115;
	b=2F3h3a2PGwig9LT+tPKNJ5yWyEobQWqAMG3/hADxo10ZezL1Ez77jJmmvLVYzEYPAAmi
	 Iu6cFLtotShosPTNCLjJzJlVlxhmGEfaG8oJ+8lO79S4fHJu+dH7NiHWcpcciEd/mUZE7
	 tK9+64OSEPIDura4K+ixX+1nFNbKYy3RD3SeVie02Gg8S8IukV07GO7ZMuAy7Tl2wliDk
	 qdwVmloYyuikp2fW0etZ3dYi/l/oWd3hc1C9KjytaV7Qp1Ztos5NLYKcN8/6tVM2t0dUm
	 KXMlMKnyUatwhFbqKvbmv6R+OeVYLf7I/xlW2nNdBmcKubx5ZNAOMXQ7auSNGN4MQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827115;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=K5a1lsTbhsBcYUrlutcs91D21zXEqW5ZpmtxTcR+NEg=;
	b=HfyhkVauunvDQ7rPYQ5/D493EUman/3dRkcEXO6Dm5nhqOFrmZuzaAHe8t5ZTmpA3vlj
	 hBpHORU2DJWL7u6UbMed/4/9gTKzo16oIwV8znhL759s44AmX5572O2uwiLrrEyIVzIEA
	 +1HvPkvGa5p8rGMzL7oT9vXK8040bBxEM1m6HzkKpGTsmNxX6idYvsrI23I15PEurjRbw
	 zrDUJ7oDH1c5turUZsDP1M4ImkeVWT5hrVT1v08iMrDdEhRzyRxZKCMkyeyCF4Xpm7aen
	 ZwDIyBagAsv4ciFIpYcrHBGjPBRhgzM4H7LZt6cKFbE/FLni9qUl6ta/eso92K5W+6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=iYH7aHkW;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7998A606A31D;
	Wed,  9 Dec 2026 14:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7998A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=iYH7aHkW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=K5a1lsTbhsBcYUrlutcs91D21zXEqW5ZpmtxTcR+NEg=; b=iYH7aHkWpySgblw99ARmDez1HI
	y5CZ104jGC6SzTNMEW9qfGmNzkAghYzvD3Po/DVqbwypleJ6W+FoQHQiVCP/nn3G6lhBov4SBvYrx
	VdpmdXWfOSlL7Sxzsd9F0ttvjgrHKzkAgxl2uQQ8IiTmegjs7vF1j49bIFnQ9QVC35uuwmRa6DAmT
	SnzHo5kCeRaUd5mKRygcmcaFXe1eGionLZnSTZTo4Ke0q4WpUn5fz+YVcCS8VoenzAJlxpiPXzGhV
	x7O75e53+e18I+yhuqv35Ex3GDFndApRpVAKFbrHNgV3XMx55NMkpcujyzhSotIANp5Tt2fVXFN2j
	TfZMq83A==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Jaroslav Kysela <perex@perex.cz>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Sugar Zhang <sugar.zhang@rock-chips.com>, Takashi Iwai <tiwai@suse.com>,
 Markus Elfring <Markus.Elfring@web.de>
Cc: sashiko-reviews@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
 kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>,
 Michal Simek <michal.simek@amd.com>
Subject:
 Re: [PATCH v3] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Date: Wed, 09 Dec 2026 15:38:23 +0100
Message-ID: <ub90ZbzySlSSnoEV56hZsQ@sntech.de>
In-Reply-To: <920dbb55-2d41-4e12-b5a5-da3bef89020e@web.de>
References: <920dbb55-2d41-4e12-b5a5-da3bef89020e@web.de>
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Mittwoch, 9. Dezember 2026, 12:23:30 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Markus Elfring:
> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Wed, 9 Dec 2026 12:10:31 +0100
>=20
> Use a devm_clk_get_enabled() call once more instead of keeping duplicate
> source code.
>=20
> Delete a clk_disable_unprepare() call on an error handling path
> and in the implementation of the function =E2=80=9Crockchip_pdm_remove=E2=
=80=9D.
>=20
> The source code was transformed by using the Coccinelle software.
>=20
> Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


