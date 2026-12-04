Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352015;
	b=Ve6+LR3c+IYCebP4OiRP8DHfqRhNsMAGobqi5Uz+ofq8YLSKT6HFvtonATWqBu4cpSQ4
	 5WKZ6KhJ9JARWylIFby8mnO6l+RyTEW6GT6fNEASrO3Nc8xSdv077h5hJRL21BZ8mUa+L
	 UCb636NjMdoK6VdCH8trPC/ri0pxuITf7isnlYPOAXnRioIlAod9y3gXkU2cFfGn2xwUW
	 fD9vpeQ9+0+FayJAZRltpqGY7a6QFsyjjN9XX58hxEEsJUJ1o2Q8d3Kq3sjwJz4RohC0y
	 9Wlo9Q18ZfnsDXg1f4wMdM+6kHlabNIkYvulbdeUf9ZBrfh3gV7+vxxPLOOlMoj3lTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mvHxDJmksnoGIpfDm1EhRiCcG62MBz9JFxomnlqzSAo=;
	b=wIfTfJmdEVXnjidCKOtMCr3RKbFKNDY9P6rA19zxs+W6gVfxzERKH923F5rHn4Xc89nW
	 2wmwDw40MUKKdSkM4df4Z2KhxcbGFi0Jr2eiB+s9KDEwlpt4Z4NEn77Vs7SIzkX2hoFF6
	 iNQHXWK3CMP8TG/eeOQJMBmAUOkZud4Eds7hpAzCAx3ghAVL4cSy+bMqzLVU7VfXU9C8E
	 vo3wvOuAsXtZ62B2EeSXVab0VNHoXzT4ukw3XGjv4DKy1Ns9RTQqWUXufWjXtpwGcQpWy
	 ynAK03Pdiorg15nTTVaG0c4vdbVKl5+NbXVz2+CZk2tJiyNznxo33pTwHx5YOA0KFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cx1+aBmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6762606A685;
	Fri,  4 Dec 2026 02:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cx1+aBmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB6B1F000C2;
	Fri,  4 Dec 2026 02:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352015;
	bh=mvHxDJmksnoGIpfDm1EhRiCcG62MBz9JFxomnlqzSAo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cx1+aBmR+CyeE6b9YNwW+a9silAzW/ZhW6/dGv/GFrcLeuRSUV0u2Ubx1xme0KR0W
	 9sl323OQSA/tqFVjeSdauHwOfuQ6Fde5/g08EPUzK5Forr8iSt86FZFgPJLkZslvl5
	 3KXUvo1CJzDR9m/yu2l4rI8pzKLWen15wp4nw+511RYCR3JuLdY7HTOwAnb3U2BEmD
	 kD5q6eUaHEDHzXFlf4je/LKTcDYcXJIjdHWDHniUel4ZYVOpoNlmZ/6iz4AThbgCU3
	 bKhSSOSLyBY7AJ++XJDL7PUQWAAb58ChB4iSQ+Q8SwP9DAmlkPRdUv9rq/tVzdczB+
	 N9ot+v1YH9F2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 9D5333924A6F;
	Fri,  4 Dec 2026 02:40:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 02:40:14 +0000
References: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de>
In-Reply-To: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 andrew+netdev@lunn.ch, christophe.jaillet@wanadoo.fr, error27@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, ulli.kroll@googlemail.com,
 kuba@kernel.org, julia.lawall@inria.fr, linusw@kernel.org,
 mirq-linux@rere.qmqm.pl, pabeni@redhat.com, linux-kernel@vger.kernel.org,
 kernel-janitors@vger.kernel.org, andriy.shevchenko@linux.intel.com,
 festevam@gmail.com, f.fainelli@gmail.com, Frank.Li@kernel.org,
 tobias.waldvogel@gmail.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 29 Nov 2026 10:33:48 +0100 you wrote:
> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Sun, 29 Nov 2026 09:42:18 +0100
> 
> Replace the combination of devm_clk_get() and clk_prepare_enable()
> by a devm_clk_get_enabled() call.
> Delete a clk_disable_unprepare() call on an error handling path
> and in the implementation of the function “gemini_port_remove”.
> Drop the label “unprepare”.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: ethernet: cortina: Use devm_clk_get_enabled() in gemini_ethernet_port_probe()
    https://git.kernel.org/netdev/net-next/c/7ac1e515a774

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


