Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269169;
	b=hU4ujD2oSHpkTMmaUD9dLIDKcARMMV4HaBKjJWHNLZkasaHZd1VKDOtzwuuy1F/pdOkq
	 ZekGbfnpzIP+gEgvj8qq2uRZM3Jp22M34fGUAKEEmFQlvyhnykS5rmdexmrZnGhmOpwTL
	 +D14KdeQKmrBbRjT6vn1ZVeuMrWK5AHzrfkEqck0OL8CNiJHJTyJK6NV0H6FmwDZXoVHD
	 WPVYbMXn6znnVjC39zU2cjbWWxCAJfYN3R5oS3k+/4aBTbBVjnP7odgEnObKHeW0sQzeG
	 2vodK0NvGg8PlfKFm0VMHMATlMeloHTlxfOwyIq+JIFNOeGu9pREs1CcLVDhIucVc6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269169;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rZjwyO+Ng+jxXo4N5SD++iNcSnpWZA0TW9wp4L2V46U=;
	b=Rh9xekSYgTGiEWCDkLbHncrRzrM1U4YwcDaab31rJ2r7bUxniGbsSghVv1IoRo2Pw07z
	 waOsXMga7rKhbciD73krFTdAKdBzzJ+xrt3c8L34bMUvKFzofo2pw6RyIfrdu7zBjNI0V
	 Lx9gCNOzuIG5tuoEmZJxgZOfX+iX97QGBMVOtZOV8jhBG5kzWmTcUjQ9Ws4fU0iujlTiJ
	 pfR7EfuOBZq5DGTwF8LCy2Ou4hL6JRcvzNZ+//tEoJHnO6w3qJkwDDmAO4p+NoxRGoIsL
	 X8BRXAwjfZj/YHJTanpbRUbVCq7Rc7lJoG3Q8qVCkKWb52qQPd7ovBT+8orXFnouX4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsnMyO5Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBF7606A680;
	Mon, 14 Dec 2026 17:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsnMyO5Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129591F01564;
	Mon, 14 Dec 2026 17:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269169;
	bh=rZjwyO+Ng+jxXo4N5SD++iNcSnpWZA0TW9wp4L2V46U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DsnMyO5YSobAPNN6h/9hu5shCyapSDLY2BnnaqeM8RIpkYkxfCjQRrobc8nXqviK0
	 bptRJ0iQN0wmB6rzjKJLz4LeFLnSsHDVyxqMqTdmXPKAgELqzr+1yR1Y2TqeLC2Rsw
	 2M/CrIO2VVNu51N0w5YThfEFKe3593pggAJvuIHufVu0B51qcoEJc6QRPQGAmQ/+f4
	 0eDD5Fh0XM3+qqJ33Kah7vmdZxiu8P+ww3ABZ59qzx32MoZv2es0mbqG1j9IolsP6+
	 iHJ3Q1XFp2+7Q3pE5C6exZAbJMsuU2rNraFyzNcNGUcNj3C7sB+o2Q4spsSb3xih+N
	 QOu8xx7GETBYQ==
From: Mark Brown <broonie@kernel.org>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Andrei Simion <andrei.simion@microchip.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Cc: linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
 linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <8ea5bf4f9d7c5866877d820590b311541f37776b.1797008569.git.christophe.jaillet@wanadoo.fr>
References: <8ea5bf4f9d7c5866877d820590b311541f37776b.1797008569.git.christophe.jaillet@wanadoo.fr>
Subject: Re: [PATCH] ASoC: atmel: Constify struct snd_kcontrol_new
Message-Id: <179725652122.34690.11982327347567359814.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:55:21 +0000
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1114; i=broonie@kernel.org;
 h=from:subject:message-id; bh=YFe8aYny6S1INg2xwhyq8TzwXACzmMoFfW65JqF1JRM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV1NaGfBYS2LBHQWXfR4+G7elFv9aL7bA8+HfWrqkrE
 8uFThpXdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiea0Mf3gmp89Wlm84KnEy
 TuDVdGZDNZZ5ZwRPnW+wjmM+NT8yLp3hf7zY+6vTLJv5LmU0Hb/h/Hqn32Wfds7lfLd5H8/qL7h
 ynBcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 11 Dec 2026 18:03:30 +0100, Christophe JAILLET wrote:
> ASoC: atmel: Constify struct snd_kcontrol_new

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: atmel: Constify struct snd_kcontrol_new
      https://git.kernel.org/broonie/sound/c/f5373683dbd9

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

