Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567859;
	b=VaJi7hckjKHE1tzF4LkeFvWRdSU21ru/2L3ObdPZqQHf4UBnbnlMRC6A/Ivw4emetkfp
	 kQhRUCdhJ8bF4+lM8E0tTcLunr2VjVo8mkj2xZebF/pldlChyS9sNkOk93USK7ZbpaD/K
	 t1F7Vgria9ayAzvqXUfta53+Yt4FlDGmSfFsWIhGR5PIMb6dFLWBE37E3XCdgK9mAOU5R
	 ivHL0MKGLjogl7D5Qk024AfbDydkVknn+kJj3Dp1MkSPgU0dHqmzVWjlkGBK+/j4A0uE8
	 sjiwxrE3p8CDr0TwGvoOnppwi90ALBmi0r7hCLBwK/niAJDsxVfAVJ68GOnIajFNQpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567859;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Content-Type:Content-Transfer-Encoding:From:
	 Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:To:
	 X-Mailer;
	bh=CCy2e//nR0f8Mv/9PP+LqSEOmuep5GZf7OxxvaEglLM=;
	b=F66y8D343e5CPn4YVFVYuLE5nGSVH1PRN1yIel7h+4n1YKT8EFAkDWG67ZJITy5S+z09
	 arzP8fxnw3UuIYYRi/+6x5dpG2xI4rXRXl3OKdvtj9xnPssE9SBwgoPU/szWa4yw/ByZU
	 Gw6/X0LqVXH61Y03xQJpA/CUwwwQinCk5CgzJX86ZvlAzUReXeiTTXO/CgdDZoE/8GwtA
	 M3Tb3zLp0IoF0UcD1pt3FVpPTzhXpXONE7TF4HNFKwnBW8CNak+q6YKls40Tnu+dQ6Ogh
	 m9QO1dqGVm+DL0LsGEk5pcOu4igZS60YLJSFBfC0BgUj4IFcJ7dN+PjmO7NqpseILAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=cKnlUF9b;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58C5606A321;
	Sun,  6 Dec 2026 14:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58C5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=cKnlUF9b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=content-transfer-encoding:from:mime-version:subject:date:
   message-id:references:cc:in-reply-to:to;
  bh=CCy2e//nR0f8Mv/9PP+LqSEOmuep5GZf7OxxvaEglLM=;
  b=cKnlUF9bWz5dhHFbwz3DD5HJxNPMYzxJ9ja0XPbzXV1b/mbUbEMFBwwE
   bQ9KjX2+Ka2UF1/NNrgfxmPPnopeIekA2C6h92M/sKZ46BWngT0FzZsZd
   oz5o3qGAdmkdo+lWD0LpSoJMlkU3VOERmdO3ZqjT8i8iD5FFgPhfCAK+g
   k=;
X-CSE-ConnectionGUID: SWzIPF4NQcKPRJcR/SjTTA==
X-CSE-MsgGUID: WBxlgJ5OTQatUOgxK67MWQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=Julia.Lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,82,1794870000"; 
   d="scan'208";a="309131632"
Received: from 37.120.43.178.dyn.pyur.net (HELO smtpclient.apple) ([37.120.43.178])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 15:37:30 +0100
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Julia Lawall <Julia.Lawall@inria.fr>
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [RFC] Detecting unchecked return values (with SmPL)?
Date: Sun, 6 Dec 2026 15:37:19 +0100
Message-Id: <D12141C6-106F-4935-9B7C-39A1ADFB99E6@inria.fr>
References: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
Cc: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <1c9f48d5-4d49-4dbb-ac3b-092435fb3589@web.de>
To: Markus Elfring <Markus.Elfring@web.de>
X-Mailer: iPhone Mail (23E261)



> On 6 Dec 2026, at 13:52, Markus Elfring <Markus.Elfring@web.de> wrote:
>=20
> =EF=BB=BF
>>=20
>> CWE-252: Unchecked Return Value
>=20
> How will development interests evolve further if it could be determined al=
so
> with the help of another script variant (like the following) for the seman=
tic
> patch language that the software =E2=80=9CLinux next-20261204=E2=80=9D con=
tains at least
> 75 function calls (in 35 source files) where the return value was not imme=
diately
> stored in a variable according to a single selected identifier?
>=20
> @display5@
> expression var;
> statement is, es;
> @@
> (if (request_resource(...)) is else es
> |if (request_resource(...) < 0) is else es
> |var =3D request_resource(...)
> |
> *if (request_resource(...) =3D=3D 0) is
> |
> *request_resource(...)
> )
>=20
>=20
> Can any coccicheck script variations become more helpful for similar use c=
ases?
>=20

I don=E2=80=99t see why you need both of the last two cases. Why isn=E2=80=99=
t the last one enough?

> Regards,
> Markus
>=20

