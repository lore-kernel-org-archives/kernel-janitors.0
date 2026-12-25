Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798231440;
	b=ALdDv89jQ5PaS5Ds7n7nA0GlXPWSY1H0I8n25VoYyBnPJjqysIPhm99B75pdkCEc/W+S
	 AARzLO+fnMk/6+gHQ2Vsskif8y7FgPvXXyYswbiHP5BRIczb2Im4yiIvNod076PS/dkM5
	 v5DH54G7Tipw63fn4ARCtkDF3wimU5qksz+ZOJTrkxZ8/fdrmA7h3pdFquPCMS3de5naX
	 T7ta6c+YFjh9vXjCwU8R8jEjVe4sUKNi5Abn8fcd8W2y+b9vgQvPNeOyH7qVgX85TNv0J
	 +kpsymIK4GCS5zC4Z5BhlCBquUkDUavGdUkj2BUu00ohLyC0vh2UhRGMpjAAZQ1oNdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
	b=h9ojK9bVz1sB8AQCNUPMBVJcGDd2Jb3F0dgEMMTFvRVFww9GKN3Vna+9zXHsAEoqgBa0
	 y5Urox/XMvaAwpH9R4knI8QoBJ8NEKflYXElWK0ghmJkR/RpRO3A/Tsb8d1c7Xp77kEMa
	 nk3/zFJKKB/ZKXwW8HblNXEkdQQtVk3nw9IFH7MFRYmHbteEuw3qoM8UNCAiBcv3bSpr/
	 +19aYWZ0DlaFXXk2S6wC7DjcFentvdezwj8iMUacQgLpZaKswk2LGsVElkOpRM4Yqpaxe
	 00/srfZ7XY4dvdAZY/ljPAy+yEfA5x2XvKktf4KJWtSdqDqMMVAxa576LhWE97kIASg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUEgVJCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B87606A329
	for <kernel-janitors@vger.kernel.org>; Fri, 25 Dec 2026 20:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B87606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUEgVJCa
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so1758481241.0
        for <kernel-janitors@vger.kernel.org>; Fri, 25 Dec 2026 12:43:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798231438; cv=none;
        d=google.com; s=arc-20260327;
        b=BotmLUeCpm9ke+30MfuSd4bvIQQ1sFbUD2/JfyR4gwyNoA9ZP3TYPO8dIwntUC6a4d
         01H9i9UZWtpA8xbwofgaM7jOYUImsTOmWw7QzIMtK9CNIBeUiWnhNwx9UUt2Z1a2yOpe
         T8Z4SZ7HK5HWdRg9yvK6Zf+44zJEHTJ+dK7nUzq7n6qJX7W2vd83jnfiv6kUcMbOoMqt
         w3SA6PtBybHLLrp1Qf6UMHPO8lW4dY7nD1chFNQO1WFsMg1od4s1U0Zw2ZZQ85KLCDA2
         Roim+rbnAOwX+jq4SYM82UqTTUPksss2dsYN7HMdgw0a6SL01LS9jgVBGMQ/1alk2uKz
         vnAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        fh=+TkTIvVls7ifxxTe3Vo8KTdb/YFXn1yhjltPXhkVO3M=;
        b=ouzL/g0DQWQ116RcVR/wIcqFI7HO3jjbJU7cjhsXAlrg2nyPtnNdRNUk4ZKx4WcrFw
         4thfB8TGVNlEmypiRSgheNFhPJ1WOlE1ADioT5qyGV0GLUqJ8aErIEqAfJULjWBKwd60
         Xd7YVuR9/JVtt2Phh4OE/trdS8HfEYxbixjbfvBAS34IW3+HG0HeklGKrO1GX6WcneR1
         OL9hogAPuCwG4BcaBLSHCLXZkjQsYkTS7c3vpoFTUCfdLHHcIZFIIXCoTeXsDh47e02C
         zJlL/gJyhcUS9Hif1oEITvpHZaCuwLO9f/nIEG4gLk2yKmfEzTClpmwJ/AuFgEGB4zam
         6rbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231438; x=1798836238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        b=jUEgVJCaFFCMMz3jBVQe4izckjM+xF4kH63+XjB04fwvxKlBIyTZbRpoE7boRB6IsG
         u68q7rH8YIa1S1tA0ucG37RGyMVE6qFhbDrRKEbLzx+L6agTHE0iPxrjSt0wJPD32ec7
         uvYaIDNsCa7GzfR5XlsUHFiZf+1xOVhMH6zj+hfRwlHu7qjsWyfGWkqs6YAd4gzvZnDO
         DSUgT1IMD/oPrXUdHOrSs5NsfvQwMBs6fWbJ3w4cq8oL1gMox661xu/2ZtkvoGzbH4X1
         t3fx4kR+Wvr8pyEZ86uj5IRkHRa465T7NJ4aai6W/4zTNXFxSawLuVuyEarU5kIoQJi2
         1kNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231438; x=1798836238;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+0BFSZOsfWokjL+/UkG9Z6Zd8KFi7CHeX9wOtqWgCs=;
        b=NmgVfUUTt+/V+ls917f53VnEK6NtzZn2LTPJg4WY+7m/4kHdQonhLqxMGRq0AWOApQ
         vGLNKLUboytOTMSN/ShNObK7jpw8TuPMU+r1jGjdMVQpTvwSQP8YyU0STPPM7vSzl4di
         dHQBzULkHwyRliitq/CqdHKPIPdiqW/RKuGBMIr/mTx+3J9ID/yKCx0E469S5AKETAvz
         D6yQQ316AsTaTs4TGMSYEOq9UMzWuYcsSadWZpVxxnP0Co9ja47/6MZTCTAsvTUoT6lA
         ku1bYoFrznYHEQ3KFr7UBqzUviDyP+T3iWHDGIDToS1tfjupWbg92wPX2VgLXtLyPjAL
         rtBg==
