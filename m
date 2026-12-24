Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102613;
	b=AhCoNmhXpjt2m1vMEzr3aE8Okmpo4WIKHNEfP+fF8KljdMokUmzDmJM2cDE5dGGvbij1
	 fxb0fQYBnWS5g+v5MxoaQvhg+Nx0bejYj6xxVuXXhpbaJl4mPU2somGwOrdFItS5kmHvc
	 GL9H+fUFKp+SB008ze4OhE5mpQGPEOSTpiQxTqTMfSS2HL0rnY6/IHW1ekIzEnHqIJqQY
	 JXoT7LH9T8IC6JJhl+q93jDR7fAaKFCmLtoOcGYREGSeTuAktQErgOjmKopXvfWW1/hMK
	 8D57NVgIJA510537nW5TU86EfgPtbShVOjrFvQ7wSBiPcQm5zK5peUZr7T6IrQ6+VNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102613;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=0pBULRSadaha5CYMEQpCgL6mGV+N4CUWfXSJobrz1BQ=;
	b=qsEZoO9t/aIcI1RM6tiBdb8myl/M9ZffHtLvh1yo7lAo7LJDMvL32hE6YRlk+earfLOr
	 F4CAc98DtMmBteC/aIPYujioQTt/RzcdsKwT96W/E5CySNi1P9n4ztwwr5jUE0OllH070
	 fYs5K9IKdKy6viTIpXj7r5HJunN3aYLs5zKXCeJoXkUFjXyBcJt+Vua4oOds8tlpc/xRf
	 sHfugQ7Rp2QwIfswhLM6mLZUah5KMnWAEglBwOX7uL2r9GrCfRa+kzO2/oHQY1Vx97ajf
	 rMiPv2Vktpozem9B/Ns1+CisVz6241hmO93gf13GFPr7v9j5r3Y7YdGb5919aEr7e7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=TUFri4Bm;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE091606A31A
	for <kernel-janitors@vger.kernel.org>; Thu, 24 Dec 2026 08:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE091606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=TUFri4Bm
DKIM2-Signature:  i=1; m=1; t=1798102605;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:UejKJEZLBQRmuHeHuo+KtDG+KgG5
   27S6Ip15Xm6hC278pEgogalv14f4kapmnjUZj4FW4FLRMi6fJtwnJK7b0nhLf936ul2cpGWjRFK
   JXgWErMlhe0X2srtn3XtxDOoehp/j1ir3EZpfL0yfJzhFk++cogViJuE3PGfwlb+h1hUg46xqGJ
   sKpg/q6kgc7GGEW/81/y/PQMM78hKsUagaht2rCnR34Ryp5vQJh7FvtH9rilWaMGDUnJnR4Lb9Y
   CKUcw/JOHuc2wBy6XfbCOHJces5jFykf62bbUvevVnMf2nrZSElT+Pn9ggD4//f69F7GZQP8GMO
   TQOZeomIVO5i8A==;
Message-Instance:  m=1;
 h=sha256:
   OyuUl5EYV44qsNbahMghT1TJwqSxXKatCkPgK9udsbw=:
   H5YmgHmf1v5/PZnNbxMubfpxat32ZMJG+8XrBar+X6U=,
  sha512:
   FHpWaymxFsgKdKQR4gY1DvVwyNXF+kuvIJudALfZf40m98taUSiJ3ptjyRt6ZzKvHTmLSOIlS4c16kFLlEtYUg==:
   64lw6UCr005YkVy5s4VFwm31wWaQGYdXBXSSL91SY2mb6bjo0Qgy97EAMbokJ/FvZuoJBHyrXaFjnzcIy7dvVw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798102603; x=1798707403; i=markus.elfring@web.de;
	bh=0pBULRSadaha5CYMEQpCgL6mGV+N4CUWfXSJobrz1BQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=TUFri4Bm9tjX+dZrwMk+G5uabU+MeXJ0KO36ZGormWGlq5IULgGXlhnCm88w59PG
	 fdtzsMyxRjWSbrYWtNvrWxGW8nUkDqXcz/XYDQDq3Sjh5KgoHeM2vcYFDi0Zlb63B
	 GRsAibptS02NcAcbLsOqKAhJxaensgdPeOnrOqZE/9gMFyYZAP5oxjsTk6eGI+GL4
	 AJs0l4OfDr5aGpJExUybWgxb0VKKJ8oTYmZyVVUsZK+ChtXA9v1A/QvOdaNKu+C48
	 fjw0bLUcIBddl9lGPxZRHL+FPGqUBKBUOgZ0Qi1V2ObjiEIF/+NGTKPXkOT8AnaX9
	 o1e+H7dV5jkYJyqPHw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MeDQZ-1yFR0v3Gkx-00g1ds; Thu, 24
 Dec 2026 09:56:42 +0100
Message-ID: <85dde7f2-2aeb-4999-aa4a-ad342949a4ef@web.de>
Date: Thu, 24 Dec 2026 09:56:28 +0100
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
Subject: Re: [PATCH v4 net] net/ncsi: fix use-after-free in generic netlink
 query path
To: Yang Luohan <ylh440104@gmail.com>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Paul Fertser <fercerpav@gmail.com>,
 Samuel Mendoza-Jonas <sam@mendozajonas.com>, Simon Horman
 <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261220020301.6001-1-ylh440104@gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261220020301.6001-1-ylh440104@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:RbpfKs91lnoJMdMUnV9H0i1c6SFdT0pnx4l8w3egOIkvEr1/3RI
 pg5sm81i7juLHpmgGarYDESaLBYt+Z5BITid36uy2mPapFuyp2vyCl2AZvPwPGEm3m0KZ51
 r5sPbN3N2/E98yIShCPN+YkIrmYVdPEi9uaTPGBf4UxmDi/Azrmi6GNqij4pWCeSVQ9IK5V
 be+ogtQkAX901mOOs6+fw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:kGMqxXxqQko=;UvrrGR0HJoOmvQg02ceoUcEUaK4
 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
 HBEatBh3LnpI=

=E2=80=A6
> +++ b/net/ncsi/ncsi-netlink.c
=E2=80=A6
> @@ -175,38 +179,44 @@ static int ncsi_pkg_info_nl(struct sk_bu
=E2=80=A6
>  	if (!hdr) {
> -		kfree_skb(skb);
> -		return -EMSGSIZE;
> +		rc =3D -EMSGSIZE;
> +		goto out_free;
>  	}
=E2=80=A6
>  	if (!attr) {
> -		kfree_skb(skb);
> -		return -EMSGSIZE;
> +		rc =3D -EMSGSIZE;
> +		goto out_free;
>  	}=E2=80=A6

What did hinder you to connect such an error code assignment to another la=
bel?

Regards,
Markus
