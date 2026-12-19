Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671245;
	b=oU63EMbjJiu1JZRij9cshCxlbE/lNGoVeR4+4eIdcDHHqKsAorns/az4uYl1ryuZKdP/
	 cx5XbXBT2N7gt5+X9vMiyV0ubWuvP2TTCTxLrLw/G2Lt0Ka8MlSHX3RdH9vx6wQqM1kcf
	 wBb1gr3Z6nq32SQsmNlEv46fHAj/yKtvEe2S2gl61dXzpstTXpe5J1RK+0zyii7v9xO+1
	 /o96V98bsZsh6/QeMmdDyCT+vYeP2Llc6Q42bfNEocJA4Wj3eDv0IopVi6jIEFImXADaK
	 Rs6/V7Jw0oHvbxu8ZosMoHwTx8wXOD3yQt5Ve0TcAyvxL/EzlekLQJ0sdAC+mqRba7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671245;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=RvckjriRVtZGvUJGYSBe/U1vZrDYDw+Jln00CsnbW00=;
	b=MF7ShGl/ig5kl6fTWjIzYKLeZ332UiuffUHujscbQosRb2X/RbLsrIStL7xdXA6lSZ3z
	 Uov+EYea99yjIv4n5knIruENywvtm9s3+GoLeJ0YW9DGNA8zD7L/v1dq3w5tS88+t2lNJ
	 42l6CtUKuD0H9VAaWA+C5IUZTAOyRZbr3/1EvT9ev87UyrpRo4HT0RfzK2+0arozM/Hck
	 eM0J1qXX9RcRC08QLP64PeXVwa/JGx6dIzkEToat/xiGaZIQ9Pp3KAqb5NpKTho4Gtyqt
	 H02UZUO08pYr6F0Te9Pf+L0+ctVJgV5Mq2NKKnwYZIwcxS4ZGiZXVzYwNOxveO2lcuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="TBoy/Ygb";
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9F3606A32F
	for <kernel-janitors@vger.kernel.org>; Sat, 19 Dec 2026 09:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9F3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=TBoy/Ygb
DKIM2-Signature:  i=1; m=1; t=1797671236;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:hVumKQ4rQUO6Tm93/srlKnQquFop
   ImxIuiB8RwT4nHh/zNzpCpZ1JgvhrhlZirRpS6NkSODgH05zMOJ6LgQwScTEFnnYGhrTko74Khi
   l54Mg4IeOyhH8feWYkXwL1vBELA245D7Kn1dxv5WnsbNC2IMx4HDCY2YNyMXHOe/vZil6t+ZqN2
   yoIRAzKcdygqlzfAOEfhm0DqVWMUJwxxrGRohTVu6NQFOMG+vVvl/gqeMCoVzLvFkDHivz1YTFY
   nqKsC9wgWYgqx+L2bwdYrYMwRj+zE3cMG5m829LOENqaS7PgQheRXJt0Xqoohl4Y4KUr4VXmj+3
   5P0irnM9vZZeRA==;
Message-Instance:  m=1;
 h=sha256:
   0prZVAcvR9+jlH3on9qMYxBuwaSx0O+bCTcbd1zUUU0=:
   2rDiaumI10+QIpHXdvrlKXFhZqPr/jUHRKKsShrTOMQ=,
  sha512:
   HNVmxBDDo/eSvk2p3LPTeiO6ZO4A2UolULRCTs+7tQunxgcrQ+3rlp2BgBFmyknT3ZKwvbPVFj7S4+KkmMO5Gg==:
   7dTdB8fpNCzxhhxd/+5Q9vrK68dBuo7wkYTa9dofle+IFnCrMAO2ZDiYmYdkSI2gYIX+jO9AbRwZvi+eJs+opg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797671213; x=1798276013; i=markus.elfring@web.de;
	bh=RvckjriRVtZGvUJGYSBe/U1vZrDYDw+Jln00CsnbW00=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=TBoy/Ygb3KevonDmQq6b3yKEce4QDRRVJm/uE1sQ+j6l+Ixvz3lNmomkvsutnE4c
	 WcJMqa43VRL/ijRwwUWvl5Nkd51tzZIlc8gfklvGWlKyad7gtkTgBr56HegmCMXvE
	 NuXW7Yd62BHAPFy20t66ybwYLqsHwfoR4kAs+nYXYtUe4A8sg03CpI3V7/extpHBK
	 Oh9pkv5t/JsCbSeJGfJBhj2Skj8GkZpONem9lQ6Ia8di3/pJ3uhqjbfBtV0NenXB6
	 aPvfA+zcjiMcZYkwGySmDNVsO0X3Jk3Hev9fR7F47EqCRkOcFZ4Ycn8lfKC5CbkFq
	 Qc47NDkQTeq+IetXeA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MCGWe-1xVWzm2WJO-00Adbw; Sat, 19
 Dec 2026 10:06:52 +0100
