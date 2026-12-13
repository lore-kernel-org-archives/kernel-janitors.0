Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146912;
	b=kpDrvmtgKd9dPKywK7x68+Lrv+a9pcSf0DaknnZmyvIH/NPl+EDoxJmTw6zEcexXBNlH
	 nO2xLQWyuA6F8Go235ptbfrfLqVjNFPnI0f3afO6oClaYclHgNYpxHaNsLL8Ppr0vfrBL
	 EUADL3YdXczUx4MEe7yt6MG9Y7DSbSXNfuJbUasEgUf7v6MoA7NITiDjeoO5fujsJ6yzp
	 EyclMaf7+tzyRWdYscSdJ7rU/FBsFPpz1AdL9G0jH5HwrO7lXjPLggE9UgWoIPATELrXq
	 F8MiHMSNd0YmCGWgCw2F2eZ6ydcBDA0ECvLzdjgpFCnlkYPGX8kyibc8jvoCrLYplSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146912;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=4fBzYbia2CsmPeiWUaSIXnPicYU7REmgOJ/gDbfl1Yo=;
	b=V8OahOXq3LX4qcrF+sEks9ILWpA5T7YCyYGhk/HEeTVMKzvs2yRX3F47v/dRjmAKwRL6
	 zTUqkm8T/MrFnofKnK/9sPy5Aa4N5ojj/O1JDkRz1uUs+0Q9+nDSIH4yFsTvLkVlzSMCH
	 /xChWibMrQdlel652x1/FvXZ4kJHX8pthN6OwjvgBPpX9kblTRLQ/Y+Fdpi6oMnpx/9aY
	 8F42ELcXoBjt5OthKuuUPfAy/G2wjWai8Lf+O9zBXw3OXGuS0Rf3KhQD2PgIIkvQY/g5s
	 Gooi+OgrG1Tz2sCDmibMOI9DFAECB7J5XRBeKwT038YvkWVnKeBvCCW3e1lL1YYDuKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="ur//OdFy";
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E1F606A327;
	Sun, 13 Dec 2026 07:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E1F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ur//OdFy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=4fBzYbia2CsmPeiWUaSIXnPicYU7REmgOJ/gDbfl1Yo=;
  b=ur//OdFy4iAM2kKogxPI3GhorvyqnlAKJKPOrlpEhB7H9F2GYGRMQsZA
   4/eRdjH6dndmnSmfqRXXT1KFmmG+ehNzSDwLjF0W55Hk+VpW2KHtYnMu6
   2ET5AD8+Zzcp05MCUhyvmudx6izp8yL1GI8t6gsMCikm4ObVktZaT72/B
   8=;
X-CSE-ConnectionGUID: H0U5fCvwTyKXiblha20QQA==
X-CSE-MsgGUID: shiT8CVjQxmX/aPEA9DZvQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,97,1794870000"; 
   d="scan'208";a="165520898"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 08:28:27 +0100
Date: Sun, 13 Dec 2026 08:28:26 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Mark Brown <broonie@kernel.org>
cc: Julia Lawall <Julia.Lawall@inria.fr>, Shenghao Ding <shenghao-ding@ti.com>, 
    kernel-janitors@vger.kernel.org, Kevin Lu <kevin-lu@ti.com>, 
    Baojun Xu <baojun.xu@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, 
    Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
    linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: tas2783A: use non-devm function
In-Reply-To: <4387b10b-a9c0-4172-8549-17cb4efaaf0d@sirena.org.uk>
Message-ID: <64db1a1-7b29-9ba5-48f2-f1d3cff1442c@inria.fr>
References: <20261212144114.2612701-1-Julia.Lawall@inria.fr> <4387b10b-a9c0-4172-8549-17cb4efaaf0d@sirena.org.uk>
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII



On Sat, 12 Dec 2026, Mark Brown wrote:

> On Sat, Dec 12, 2026 at 03:41:14PM +0100, Julia Lawall wrote:
> > Tas_init is called from the end of the probe function.
> > snd_soc_register_component is the last potentially failing call that
> > tas_init makes, so the devm function doesn't provide any value for the
>
> This doesn't apply against current code, please check and resend.

Thank.  Someone else already made the same change for the same reason.

julia
