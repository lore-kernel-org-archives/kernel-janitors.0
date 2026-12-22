Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934356;
	b=vFC9ruh7IQ1xI0SLFkuxf+kp3dcI1bYlNC4jDMGnsu6Sl3E/uRUR+/8FZcN6XEV88Yq6
	 r/sO/xZvG/jAQBDH66YJnjYmXAd1S3Ssfu9TaiNMLXDzsb0cXsmg9C9ibFsDkJuJtFhao
	 hb91CaVHAYRWvHENsPHc62Unx/EtwaOBkqXytivZ5O+kTQ8JJ1GY5hm/2brMuktJwWFSp
	 dmgS0tLv6NWf4U3GI7ZC1ArdzRPYOWWJHj+u1gpdOF76R324NCHYllfObvxiSptrPzCRm
	 I7Ce8ZT5aB2/mYfpTztf/s3uZCos9wUkCc98jgrem4Vfeg1Q54unKg6m8c/Lbhfi0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934356;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=BpjvTNKot5QsviH3Stoq/a2rjdxP3grqFgzIdJ8XD5A=;
	b=GLWW4PbQ0iHy3Hxb6DUrZ6pKHmni0/F8gR2SDnaQqxkydiF7HC3xGGL6zKtLKbptH5dB
	 se7VxBEPRn2BzVJdxrAXVgZ8Pj14k4ZvIpif6nydlPpAOWiZoUseIEoi56VybHFisRGZW
	 ale/iUXJunyS/T9kTTTxSrzqW6pGkfwhOCq+a3TdSm3pgxH5rJ6l3feelvWyywXeddQgW
	 4JDoZBioe3GPxj9K7e/eDGlg6mYEatw76/HHXSfXoV5EU4fH0c3aD+6i+1bffAVqI2axF
	 2javhuLburu8edbLvjXOEE0/fficqd3Vqcsr3WVRoiIGrjIaYFIk5xSxgQ5oAnDrc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=IB4t18mb;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DF9606A31A
	for <kernel-janitors@vger.kernel.org>; Tue, 22 Dec 2026 10:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2DF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=IB4t18mb
DKIM2-Signature:  i=1; m=1; t=1797934353;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:XcX8UP+SD6frGMoAmdtHrrDkyg6q
   boRg24uRR266sLSPmlrLyrqiV/1AcXDG9gr3MJJB98kFsRHpy+piux70ZVrBC6lYY7X7PqB6QiH
   5UNklTPQLI2JMpvqrZHLlgHDtfopH9Mecjcf0MJSd+ZgXiD7HqIeDm4b6h8CrTMfZ5TfnH9c6ns
   faJr4Sj7pofuTvlm0QeOy3lGw/iTjw/VFHHyNCZ82DAMfiRTqwOSGmOcp8XiFjXoV2EED2YazIY
   weozERCON7RGDtnkRCZ+9K97TkiXINN9frQNb3SUUz05ZTwMBnSUTBOuQ4ZH7ZSpAq84av2y/S5
   jnZWNvgNl3J+aA==;
Message-Instance:  m=1;
 h=sha256:
   DkVyhhlz9veFlqDKgavXReuoh0j0CmohjArUPfAhnJ8=:
   BpjvTNKot5QsviH3Stoq/a2rjdxP3grqFgzIdJ8XD5A=,
  sha512:
   6RMwSjvg9r2m5wvP5LD2MbMy8QHXXh9wvYOG6mqP0Yn3QYLwGvEhI27S6tJ8GlhGQpaoVnVuIZ6v5X4KUuVk6Q==:
   1AD3MMDV8h1ceGfAUGVR/HS94cHR/T2Htt7JxVMWfBnjCXZ4nNVjzSfEXJVv33Bhanp2CCv8Wpjkf1GkgN2wiA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797934314; x=1798539114; i=markus.elfring@web.de;
	bh=BpjvTNKot5QsviH3Stoq/a2rjdxP3grqFgzIdJ8XD5A=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=IB4t18mb6ELTUtZdtWCbzNqoCSX6s0eIih6FoQEJXVYNGQpUNesemldYuHl9esn+
	 Y4VimtQF3on1XlKLx4vo6AL1EZyfvEBnejawomDAapJ+/qL4EIxqTkEqCnH6/dTP/
	 IHeenQ/in0H+qeUa5/hyk/8df+KQj1/j1gtMiMSwUcWG73YdcyI5UWPJQSVP0+mXK
	 4RumBHHmpdy82zquBXDziKnuiS4CX7sZCDYoB/z5tFL0x/S4qxBB/A5+rwMjTy4De
	 J7wkahYrgR12+pXqz7Rd0sNY3Je+r8S/5D1Vx7bDOz9B9059tDYA02ZQOvEy2/Fk2
	 1vfi//ZU5YRhov4XWA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MzkOR-1ybVPv0BuL-00wdnf; Tue, 22
 Dec 2026 11:11:54 +0100
Message-ID: <63edd275-939d-470f-bd6e-63b462650985@web.de>
Date: Tue, 22 Dec 2026 11:11:41 +0100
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
Subject: Re: [PATCH v3] dmaengine: switchtec_dma: check ioremap() return value
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 dmaengine@vger.kernel.org, Kelvin Cao <kelvin.cao@microchip.com>,
 Logan Gunthorpe <logang@deltatee.com>, Vinod Koul <vkoul@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:gbX4QVU+bGUNVoBGG76eNT1lFX1CdqH6XXP4/9cPfaLnEPt/n12
 s+jOmOqtXYpAI+Q14FUeLSA+OpqQc+qKBR8PcJ/+U99zxzWuqCrFN5ctx/X1/LJfQHgy6x9
 ZDQkxAG7ALJI8yjHHXCnfXpSlYZG1+twjG8pfL7kECQRxUrp6LMEIaj1lpaCgFmgvWhZVFj
 BnHLOM9Qy+9dtJ1Hfkrmw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:uE1MUq77oiM=;jWVu4YhUfIX8AX++FTvEVM5ABOw
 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
 NcjzmLykFShsxslBR0pkoJr+

> ioremap() can fail and return NULL. Accessing the device registers
> without checking its return value may cause a kernel fault.
>=20
> Return -ENOMEM on mapping failure and reuse the existing memory
> cleanup path without attempting to unmap an invalid address.
>=20
> Fixes: 30eba9df76ad ("dmaengine: switchtec-dma: Implement hardware
> initialization and cleanup")

You should use a long text line for such a tag.

See also once more:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4#n145


=E2=80=A6
> ---
> Changes in v3:
> - Reuse the existing kfree() path, as suggested by Markus Elfring.
=E2=80=A6

How do you think about to avoid duplicate source code a bit more
also in the implementation of the function =E2=80=9Cswitchtec_dma_create=
=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/dma/switchtec_dma=
.c#L1247-L1344
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/coding-style.rst?h=3Dv7.4#n526

Can the statement =E2=80=9Crc =3D -ENXIO;=E2=80=9D be connected with an ad=
ditional label
for succinct exception handling by another update step?

Regards,
Markus
