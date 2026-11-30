Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054306;
	b=wEwwaIZPGmGXbVRsnjEoSbsl9VnFoKjJDglAi/YRn3PQau4k42jTUT8DMQ+Viy+A8GHs
	 w2ZW3yGHVuDS39MvMjnPMbXA3QugO6M7o29PZfcBqvsw+OzM7v5E3YI4F6jBM//j3Iw6H
	 a/yOFBcPAgyzJqaEZKIG60AGjj0nFQnhrIvkrEkkZPpyiCniKMuxnjoy2huca3c1Vf1pb
	 OTAJZMgEPesQ6XQzBoGokPH/uuMx0h/dX3Opz65NQCWHpvy9S+uJFDK1UUltT67cC+a6m
	 4b966V79MTAL+vBvJvoTHEKAnMndUOe8FMy/B8AD4k/REAN6HvI100fkpD9MBe/Quhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054306;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=tDN2WaMGmGsunmuGsu252BYQpmhIT7JlvOZJ983KEYQ=;
	b=3g2zJ07GvRK8C43tMv4hdl4Vb7DpdbQusXdL1KUBjwRmO20g7nU7a+s8gdMrzmh5YYDl
	 1ML+l4R+2ybgNyPLmlg4McOKnJvmJzwmpvLShBHMSh6Kbm5spEQAkkHE5HgmSV4vCU+DJ
	 sq7VBjose6DJl7bS0NXQJEnWAB9R6QEWmyIoUVe4Ohj2Skv0dB50y134dzMO/fZFwwtYE
	 wmG1afsuICtK+qSS791lZ4anlyHriJgIprQECANnCcTjqKLFBxuq4sVyoPZxVOxRCuqFm
	 bIPr9GAR7qEmgCWogZyzC5QFNNvVcDYVelE0PK5VkaFAd9qMwdKAaAEQav+TRoCsk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=aLgV6Gn2;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C0A606A320
	for <kernel-janitors@vger.kernel.org>; Mon, 30 Nov 2026 15:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C0A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=aLgV6Gn2
DKIM2-Signature:  i=1; m=1; t=1796054298;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:gKzsmvoscIgt0n+vH7SrXRkJeOLR
   OxBB08ExAW7b0oo/lhslg56rFzFz5oVtc0KhYobD5zGYE3umWOBG09vkvw3Eor4xmvHQSWy2E/I
   KkZ8IcBircG2jzfb/57v+AhB2kXNF8vsfphU4ivRPrwMhLr/PiCC2n+3X1R2Rvk+CFXKUbWjSmK
   Ox1tXsguKXRW6xsOOxciK53LO/ZFRgf75HeFeiitQdxISzN8qUulijvmqUQaPjFR5EkNrfK1Kgr
   HNy0M9oJ67Fa2iJ00/0/C7Bjpa19lNAB2h0AWgbLrwRAv2Wftv1kyOkpFo+LSxZ+GYzxyOqmtYx
   Ok3D4IkVRDqiPg==;
Message-Instance:  m=1;
 h=sha256:
   hSf3BCdavjJuZbTttrRy4pfakFQQ598++b373B6HYWQ=:
   zmC1p4bRiSztrpZqY87I/7N8RwOfEfnOy2WeN5hW+O4=,
  sha512:
   25degddNhKyR2MP0P+Mo1JHSlBPXjni2h7D2gBZ9IuuOeJlbgjl2te4cSJ4tv1M3KHoL+cL9M9idZhmEYZYU9g==:
   4c3vRBi6IXpebmVA8OR/33EIU800DTK/L+uyp+Gb+10v6/SsiXj1TAUvxFCuaUgpX7FIqQSolnTOntPd9lRLcQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796054298; x=1796659098; i=markus.elfring@web.de;
	bh=tDN2WaMGmGsunmuGsu252BYQpmhIT7JlvOZJ983KEYQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=aLgV6Gn2JAfL0DRlI9mCIKYIEwgNEIpnS8AcBPEC4jOdG6qhsai78WvSr6x/11xm
	 nnJkhvJ9g6Xdynwkx+5XNr4aY7d3YwmWfj1ccj4ofwNgwXRALGGmZn+IlfBo+DFzA
	 XZS5IziTtlDuMT4rJ+2gOMf8OOhk+VVbvB7bsegfyP5rlLiIf7zWX025Bcq3BDLTH
	 NCfVdG5g4pUrmyL2+QuL56+Jv1HaqpPs/Z/mNHYjg3mfvUnwAIUqhLC5NUDX5f3RI
	 BGUM/ztHleJ4Aea6U3ZRu8tmN7zLuSRA3Y+RyeuF1e5EPzOcbeAk4Ee28krolnNuH
	 ODbrpFG58Q3SseJBgA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Mrfp8-1yJEUf3prg-00p7mu; Mon, 30
 Nov 2026 16:58:17 +0100
Message-ID: <eaf12453-3dcd-4e59-b201-dd42c45046b9@web.de>
Date: Mon, 30 Nov 2026 16:58:15 +0100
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
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
To: Julia Lawall <julia.lawall@inria.fr>, cocci@inria.fr
Cc: tools@kernel.org, kernel-janitors@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
 <3241c2f-7d9-f7e-d2f5-1e7980340c4@inria.fr>
 <992efd40-4f9f-48e3-83e8-ebff61c4f295@web.de>
 <2143c92c-6cd4-223-dea4-b8f4e6fa97b9@inria.fr>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <2143c92c-6cd4-223-dea4-b8f4e6fa97b9@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Bzil/5JLP9okdmq6k6WG/d4s+oDyA4eRKVDf0kGfpMo0ytg6tuc
 7ntWWoCS8rqtIFhcMjfNtzIG6rfk/BR1Zo5t2zbGvMMMPfhjaFt4nP72gg17ETy+VsNU36v
 dPKB/s0zzfVPGIaaR5ulywylPQusl1Wa8lwbWlpcZfaRB8HlmA4PpAQVs1Kqe4zuPJK7EVJ
 sQXTGJf5wK4BEUchf6fSA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:V2W8bIdeYvs=;AgqpbfGQ+1QqfjF0foRia2gzoQh
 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

>> Would you find the following SmPL script variant more appropriate for
>> efficient source code searches?
>>
>>
>> @display2@
>> expression e;
>> identifier i;
>> @@
>> (e =3D i(...)
>> |
>> *i(...)
>> );
>>
>>
>> Would you be looking for more advanced data constraints here?
>=20
> *i(...);
>=20
> seemed completely fine.  There is no need to consider the other contexts
> in which a funcion call can occur.
Will such information influence the incomplete software documentation any =
more?

Regards,
Markus
