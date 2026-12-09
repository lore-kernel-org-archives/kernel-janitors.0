Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849948;
	b=Tu2kFhLQBupYxcFJyGRdzhc3xYcYkRzecVO51zT508PQZMOLco9yOtWPWxyeNb45Zqbu
	 0ipYFj/LTyGBmTciEfgOr3I7wtkYl6DjgRMiFlgKeh0vQLlIijxlKYVsBNpbRYv3OZsti
	 Iedwnd+BawnpzwtV9rOO19AdgyELKhoB6hIrcYFe2JY4R7wdetRwNbZ2510q7lPNEKBNO
	 lg6A0NDIXYU6N0v+eMJ0cFM0/C3b+ePdR+lnazXS7MXU7w97RFywbMq/LfUirlqpvg1EE
	 R43niFybDPjSYOzRdnlXYB6B9Zk0qYgvqFkBsiN9JbNgVanW/Ca9OPI9PeiIgAOzXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849948;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3c5pTjAClfsoeBzEGQW/TR08Yc8vtjg9AYXbCzXH80U=;
	b=cphtTozsPINE280OMscmuUJTGh4sdDGl0nQQNsqjTBgYdMcR+XWAnbXhvBam8MyQotq2
	 ziNVgkSSsa4u4hncDcyCa7C9f4mc+Ap66oFDh/sBuncw8ADbUUeTFJAmrJCQSbTFS8o9G
	 d/Z9JKbCCH7+NYt9w4J9iLqSnZCvfyIFlsF6Y5dXns6oun3XOZ9YtYzsxASYF5x4b9tX5
	 cHTZCyafFT5OCan6mBIkJzLAUcI12egXoEIBuuUDWAGJtVaC3KmcEMDa7J7SfrSU+tivb
	 Vg//hLyNNmbNGPQYoQwTZnz3j63HOApMOmH1ClSW1WbV0UIS78DjXsSpci4p4zWHa8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQeexX6W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E02D606A31A;
	Wed,  9 Dec 2026 20:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQeexX6W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90E581F0092B;
	Wed,  9 Dec 2026 20:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849947;
	bh=3c5pTjAClfsoeBzEGQW/TR08Yc8vtjg9AYXbCzXH80U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DQeexX6WtVm2cct9rdC3lZouNrbaWYMNSWNVPZyPRjk/jsHVqJxxBZ25/Cw4xklce
	 5Uy3xgeqR+a8Oi5y24SX2nmJmQxgU4Pkxj6UD3j+ORdbmtCrEb9M8LmROeiC1rCt+u
	 +sdKChEFfcAPOZ4z/R1F1qIz9pBPBf1aZY0n1kzp27KrVaqbUh63kqY7SFaadLdWoX
	 p0fvHZrfmKvtNFK1vu/sbaChF9RIsA/RFIGxi87jBCHTAUj5o6Q/toAh2iRzw1VLbG
	 2wf64mobJzy+bPMp6gX580eFeGkWMTf9NMCAbAiS465p9sBiooHqIoQolmIrRFnx31
	 6V1jU5wOrArzA==
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>, 
 Sugar Zhang <sugar.zhang@rock-chips.com>, Takashi Iwai <tiwai@suse.com>, 
 Markus Elfring <Markus.Elfring@web.de>
Cc: sashiko-reviews@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
 kernel-janitors@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>, 
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>, 
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>, 
 Michal Simek <michal.simek@amd.com>
In-Reply-To: <920dbb55-2d41-4e12-b5a5-da3bef89020e@web.de>
References: <920dbb55-2d41-4e12-b5a5-da3bef89020e@web.de>
Subject: Re: [PATCH v3] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Message-Id: <179683884670.65207.9312921433740578437.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:54:06 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1162; i=broonie@kernel.org;
 h=from:subject:message-id; bh=QJNLP0Ck1qtVw5YX3HSQmCaNNc01L6sHq5LS6COnq1A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlD4r5TW8O6xf3/f7z9ckr9yev1uO9l/bwWNG/ri1/b
 V23X5ZR6ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEUpoZ/kd0TutfZ+C6QOK3
 taaEerL5qTyBCb7xxhdYr0nFNL5q2sfIcI1voo7XwVmaMhvf3i//29cx+ff+xI1y8zuVXriXu9r
 c5QAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 12:23:30 +0100, Markus Elfring wrote:
> ASoC: rockchip: pdm: Use devm_clk_get_enabled() in rockchip_pdm_probe()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in rockchip_pdm_probe()
      https://git.kernel.org/broonie/sound/c/9997ab0cb9fa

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

