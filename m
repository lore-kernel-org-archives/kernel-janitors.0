Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117695;
	b=Hv08jRfo39ZHzFPjCI1CAOodGtNL06K+36NiVn3790rmleuNw+pVPFTwmZFv6MhwUb8S
	 +3eQw5mc4BOGXvRitiGnhriH1ocGCgnjvKhvPyBV1RmiffzEW9CCfPmuDxWricEDCjEnO
	 zymMxtWFMs7T+Q13tD10M0dgD7RQprLuTANaHu683tZVumNZYsSH1deD/ErVPcSoA14+K
	 0+iAkYRi7NRqL9PKlO+XpfCbQSmFbXA3fT0vsxPtb2PPRLybedyIRKDLDp2Y5V0vaBipX
	 MQJO9dF9tsTkHAmXNsodjM+lqEfCY1vnagWzO/Nf9aSBvmYTurtpAsCQOf+D1+dKAZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117695;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=nYf/+FNBBf6E80sFDVKxO5Y22ZEkXpQ7KLlhTuK56Gw=;
	b=M2AS/Z/V9nCsQRj0O96Hha1nEjP2GoePEY4x7bXPzLKr2P/uBWLsqEFap9ONSsd7Dh8Y
	 FubfgNGYfFUFhmHsus5HHIDdg23cPxKxqmN5Sf+vKIWB0d0bkkuWSGuQb9X8Ao9ruhd4z
	 fmrRzxBiTFT1juFPpHYD0nUm0jl8oJa/axhs9x4rwAKsjSLNiSxQ7XNTgqbwno3ParFgQ
	 LjLU6e7GrSI5UEnPXSq3NOzllbJBupi1FOa4TwIZy8WlgVXUtYkGZrUxdY2O4IVKsC4Wv
	 dedBTWyRVqZiHYCsce0v7ck5DYd0l0GSm8KAkFKOgqq1zu1SRyahGvtRgi2qKRC+ncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=DwBmJbn8;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A224606A31A
	for <kernel-janitors@vger.kernel.org>; Thu, 24 Dec 2026 13:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A224606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=DwBmJbn8
DKIM2-Signature:  i=1; m=1; t=1798117692;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:GjxkRtkvWU7tpvHX7mH5j/a7S5jl
   NpXluyb2l5zAeEnIyKqWv1O8yPZkHRNG2v683iDFfrpJNLDAkv0IJx2RZm9UEdRxwC3ckuhfvhX
   OyUSShRSUcmZ+wc5VHgsFF558O7T/VqSsZ4Gk29AgVvKv2eNWLqhzK56Mc4RlYRhtAsYY9JV21d
   pmcWyNAP4DLVXJk8ofl8bIlUK4lExeCjJs1rQ+o57PiAJXk0zBthnt2quB9zDkdYOdc/R/wEXCA
   Vkvju4Q8uIeICpJwgIRwfuff28bKg2kgq4XynDxbyOrjW0nqcJU47ZPjx6Am8RAOMP6GOJnlP3P
   BniFvOKC9OhdLg==;
Message-Instance:  m=1;
 h=sha256:
   0xKpoT6LnoHo1H6lFATCoDdIZ2lAJCapFLwgkNHTkzE=:
   oWf8k5NeXjmyipfEDsgd7Enkj6aozGWxd2fmo1NGVII=,
  sha512:
   6+/KVfGf5dvj8tXwLUv8EQBVeb+wM9b+PX+x6TBillgW5FPcARTCfWW41DTq9bXRchG4EO3+fdecJAut67QsaA==:
   sg6IcugIdRHS5iOFPHw2qRhxbMOQFRfy6hyeLnhuWgT16kLzTBrkz+CY3txKwV4D1WsxZgQ9YRIJUfIALq0Biw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798117668; x=1798722468; i=markus.elfring@web.de;
	bh=nYf/+FNBBf6E80sFDVKxO5Y22ZEkXpQ7KLlhTuK56Gw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=DwBmJbn8v4g3w/JQjC5J6DCe5S7qgtSOKm4grvyCVTui176EriBULNs4j0fsLCa3
	 Q9oPnaZVI/gTu/NR1siwt+rbCdiAvNmKJibwiAqMmDIsQ9Or2EsM4gxsyOrYYbal4
	 3RbusOSaiERPvz5H8y+MzQNJDJKhRvZJk06b9sMSEbyKf7mCbTlEpegGstLROonlJ
	 broU2zl+r0Vjm0b0cwoPu/f2OMibAwDcXPyeZbncVZy4PXppmRuGcqz9hDg99mKI0
	 mycLkdQ2uqwGfWiowDe7BQSCxkY3Cp0T0R3SwazBLnkNeq8C6MruLmXAO2KPXAk/s
	 N78XaZOQMWXGPSli+w==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M3Ez3-1xd8Zt1Oe5-0053Ft; Thu, 24
 Dec 2026 14:07:48 +0100
Message-ID: <267be293-5bba-429a-9289-38b966c60aec@web.de>
Date: Thu, 24 Dec 2026 14:07:44 +0100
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
Subject: Re: [PATCH 2/2] nvme: handle sanitize asynchronous events
To: Guixin Liu <kanie@linux.alibaba.com>, linux-nvme@lists.infradead.org,
 Christoph Hellwig <hch@lst.de>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>, Jens Axboe <axboe@kernel.dk>,
 Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261224094732.2312887-3-kanie@linux.alibaba.com>
 <b42dfef7-fb55-4c9e-b59c-3037b7ec90de@web.de>
 <df460acc-0ea3-4a8c-bc4e-63fddb56922a@linux.alibaba.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <df460acc-0ea3-4a8c-bc4e-63fddb56922a@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:v/DvcgeVEB71NMYYLx0h6RYGoS9WvYicKrw8mrGqFrBQzzDLyeP
 hHe0yMzeSP0f+LqI+KZ5vJa93mL/LXMlVSNXpcNpzvOtmHRtPAKEaNuwSNnH/y9Vai3Pj5/
 f1E69Q84kzDTN6L7SJEhv2etj/5wfVZgVO4ndy0ecHZK1CoTfQkYGpWn6QU+9m64fe5039t
 qBKW6szspRaQfqytSqYWg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:mfxiYUWgUwU=;zIJOnRt81Sw/FSnTJIK5/6Fa/eY
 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
 JHvXkXqC6kstiyveXV4quVz258sK5f/5T

>> =E2=80=A6
>>> +++ b/drivers/nvme/host/core.c
>> =E2=80=A6
>>> +static void nvme_sanitize_work(struct work_struct *work)
>>> +{
>> =E2=80=A6
>>> +	bool live;
>>> +
>>> +	spin_lock_irqsave(&ctrl->lock, flags);
>> =E2=80=A6
>>> +	live =3D nvme_ctrl_state(ctrl) =3D=3D NVME_CTRL_LIVE;
>>> +	spin_unlock_irqrestore(&ctrl->lock, flags);
>> =E2=80=A6
>>
>> Under which circumstances would you become interested to apply a macro =
call
>> like =E2=80=9Cscoped_guard(spinlock_irqsave, &ctrl->lock)=E2=80=9D?
>> https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L=
642-L645
=E2=80=A6
> Since hch doesn't like this macro and it makes the code harder to read,
> I will keep things as the are.
Can such variations of scope-based resource management become more popular=
?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/cleanup.h#L327-=
L330

Regards,
Markus
