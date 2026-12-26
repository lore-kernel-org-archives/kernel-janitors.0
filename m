Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283455;
	b=soFW45CPuUi0RCqJKacUXkajG6cRmS1lN9bZE+BDqNhgMkRm+bLhT/dyadqWmF7Dn68Z
	 whxWHwQGGW03GmiC1ibf5MlficN6kFxXSAVLgjlGcaylDAkbhGFkxeNHOCVVIWj6Eupte
	 o+uM4svX3mHNXkyUoAa7mPNvl+oo+mHudYvHnVj1kzKDVhnmfX++Q4OZkSptX6ot62dRw
	 xFXn3loP1bltNT5ZSRXA9Zp5Xv1MBq4oJhgDpKzdbzMUia5GgOqrFYkt7YdZYtPirxuCJ
	 71oyQ6NHGAvNyaZZAczjJogTNZMhcAY4iAG2NC1B2XCliq4P6oghKuvIkXRryg5ln4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283455;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=5DdRvmlpwLNAre6Fv1du2v7FCRWdu0j2YCsUewPGqOU=;
	b=sVEraA9EvkuUm0ueC9ulWvk0oFT+EEC61pqf0op50A1OpxbxhwWnK3LLKarje9zlRAhA
	 iBGodz3VyHnBoRQw6ZDF17yD3Jf2RJm6qA8FkfsCXB49O/SXgNG6djGuD6x95rkjm6E+o
	 QapEWGBXhPBmzw0HQjOwyNfrcsZWf3UTvpAD9RGn1KK5lPzkrNkGWfUp6ysFF5Mzv1F5N
	 mrPR78v05pXoUStddAKO6ZqhNFNsCBSLunaP/fNkqbCja4Qw2943u9WksWFlBZsAmWWOd
	 JWZ5DAIvPVcu/G8gCByJkjldu38ZWW8HWNMGZ89Wy61rsugXhh7YTluiVZA/g0jEKjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=KYsdwrwj;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12B0606A31A
	for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 11:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=KYsdwrwj
DKIM2-Signature:  i=1; m=1; t=1798283451;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:knHUNaFxPsHwoP/Lk7pYvQt8wFEQ
   JrZ+wXyvdw3TMGejwctCODj10pKL9bDhqL8sle2foCKnrsruEbXz5LYlPaQ/df34Q4MY3wqYDr9
   jEsJ7x5ryqRNDEzlS7ZbbMSsyAgK3eBmZKgEsx0o/YTGNocoT8Y/315gceqdQuW58WH9cGKRCLM
   YD+HplncCfYH6irmtWVJj8vvd9fZgQfE6iyEJASMon3VUQKAh1Ufdus9cfjq2rIG3qtEqzYmKz6
   cpgUh8XUTV9q2VdMCIVgTo5q6AxIoQ97SawSh8JfUusY5pYJYHbdwLKNQ/amq/Bdtqny75Fvn7e
   u37ABjCiydG9ww==;
Message-Instance:  m=1;
 h=sha256:
   P8Ujl3LP+b6rJ1AHmOwlNVxfvBRWQQeXuGPue3CV6Tw=:
   5DdRvmlpwLNAre6Fv1du2v7FCRWdu0j2YCsUewPGqOU=,
  sha512:
   2Zkg5unZPwhne3oBiB19tVtq0R12LTOch56Ij/xIfBGjXvqs2uhHWTdg8/xITiVgoPWtTLzaucbAKUjoW637Ow==:
   QYtBAdpP9mugJoYszhmTa/SIoMTV1umyic6q590l5RX/mdrOqGBdrqYqzNIByOFAHKRjXcmbAzYV+YyPmejX6Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798283413; x=1798888213; i=markus.elfring@web.de;
	bh=5DdRvmlpwLNAre6Fv1du2v7FCRWdu0j2YCsUewPGqOU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=KYsdwrwj6BnJnqQzOOfd/9dVJaBC4KzgiL15Xj5bTgau+fTyNZoFDE9M5QKbPN9O
	 Wqz+pPKD3L6SGr6GTb4JkVRopqrm4JHIIQWph2qLqNEpHGnMsREgpY4RhCkfVvP4z
	 XDmytgSfUdAFBxiQNrpWAR0JQ/zBqkaRPd1R/JxD/l05sGhSdDkOFHKHr5BKIDvRD
	 J75kGQ3N5IuByiaHy25RfxGUuuSexMw0LslNQLl1YDrZtyUGyQBg+C/VQminCxjwE
	 VeyfltmhhcW0HnJA2IbiZKulyDyNqV1bfLmbpPnBndDRbjKh42rZbtZx4iKIMpWuE
	 ABG0HF5lJKzklfJO8Q==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Mfc4g-1yIhLx2f8K-00ZR2x; Sat, 26
 Dec 2026 12:10:13 +0100
Message-ID: <567a7129-df2b-4b63-b823-7f44b0a8c394@web.de>
Date: Sat, 26 Dec 2026 12:10:09 +0100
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
Subject: Re: [v13 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Maurizio Casciano <mauriziocasciano7@gmail.com>,
 linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org,
 Mark Brown <broonie@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Cezary Rojewski <cezary.rojewski@intel.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jaroslav Kysela
 <perex@perex.cz>, Kai Vehmanen <kai.vehmanen@linux.intel.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Oder Chiou <oder_chiou@realtek.com>,
 =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Takashi Iwai <tiwai@suse.com>, Yauhen Kharuzhy <jekhor@gmail.com>
References: <20261226001341.211005-8-mauriziocasciano7@gmail.com>
 <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
 <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:xGFX29VUHZJecDTcnFRCGJyGsA6ed0D46rcmWK7a7fc8UnGlXxM
 1QFN8mKN3lG08LZ2UCoaIzxYJkvV4PLLHQ5GWNS1JXp+nf0A4iOaqT8ZzQKe6vAkdKfxML9
 lnWzwYSbi+7kZJ0VAh+QL5dcy2NLiZKFRRwtH/y/nFYagJ03U3IvypaWUH7V7uT9fGZpWRD
 CNr7ggQvUSANheM12+Vnw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:212Zu3lGSgI=;fNH3g9eeYsaACF3PGUk8BF0KX3V
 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
 Kw0=

> Yes, a dedicated DAPM guard would let rt5677_set_dsp_vad() return
> directly if snd_soc_dapm_sync_unlocked() fails.
>=20
> snd_soc_card_dapm_mutex_lock() uses mutex_lock_nested() with
> SND_SOC_DAPM_CLASS_RUNTIME. I'll wrap snd_soc_dapm_mutex_lock()
> and snd_soc_dapm_mutex_unlock() in a local DEFINE_GUARD() to
> preserve that lockdep subclass, following the pattern used for
> snd_soc_card_mutex in sound/soc/soc-pcm.c.
Would there be a need to add further DEFINE_GUARD() calls for any more
lock guard variations (to involved header files)?

Regards,
Markus
