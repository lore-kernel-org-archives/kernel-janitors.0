Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057047;
	b=AnJdX80V3kRSf0Oo0kOV2RxklBLuAQqiNTVi4ARb6ZitGk7J2cYJq9TiYbiAgpS9aSb+
	 qW0om+2u83VQeGSMm615HIQ/VziGLs+JGa+3uB+wmO9tohqCN4X84vCkQ3HdgykOCmtLp
	 vvr6s/1xZqTeG9jyPzyrT1d+UVj6OgWZVCQmjzBLknmjLVG/Nx3MI82ZZ3yvCtD9w7SRn
	 txQ3Nsyu3pqnfuzf5APiCud9Q/Gw2GW8oJE/DPJm/ASJ70ojGSNSsa8s59oCteGpOZAr+
	 cIDv3nfn+w9NlNcu4kiI6DROrU/l2fbt9Zt22NMkOmUBLujiCTbNDbTGa2sNi0qGnEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057047;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=DJND7b7QdyGKspIoQrLCSRTsPIv2VXtOZBrk5ZrS/QE=;
	b=RM4zVF8fgjrp3/PWWCn6F7tTiEJcFNZbsq7YhwisbbbGYGcBp//Miasl9XmDTbYCZPEG
	 hrd2tUM0Q9WT08xqOFu39AFMsTbqSu6ookzT+0/3/h444vFOhtmSLPicSwMcen6XEIkdC
	 Lg/E4VsG8OLxkzXZPIVrmTH+CIAfx/qx5OWwJi8OnGHppoF7KKWaGxMPzygC2Kh+3RXir
	 XNxT9ab1uI5NRvwElNCq9u6ZiH4vcY91eGK6F+a+afQBEgC5ZSSgNnnynIB2yFxp5KU6B
	 ySWq79l7x1bm70hOIMUbemiJfWOEg2crMnPFOQghKioT3OBASGHzBuNyfEIdMOGp4LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=famz9XZg;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE8A606A333
	for <kernel-janitors@vger.kernel.org>; Mon, 30 Nov 2026 16:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE8A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=famz9XZg
DKIM2-Signature:  i=1; m=1; t=1796057044;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:ibioG7ERjW24CoKNrPJVChma7lvP
   TG6ShSruqX6FRs4j+SKgMuMDd2vBa2ZHA8IEatstj1V44GWlrl5k6icTQFZa+CNNoAxXbTAKtLE
   MYbTGoYYJyzqxCkSfnyQtTgxOL7ebClSuqROhFpnyEbOxNRCICTsNFm3sElKg+a4dVHc7pZLNGD
   /l4gzg1r1UaY0h5WcAr7H0dtYvfD/tRlQmr0dU74ba+4+cLGinHfI8Joh6ui6Zu8KqfqV2HZgN7
   i+FuL9z692kmEUnVyitDYpg0oZCZ7DDD3MLZLkmKi1VLupcFdIBY4L2wCIqhUTULQTylYIZU57U
   8L5Swh32qefHaw==;
Message-Instance:  m=1;
 h=sha256:
   1BD2AEisfuurbRgBr6g4hDPXOBLRZo+xzi2Au56u0R8=:
   DJND7b7QdyGKspIoQrLCSRTsPIv2VXtOZBrk5ZrS/QE=,
  sha512:
   SD5PELlMCmwyxSg1AONhEu/TmOY0ibSe/OIjAQuxL/3gC5WsAl/Gp8cHeIkRp+AEu2OIYBrUf0ZTGjYVeZT7Tg==:
   MqeiDhDtBH0Ugettd7Ldj5Z6KsCWG61+1LDM524RC2VcC0kaVqGR8Rs8WWBAeot3SaDhwL+Pb4nzjW2fVGB4fQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796057043; x=1796661843; i=markus.elfring@web.de;
	bh=DJND7b7QdyGKspIoQrLCSRTsPIv2VXtOZBrk5ZrS/QE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=famz9XZg5rJU6MKBi5OFldwsieyUZXMOoIKPYBRA9zYGJK4Lq2V6aKROyqMN7ZFV
	 23MRW8kxs1swqybw3buR/DEq5QKo438r1gfwv170tZ/DF/DqX1jExVmEkYtw5w20U
	 U55zFB+yeguZBhSxmvCZ2Y+U0WIhgnIsPVX8QqLR4cEW7g5mfONSs/Gq9b8cZ48rQ
	 RDJ7dUkJiDUhKMPbOWQ4sCorm8yAlj7SkvAY8SxhZYEpPfPm+8vtTEOVOhKchgcSt
	 HRgySTz5t5TGqqImx+msoA6xx3xOpq/YuzcpK/AsCB1Z8ngo5ScrPk0YaZ3Hb1QfF
	 VFtS5U/mzM49bRgCKg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MC0PP-1xdGUY2PBl-008vko; Mon, 30
 Nov 2026 17:44:03 +0100
Message-ID: <53afd277-0150-4fa9-a83b-c6239ffe5d1a@web.de>
Date: Mon, 30 Nov 2026 17:44:02 +0100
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
Subject: Re: [RFC] Detecting unchecked return values (with SmPL)?
From: Markus Elfring <Markus.Elfring@web.de>
To: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org
Cc: LKML <linux-kernel@vger.kernel.org>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Language: en-GB, de-DE
In-Reply-To: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:2bXveDj2AM32TZv+O+fyVs+z/kJUudUhCDCoEszVH5dP4INfXHK
 iBM0UKskc6zks8+5V+bszblWS/yLrRitnysvKeggEM5vPesFCEBtmZ7PocsEO+r1HPYPl7S
 4bI8uKGLhfTILpkJORyyrvBQuJFq86MChLZgVgZ0n/qlyLxpZElMYTbtQC6TXiEVjmxDKGD
 ISRLKh2KVVSo27YvEzANg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:qTgXiXn/J50=;Y2I7kCD1puceFd8lzbyZjPyL9Xx
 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

> CWE-252: Unchecked Return Value

How will development interests evolve further if it could be determined al=
so
with the help of another script variant (like the following) for the seman=
tic
patch language that the software =E2=80=9CLinux next-20261127=E2=80=9D con=
tains eventually
423 unchecked function calls in 246 source files according to a single
selected identifier?

@display@
@@
*clk_prepare_enable(...);


Can any coccicheck script variations become more helpful here?

Regards,
Markus
