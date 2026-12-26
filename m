Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.217.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798281817;
	b=jTGvnUfVJ4VKjtJIqnRmGUpje27UGtuLpTszaFEy2C3yj1DIh61qePqQenMckHKNVpEJ
	 diR3kRGFoLH3c7fT9M7xETl7Xh/TtzXIYrpqVGRW5roWebBKxxhj8gXYjGuUBNQHxgsfC
	 V3bjRxeLMSxiKBOYeA8kUZ17VBwiWMitBRI19zqXGuAtgoAbhRTuz+1gRxSBkr72+rbmP
	 1/DbwZyn7Zq4sLcvdwlp475GfYjyF1B9XC94QxI+WxyyYNTNBFui7Qu+8aOcax0+ona8p
	 8BZxRapSnGR49m04Dz/RStFC59aIgQvWVlwqgCaRS0bWk05NSuZNSOXIoTcEMntVp6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
	b=2gddjaUsa6opbR7FbXHauEas33eBRDhrxa91lktI1JGN39Q528iHkZ0BHa92uQasvIqP
	 7isMqIy4Ats5ssSvSvt/92mdxPUzRtom+3tbXkSIxV/h3l5RzFQMgoVVtI7NFua4ys8QS
	 0/mbxCjoh1xqUfQDwaVtDlaan1jWjBjOH1e/02L8sfttXVjLOzwe4CMsfu5i4J4VrR4lm
	 hssciltHWNaqa4LLxVUGEEV4O8epKTCeUvmtXaEWiX24bwMHYHF43tm50SyQBqckl1Pry
	 k+RyqBPOxmW9CLG9BBSAod2OCNNkncVqLYDvvMRUzvAWkP2wI9kCx45s9sLRzJkGYew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU0CWQ0+;
	arc=fail smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0B2606A31F
	for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 10:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A0B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qU0CWQ0+
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7ddc89edaebso913159137.2
        for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 02:43:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798281816; cv=none;
        d=google.com; s=arc-20260327;
        b=LDYFana+Pqu5e+HeTXBWXwfJOQ07IAmwMB93A+n2MmTg4rt+QtMIiB8AVxJNM5UwqM
         Tyqlc3GzmtsqPTIguTnL27GF+uYmi16BMWd5pF8Ix2GuvimARaavWTpB7ih6ZtHoqzmU
         IEx2FlvB4E/PRjE49z14UpuqB4vF84VmsAYEqpKZeZH4WM/HL74SFBy38GxbUcfDITQU
         BtUR8S8BoqWb46jFqtFIGx2AFjBI0eWU008WpKdw75INbPXZOYQLEVGjK49T1JDsn5x2
         ykUp30+uQ1lxTWkEhUMYjH/DJUq344I8bGwh4KByFmvKDBttSI1Or2CPNaMHyf330e0R
         rhKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        fh=ghBS71e+CxjGrr+zxgoi1AgiMvUhu13EEDPeR6bfkbQ=;
        b=ORe74f79fnayS91+aVBorDqIJS0d4h2C0DVNP9tah0sazIhEQAjMgPzRlazxHQtr4X
         NqL+JyCgyBHYYohA4IxNt/IezHrnL/AFlJJG0cslffPR9jPybF/Ku8i2rOj7NDEy2X78
         8ju/Vm9pj2tzY5ZCqYZ4oYSCatHYheUozd9xBE3oZv3oEcbGxWqQCBgshK8D7siBAByd
         jBiYXiuhcrYDzrwfelvy7m9OI9dtiB/1e2yRGEi9lv+wIFI6crsOoNJZqHNIRU/UPJx8
         URCb5BmZBEitbPwYVcYMsrvT1TNQo/B7rurQicaqC7kL3hlDu5yzuOt/t0C4iigOkDHZ
         MoCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281816; x=1798886616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        b=qU0CWQ0+M2R1htb1cMnzU2TF+4Ma6YD5pJCS6E8yrTsnJoO4VkDpNk+e4a9EBOL4eh
         VSQ195fmDuB9u7KVhMZz7WZ4YQwktiivp8FDM9P+H0DJ8C4t7e24W44kyaNDziSgO5xw
         voKm6N+3hgp38Rfd56hsLCXTitYlLzBN/rHe9dvkYq0AxGxN8PoLaPtQ61cTjLx9+su+
         X5ijMntKqgoPPNPSFd+vb3ixbDxUSRr3k63oiikcbAoJawdCLs2hL7nYTMh1tebRLmo0
         gPIF33zz4k9w2EYh6AkOeyN8qTVWy+OFzuuuIqlRhqYV8ZIQx00DgC1QXjXAGMMrHpVT
         ZyrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281816; x=1798886616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJ43RB6w3O5umiZd6eByf9kOptVcLPxyT1dggzHwbHQ=;
        b=nAyMkbiTszlvUdf/HSogTERIV1EuI7QEkDNePEP2fUmX4uixuYaGjFuG5GA1waw+i1
         bEy4SPVqlFM0ZILf/Ur10/Iqgm1Sd5mBshZULxGuTstHczOpO2yTAYHsNOyw//qrm8iX
         r+Ug8G5YSNV4y1K62m/YnX8JT/DGJL0vkLimFS5H6qGrWkfMiZLnhmGEnRkOHzJ9auxl
         jj4lPlS/MMKnWnThKI9+8+gqiyVNe+N68eInMszDT9EurSGsMJmejabZhR+RN+AJjV3P
         cDckalySeiH35YCw7vM5jmRGtvFrGtBxgc5sJdEu0ApG7iQkjUTY9gHp+7cP38ZtexNY
         Qkgw==
