Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187845;
	b=RUo5/pKcLqqIZIdcNhkWdv9eAU/XyfDDcSiBU7JEF6vlTwWpJLK0NabsqrINmgZ4MIwg
	 7DYZjF3RIavNNJvrJ2AFF05LvhuPoKOupC0TGCg58HcBer+1M4if4ei2TDVIj6A9oV9fI
	 +Z4sSthgszg5Mw8Ywkwv8Aa9jarDAZ2XME27Uyoztn11vlAFzWrdix7/N7hqqN1Ow8TPr
	 oou4bD179ejmf/twFvf5hZdm8aEFQd7pG6YUG8UXI+uMIkirLYFl0/MwONLswB1hrnhjy
	 4T7Is/QK4zbeVLlgZjj7qHicZWENfaBVc9gy6oWe0mYHjFm04ztlZHap0uvL9OaeT0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187845;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=OgHkWdKwF8Je3RaqkdohJ5XV/8ak2oVsj5sy7onpqoE=;
	b=XnjQ5s+F943xEd6DCcBmz2Thp9SMfgG+g6zGjIRviWGw3SZTieEquaBtba6jaqHd0GOg
	 ke5ay0UVaVbF5kWBYC50ANuL/nel/DWtaelvNWqGI8aSUaid7mmRtNWjPnMY2+srUNqAb
	 6FyoK8OS+xz9mOBk/HUW5/r3pvBq0IFudKiaJiDqtRcOkL08FrhOw0yQDKCgWecugvA8h
	 JclhtkQHKvDHU0Ov4q8x5KeQff0JvkhQoCsXNTSyCfw/N3HvzavD81zOx3B5t3DGFDHWZ
	 kPztLEScq+/azsW8NSFRQ8jxp8PQTSM3TA/4sz4v5ckfFmKI72tzzPEU1JkLcRSllQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ZH2dqMia;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90085606A322
	for <kernel-janitors@vger.kernel.org>; Fri, 25 Dec 2026 08:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90085606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ZH2dqMia
DKIM2-Signature:  i=1; m=1; t=1798187836;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:iVj7wfOn+Q/JRLXvIY2wlBHGMgmx
   2u2OrRtcBjPrYk8vh3jZAHBae7RsSJWZcvXUzMRsFDtXoouzqma19prZ+L2iEdQOKzPMkeVveHL
   vmpYBsni6ZySBG50TJIj8XkbDPBA8WpmnXuQ3QjZt2w0zq3gPni6HjgNrLJKzWAFc7K7FTCFA1N
   7ZmuvBInhptCdYD9ZAb4hQIzEbU4NPeNvTY1KWIfeX23S+RhKaJDXSkc1KygjYw75xLUuvbY9gt
   /AIwIcEuRXWlBSPeKCjRYpf/7LAA7MSI5WXBhP9n1HgZZN9qLYzQsJAMyfhgvYDsiwqZQ9zmstT
   20JjRF78RIiydw==;
Message-Instance:  m=1;
 h=sha256:
   d5n8CBCMMTJVKvna+3PXa8bJ1PTkgAfnClR6Prq+GfE=:
   wUSIPHRBOBOXVNAZ+tojhIHMC/1ruCdLTOMtEkdyYRI=,
  sha512:
   WmBblKz7hOqHVH0ynhgBdFe4dLRCAn6hrvc0HYHjn/6ADZIZ5z/cau7Nuqc+7HGApB7C8A0vEG6vz7BYj0NKSQ==:
   y8h4KUT5BFToakuf6yTHMEuPY6QwPkTWx3ioMfsf9EIPGFgJ/1K4NQjPjduBbwcEeqs9Ux9n9dKmJucB0hBJmw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798187836; x=1798792636; i=markus.elfring@web.de;
	bh=OgHkWdKwF8Je3RaqkdohJ5XV/8ak2oVsj5sy7onpqoE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ZH2dqMiaW4LiCpZF9Werc4ZODu9x1hXtHpsPoEFemQplDt4kcxbGWagN+gbFXkvO
	 8ECOnoBltNQzR9ufZX8MOecIlBFxyvUTp9235hBU+E9ZWKCWfCvqYMNsoOVINYUUw
	 prxZiDrDohocbnJcfgST4zV3wTVK7VRwO9iNPGxVAGMFf1UwsBpGcWMoSqT0PfUkS
	 BTYjpR3uru60VskuZdBKp181sVX44dlsSxtg8iz8stxPStLMkPWVy9Soskt/qqos/
	 LWN9DmgXrV7XlD6P4R47jGu1g21QXl6BkqIgmjmRjF+4XE1wp7n+Q8K3tuZLg25oI
	 YjVnOXR/Er32V2AETw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1N1uAl-1yNFNV0jLV-014RXm; Fri, 25
 Dec 2026 09:37:16 +0100
Message-ID: <abde324d-2608-4c00-a589-cf06515e325d@web.de>
Date: Fri, 25 Dec 2026 09:37:04 +0100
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
Subject: Re: [PATCH v5 net] net/ncsi: fix use-after-free in generic netlink
 query path
To: Yang Luohan <ylh440104@gmail.com>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Paul Fertser <fercerpav@gmail.com>,
 Samuel Mendoza-Jonas <sam@mendozajonas.com>, Simon Horman
 <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225015331.7001-1-ylh440104@gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261225015331.7001-1-ylh440104@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:8vVbi51GtxuJDbYM2Wy7PcbJ1qxD/+0cn7RS136pPC2hyWYRhbQ
 TIKNp8IyiTpAFFcFuuqCtlUl2qEC/cZYTN3JA9wntjMpueazfDgrREV4iXicAhlBlNgoue4
 KVNpPYR+dKJH+dDWcywOScVQWmPw21XxuS5Qf7pJmBEp73sgNgT/N/Hw+95FYX1JCjatucd
 DfHWsGRWN7KcF6AHTvYWA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:3SbgBeDWJCk=;VrcuE2MQIN1LSKrgiNoN55i0maA
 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
 sv/wuPVVqwrw=

=E2=80=A6
> ---
> Changes in v5:
>  - assign the error codes at error labels instead of duplicating the
>    assignments in each error branch (suggested by Markus Elfring)
=E2=80=A6

Thanks that you tried to integrate another development idea.
Corresponding refinements would be needed.


=E2=80=A6
> +++ b/net/ncsi/ncsi-netlink.c
=E2=80=A6
> @@ -175,38 +179,44 @@ static int ncsi_pkg_info_nl(struct sk_bu
=E2=80=A6
> -	if (!hdr) {
> -		kfree_skb(skb);
> -		return -EMSGSIZE;
> -	}
> +	if (!hdr)
> +		goto err_msg;
=E2=80=A6
> -	if (!attr) {
> -		kfree_skb(skb);
> -		return -EMSGSIZE;
> -	}
> -	rc =3D ncsi_write_package_info(skb, ndp, package_id);
> +	if (!attr)
> +		goto err_msg;
=E2=80=A6
> +put_ndp:
> +	ncsi_dev_priv_put(ndp);
>  	return rc;
> +
> +out_free:
> +	kfree_skb(skb);
> +	goto put_ndp;
> +
> +err_msg:
> +	rc =3D -EMSGSIZE;
> +	goto out_free;
>  }=E2=80=A6

Why did you choose an extra backward jump here?


Would the following source code variant be nicer (for a while)?

e_size:
	rc =3D -EMSGSIZE;
free_skb:
	kfree_skb(skb);
	goto put_ndp;


Regards,
Markus



