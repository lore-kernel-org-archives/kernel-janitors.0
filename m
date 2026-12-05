Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507288;
	b=2yHYU2p7m5Jw0a8fVZ9syLH03Rco/FRh/Jz3gC0D/D7+PlIvfEMvRC21ol9eneo3mcU2
	 bisUgUE+JYO91MhxpAzTQz6C+a3vXMrUfUOgwg17NPA0N7o82KnNYsW4js1bwP5Mkq7O2
	 I0OX1sl0CfVu670xS1SB0rHNA48pZoyNzZGt6s+4KCHnxdsfO2q9Cyp2QVWmLtn3LNs2X
	 N8rsIcYBZ3FAbTJ2HhxJBrGcP3rdPuXg5z7+reXIy7E7tHU6qzwrfr8fSAwA630L4Ds+o
	 rXS6kJwkeuzDPtQhiZ8OdiidqJY+e65Uu3Zn7lpH73qJr3dEyP55U/Zvc24PYuXcu6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507288;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ikE6bZP+TVh1u9Ln360yF56LopBT2N9d1lxcKZYEBKI=;
	b=rDQyoHQJZg/y8dbJme/Q3MGEDXqPkg0m0ug3dfMac/KA2oQyF+jHx69M5Slc5NPCqmqx
	 AYEMoz/6bgCYoQh+9Jj+ApAMmZlkyNlSHnL9JIVhAx8Z+V5eDfQFxiXjEKNtFCepGiw+i
	 oCsE7lINtd1HFaShNErNaGzV12X2qtzp8q+VIClDV3SSkAwrq9+U5SGeNWLjHYBF8VLg0
	 a/oM669Kbf8FbXQniKA7gtYcu41NZIs8mnSFHyPECpkJ25oSx/pNgwUW7h3yx2si8zOPp
	 GBAISyBq3u3W+sU7TP53w2MilZcBN3ddtG9RZvVywfuNFxxAtwlXjkl/EKAnz1vg1uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzpGuUKP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DAB606A330
	for <kernel-janitors@vger.kernel.org>; Sat,  5 Dec 2026 21:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzpGuUKP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8BAF1F00A1A
	for <kernel-janitors@vger.kernel.org>; Sat,  5 Dec 2026 21:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507287;
	bh=ikE6bZP+TVh1u9Ln360yF56LopBT2N9d1lxcKZYEBKI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AzpGuUKPutyl196RkUjpVhQG442e0bVUoGAoAZztx5hXVF6tcrYRW+5jC3JVp8pzX
	 pyX/OFm49JdcW5oBrqQ23IhnkVlXDMLXGN6RAVv10QQEaTrnanvfjOZbODMT3iaR9X
	 eUyMWlCK5+wwqjE/B1i/aSiEVZ9+yhSKYPUiPGON0UTH819LGsitlj8UAShAvkJ/ZA
	 AIfiTAgi4n2ZRcob/1Z66Dky/1t9z27RfKL0Q550kIgdxXQJKOZ5IobUOSJkT8JTa9
	 2f1lYdZJScd3KUtekMQcsLPbvd9Y3xDKkFpcR1YEvmqM5FART6xxHAi0oxBiqZD/bs
	 Mhcmyx+Xutwrg==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b01deb6c53so1245441fa.0
        for <kernel-janitors@vger.kernel.org>; Sat, 05 Dec 2026 13:48:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHIirF7DBboOBFkXp2nAh6dfgLkmkWwaONZgGrCMKZkXuln8Y4Ij0lofC72wvNMVoK6etcC50/ULtcBzIhN7TE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnaf1hYP+VYyYXKWBYm858IwVlPvRtgo3t7LbsNPjxIs4FnaBW
	g5IPAmRaebs/D9EZh1wXNdXelmoW1X9oQy3y14YqQFQhAPxaGM1/OSzQ0JV7UAfeXfBy1KCI39E
	o/4MEFAuxB+nreKGSCsYRfbxn44jagF0=
X-Received: by 2002:a05:6512:12cd:b0:5c3:6be8:9281 with SMTP id
 2adb3069b0e04-5c379a1e777mr2003910e87.36.1796507286413; Sat, 05 Dec 2026
 13:48:06 -0800 (PST)
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de> <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
In-Reply-To: <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:47:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLmAWAnx0RQ25DRytnHQvCZHzaxqPzy7EnbLB3V3pnoy4A@mail.gmail.com>
X-Gm-Features: Aa3M54qv8idi6BpF8rHn24qyoEYNC-GO2DofkODMM1D8W9e6G0Hd5UsdP0am2TI
Message-ID: <CAD++jLmAWAnx0RQ25DRytnHQvCZHzaxqPzy7EnbLB3V3pnoy4A@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
To: patchwork-bot+netdevbpf@kernel.org
Cc: Markus Elfring <Markus.Elfring@web.de>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, andrew+netdev@lunn.ch, 
	christophe.jaillet@wanadoo.fr, error27@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, ulli.kroll@googlemail.com, kuba@kernel.org, 
	julia.lawall@inria.fr, mirq-linux@rere.qmqm.pl, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
	andriy.shevchenko@linux.intel.com, festevam@gmail.com, f.fainelli@gmail.com, 
	Frank.Li@kernel.org, tobias.waldvogel@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:40=E2=80=AFAM <patchwork-bot+netdevbpf@kernel.org>=
 wrote:

> This patch was applied to netdev/net-next.git (main)
> by Willem de Bruijn <willemb@google.com>:

Ooops that conflicts the more urgent series of gemini fixes that is
pending.

Nevermind, I rebased and resent it.

Yours,
Linus Walleij