X-Forwarded-Encrypted: i=1; AL+hErGLd3M32eO0Dixho29Q7ey+bL/Z86j0N5JxX1CzRXan1hChsjclM1TrlywXM7JPQ9SX7AjnavaX31VIEIUq8sM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT0yzeeLgHSZqz7/skG5uCR4FcETgoTC1ZpL6khUIFZFZrMGBx
	6/lhOJHx5WbsOZdnI1BiXjqejD5SLEXk+gZWktoUMLDtJWlhUS7m37mWrqLZ4PSi1ZtvxssMfBJ
	WCK4UFHGo7uA/LcAhjpnxnb4l1v2WfFk=
X-Gm-Gg: AZFdTZeIipuRjy9Gq1hfKtJtTOz917QLYl7Jt0XYqrBtLW3UBSv0Q8PZluCzaqgkOob
	N+LyMMuSv58eg7FGZwgJtVMy2N66m6CvajpThOyUDkoTc8aYboq+H+eYbRT8j3S2iMqcuVwcLKA
	2tz77vkKecO0rAUwxht2PReeQWUOAV6STF+rum+BmVwg9FXVjcWpHJJ5A5amfFl81CuOkyw5OnC
	rKmR6l0N+eQcEtKylvtvXVHXr7PSM3UpLUva3iStylWs95YAYafWDOjvEEpQ3+Jggj4/+/afqoe
	HyKy8DY2dOcM98aEcgZ2jDnzhdIC/nXbytcmiLXLEORI28TnyZ2Kh4EU4zJt35AQoWcbgSIK8LP
	Yj6cgRcUfew/QbqjCnOJ9U/2jdK2uefXzKf1wn0+lwHfNxPkWk5w5q0LFE7b2xHBTGvHftV2haP
	OlJvGBL43aSbUDav0KFX9agAJB3TsWAvcsNHqd
X-Received: by 2002:a05:6102:b10:b0:7a1:f980:e934 with SMTP id
 ada2fe7eead31-7ddc000cf69mr4031611137.16.1798281815903; Sat, 26 Dec 2026
 02:43:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 10:43:35 +0000
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
References: <20261226001341.211005-8-mauriziocasciano7@gmail.com> <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de>
Date: Sat, 26 Dec 2026 10:43:35 +0000
X-Gm-Features: Aa3M54raqdillVV3euSYp9SxNebOd_QPVaUKCc-NEb9u74M4FDqSISilwklszKM
Message-ID: <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
Subject: Re: [PATCH v13 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus.Elfring@web.de
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	broonie@kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, yung-chuan.liao@linux.intel.com, 
	brgl@kernel.org, cezary.rojewski@intel.com, dmitry.torokhov@gmail.com, 
	perex@perex.cz, kai.vehmanen@linux.intel.com, lgirdwood@gmail.com, 
	linusw@kernel.org, oder_chiou@realtek.com, peter.ujfalusi@linux.intel.com, 
	pierre-louis.bossart@linux.dev, tiwai@suse.com, jekhor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

Yes, a dedicated DAPM guard would let rt5677_set_dsp_vad() return
directly if snd_soc_dapm_sync_unlocked() fails.

snd_soc_card_dapm_mutex_lock() uses mutex_lock_nested() with
SND_SOC_DAPM_CLASS_RUNTIME. I'll wrap snd_soc_dapm_mutex_lock()
and snd_soc_dapm_mutex_unlock() in a local DEFINE_GUARD() to
preserve that lockdep subclass, following the pattern used for
snd_soc_card_mutex in sound/soc/soc-pcm.c.

I'll keep dsp_mode_lock inside the DAPM guard and acquire it only
after the sync, since the PREPARE callback also takes that lock.

Thanks for the suggestion.

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 11:30:16 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +static int rt5677_set_dsp_vad(struct snd_soc_component *component, boo=
l on)
> >  {
> =E2=80=A6
> > +	/* Complete outstanding DAPM changes before requesting VAD. */
> > +	snd_soc_dapm_mutex_lock(dapm);
> > +	if (on) {
> =E2=80=A6
> > +	}
> > +	scoped_guard(mutex, &rt5677->dsp_mode_lock) {
> > +		rt5677->dsp_vad_en_request =3D on;
> > +		rt5677->dsp_vad_en =3D on;
> > +		mod_delayed_work(system_percpu_wq, &rt5677->dsp_work, 0);
> > +	}
> > +	snd_soc_dapm_mutex_unlock(dapm);
> > +	return 0;
> > +}
> =E2=80=A6
>
> Can another lock guard become relevant for such a function (or macro) cal=
l pair?
> https://elixir.bootlin.com/linux/v7.4/source/include/sound/soc.h#L1476-L1=
481
>
> Regards,
> Markus
