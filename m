Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281029;
	b=5dQJF4X08UNXj+z3wbS4iA3b4+bmLrBuZyhiGIC7PFoVFFI+urm3fpGRPlL8hHZAAb0k
	 Q6C+Jmxw5wWbfotoUE1Cx3HESI7b1geir0bQclTzZGxzKcFCZd82E100C2blkegzJ1vfN
	 ROBcafIdLk94aRvHWB2abEdiTXGLu63pPyGu/STTHjKORdfXeExk1QRHvtGfO157RguaC
	 QIpXJivdEuivPeN7oaVW1EGprVnWQ/l9uH7kJpb1+QjjHjlKAGo2lQTZbV3w/deRv4Kcv
	 9GR1tfL4yUydcFZfihPZfG+JzAmJwAdJKUg2vbS0Frwj7awrRTmPuzay5/AVaJfwppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281029;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=tvqw6afXbNRTpWTVnaUwC7ALrSKRUo3YQdKpN/HHhNI=;
	b=bIiVryUpNG5XiTvecsLue93F6bgRbZh5//R0GhbQPibTPduxltke2cmGn90n7Sfm52r3
	 yZFAqmoPQWuPoSyFBQxkt7m0OoV+31lfZxzLM0fX/q57+5ODh3iV6osYDvVp22kZmczO0
	 lHysCwAZGkBBnMB0vmY6qBd2TidzgjXlJgnPnB1xlevM/rk1UnO90yP/sFa/GCVPhg59N
	 hJidBUjn8FTvXv+lPIPp0IyGQgH4QHMTWaP25JO7h/UlMvcoJTs3vj5NTra85SvzDTWve
	 thDpRCFa7Us4cphsBrcn2WJjuwE84spY9y3O4nPJfgG5eivJG3aZTsPNLr/KZuyjXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=gP58pQkF;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9086E606A31A
	for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 10:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9086E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=gP58pQkF
DKIM2-Signature:  i=1; m=1; t=1798281019;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:WctJVMrAd3xrC4RiwdtDbmCDU6qT
   m1q7DZJU/r7WO+9wmz0DkWV47khYQuaMzV2DUth/iIt3VSdk8g+fIoYl2Q1Mb+J5nhvuHB2t6ix
   Sx2ks2qKnu8zQmzPO1NEIE78PVOMENscC92Xh1HdCo44TeRord+F6iVYCgojVMS43heR08I7Zmi
   xLpHroznsD+yzgMTIrUrJ1pJhTUXGb4lzYE5puCuIbguuB59gRWjL/GqhReEkY7zGC/2TxgtURZ
   kAvgImBwsN70fOZ6T79mCwMe8UiJM65fUuzHRGHWxh/IZIuYXMoa4RVyR0NqBDmFsJdUH0OQGcU
   Px1lltDRuzzu0g==;
Message-Instance:  m=1;
 h=sha256:
   KUMTyrMV8PNNaiz6IjCzhk+YviBmzUmLNpz6NUP9ZB4=:
   JEttPf6sTNe2UdpQpR5AE1MUUn369BcsK+9mCYz8OUo=,
  sha512:
   Kvy9b3FggqCZVgEh87Q540N7siiKTCAx8GbX5DBZv7e2YwUOSkSkfEdfvxLo0MBvOC2JKYrxqElsZC12Y9I6IQ==:
   ybl1cN0+Zvx4eGYL3i/islC6Z/JDXNX8RLRgTj0p0GbMo5PWPswSYPiX+4R+OuDOLqyhITB/dBNKZC36o7GogA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798281019; x=1798885819; i=markus.elfring@web.de;
	bh=tvqw6afXbNRTpWTVnaUwC7ALrSKRUo3YQdKpN/HHhNI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=gP58pQkFTeNmAbaLVdhvWxH/e6RwCCTdqHHzDpYWK7/nkV/+TiyXZ5sqspvmT9zM
	 HdaOfBUP+1H1y2UoEk0JIrSvqswQ6/UecYsMvVZxeWWa5ccYBOeu4c1wjqPITRJ1O
	 aMPwwMfQe+0VJNIB377IUam2qCYhQevOrOuhEWHUA9MVSimh8xJvUq/RwBUPdyK5z
	 y2IHMec7VrHOWxQ0wzT7QE6v0fh112mHoxxmdrfWJ+K/f2G43voJhp/Bff1zm6sen
	 pVvWBaq6djksVV4LA6+XwI3v85DjKX2qgG+EuiR9djpvZ5OYZinAbx3/HyMWWcYBo
	 ZIF5d5x4QK7h6I/gGA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M2ggX-1xdHN62X6d-003Bve; Sat, 26
 Dec 2026 11:30:19 +0100
Message-ID: <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
Date: Sat, 26 Dec 2026 11:30:16 +0100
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
Subject: Re: [PATCH v13 07/10] ASoC: rt5677: Provide a bias path for headset
 buttons
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261226001341.211005-8-mauriziocasciano7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:EMajUEUO/YMo45Jl6mVyiBOyLNyKRtWmClMja7lrmdGfYAaNTFm
 ZomnQr2+MACZAlIywcRB9dxPy6if+EIxvE8+KDvZwUe54dKo3UjLX+LyMMupRV26EcaitdI
 8LYMlj99IRyGIWqBN5HipR1MNDabJiUEPovh4mbFk0ktE5yeluIXy5c+cVSItS9LiZNltJf
 lnCDf1ALBmNhPgHb90bCA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bV80DJGiKkA=;HSuwN09jD3xyb2CZytQ48z49oBc
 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
 UuTwZX9Fi3ln/NFNmZKD5poc

=E2=80=A6
> +++ b/sound/soc/codecs/rt5677.c
=E2=80=A6
> +static int rt5677_set_dsp_vad(struct snd_soc_component *component, bool=
 on)
>  {
=E2=80=A6
> +	/* Complete outstanding DAPM changes before requesting VAD. */
> +	snd_soc_dapm_mutex_lock(dapm);
> +	if (on) {
=E2=80=A6
> +	}
> +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> +		rt5677->dsp_vad_en_request =3D on;
> +		rt5677->dsp_vad_en =3D on;
> +		mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
> +	}
> +	snd_soc_dapm_mutex_unlock(dapm);
> +	return 0;
> +}
=E2=80=A6

Can another lock guard become relevant for such a function (or macro) call=
 pair?
https://elixir.bootlin.com/linux/v7.4/source/include/sound/soc.h#L1476-L14=
81

Regards,
Markus