Message-ID: <8c0fb27f-590c-4e8b-a16b-f254d0dcb80e@web.de>
Date: Sat, 19 Dec 2026 10:06:50 +0100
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
Subject: Re: [PATCH v2 net] net/ncsi: fix use-after-free in generic netlink
 query path
To: Yang Luohan <ylh440104@gmail.com>, netdev@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Paul Fertser <fercerpav@gmail.com>,
 Samuel Mendoza-Jonas <sam@mendozajonas.com>, Simon Horman
 <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261219040205.3001-1-ylh440104@gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261219040205.3001-1-ylh440104@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ojc6kTPQQa4GZWrartLR3UHHcRnm8XwO+ViEeuFB1M//f0U14lV
 +1nEcdGxqY2mIjVrtmsuuVY1nT+KADfmL1evQSzV0fygWQsAa3KKsP0qQqBIOXHi0yUNZjD
 BKTP967z2K7QLb0ameVVHw32RJXzzgADAaqXl/vkgz011fgOb7BwX6YP5YBOXWdKiaEbgze
 qnZFV5F2P7zZkuBsIH+Cg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:wlOSeyd+pD0=;IJT97n5SkRZGzZLTUMYnp+90jU6
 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
 4l6bTh2m6wicW+yIBuwxeyxJ6q6TbZnkN

=E2=80=A6
> ---
> Changes in v2:
>  - use goto chains for the reference cleanup in the error paths of
>    ncsi_pkg_info_nl(), ncsi_pkg_info_all_nl(), ncsi_set_interface_nl()
>    and ncsi_set_channel_mask_nl() (suggested by Markus Elfring)
=E2=80=A6
> +++ b/net/ncsi/ncsi-netlink.c
=E2=80=A6
> @@ -174,39 +178,41 @@
>  	if (!ndp)
>  		return -ENODEV;
> =20
> +	rc =3D -ENOMEM;
>  	skb =3D genlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
>  	if (!skb)
> -		return -ENOMEM;
> +		goto out;
> =20
> +	rc =3D -EMSGSIZE;
>  	hdr =3D genlmsg_put(skb, info->snd_portid, info->snd_seq,
>  			  &ncsi_genl_family, 0, NCSI_CMD_PKG_INFO);

How do you think about to move such error code assignments to other source=
 code places?


> -	if (!hdr) {
> -		kfree_skb(skb);
> -		return -EMSGSIZE;
> -	}
> +	if (!hdr)
> +		goto out_free;
=E2=80=A6
>  	genlmsg_end(skb, hdr);
> -	return genlmsg_reply(skb, info);
> +	rc =3D genlmsg_reply(skb, info);
> =20
> -err:
> -	kfree_skb(skb);
> +out:
> +	ncsi_dev_priv_put(ndp);

Would a label like =E2=80=9Cput_ndp=E2=80=9D be nicer?


>  	return rc;
> +
> +out_free:
> +	kfree_skb(skb);
> +	goto out;
>  }
Will further software refinements become better supported?

Regards,
Markus
