Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958533;
	b=jV6wlAZxJFImwbh+CNnSau4cahEgp+DITvCdYa8tWSnRZnEUbM643aftkZu2AAeBh5dV
	 vEFKZi175g10kR4Bx35fERtVxTcXeLLxJRXUiIVMM9UvPlwNC0wAlIzUH+liHIT5P+kEz
	 GQFEmX3ZJjDR/VCwIlrFs+f9Ry1ufeHG+QZUuhJBm+CVwlUFFtIm2shSDxr34he9Ie6z7
	 KAJbMf5upTJt2hlgixnIxIom5I5a4lfAJdJ7786XMTvuCacVTMx7xxfQQ2L8VfR2F8CJQ
	 zNgsT9HpMvewHuvxn6dz1AeZ74aJc/aEvajYSy3cbcHaF8MQoPOeV1++b8yLUq3NC/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958533;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=50LqlZS0pS49i6dgV8EaR1Pvdo1Qusteoegm+E4jPzo=;
	b=X+QEhtLPsTjFC6Yn9XndPJjPUK3aFbSP1n3SfyArA+Tg237V7ngu1TGRtxmXMBFnCFTd
	 daLn/Mv6Wbohy+Rx0GQnsSlZUtCoRPI6HqRawp0yFHi1ftUqhsbL0QgILiUx/mO/B3tRK
	 MbpBkPgeP5jsjU260fP+1w2D66JqwB8GVHcWXnXxIIQrDzYow2ObDyvQiMMXuieJBU78l
	 2nV6iviLOPJbH3vjS1jc5YDtz1037MUddQemkn1whPZsyb6MIBbN6l85ou/kEeAp+8liC
	 s6bNt17Vk+dhPGJbTsenkXDxF97oNGG8gWeEOebhTLEQmy7WFQEvDnsqTONmkihSomw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=OVmBtkjG;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32F6606A333
	for <kernel-janitors@vger.kernel.org>; Tue, 22 Dec 2026 16:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=OVmBtkjG
DKIM2-Signature:  i=1; m=1; t=1797958530;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:lm2q5JKtiyh/kRcn3f/Pf+cKoJwo
   mYYR2xqy1eVnWblJcZ3nEZtHHgYuTR36anluoWqFEk5qizUa+PPWSDJWmWTLMDS9rzP+Nr7DQCf
   fYtRS0+5IoM3pNopP7iOwIDwOJ0cBgrXvwNarbv6AQwM4r/BUy26KAbr3Mm9zjlSOpJ0QVLmBh7
   dQrpTQG4E2zyO9Z4W60B5HX4EV38fkZhq3ydfLI5weg2p60HbeE4jQzNgPMi+MMGXNwA+S1iXaV
   VoblmdRwFlDbZg3cyX1VRPaTSxeVnTEUXXwGCBRHoYcWj3sx+UDGwwkaizztBvC0eQqYrE44rXz
   UF/bED10tP2fDw==;
Message-Instance:  m=1;
 h=sha256:
   ipEtlTt8gn7cmtnIrRhcJfdlj3b/p2J9XDeI47NWxW0=:
   50LqlZS0pS49i6dgV8EaR1Pvdo1Qusteoegm+E4jPzo=,
  sha512:
   dNoYHasPTCJ3otFirSgeTHuRlYogQtt1EPoVr6fAdVmPA4i/c5OADMXIhBEmGy0+cmmwLI/xHdRe7SDpnW47xQ==:
   wtMZpdopnqdthXhY2pAji+SY0LBr1I3ebsl5X2vMyfre8tI3z1JmqK9WsKyTa2vKQqevrfDmZop9Z+lBfnHsLw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797958522; x=1798563322; i=markus.elfring@web.de;
	bh=50LqlZS0pS49i6dgV8EaR1Pvdo1Qusteoegm+E4jPzo=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=OVmBtkjG4Rl4q2zkfo3kJsjHhDZpc4KplcPq1JNUHUEthSUuskhTf8b2DjX6M64m
	 RHRELuzpATInGKfRtiPy8hZ6qtb+7po+1ercPFK+up1GDo96jXoZJckO5nl9vMTus
	 wpJkrcSE7l7o3Sw2rvxkE7/iWC3ElyjSiXhmvjV7t0GPAobu+sXtQX8tm0+oaeOaU
	 9/ReOTXV5PRcCcCB0G6OY1jYaxwE2aLexmcSSxf90I4LA1sLL02kFR/gYGjhfbu5R
	 ipYgO8QS43kFWsm7Gi01jvyZIt7lRIAORZFhgIl9nnaoY9HK2mr18CrSGx0GobYhq
	 l9wduZDg/2l8jnU+xA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M4sbr-1xgsMH1OB5-006gxO; Tue, 22
 Dec 2026 17:55:22 +0100
Message-ID: <80d9db4f-2a27-4f25-a04b-0d8a9e1c5a4c@web.de>
Date: Tue, 22 Dec 2026 17:55:20 +0100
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
Subject: Re: [PATCH v5] dmaengine: switchtec_dma: check ioremap() return value
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 dmaengine@vger.kernel.org, Kelvin Cao <kelvin.cao@microchip.com>,
 Logan Gunthorpe <logang@deltatee.com>, Vinod Koul <vkoul@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Frank Li <Frank.Li@kernel.org>, George Ge <george.ge@microchip.com>
References: <CADy8qZhLv0iF16-qLUo45-_uwmt87WEVa9ce35Bd9sYLJDRGdg@mail.gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <CADy8qZhLv0iF16-qLUo45-_uwmt87WEVa9ce35Bd9sYLJDRGdg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:zpjfz1pHA7yWIRqxrWniGAQ3nkvh8lR1/nzjSq6CA9sh9a71gn1
 YPHBeLZYH6Wf7PL10dmJLC5o9COvxmzZq3G6bBdc0yn4lt9RQu1wMEKHo2AuX6GBAUu414q
 rCXpdz0fts5pQglQ1fhQywWnMlsC8ouI47gjxKqJYO6SEH/Nx66ZC0FgQ5xurWZh0FNi2VK
 XcQaZIqbLH8yZqhzDHBjQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:UMxBvx8y8Q0=;jmAEa4FC+2Yr3ZgHgFTha/kJMDI
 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
 Nm65DXim18y4Mmodn5hdZqTY

=E2=80=A6> Fixes: d9587042b50f ("dmaengine: switchtec-dma: Introduce Switc=
htec
> DMA engine skeleton")

Why did you repeat a tag formatting mistake?

See also:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4#n145


=E2=80=A6
> ---
> Changes in v5:
> - Restore the v3 error handling, as requested by Logan Gunthorpe.
> - Keep the formatting adjustments from v4.
> - Point the Fixes tag to the initial unchecked mapping, as noted by Sash=
iko.

Further collateral evolution might be possible and become better supported=
 eventually.

Regards,
Markus
