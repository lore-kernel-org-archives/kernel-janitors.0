Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798307498;
	b=y33jPjghDyI3jhBrvgsEdw+nnIqEa4zj0ZajkjgrzDLwFLa5UYkPHgFBPSMVFWAK61Qf
	 l3VJQNmXdAeaviEAY93g95FO6YtX/d8kFNJFrq4vtoN1j+bP/RPrTWD/T0k8EGXPvsMYG
	 b+VHxPBGKNi9ptyRuYO54aVAmYDOqQ5XChjv7EeyYROK/6lOunzktBlTliAc5mG9pZiaJ
	 FN2OspXMrr6Dagg7ijU72z+kMXf45aM76ma9+p+iaPLxQhlRFO2+5gowHHsygwNaw3A50
	 QgtopF0JW75D9Dce3BqCtdP+pvzkMExMfdJJZjrpnOqYDix/YlOwDKxDsP7JYZdUHLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
	b=X6Ay6cQz7jo4t0mNzRqo6jik0OoEGynENR1j1TiSEKoG6jM0miOL2zGtxvpjveeaFQ37
	 TJaOf/5JyGuejftRAKqChPeGv0M8JyjVuP/TIU7SqrxRBrVdsDCPBEB2XPsS4ckA1P3dS
	 wWRZZN6d282iT9A91Ms3hZlIrv2XByc8aM70xtVprYGEYyDAokoAaoX71AyWlISwm4iKl
	 16Z5hQE2W8CdmISI8bkNC6zvt6fqv1Ru/ncckoZCL83qad9bEjC5KdcO4Y7QN4qq3F2ca
	 6v3k6uHF+XoqgI3zGz0AbdcQ6d4bKIOiHkl4htszcv+BYewyZ8KLl91mKD+T+SzLGGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEBNlSUm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C2E606A321
	for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 17:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C2E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEBNlSUm
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so1207777e0c.0
        for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 09:51:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798307497; cv=none;
        d=google.com; s=arc-20260327;
        b=Zw2ZV796RTpmButkdoc5By14EEIM+XLimGS/SPEhRE+tOy2hdnIqe+l0bBbpUkKaAw
         p5F/f//iXix3LC0dSRm3I/CZYuvj3972NrcXjGrvcePo2W9DWkz7R1d6yI2LhwQ/+05h
         Rdc5J9enfhb/+AhMNK3w6fS6irKW8lu/NTgzhxz41EV8g/hj3cgJmbIkmdskMr0ICfr9
         v47cicSxXYTrkbxkaeUxCKVQ2lfcfoROYbozS+QXhmFHRZPj4AyYBJjhUnEdcR7U/sWC
         VTVg1g4JwL/yFSy4SUWA7WS6MLmbWtW/nEwHXVsebVTOtEUZZJtIVD3LAVWVetD0sHeM
         CNig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        fh=hOFiUSO2NuV6ICJzRj6vUFqGUVCG61S7b7WhIoA2pCA=;
        b=NcXN079sj9adK0XpAmRqlozse6d2D7ObfNBxhzw1oNNv3efBz+BurT/9gyHDmcvtuV
         HvUAM+i42EDn0bvT3g9odGKgkvFo0icdDgQhd0fh8iAEKfucLMaPfjzosMTARFd6UR+9
         K6S/0VQYROtDf+X0nvT3ufiPfSGbH5olNpHWkdh/1TM7sDqqtjaW9IGGqh1+zAIC9ia2
         hLxs5Ivv6HJ0/GlBwrM7AQS3U0hRVWtRnRUdXxKRM2cOBKWHSKWlA0NAUhBhLtb3MZAl
         QdgCFnsx03kG/UlQP1zxmZSgQO1MqVP7N8AaFUey3+zzd/UFOgvkjVAhJtHPS70d+zd1
         zLXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307497; x=1798912297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        b=lEBNlSUmEBTWHKe4mgPpTpb2H6Q0X+7tYpy4pqYPrigfE2gYvQ7iv7b8vF8afUGIgQ
         D/xnJkU287crkTE8SmkPa/1F/aNDpiRa9YmY2v5RrXkVFu3baVqeUBlNeixGzVngk+2M
         Tfqpg/SMtfRuDpiVswG2idKDEmRXg+q4zlNumCwF0cQSvEqCTm23AaSftW4CeFNhGZ4J
         drWFWwuMHDdPTX+FyOnxlH45nHuQsBrfuQD3ahNd4DkZVpfQtKR7IrCjGIJVLRVwHGwe
         NCekimW99P0yyOzeh5L8labWmBJVcIA7Soq3k8Zr7F1KFOT1EvOWopPnPu94hbuTzlxH
         +lGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307497; x=1798912297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAAw1PdUtox01b5BDqQ430wJhdiPWosFnDmgsIF+CrA=;
        b=MuKDfpHXjlN8GR8OLoqe4q3PMn95C27Azjf7Za5ouiu2HBRsvXh3R8c4SzjUsCMt/+
         XyjQJ+Qj74IKzDQHOBJvK1q6RZ+/7j29mZXrbS0W4By9iWvUMuW71K2jJfpfvLwsXTtj
         onZdo3+Cqp7unIMLnQCLo1eOxqmiFR8kjyKnxL6D4oQlxDqtXjz5nAkqDHHcH5vvP3tP
         Z8cE65ubYDL4KsHZ6x/SQ8Jd0K13NwclDKO//nlrHIscVrrjM2npqcp7AULEuUzUIvHn
         3GRdToRDBuYd8XUrjBxLK6t3wYxe+u4lDAsn3EPWdLJvToszXpg4e/cU2vVLrKNYIMK5
         TT5Q==
