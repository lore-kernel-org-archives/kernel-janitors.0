Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737372;
	b=exh72CbUM/AcPqpdzRbvfZJV8Ab5C5IlQQlRLtK4VIUJ/lzzO7hNq9IPuMvyistWLrGm
	 tZgP44TEGT5TucEOyVr2QQPuS0zvxUJKVfRbz3goITWmIiHAt9KIVvno9OaXM7c9Jpbrq
	 KjIowGNgqFOr9R9OxM7qPg8f3AL+XfBXxugrcRFgurp5Wo9Yp0rUIqkUKewg6k4lF/GBJ
	 9ZkxMemjqXudX56wrw87Lio+3YZX9SlQhMCmzuSIL9AFZfiI2ZCJjhHXS8tfTDp8kkLMp
	 7h0iV/J5HxIIkKh/YPv2PShAcHSHCUkrmW8ZLtZplYRChstjNd5Ul30n61L+0jziK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737372;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=IysL/O4PGyT+OWN7jtBcGsdM1MhTo0NVu9IPog10p9A=;
	b=YmuMjNfsK/aFZHVugzqDI5sx6yeGlp58O17cYKDj6YHWmn5hNjwLWZrDpnFMOqlJKbPT
	 hO887aFYw6eJIisebqPFJBHmL3BPdI6lGodhS8Jlemo1DZM5exA4UqpSBRh49V7XZX0rj
	 U/6olFVkz37j48iMBTG8tVWXwSvMgwp9f4SIvwLkFXj/liQlO2PSV3C8j4j71/6Q3AMQT
	 zdB6kQT9pe0f5xoCHdUSYrA9ldNPU0ru8IMumJVmfl7Lsq2Xyb5tj+ffb/EdlI9cM2lgC
	 GQfbSW3fBKaI5UjhwFHX7lWWfd5TJeCaq0luZxHL8Prbvrc66kYnRRC+IOweG+RTvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=a6Cmv1sM;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFAE606A31D;
	Tue,  8 Dec 2026 13:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=a6Cmv1sM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=IysL/O4PGyT+OWN7jtBcGsdM1MhTo0NVu9IPog10p9A=; b=a6Cmv1sMHcrQKYJVtS4BgGTxsr
	PfIIFyXwWly4jIpF+D1fDb77bBFGQDeR4VsL/86cdhO148sNjehYtcAlVOkH4V+o/J1Xa9svjJ9Fe
	BI3qaZF6E33DLyrFEpJ4Ug6inbdYjRNlsF/kL2thajHbuvwCKJQbbJlmdGWOUnuQECFYoILG9rH0D
	5cxwAA+fU8AJzcFeoj+7zLQXGtEZXwMmaECDB9owmAopYXHXeTQKaff8et7Jm8UMh5GzPInt8DmLa
	0uF18QPvZFz+tG69cbt4LbhJDu2LB9q2tyhQOiDKdKvv3dWoSTvpVmjvg25BMf4tWW2WGOUzVM3El
	imkT/I0g==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Jaroslav Kysela <perex@perex.cz>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Takashi Iwai <tiwai@suse.com>, Markus Elfring <Markus.Elfring@web.de>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>,
 Michal Simek <michal.simek@amd.com>
Subject:
 Re: [PATCH] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Date: Tue, 08 Dec 2026 14:42:39 +0100
Message-ID: <vqW7ETBQSkOyGBkikYpOuQ@sntech.de>
In-Reply-To: <01ed94d3-18c9-4c31-bbef-f97b1ae35ced@web.de>
References: <01ed94d3-18c9-4c31-bbef-f97b1ae35ced@web.de>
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

Am Sonntag, 22. November 2026, 14:48:47 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Markus Elfring:
> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Sun, 22 Nov 2026 14:36:46 +0100
>=20
> * Use a devm_clk_get_enabled() call once more instead of keeping duplicate
>   source code.
>=20
> * Omit a clk_disable_unprepare() call on an error handling path
>   and in the implementation of the function =E2=80=9Crockchip_pdm_remove=
=E2=80=9D.
>=20
> This issue was detected by using the Coccinelle software.
>=20
> Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>

but needs a respin to account for
https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git/commit/?h=
=3Dfor-next&id=3D0b520393790001a1cc82afd2c7e904ec74e46e77


