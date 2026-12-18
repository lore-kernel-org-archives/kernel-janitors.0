Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589878;
	b=L1gv6lnek0wkvu59qbec6yzCPvtIdpY/5ch2xA7JyPlYAxAKNzh3+2tSA/CwaJdSo9Et
	 D3EiJumFianlckmmD55kJQdM3xZRNo+WG2WHVFepAeSt2I3NXwVUJbw+UxbJU9cI+kuMv
	 DdxcK8XvvOPZGgE+OGJoI9TwecDzv9iaLS+5/1M4dpgn3ZM9hIbwTmSLgsfgAK/WyKaFq
	 yAdFwgTuERJFe2lkBs6N/vYAI0d3r6wn5tclwkE0Oj4fCKOcyVkh4wVXSG/iW9V5P1eV8
	 iWeSmWj/BGByR71q+M+PLYIY/WXLpsgxvO+SNc0u0/6Y+eMjj0gHhcYOcZqcalDW7cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589878;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=D0mX7+eiZghD/EFY/yB+Sh5OCLTyCwSLkXJA+I5cVtg=;
	b=w9yeJNBXOIe+uF3c2xAPENJ+YL8IxDg0eXIG95esFDR846dyNwqPBigKdSosZPvc4ngA
	 M7TMptAzBU8G00RPbDJh6r9CXkitfhlTLZ9+2/kRFtIoUXC/S76j1KI2Ry8kvcERoKJ73
	 nCTrsCN9tP5DVaZdXDBg0r3kLv2YnNnFKhRTi1TMb95UN/fpVj3cRgJu5JmXJ90hb9Szo
	 T+Pk+/PbgDxcEojjjKccczGY32w9sfqQ3aMitQf1fvIxcKLVe13CSWg8gdobzMZjwsr4N
	 VctAsNbyA4k8gxYo1nttS5hENFrqnCVWqmkhR4KUR0aFDscyVl4Gm3NatIcLujoVQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=PyQMeWsM;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0095606A32D
	for <kernel-janitors@vger.kernel.org>; Fri, 18 Dec 2026 10:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0095606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=PyQMeWsM
DKIM2-Signature:  i=1; m=1; t=1797589875;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:KDe7gbiw+1K8+14LT3J/PaOiHe7E
   YrWr4+CpWkWXV1XIK3sInhmv1zpeeK2hog0mkyqsZdoumqPhuB4qlqvPVO7H5ozHlKm7+hW6XSa
   snupGtb22JqsQNNctdNR6TekdfI8EwKxdUvgGw0AI3Mkg4qM+WlLaWvv81lTAgS3PcYKEvuEh91
   03aawWqb9iVd2Jox/Hxv358EiUTkhBvoEupPZgu9unG2OzXdvE/+MaEebMi/mylUHS08H4onowF
   S/19hyCaGbO+8FvcZuYeMvMxj9gUc58EChv9tsUbAMjxa0NqWivdu9qUUgWefJ60quFZLWiFs4F
   pGoKHMmc6WLqpg==;
Message-Instance:  m=1;
 h=sha256:
   dKTqMXsfz1GMjIL11bmaXIR0tnultmXaTPCU5KS157A=:
   Fsx7yOgbVR2R5lBLiMmafGd9Z7L4eRUGNRczF0lzUVY=,
  sha512:
   Wz9L71wbMubqMPOiDhDvmYSjXgeLGnY4e/wq/nY1tyOJ/GH1Vm5dyhjtTG3aMJRFomZ83Hdd87iXPWl9gZQwUg==:
   QK/eP0MxR+TiCFOL6J06Mmhf8PgAEoPE10+YpH5o1vyzNQJySfJghApxT3CwNlewN+6TJILU26pUihNw9xQNeA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797589847; x=1798194647; i=markus.elfring@web.de;
	bh=D0mX7+eiZghD/EFY/yB+Sh5OCLTyCwSLkXJA+I5cVtg=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=PyQMeWsMjjKv3vSxm9Kn+TX5BTrjNSc7aa7/BywE4yPn8j2AlL6+lzk6V5T4diHA
	 NDRt4G5jBzFPbgWQsiHKogo0wDTsTbcGKxDNw7IrX0ZMTY+ba3Clan1tBd2F4O2L5
	 qY8Nga4CueX3dt9HOQ5bvl3VI2JwQra86t2GC70uAlmDK6Y/TRZE+n2UsitbiNPjj
	 Zz7UjRkf/xdpBHSuu+gE8b8zOEPlWdAyzsqw5moXwX9J3ONxOWOIrSpdJeWhzvgq6
	 QD7WJeb5mBOLv1vJPGUikw5rj2IqOrT54qc0s9gKk9kllKJw5XB4IkZnpsXAkl1zs
	 Hl0rXLFPSOGY2JfjMw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M76bb-1xkHrE1tst-0005Az; Fri, 18
 Dec 2026 11:30:47 +0100
Message-ID: <fd9dc38e-94c2-44a2-97bf-517021310808@web.de>
Date: Fri, 18 Dec 2026 11:30:36 +0100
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
To: Yang Luohan <ylh440104@gmail.com>, netdev@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Paul Fertser <fercerpav@gmail.com>,
 Samuel Mendoza-Jonas <sam@mendozajonas.com>, Simon Horman
 <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261218092124.1001-1-ylh440104@gmail.com>
Subject: Re: [PATCH net] net/ncsi: fix use-after-free in generic netlink query
 path
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261218092124.1001-1-ylh440104@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:LaX5jL9dPferWpV1KDsOsgK11AqGVmRbrnLhi1OHFUdwRilNvlI
 HEDIpL1ltwy6j6W41YB4Ay1KHT/hM+qCuUndSB5hVCLLVMDoz0p0XYdZTkLKlPSM+Hl+KSF
 P29nHzFUqwXfZrR/pjY5PIuWzgV0o2Y1XSNNFDuqzBOEU2GdE3tDwXO9E2gsyWLHG5v1bTP
 sQskM9KEgHJfRbMrHv5eA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:6QdFPTX6tyM=;vGh1FECtqHosqOeCB0vQ2h9Ppby
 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

=E2=80=A6
> +++ b/net/ncsi/ncsi-netlink.c
=E2=80=A6
> @@ -190,6 +196,7 @@

I wonder why no comments were generated into such diff hunk information.


>  	attr =3D nla_nest_start_noflag(skb, NCSI_ATTR_PACKAGE_LIST);
>  	if (!attr) {
>  		kfree_skb(skb);
> +		ncsi_dev_priv_put(ndp);
>  		return -EMSGSIZE;
>  	}
>  	rc =3D ncsi_write_package_info(skb, ndp, package_id);
=E2=80=A6

I suggest to avoid a bit of duplicate source code by using a corresponding=
 goto chain.
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/coding-style.rst?h=3Dv7.4-rc7#n526

https://elixir.bootlin.com/linux/v7.4-rc4/source/net/ncsi/ncsi-netlink.c#L=
154-L210

Regards,
Markus
