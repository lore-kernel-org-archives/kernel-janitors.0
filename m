Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114806;
	b=F+zaxdgDwioNIReZhGT30SaEHf1xySBX73pF/6+/dOhUHlWIk3/4KjDING4Oux1sbteI
	 //+jcOI7DdfJrWdwdP2zItQb9+UT/FX8FOhwbG7w3+40qEbDsIlWzXyyA2IRxMKZBefVZ
	 PhRsuDPBFOs5R+8qikcbJQeHejEnd+qi/n/ScKWFdo/vpZ5Mi3DAjUeA6b/hgsNoV1M6R
	 0rZlAXOW7kJtqpxZ6yLaLZP8Tdbt2OmyexvWElZ5vGr7rtX6ZIYFgvEKnzrUx3LdJHEKB
	 gOwdBtqkZlLbvwfyNzMvuRuQ/D8Er/rfGGqZxqPXnQHA0EiIhZwrMrjrrdcLof8tR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114806;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=zLF/+OFlx0xp0sH9h/INzFpQQVR9GFLSDNiTE3Xlxv8=;
	b=LFgHOsHb7faByWURQbTnnnm8/RD5by9wyCFVEIaw6G20INy37ECzYeu2tw9zeo0G6HL2
	 L05Sq4rH9HOvCHH1X35yP5P/rne2+Hz3jwDe+tY8NF30OZOi7QqYlm3Vfl2Sje2v/jm1J
	 /hR+l78Dkrto3xi4tQELpRoFaGIMug3MFvTuZR2gSGuhm9B4OkdKl3qeXAGkpTgQSc99d
	 fux5uPD5ZlPunEu0WhtI9fRUScHVVEa+Gc23vx/woESlbHzYJywAeBj+vynXPjFMsry51
	 lvXwxVp2wz11KJDvMO0JRqvBJZF3UJg0OqamSgiG6wud0PTrlIJUodWQ3jcvdOD12Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=oD9JLGne;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39331606A32D
	for <kernel-janitors@vger.kernel.org>; Tue,  1 Dec 2026 08:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39331606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=oD9JLGne
DKIM2-Signature:  i=1; m=1; t=1796114797;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:IUfDBZbgnxAy8wHqHQ67AW3zGo67
   +HR8mMmk5/8iEcYXCbBF9kw2uw6G4dMW9LGVii68Ki/ye+vQyBfMQcCb6vOH/056FP1exKoK7aM
   WrQC9tCCKkI6CxpPnHqubRI2e+v7uDblnubmNFFzLrAAxiSqqyYqSRcCGKs3j7qxPbOURdk+fzq
   LjbFHQ+DMbUbsKqbTOhPcZPJITOOweAZ7tmxOtnYOqux53vNxgnNH24ep5Qwd0bQAQb2rh6qxUz
   V8yKMzIcmjySPYFfqCZb1GTVIQvFWZUHNDKPoqOAg+BxZnsAN0mMIzLv9bw026xSupSH2DO5hxs
   kD2R9WiLHuoEsw==;
Message-Instance:  m=1;
 h=sha256:
   M/ks1aVt55ymPUQcT69RFPYzIImIJm3TuYlq12pIrYk=:
   zLF/+OFlx0xp0sH9h/INzFpQQVR9GFLSDNiTE3Xlxv8=,
  sha512:
   nzROzMmdrpzr4NdMOSt/6SZn0D3wUIKK7hHVIKGPkc4VTDtcYuuduVa9hrpbsXFoCnFwqCU/+WVgMISCb08UMA==:
   8DXSDEZWewHymRMaD49WeTXnzGCKDESQX2MZFYluWpVGIyB5RP7rseyxITObvo1YklDO9l9fNhov9uJ6E4hb0g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796114797; x=1796719597; i=markus.elfring@web.de;
	bh=zLF/+OFlx0xp0sH9h/INzFpQQVR9GFLSDNiTE3Xlxv8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=oD9JLGneDV3iP9vEXK9nB+jwRKetAGufBvfCyMNFurNeZkTcVQYl4gvyKz0boSCD
	 V545iY5N4jvkMCVPVmgE1TpK/a7Pr9hp6fDh6KTnu/pgkSO+le1r7rTLE2EqzawUj
	 5oRjNMT7m9Z1tSikee97D0i6Swkcj9RJrarBB7LYv/ARpdAEgAvYy9+schQJwRpKJ
	 7Xw86pBZkCNF5uRRPw19jM9r2383Ch/Z2URZJna77ctdJwJLaZs7jIhWdfw5uy2KX
	 Lhsrc/mbdEYNp7SNUJ0RA7wQvbvk5Gcwyt7eRyYv9v+HekZyTb+cA3wXrAOO/m+jf
	 A+WbJ1KtGLGy1rA+fw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MbkSI-1y3WSI3QPm-00ZwS3; Tue, 01
 Dec 2026 09:46:36 +0100
Message-ID: <616cf74d-9ffd-448c-b869-ce985f06d8b5@web.de>
Date: Tue, 1 Dec 2026 09:46:20 +0100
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
X-Provags-ID: V03:K1:JxENc4venMftKtYEVqzswoeJ1FBtsP0fo7ozsuolCwaV1YelJVh
 aFRRwW6I/pP4Pe4shig4zZxcO6ivjETvpVu2GehRBJhc/KGgrqc1Unr3BgUf1YW34MII7Sg
 piJQBo0QMJMd431zLZ6I9sSF620JZLvu34Ub4ZE7es1tiJt7FTplssn8l57fFcXT05Xsjmy
 tiUAaocfUx6vkY7I1dHMw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:90w+A0dMgNM=;mD/8qa1swq3YmDPVvmjpSuu3yMR
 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

> CWE-252: Unchecked Return Value

Would it become helpful to add the annotation =E2=80=9C__must_check=E2=80=
=9D to any more programming interfaces?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/compiler_at=
tributes.h#L374-L377

Would you become overwhelmed by corresponding compilation warnings (or eve=
n error messages)?

Regards,
Markus
