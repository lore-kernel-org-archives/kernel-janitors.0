Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262191;
	b=yyU5b2VLKbhsRNbxPNl3WMxe/bdPRssy5EeqFu/EEq+zwGH6vykIQ7SxnOpp2Y7K6L+B
	 sgBuSNrWe3tDtgWcGYsD1KChXJ1gRddISZaFuCuja4GrghXgLTQJdFN/2VougiVFad8Ic
	 vpW121sd2XnGC7eY+eqi/1KJBYIloK0RTHQ/Jxr+jbgY8/yDc8lBSthRrkyGIisPPpbGy
	 HkkIHzrHfeR3MCoK9eQd1ZIgvN4Lv5fwU537IA9kQ/CFg7cVvmPdrHfPNBjhEVgnHOiRz
	 dtsB9P3kc9CASaCICixu6MvTcFNskCOLoHZwFHto+SV1eI+CtBvva9yUX2oG1SpgmvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262191;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xgX2EKoZR7wrbIVexa/R+KIP/MgeymWJWE8ZvCAQ41I=;
	b=ndX61KCewpg7d2SAwzu/5qTbtM1O79pRqQQFaj85/HV+YxRkydpFGDSJ2tZNTFSgfQsI
	 uIgg03KrpKMfdVBWHcB0V7aERXFzkaBm6ZfEjb2WGGm5DHEufip0GMbiv3skkW5BazIMf
	 /Bse/nuRncxLMzW8ub5evzfWiI2QPNNxyaOD2jbs1L5lxcILBswrIw1Y9jf/L3HW9NODp
	 1nM7xvy4Xl/w+NhfDV3t++Sjpjgc+n72KXkSyMV+6TNigC8CCMAELVXtADKc+tTS7rsYm
	 O9lI8y3cGZjg5EAJhpWn+KMgRIiFOTql75fs5Dhuc4oplNLCgKcDh8PGy3qWb4tPaXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWERzHSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF71606A685;
	Mon, 14 Dec 2026 15:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWERzHSv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72D991F01563;
	Mon, 14 Dec 2026 15:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262191;
	bh=xgX2EKoZR7wrbIVexa/R+KIP/MgeymWJWE8ZvCAQ41I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FWERzHSv6Z6Hi0k/+IMNQI0E7zoggVzRa+cEFEDhX4hf6RF2sAr65R1A/64bbll0R
	 hwFrRP6x5KcEkOURvM60gPHa9j4xiDnxL3VI8xDfyf6vTZ8H9fAW5J+W+HReMr8fFW
	 rhZ3EFy/2eRh/3ZU4YgMDrb5HZZBj1F0gr1rRLhdTeTaZXL3IQhxWMs8y5P/IOeZWV
	 TfOBosS4g0jWqarF66eaOv9agCR5TfOTq5K+qmKfCpqVdAZRImIJWV2ITYXK4aLl2s
	 Ac6Nrh9l5bze2BCAgrCz7wzMPU1KyH1IOTpBC/ANwI/xMVUusGD127jH1zBIAIIVBo
	 p7SW6ATT+rTfA==
From: Mark Brown <broonie@kernel.org>
To: Daniel Mack <daniel@zonque.org>, Julia Lawall <Julia.Lawall@inria.fr>
Cc: kernel-janitors@vger.kernel.org, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-kernel@lists.infradead.org, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261212132711.2610198-1-Julia.Lawall@inria.fr>
References: <20261212132711.2610198-1-Julia.Lawall@inria.fr>
Subject: Re: [PATCH] ASoC: mmp-sspa: add missing clk_puts
Message-Id: <179725613736.34690.10994815437668131325.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:48:57 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1090; i=broonie@kernel.org;
 h=from:subject:message-id; bh=oc+TH6J/UgbNQKdmb2o+7tOoVapjjU5Hv7V3BIqZBz0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVuLNbVwpJXa6Xnv77pNq/XTsud72xKZ+me7q9NY7Hq
 E+BT9Cno5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABMRPcrwz5z5utkth4k782R2
 6RsWbef4K2qyw8j43/UKbQExgUD2KEaGrg1sU167L9ffFM+zljtUlfHBzqnxIYq5l3al1x+KNld
 kAgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 12 Dec 2026 14:27:11 +0100, Julia Lawall wrote:
> ASoC: mmp-sspa: add missing clk_puts

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: mmp-sspa: add missing clk_puts
      https://git.kernel.org/broonie/sound/c/0e206f4c3baa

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

