Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979429;
	b=PM/XJqfcGmm+Z6ZNfSFWyx9OOVbFnLuUasQR6s1vA8PZ5XNNkvzU1BxdU+BzeaogGbAX
	 ZWsZGmQ5RTaXG+8sTov7H+zFxu4TN4OaveDTjAxj5CJMCcQH982BwkhqC5zlzu1FvU8NK
	 ghGi+Zn7Ny93bzEGaeRmPNdoxqe7suWMna2SZmzDmqqhIj5dVelTzKXsZvE8LH6s97bbF
	 kYoH0nYFjhB10kBAY0M4s+ndJWLQwNurULU41rjufYtkZnSxxXcsmKB5ROn/lqLhs+LQo
	 p53iQq0Vrybq2Z4RAaE66RXrIGmhdGLK3JSIjV32jkFiswLsjw/YjLcnp/rayjBaCQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979429;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=kCZ5FTROnNk00C81vmE1FiUqWwZYU9zd+7fT0IKFBpc=;
	b=k+wtovgfOH4jWz4ox/GuUfWJN7VpjMLLa5jRCt3X2jx5cvwQ/ai+kr7fods+9h6gIHyX
	 7njxrSqUyIGmzxi108qbwCpv3hd67YmJHVTpAaMh3zxHCaInrnWpYmpH5ycxhU1CP5RXb
	 G+/FUdvakYhNIIf2CyyjToTIbux755/e6pq5XaW/mwUR12idfGkPdiP1JQ7kSpOrj8SHC
	 ITMzrTrunA5NBcIo9e4UZ6C2QVFQUluc6vnZ6lq8ZCP9aSQ9eaZHxDKALyKL/Q7IZaDs0
	 eEQ4hw3wruxP81X0xunnhmQLGY7+aSWM8SttSXOS5+lmvDsJ5b7INUtQq0+vnqdhlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=iPJKdIYV;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFCC606A31C
	for <kernel-janitors@vger.kernel.org>; Sun, 29 Nov 2026 19:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFCC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=iPJKdIYV
DKIM2-Signature:  i=1; m=1; t=1795979426;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:Xb0KlNede40lbLx7UE3G5I4THR7v
   1izgLu0J6rvnvszrrrexYLw4zeJpVfGuIluxLmRQQhntM7kjGspq9X000TZTViVoKNOyCFryZuT
   Wx8Swv9KPVDBFE7h2dMNrjhBktkp3iW2B5giRPSJ0czE35DY6tN3d6JPPucW6lXJl/z50xE4zRZ
   tIrelOkqJKqmhGhbu8nW7wbUEWHNWuvsBGtOvoAEGfUSRx369RAkDmvL0wYN84U29PWw+Zq/SgC
   HfSiieU4xQ5titakTz0dnS8EEHaLAV2qCvQifuvEM9w+EfqdqXbAjOnd4RrvCCrAIN7dYXZxYtv
   rmtBVtfNu5gD2A==;
Message-Instance:  m=1;
 h=sha256:
   ZIDzCWOuYZezVZDJQL0S9C564DKmkW8bCWnrNdbwcB0=:
   kCZ5FTROnNk00C81vmE1FiUqWwZYU9zd+7fT0IKFBpc=,
  sha512:
   CUpkPJC2QbvTH8quihn4lhxG4BIQiXk7zHzQK5GXO6nGBoQjdsb+ma4faWz//hZtQYzLZNKdhyJ4kFBpkMlq4Q==:
   6+tzPk7Y71tVXcEy6g3y8TnzziqZR7h0BoDQYkXXWTJLt6Oo+Ktf9kfZS+X2Iy5oIVMPdzY9DuIf4hxUZRMk9A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1795979422; x=1796584222; i=markus.elfring@web.de;
	bh=kCZ5FTROnNk00C81vmE1FiUqWwZYU9zd+7fT0IKFBpc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=iPJKdIYVsI/Xy1x6TORKFfsU0wlepWlJtx/Lv/5GxnWylTgdZ0cs1QOtqcFPDS8Y
	 6bkg+dHAxwmJy8m9XqaGJmA925Ny222tQl/rCliBhEISdjkkBeLg15tFnfcJgW7G6
	 svJEoE2r3mKfSsLZbXoY/j07EfdLHfOnsahQiY6wAWuz9IbMqNPBeMA2x0loE416b
	 273/ck7zMTMPo3ATvl4bmN/PWLsYEy3yNsuhWEILLCFUka/1KZt9pVaQ/jwY2y8gL
	 2cTZx9nX1pjU2Cu3c//lBOj1FIr8ciYqp+U5AUbzruv5bgwm6jZctdUQhur9ZkhoN
	 i0nzLMiHrIMJWZ7ixA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M2PdU-1xUzfE2TJG-000umd; Sun, 29
 Nov 2026 20:10:22 +0100
Message-ID: <5ed1b2e2-bafe-4932-b615-7dc6d3bc48ee@web.de>
Date: Sun, 29 Nov 2026 20:10:18 +0100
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
To: Jiawen Liu <1298662399@qq.com>, dmaengine@vger.kernel.org,
 linux-mips@vger.kernel.org, Paul Cercueil <paul@crapouillou.net>,
 Vinod Koul <vkoul@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Fabio Estevam <festevam@gmail.com>, Florian Fainelli <f.fainelli@gmail.com>,
 Frank Li <Frank.Li@kernel.org>, "H. Nikolaus Schaller" <hns@goldelico.com>
References: <tencent_FA750B9CEA00B77EDF2A0FEA5F8BBE20B509@qq.com>
Subject: Re: [PATCH] dmaengine: jz4780: handle clock enable failures
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <tencent_FA750B9CEA00B77EDF2A0FEA5F8BBE20B509@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HsrqtGDDl9EVFeDn7gJXOWL3F+009zs3p3LI+Nu2m5kZR5qSUsC
 gYMDOHHCcccb9K3/vb3cu3h8RCLRh9S1Eu8mbMywH7CS7y2ChZq7pZBi28oxe3IZqNwRzn3
 Q8oSpAG7fB1ZPmPMtEQZKYulLp3f7qQ0Ze0RABxYt5RQyCEbDPp5yAZ5GhFVWphacP29qBK
 5M01Y9yte8GRapPgNn7Ig==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:rFT6NtMIYes=;GWlxhPaYPCw/5uf2aoPXT9dyUG+
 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
 ==

> jz4780_dma_probe() ignores the result of clk_prepare_enable() and
> continues to configure controller registers, request resources, and
> register the DMA controller. A parent-clock failure can therefore publis=
h
> a controller without a successful clock activation. Later probe cleanup
> can also attempt to disable a clock that was never enabled.
>=20
> Propagate the activation error before touching the controller.

How do you think about to reuse the function =E2=80=9Cdevm_clk_get_enabled=
=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/clk.h#L615-=
L632
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/dma/dma-jz4780.c#=
L898-L905

Regards,
Markus
