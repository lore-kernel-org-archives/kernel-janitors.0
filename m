Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960281;
	b=dby/ww7VgHJIdVYzb11DMrw5E6VLWDA/dbJGpGKGAZVSfsN3mWJZQ3ufMmNJ3fL9lRVo
	 hI23EyM9btLz8SSxahuGVoE6vcC7sGp7T7BVCkfBLajEpaXHxdLai6gNV8f+ozbJE6RJ3
	 KiQSs56fZ3H8YbglKf1xtnZeYO9DAAHlTBOPQ/sgXbQg4lkEllUfA/D4pKNDZs3huO3Ff
	 ce2RA8sGvjJn/xLrCSEslvjS157d5upYaM/sFDKkLbugnLp04VXZJQyFd26ohUVSL+HyR
	 nyzPcOuxtKE3GkuVrYccVYKcQNgeMdSuAbPKcEAujRUXcaRNeh5iVy9V3gGonaUKiLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960281;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=SzUwHIdbGwtVuW28W14fcwN03An58Hfudauw4157XqY=;
	b=4wwUbIhGp1TAV7SwxxI6b2nyTagvkuF/Gwmn+6RCjJBj5q8czwdF+Sl+fBVJkyre6QdH
	 Ku2/p/fIqoOThNC/YrZcVIgfo+8lNOtZFJaaL5j8KQ+INbBDvehi5RUUitf2zX7TfQx2m
	 J2KfLVK5pBBSAlwHgVhLcx6pPuq8l29gF8OhSVwc6a2HYB4H8lRpHHAfszWustFPRcYzL
	 WwCvSRAqfCOCsQVTb75zeSd5Tl6uEuae8D6oDqS8L1zAMHWc4Zjq5YHYPY2OE5li2pvlm
	 ogkq16XDIAXs42lGHSS+6ZOAuuTkBYf2aSVXSYiZsM7/4oRJmFt+6D090q9IpUA1SBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=JBuNOkt9;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DB2606A337
	for <kernel-janitors@vger.kernel.org>; Tue, 22 Dec 2026 17:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DB2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=JBuNOkt9
DKIM2-Signature:  i=1; m=1; t=1797960278;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:a/Cuglv5urFwKIL+JYdt8A/RSbR/
   lx35jWzhNAPg02/Potq7k3KAb7PHfUOErjMiEECAEPgdNtrcnEHeLw0AqxDc5H5kOEEXYsEkaHl
   Uv2UivtbzWH3VxywvM+U0MRYgSz+6x70t9Gn3vtUtwK059Ido13lmGeJpDJIJ4Xx+HyMmNDWFmc
   cHdxocRfT6zySu5bVB2UDKywdr1eS3dLheTfKOduD9mY0y1lGXhdeKGskLSuN3jp0Kqamqgw2k/
   uSUXqe9HbMNCebMoWK9gRJCODA3VL22iUAT7cuDCq0xAN971IOLaJyIzuiTTWNQPWBUK2bHYHu7
   rUmbX4HTAm58qw==;
Message-Instance:  m=1;
 h=sha256:
   Uuqwe30tRQvN5S/DZkmE86iAHKePBAGSq+gccENWpNk=:
   zVS8egWREFsLNaNJkUqy5E28xGpqT+vyH9UTEzLt+Ag=,
  sha512:
   W5+2JfzKrtqiOUafkU4ezqfKQdzEGJtcqaj9wvYdeuJMxQ9dUf8GxZ5Gxgdw2V7wNCwXIrmQRmADxPmtDJ85DA==:
   VPmnb+OpASh9Tc4Kqv/T78VOOqzuElbh4g+8R5sa1xBiqJcCTuJM6Bv7lObQbKEA/2y7YiNX9y6kCDtSQk3QpA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797960249; x=1798565049; i=markus.elfring@web.de;
	bh=SzUwHIdbGwtVuW28W14fcwN03An58Hfudauw4157XqY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=JBuNOkt9AxPSjMTPbCorrcpIZGrBQdYiaOtXHjSfkZ86XxwdBVms7luWl9OdexZk
	 2g80n8J2X8OUwE2tpa0apfZYS7GFmsHcCoq3ubQX+PQj3jV9MQWvh82HFj5MkwdsA
	 paMI07QxV6fQ27Z4gQurUDx7hVMWKcTSPjFTs7yPzzlqC/XtXQ9X923HKU4lSmoPo
	 Vh4HJDXRjxKrIOYlC292o3P5aP3DR6fa6Eq1Gcovlu5d/tv2xnQb8nqGoz10zE7NR
	 Mvc4dThyjMBy6Fy+fDyocyxO5oo0XUlJYtuBKLmK4nZL9yjWUJ+XDbBqKPfbOyV19
	 HaqR5869CdNiCbMA0w==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MK574-1xw5NH22YQ-00Lybi; Tue, 22
 Dec 2026 18:24:09 +0100
Message-ID: <bd6d0b70-d267-4756-8260-b1b361c29251@web.de>
Date: Tue, 22 Dec 2026 18:24:05 +0100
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
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>, cocci@inria.fr
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>,
 Peter Zijlstra <peterz@infradead.org>,
 "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>,
 Thomas Gleixner <tglx@kernel.org>
References: <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
Subject: Re: [PATCH v2] scripts/coccinelle: add check for cpuhp state name
 suffixes
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:vfkdAAFsIE4U9TtvCp9TgSiaRERK3mN9U9D62ztmU+8s+XCvAUQ
 943bAfBG1e8Mf2QwAPR+3z8HDUwbF1amanOUlhwP/Ys3CnUqYjGnYBVb615VjN9nVAr3Q4U
 hDuZjx8gBg5mi2sR00W858dLW+kS7EcMN0oxGG7Mdw8HsBO/jzVghumSeCwI/TKBYgFg1sS
 Njdcy0GclU0fQqNT0wcCA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:gpaVfPjntvs=;uqrFtaMmNviOGfLSd/O5G/QT+Xi
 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
 Xc7vrihuqGNacGakUtAsE=

> Is Python usage not preferred for this?

Further case distinctions can be clarified better, can't they?


>                                                                 I would=
=20
> like to understand whether this cocci check is useful.

You invested some development efforts. Thus it seems that you would find
such a source code analysis approach helpful for you to some degree.
It is probably more challenging to achieve a wider application in a safe
and efficient way.

Regards,
Markus
