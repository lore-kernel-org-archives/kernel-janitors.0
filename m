Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958079;
	b=qnU5/ZtHMsVvjkuGXgSLU8Yfl+EM0vGLUP691riRIp8pAGDz4NArb8x3Z6epJ/qSLd44
	 RHH4DICN3scbCCVoKA+ZuZAQDzhmZpS6/3MR6lABV5YejcxQtyWtJcFLDkbkYiIhbrmjI
	 /5Cg/RIabohXrSK4kRVBG3B3oPDn4r1foU4TIVPsz4rP9k5M5JRFeF2XI7WsSlId8ex/7
	 RRe688u4YOvHPWFVRVzH+13qMpxR52IRZdlmZnQfw2OqkQSUAsKsAgQDF0mKs31tSU/VS
	 EbTYAUhsKummIXvEvEZir7qSHuhuA8HGmUS5kw6TyEbOGhF6xwm1xf1na1Tb7898/rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958079;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=0+pUZajxrV/ohiMSaA/wnAPCxtiAflYPC2pQshXIwt0=;
	b=AtiIDSADI01rSla9Ju7C02kCsJfxt/BSmIcLayD/8b4nI8Bq841cJoRjOp7M4qmCpms7
	 qaCyWVfzwyETu3tI+NFROjYJLDEjEBKunO2/WulUQZBlmLhzCSP4oCs3OJ9n/Ic6q+pKm
	 e5mXGesZINeGhdELHIE293xQCciM5THaAcN+3aW3QGFbfX/6RiZ7l5MIrNSYXrPdjqsDP
	 E6VMpvLEcqTQPbG+nHhVMoAmZUNgTeRszHDvZFyt9HdkFDX5FmHsY+OxLlKWVKwQnScp+
	 gx+M7W41Le/vZYft5yU3Ens9hCvX4myx1wyGAiChyq/rb/PIUtSfDwbqBG7CcFqyHzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=AbiKs9ra;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60522606A31A
	for <kernel-janitors@vger.kernel.org>; Tue, 22 Dec 2026 16:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60522606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=AbiKs9ra
DKIM2-Signature:  i=1; m=1; t=1797958076;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:F86qGdHMTh3A/Z+zVqpW0lO48e+d
   8ymY+vhZMPiz78efs8atf7EbH2PwE1cC7+7JBgoGb3EUfMSmGdajzjCgumdW/ZHXtoU/MB8SR1C
   KTOVqchdRozCA5J1OZCdhzPyOCKtlea99BrJzrZJMIMl7B4f6OIF/nGoC4bhSEX4lq1bA2W1pqt
   FC9DaGE3Cjj1txHEaqjaVwVW2NO/s0fGObaIrqv/3mTpbBD5h//OWxM9+Ym0ykm7v63+7jTdNu5
   3zchqlxVHwVoFBdL0M29xX91YBV+LGoZDcEeHi3BIZ0e40ovmtO65NLap/od0ZSiwedDgsC3dkc
   TIQE1qurhXMMCw==;
Message-Instance:  m=1;
 h=sha256:
   QVk8t10mLUj/mxksP6i1wxN/YUO3gUcC9Uu0xdKbJRE=:
   0+pUZajxrV/ohiMSaA/wnAPCxtiAflYPC2pQshXIwt0=,
  sha512:
   IpKDOa9IM4aYZ+MlUSC/suEzip7V9Uy1nlJfVaobJ5WrlRN2TVlr0XicgI3XBsXZw3+FDo/nQDbXL7SDFX7iag==:
   QpIuCX7gsmE3ZfvatAACXZcXsImHpSxMcYDQLAtp3I2JwjlVWEgRFDJCVdjUsJCJmTWfy3uPlDMamg4F/HMJjw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797958046; x=1798562846; i=markus.elfring@web.de;
	bh=0+pUZajxrV/ohiMSaA/wnAPCxtiAflYPC2pQshXIwt0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=AbiKs9rakRf2rohrnWQoPF9UoC9rNZe843+lj/bIC2MsOanLc3r15a8Dnj8SOSHx
	 HaFkSJQDmh26IS7x6cy8FMcIxi/F6w+kANumNFnmwwgER28qH2+EhX3aXk+xd2Aje
	 1k0kBpNPoVQUzLiF6+zOEUaVU2H/XjFAKFw8Tc9vJRhQ3jQN8PxyVCjuRkLW+TQt5
	 3AeHw0c9OitwcJ3/maQzo80VEsVZ2ovfpZAlh6m6HelS509OnZbQLSJ/d69uC/CVU
	 XsyBv0cV11vTWTFyxGe9SFJL6HmI2KfjeYFlxBpZPSJkLCdbLJWLUMTtXjhkI7Oi9
	 ufnEia5kus5twlvAdA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MZB49-1xtZZH1nBB-00UHYS; Tue, 22
 Dec 2026 17:47:26 +0100
Message-ID: <381abe40-2773-4979-86d4-291ae8773b44@web.de>
Date: Tue, 22 Dec 2026 17:47:22 +0100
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
Subject: Re: [PATCH v4] dmaengine: switchtec_dma: check ioremap() return value
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 dmaengine@vger.kernel.org, Kelvin Cao <kelvin.cao@microchip.com>,
 Logan Gunthorpe <logang@deltatee.com>, Vinod Koul <vkoul@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Frank Li <Frank.Li@kernel.org>, George Ge <george.ge@microchip.com>
References: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
 <20261222133447.3504-1-davemadmaxxx@gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261222133447.3504-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:NBzWw6wsfu+oHVCmUGswMlMCu3zPSkNBnllBU0u8J5R4oJ3BL9k
 f+4wDxmVaDux40QrK3ji6sAKsv5I6f0uf9JLWzMBqFduQAlLdpbDFCFOSTuaox/DZr72PHz
 /ZIRPFiSryLxZsIH+VobXLlOutVrVxYE4pmvzCkchnZW47W0kZoBj9RczmAsR8PL2YK7hxu
 djwdA7G0OYKwZ3WEd8JHg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:54pb7dAAsSw=;vMQ9k8kdMdPslEzY+ZAIGJuAN+t
 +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
 0mA=

=E2=80=A6
> ---
> Changes in v4:
=E2=80=A6
> - Consolidate the -ENXIO error handling.=E2=80=A6

See also once more:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4#n81

Regards,
Markus

