Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140965;
	b=2Lq8Ho5PChfLz6V+wLWkq5kxrkwB+Ffhcfgr7jRtmUDiJkSGOpaWbAu37qYn9FPMRdps
	 GV4dFNGZ+E+sHJoKoQ8TJN8Eym57ppEW60lE6O2lN/nZ3/nuBVgRMojlOnkdJxX4vh4QA
	 Pfd4/lDRT7xn10GGjzfhmmisTsS/mqknMBz3pt/mlt0fXNSn5u5l5MAbed2xLivIdxIFK
	 Gny4+IMyKXA3IS2n+mSK4x0W7QUR4CG/N/Lrq4wTkRnVuzAuKjOpPra3GKONjC/c3m2Za
	 S6ZJXzQIYXyrY5MKf5qEgkwNnuF+ozI50Myu1wtUky3TC5DCEmWiTZZOzJvaUJ8hh+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140965;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=bng1AU2buFmBRQtQY2HFPo9Kxik7gK90FXqRGk7lsXI=;
	b=u5wtuYNx1836ltEYqoWOSqpDSVmIGyYJwdSgCgrmsuOScSeaYkm/8s3WUzCXM7jsJb8O
	 FSLyHijqB3VSLe2otuItJhELI1OP6kTKZDVu/7CBEPXFNarH/tpfUYZtgvqc6h7TXZqRk
	 3Mmw5AsHvJBBJvAV6t9iSbER6T9aoR69x1EKuxIqoqEjVbqocOqX4dhff6d685wP+yrk1
	 GPD7o5sZlBIPuU/uR2FF+qrPeOOA46j6+xosFUzRWV3QHQFgChzPyLkhyRZkqhAnUbCeX
	 d3ExeusqTnaVhpFIyCPxFAGMaopH/84KvREzatycKNZkoBjOI/xdQzFH6uj/UxuIk1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=mIhrhiNm;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD47606A31A
	for <kernel-janitors@vger.kernel.org>; Thu, 24 Dec 2026 19:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=mIhrhiNm
DKIM2-Signature:  i=1; m=1; t=1798140962;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:aZlHoYjONOS7MqQ1ur9Bbxg8d1Rr
   6vtB0h73P20xsTGnKwethPJ5Aktu3exb0dcPdIXmd9Snk7t21SRTng2Hoxh2jBFpb6VUBvqzNRT
   EiIKQYx6LEbm3GMUZEFmSc47x07/v6yAtbmdgtzX+xU53GiW3ET4Jwp54BDv13221CfO2hoKndW
   5M2J4Cr7bascaPtA1IWxSsuxEXCyL3QLDepKERrHlzOp+6SSP91kVdjUEibWdoB8CmpPRZuiTqO
   hEBFkhW+2S5CCJxpcECR3Qmd213jvo8Myol8VC5vWQG7MYL/af8X8aczySAb1Bn0zwIHwA2wZm2
   XbgS28+bSmroEg==;
Message-Instance:  m=1;
 h=sha256:
   AyLtG+Iue3/tx+tOwaE4p5aeNPuJUW8OtypIFr0x8+0=:
   3Zaia1rXjbbp/uBIUnucm99R3dc7puBcS9GT8dF+ImM=,
  sha512:
   mMX2XieDIgFiVDx+zx/wNMitiXMIc+7ttUakSSI7wiVMqZVuFCYpYGFQxHRq00Ida5vrzBwa5ltbGiJzZ0rjxw==:
   Rj+jT5IU5wz3socxIoEYhgbVgirQb4ieJQRCkAVOQI4iKk+3dMyC/rMAiLHT0qpkgdxhTIE3V8d6G0Q3SpcBJw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798140946; x=1798745746; i=markus.elfring@web.de;
	bh=bng1AU2buFmBRQtQY2HFPo9Kxik7gK90FXqRGk7lsXI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=mIhrhiNmutUPJtzJL6BHKC+KfVumtgJ4b0u3hmpf8PZ2p9p4sYE0a153MrxrcLkO
	 Ez9aZcbPewSy36GxlESDJWv9JacSC01Ct9OyldSSJ2/pRUSVqjDJ+YdXc7VmffGKK
	 uVnXeGaBO8EFpuwiVpQhNA8y+t1LjT30vgyCCH5C05TIsXWaBq5k0htl2wfcK+bCu
	 +1709T9K07Vj6vb11zTAXrDeuNN2RglIVn64Cm9tzp9k13Gb7k9fUXJssZKN8jeOg
	 DgdLg0tBzZ/FzfiNn6XmjfDCogWU8hahkXTqqh9jZx4XAoJgF1dClgcP6Sof0+y4C
	 Lz/Tt5cCSbLnDlim2Q==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MqIFD-1yBygz1kvr-00lXnX; Thu, 24
 Dec 2026 20:35:46 +0100
Message-ID: <6b3d16b0-103b-4f06-81c2-f5bfcae1a1cb@web.de>
Date: Thu, 24 Dec 2026 20:35:44 +0100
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
To: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>
Cc: Vyacheslav Yurkov <uvv.mail@gmail.com>,
 LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261224-feature-timeout-ip-v4-2-aa195b1a6542@bruker.com>
Subject: Re: [PATCH v4 2/2] bus: Add Altera AXI Timeout Bridge driver
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261224-feature-timeout-ip-v4-2-aa195b1a6542@bruker.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:vzbmh4T1gxryofOyTg5Wlw3c4eG7RR/VdXT2Yd5c+rScgSF0ySh
 yZpfmv5bqZt+iUSHS5GOfKwvnN18ReIah/dBGfoe+d4Uu1GK50hLWbJ7Y+1BJB66fDg+QJg
 LcdNtS0NAk49o2Vnbuavc8hv3vH0meXsOLNWdQBPjBMOVApCv+ELhp4MCfcVbUwGAjF4Rle
 8dyazj95Eb/tFEu4YfMWg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+6T2CNVsb44=;YfGQb0T42FC+q+zIOoFCO6le2sB
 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
 Mt0=

=E2=80=A6
> +++ b/drivers/bus/altera-timeout-bridge.c
> @@ -0,0 +1,184 @@
=E2=80=A6
> +static ssize_t last_timeout_address_show(struct device *dev,
> +					 struct device_attribute *attr,
> +					 char *buf)
> +{
=E2=80=A6
> +	spin_lock_irqsave(&driver_data->lock, flags);
> +	addr =3D driver_data->last_timeout_address;
> +	spin_unlock_irqrestore(&driver_data->lock, flags);
> +
> +	return sysfs_emit(buf, "0x%016llx\n", addr);
> +}
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(spinlock_irqsave, &driver_data->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus
