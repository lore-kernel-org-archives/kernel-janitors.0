Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126438;
	b=gg9xtb6u787JjMo78HOh3aCb+Jk/A+RTxxJCScthm5sNiVjhPZ0jt39jT4ueRnL1yQHy
	 b4dAWSr9QwGZupMvtLmBpR5AvBpG8BuNNP97fYDwlE6S7EZ/K3f3LrMb7ZZnCcmcK0bOV
	 oFNzU2f4blugwftBbJoPa11R1yVJfSTaN4cPbBlgnls84oQGCXuawI27BwJz64uqFs+vk
	 +lYYmCYZhOsU9ARahMfp5A1g/3vPxxO0mltpSxHlXbkZl7/jRGo11kQnEbu3JixOMoBZl
	 FzriRplM/poG2QZYDems5Rkai9v95iFFpKsPd4caBPxi+9Xs0WGmBYr14OgFxkA0TMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126438;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=EDafBYPt5vpnN9NufbQNP7XLtXmKBU+gjefQwtLlnPk=;
	b=G6rWTQSikgc4XyQK1hjePux5EFBRB5BUgTI4F9iLKbSnG29eU62O4rW3zrxjTow8VXGr
	 EZeASvd9Ve2lrZE6PuYyOXj+xkBpw8KryEhETvokbN2pNR2sqOEYf9O/uaUmmzCplgrXg
	 S6VXgsrzaz3A6w73PyvyPhQXtGglgMq3i4SFG9d3dhwQvohxkSjIW+XYCaEUZyXJQTUZO
	 BW1Ht5imqRPWwsMbqTA/+YKq0OOGgZi+5icgqPeN6VpBH6Slesh2IJ3hTJxnphNCYm/MO
	 kF6myzts58VWGAgxjT8ZtRjE0sfyPz7zWk6cFgtQf9JIlIuAA76F6+2LG1Hyx8MjpRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=LaRL1awv;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E60606A31A
	for <kernel-janitors@vger.kernel.org>; Tue,  1 Dec 2026 12:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=LaRL1awv
DKIM2-Signature:  i=1; m=1; t=1796126429;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:uhEgZAOwotzm/SlT+8buZq5cPij0
   brX5149sR4NJ4id9503AYomF9PuzrlIEiJX4Z+UCBUgLziEM3e4tcJdG/LqVJ/NCSGKlwL7w6cA
   48SNB1gGnl4pSuqB8cNHdNZXfZVWm2CCkn+/JtYOVd2kf7xpz9iOJDlU8DN/TPc+OKOuwXXig27
   katddxMX7x8oERO/Qz1ATYy0oqs1edxFA83J3RmoywSKPW5ROjJrELgvyn0fCnGj+MoC+AOyxVD
   VIzUxx9DyzlR53jZCbsWnbVSYH3mnlci8Tm4F2UvyGZlufWg0s9wgqUE7b6JKEwvTdz/GKVsniy
   7jXOU8tUD/19NA==;
Message-Instance:  m=1;
 h=sha256:
   Hy6TDqshzbB59f3g2iB0EVUWAnaeX15ahqM07GA94TM=:
   EDafBYPt5vpnN9NufbQNP7XLtXmKBU+gjefQwtLlnPk=,
  sha512:
   MXBUbXe2DjNazr+2EGkKSlC2CHawtVzcYuYCKnoFaNceF9gQkwLARsWLIkdfobEoWUIvfobg+YoSMtX78KtQ2A==:
   lDSRQYTyDXWJpWXso0gi6RaILiPJ9zxo7HxQU8+fg2Ab7FczGo7a0fYRiKhI46k6x8B2YCLLCgn39zsVPGTY4Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796126428; x=1796731228; i=markus.elfring@web.de;
	bh=EDafBYPt5vpnN9NufbQNP7XLtXmKBU+gjefQwtLlnPk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=LaRL1awvfBkSd0YlxVZaqQMp4DD2i1HXzzQDbYpyj+wR4JIwHrVWmP2ipP6ydh7C
	 HDtT5yS2qnqt5tmCvFFA0Mv1VDkyA7BO53tX6gzMb0FQ6+3FBluRFPSPhIfyOZOvM
	 55gqhfj4MvJuIkP6ntHl37aY/iEQJ5HmHQ4pHv+0aO61ORc2geQ8pqzaaTwkTAxbQ
	 vC9DvwAjGlHtwAhy51LjjKfQKvZTIe0phTzJKEhZxO8XkY/EgrsRo38ae2P2x9DZ2
	 ppEprp7GWab+l7lQf6s5fnOA3iYLo0zUdhm4Ew882rPW/MzCRXI67Ea0KYKPbZqxW
	 lvZk5G2n8SxOcVJdOQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MyNwk-1yQB042fwy-00vc58; Tue, 01
 Dec 2026 13:00:28 +0100
Message-ID: <31f114eb-f7bc-4160-bf05-3229980c951f@web.de>
Date: Tue, 1 Dec 2026 13:00:17 +0100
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
X-Provags-ID: V03:K1:aED/6hrTmIVmuUta3OrjUfeliAzfUQPeUBi0/PYoOemUcyni/U9
 uGwdNRRB0obXjVDY/kKGDrNEdSqIhWSRW7UrQrmJ9Kv6lml8lJ2HfKfiDOXY09Fa3MUJqb2
 RBbAQC5hoBvemv6oQaqB+0LZVcbyahsD4LnwMCVfuXZ8zPD4uxmS5BSnFdwj324o/MVxtev
 h9Wc0w8O0VQL/+FwqP3FQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:gweQYSza4aM=;3vKA04lPWHj8GZDfHYDeaykocIr
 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

> CWE-252: Unchecked Return Value

How will development interests evolve further if it could be determined al=
so
with the help of another script variant (like the following) for the seman=
tic
patch language that the software =E2=80=9CLinux next-20261130=E2=80=9D con=
tains unchecked
function calls in 24 source files according to a single selected identifie=
r?

@display@
@@
*devm_pm_runtime_enable(...);


How can such information be integrated better into coccicheck script varia=
tions?

Regards,
Markus
