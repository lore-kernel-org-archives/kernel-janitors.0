Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227419;
	b=BBDeTUY1Rnmz6S14iINAwMsp42XAvplohWr3XVPNI0GCQx6BzS/uvLcztZOJurbOZRR/
	 qCfo8g6hUDJ0YeBO8MQ4KlxytnFX/+7uc9tp+k76h+v7Kni4bN75y6mZjRUi8vJg2xLvA
	 JTJnu4ocvrDNjOVctMtYSqB0kCP3iUQRAMhCrhCbNP1bckT2EwkIyGfKtUXGV0msQqstI
	 f8iPNpPLZtydDq+Vz5FVQdtIfmS56cTOo03MX32ASQmk2FWRynrvPT/OiIN6mPGDbwy/i
	 agPpNcJlAK7VJ45Z+BT9Kwkig7cM9hsub4qtzAcsmpc/fPRKiC79JpTFas1HdKJArdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227419;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=S5rQWTyow7goHdkF/f5qEt7CUfDSwRlwLMgUvNdih/A=;
	b=gTN84tuBi/YqjFps+Pqw+UjHyHMR8QQ0sHbpo8mrrhiMlADP3c2DZJF/nv6mMpU+5wPE
	 ZYwQfwCeBYjKh4onXRnMbwANeRNuppwmzEDpacWG+iQX+jaZJs19b1r31P/slKzEEn2iV
	 q3BqqhjDEzHFXU/C4OMV1lpSbpO1yRGyJP4ljUtAcIs7c+PMwsZNTbQZePom4V9InTdv7
	 fUS5/OXsgA5AfvUPh7YDcEad9ojYvQwLeRopS5AEmLw/vd0NrCVXllbVLB6VheUuMWkfm
	 bSATOUdWJ0PByyxjmLZbJeYKj06Og13n2AzvcmP7p/QoPIWzta/WgRUb3SWZJyXJ8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=s5diUS0R;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54B0606A31A
	for <kernel-janitors@vger.kernel.org>; Fri, 25 Dec 2026 19:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=s5diUS0R
DKIM2-Signature:  i=1; m=1; t=1798227416;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:izre9yz0o9AmefshCCgJuIzkn+Je
   I4LwjLsnUm/pb+T7A8YUonrln9MOQQpQRs0+kBP9odsk2bisQG/e3bSU0TBTj0RhinvLgxXj9XT
   ohOm6DdlcQO2SSCO3aIq792CA8iQTZY73W65lhYE+DelGcuj8hqEj94OHck7ukDaayp8IV+Zr5y
   9/3JLxzx0/Ayw1oOeSM7RjgxuIycrvXvYcFsUiXl9UCPn4pAccziiwDrHlnVRBzmuL8yvWcFKeS
   fwE+Op7qxcJ8TOmFzOmccJhXEjDuJZoW/5ZfaUzFSCmrzDGpB9MaCvWJqZ9LoqxIvxxR6pPNZHA
   6yFsTlchFN4LNw==;
Message-Instance:  m=1;
 h=sha256:
   GwtqFROe+Pd0zWiZanFjaUZLp+0N8pig8AUqW3hwGGs=:
   7sJ/xAUMjeX1Y5raPTFBm5/E1pQe2l5QfdoCKZW+aMM=,
  sha512:
   pCIWTGA9CeNGTj+Ah6Gz22BWAiIb1Q+Apl0GO4vcfN4qUfZdylDHvfXg1/cIA3Y+amXdFkrxhnhFdc5ul/NPbw==:
   nv8FGhv/ftnwQS0cBvJwrPOY/qsDGbOagQNSiJYUFCW/ULWM6wMxa734/P9ahWN1LIM//oZ7HCPeJyh9rNoaNQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798227405; x=1798832205; i=markus.elfring@web.de;
	bh=S5rQWTyow7goHdkF/f5qEt7CUfDSwRlwLMgUvNdih/A=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=s5diUS0RgnHTJpXzlSQUcq4V/tFHpEKU1CSPIzOefSaYQ5u4SsOviQAWWyaHyLfI
	 j8Sq6HUzCSNey3ZACIxRcPb6QkDM7INGU3GnpO/CAKDTUuRE1kcnoRBFy/Vv6abo3
	 Y/ZheNAswoBEvGtRg40c0HKIWLm1lyIXRtqaOgVUheaH3Yfjvap0Q7dsJNkeXhDUX
	 uyxs6xPkVvjUx5A3ycR58cBq+2ahk9qfd4slk7bXM4MT5hdb9MF491y4qpfwtmbb6
	 PQqBLtJMaFA6xg/9RcS1jMBFapPzh5DmTsn2XDFC9r35xzyf1VxuqOj0E6n7ijtSv
	 Q3scXqXvH65RIcTczw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MCol0-1xYPfR06fQ-00A5hA; Fri, 25
 Dec 2026 20:36:45 +0100
Message-ID: <f4e32627-7390-4de1-8ed4-bd8995d3d60e@web.de>
Date: Fri, 25 Dec 2026 20:36:40 +0100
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
References: <20261225024641.786815-8-mauriziocasciano7@gmail.com>
Subject: Re: [PATCH v8 07/10] ASoC: rt5677: Provide a bias path for headset
 buttons
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261225024641.786815-8-mauriziocasciano7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:JkVZjyHP4U0Yo3FZlxS0hoIRcpEnv/9bFoULzXujGb9DE+X65om
 A0mhaLescXKLNd/i3kS26x8gJVYCbFuvKQlPQoC8NdGtmd+zj3hWJek1xeJKRY0ODX814N8
 qIr/bG6jQk4BG+ZYAwuMlsx2NO1Rpt7GER1YdHobI1IYWv0gXwdYH9WlXu0uXC8D0Orhx7z
 7sul29n1xpBWonKp+8SsQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:6U718bSgZrM=;mqyqnevwwFRFNlqpf1inkMlpzCR
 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
 tLgqzphYVSB4=

=E2=80=A6
> +++ b/sound/soc/codecs/rt5677.c
=E2=80=A6
> +static int rt5677_finish_vref(struct rt5677_priv *rt5677)
> +{
=E2=80=A6
> +	guard(mutex)(&rt5677->dsp_mode_lock);
> +	if (READ_ONCE(rt5677->cache_restore_pending))
> +		return -EBUSY;
=E2=80=A6
+	return ret;
> +}
=E2=80=A6
> +int rt5677_check_headset_bias(struct snd_soc_component *component, bool=
 repair)
> +{
=E2=80=A6
> +	mutex_lock(&rt5677->dsp_mode_lock);
> +	if (rt5677->is_dsp_mode) {
> +		ret =3D 1;
> +		goto out;
>  	}
=E2=80=A6
> +out:
> +	mutex_unlock(&rt5677->dsp_mode_lock);
> +	snd_soc_dapm_mutex_unlock(dapm);
> +	return ret;
> +}
=E2=80=A6

What did hinder the application of lock guards at any more source code pla=
ces?

Regards,
Markus