X-Forwarded-Encrypted: i=1; AL+hErHGi6nutRhXr3n1wPHzbaBKIRN6/VFINobaxAOI0q0NdjG7eXhGx7iqIKqFedPQE0VzRAxPBFzT5P0/Q2OAgTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4h2eAIz58kUZSec3CDc55g/oRKenxk0vQYgi9trut19PeXy8M
	dGh1648Utb4IZmcFudpcmIJyiCLau8LXgmJP/n5+uU3S0D64XMXkOyCCe30z34dwaRH526JcWCZ
	rwl2iZZuRc3ajJRI/hSzMvgloVVdzxu0=
X-Gm-Gg: AZFdTZdSJQ5yYxoaDNllKbo+7TaZGD6ELkNcRYqOZkydPwK4By6VgsUalR+QNnMCT6J
	BtLaDrPZhXRgBx4lZiN9br7zLmdrz6htvN3EX3U19xnWTP0aQ4Xu2v3rQDuGkFGR8JCxGmAcgK9
	0uWBrT1JeGe/MXWENdmBasBOSSBnMElZdMobUh51n12To7pXCFNnOq5+BxwddasNyxn2hRRQpcO
	wySo7VfUuEYk7avoXeqkcpzuBt/waayR3WnJYSvz8GRAC82jc64XZZrgM3BpKBEsjKLiy+e570F
	wI0S7RBTX+RtA7UvL7thmRXgmma8clGV4O5/BPYT9VT0mXzvfawxc1SQdGYcGmD+LcUhtYFuicX
	h3gyi5gymdZy/AAvD0ne3edklc9CKn37rRjb/yz2lwN9UON7fz1i9o+L+iZ33RILpUR3qs7Q34n
	Kh5nYFhH8UHRwUQMJBjAMhg8R06DqaERCH1vlG
X-Received: by 2002:a05:6122:e225:b0:5f0:42e1:d0b3 with SMTP id
 71dfb90a1353d-5f1f4b88ad3mr4057414e0c.11.1798307496571; Sat, 26 Dec 2026
 09:51:36 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 17:51:36 +0000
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
In-Reply-To: <1664d06f-f20b-4c36-a05c-cb4162163be7@web.de>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
 <20261226120410.773986-8-mauriziocasciano7@gmail.com> <1664d06f-f20b-4c36-a05c-cb4162163be7@web.de>
Date: Sat, 26 Dec 2026 17:51:36 +0000
X-Gm-Features: Aa3M54ol-cRQuH3sNnTNwJk0e_htsUYhao4sBr4mPKfF8v8jckpCuoFZ_h3TSaU
Message-ID: <CAO7O_xi+73T=1uVwhvQrt7TARAqL10sfFWXdBx11cmE0aU0dbw@mail.gmail.com>
Subject: Re: [PATCH v14 07/11] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus Elfring <Markus.Elfring@web.de>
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

Yes, I think a shared DAPM guard would be useful beyond RT5677.
For example, adau17x1_setup_firmware() takes the DAPM mutex and
uses a common unlock label for several error paths. A scoped guard
would let those paths return directly.

Both RT5677 users pass a struct snd_soc_dapm_context * and use the
runtime locking subclass. A shared guard for that case could wrap
snd_soc_dapm_mutex_lock() and snd_soc_dapm_mutex_unlock() to
preserve the existing lockdep annotation. It would not cover callers
that need the root subclass.

I'd keep the guard local in this series and propose the shared
helper separately with a second codec user, so the common API and
its callers can be reviewed together. Would that approach make
sense to you?

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 18:20:12 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> =E2=80=A6
> > +++ b/sound/soc/codecs/rt5677.c
> =E2=80=A6
> > +DEFINE_GUARD(rt5677_dapm_mutex, struct snd_soc_dapm_context *,
> > +	     snd_soc_dapm_mutex_lock(_T), snd_soc_dapm_mutex_unlock(_T))
>
> =E2=80=A6
>
> Can a similar macro call become helpful for further software components?
> https://elixir.bootlin.com/linux/v7.4/A/ident/snd_soc_dapm_mutex_lock
>
> Regards,
> Markus