X-Forwarded-Encrypted: i=1; AL+hErFqFO6ULCRPgAsNPgLs/Bbt8e8oa4JafOqzuxiCvz2td5Pw+RYll8tH3Wf7GGRGe50A8R8WDJ6INcUTtcC5fQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7t3Yx6LkMt+MJYtFyhh9ZHH16fSPrJwDnluxpsF/dnRbK1+Y/
	JWc6V5ww4HAHwk9NW6qeAKDBqa73ceV65Kp819Qt9HRKsSKrgtBzIYRNb0fMN+SWLXYLCcmlEK9
	xqTEgsGA4+0jSR6SDZnblmDTHUxYOv9Q=
X-Gm-Gg: AZFdTZdYyxtvb8Qts8kdgmivAtemQv4UBqSD5RCOJ1XiXqbvLW6Od5pbd2cbw97jmJM
	u1GAF10/iZH+3rbv+g6H7X+hTNVA+R8xFQL+rMFjYcw7y2y7lTjsnIeQ0NtctuK4gNeLntQqykT
	eIBbVgtFJXJb4tZ9TW058g1swRAO+HOoIP/fIcfAyKHT1DexYx+aWO+16EdjOGFMKtBps4hTjre
	AVvnHICZVl9krs0Ak3eIOYp4KIwMIZ3Crx4dV1fF4zBGaEg+FGVtiXiBLjQ90Y54LU/J9nuiBhm
	T9RaeN4PYeifvIDNW8MQ6ZmaGfwGcreNmxXA86nr/2ZwklPFwhUiresoQmDsv1VEFk57qXtI+bg
	f/Y3qjwBf9OD0BiemLkQTyDVyBj3K3/dGqqg+cJjjr4YVcsiNFqHe9WvkAYlJc9UZ7KAalJgJOP
	jZJTvLx2WeCIAkYRhoT+xyvU3JI2XeE5kIA8fIQbBxbPAQjnitoitXU59B/Q==
X-Received: by 2002:a05:6102:5688:b0:7db:27ad:6ce4 with SMTP id
 ada2fe7eead31-7ddc00abe8bmr4587139137.34.1798231438341; Fri, 25 Dec 2026
 12:43:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 25 Dec 2026 15:43:57 -0500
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
In-Reply-To: <f4e32627-7390-4de1-8ed4-bd8995d3d60e@web.de>
References: <20261225024641.786815-8-mauriziocasciano7@gmail.com> <f4e32627-7390-4de1-8ed4-bd8995d3d60e@web.de>
Date: Fri, 25 Dec 2026 15:43:57 -0500
X-Gm-Features: Aa3M54q1d8HT-FtcHW2XzIAVxZR0dGMclB1gan9TFgphzSvEilZReG70I-KKGj0
Message-ID: <CAO7O_xg9Lv9DQ_4BiT_U02n5bSXChyP2=PcdiD0yRgts6GDHpA@mail.gmail.com>
Subject: Re: [PATCH v8 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	Mark Brown <broonie@kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	kernel-janitors@vger.kernel.org, Bard Liao <yung-chuan.liao@linux.intel.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, Cezary Rojewski <cezary.rojewski@intel.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
	Kai Vehmanen <kai.vehmanen@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Oder Chiou <oder_chiou@realtek.com>, 
	=?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Takashi Iwai <tiwai@suse.com>, 
	Yauhen Kharuzhy <jekhor@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

Nothing prevents using a guard for dsp_mode_lock here.

The optional DAPM sync needs to complete before acquiring
dsp_mode_lock, as the PREPARE callback also takes that lock.

Moving the register checks into a separate helper using
guard(mutex) would preserve the locking order and simplify
the error paths.

This observation still applies to v10. Thanks for pointing
it out.

With Best Regards,
Maurizio Casciano

On Fri, 25 Dec 2026 20:36:40 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +static int rt5677_finish_vref(struct rt5677_priv *rt5677)
> > +{
> =E2=80=A6
> > +	guard(mutex)(&rt5677->dsp_mode_lock);
> > +	if (READ_ONCE(rt5677->cache_restore_pending))
> > +		return -EBUSY;
> =E2=80=A6
> +	return ret;
> > +}
> =E2=80=A6
> > +int rt5677_check_headset_bias(struct snd_soc_component *component, boo=
l repair)
> > +{
> =E2=80=A6
> > +	mutex_lock(&rt5677->dsp_mode_lock);
> > +	if (rt5677->is_dsp_mode) {
> > +		ret =3D 1;
> > +		goto out;
> >  	}
> =E2=80=A6
> > +out:
> > +	mutex_unlock(&rt5677->dsp_mode_lock);
> > +	snd_soc_dapm_mutex_unlock(dapm);
> > +	return ret;
> > +}
> =E2=80=A6
>
> What did hinder the application of lock guards at any more source code pl=
aces?
>
> Regards,
> Markus
