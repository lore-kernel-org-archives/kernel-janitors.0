Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981083;
	b=dhonR3fgULItqba6OAhvDmrAMYOebBHtg6zVKUlmLdMoRpQZxkVUYouV34INuOG3PrAV
	 kMBDOCnyLB3nWuJLpsk/JizyO+RhA3RPbSz1ICzAbuRqhRpAFw6aMqNM3c9Hi9MLDBmFV
	 FOXNZeotltKU5WGpzQH9sEo3CIHI4vH5te86qvLi7nJqs6fOxM/iIWfpQ+YKU+64aykK+
	 7cgYSBPIyYEtYI6/1XO1vOlbtsW15mKwIViOwVGUTm+8ewVJ6zjEUPBL98wkils5DifS5
	 wMZ+s82ZiC5V87HC5Vti2BTBQ01uhaOINYUP/52uBp9oNATPrmEnMercTcZyRoMHKcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a9ePjrwwUgxnd8sVVqNHZ2ww2hQ2lg5ByGmFvFeutvE=;
	b=zrdjwBFtSjd15Md5QAaTqnyIYSTtW7roX9pWfZTsgC9+6W3QkDAWcs+5mof86ahziYbl
	 6HKotk5zaHdARaJsEpKSYaDmL4o5xDa+ma+lg3BgOe0XlpOfbV10Xjoe2AihZv+Bvr58z
	 uNh+yCmjsfj7BVqkb9qYYnqxc639ASkktS/zaZ0vFuBWzHdEdry7/Mvqv7EsgUrJd8I1k
	 DMQHTE1fublikFrxVNh3593rG6p6wiabtK0MekquKYwSE3kVx7jJWtvHdCTNjDINoo+jy
	 ucO/I8fcQ2Xdrxxx/jJa5ioipnoOJYmTgy25Jjr95cVNx3Ea1jZfzv6IDCjE7xXSHiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjkGCJo3;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7400C606A31A
	for <kernel-janitors@vger.kernel.org>; Tue, 22 Dec 2026 23:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7400C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjkGCJo3
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso8874355e9.2
        for <kernel-janitors@vger.kernel.org>; Tue, 22 Dec 2026 15:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981082; x=1798585882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9ePjrwwUgxnd8sVVqNHZ2ww2hQ2lg5ByGmFvFeutvE=;
        b=IjkGCJo3hIJJzrujJYgRhxWazjcxwmdNss0mjOO21/mgtXZCyQ9BiyL+dOGPVQRVPZ
         PZJPtVjQjTnN5yk8gxYBXVZCPXJRVoqpUh8tGXcgx6atMw6SKy1V/kB4dRLj+odkrewk
         kZZ1MllJoYfFbur5KVmBGzP8tf9Mg7NTx0yWRIASI+Y82qMCkU8jocPw5VhC0gi2mO62
         SeCBDltGoOboCZcPpcewbc1ym6W6exNUjajLYNswbn+7z1Z8JrXkN9Au3Mc0/6Bp4w2O
         ZvNQK4zhTcZC9ow0Qz8ElHqy5yl+dzSAB95v/TYDOC22KxtDCnJCWycrb7DLybkyj9Gy
         hwJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981082; x=1798585882;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a9ePjrwwUgxnd8sVVqNHZ2ww2hQ2lg5ByGmFvFeutvE=;
        b=Cp20i6f0XYvr/ndhMOSJ3n6IND9wGZ/QpRvk98t298KAeQCD/8OyK5Q3LDDfIEFUcW
         4H3Ts798NRJZOr2YnFuBfnycJ1jCKwj9uvf7BJZPUkkoQVzrOrARn5JLAgd7bxIgux8I
         wXTqZcecDFh75fr0Lb8SS8AX8Ej7EsS6xnsJTBk9hflUxHsE7V1xQrS/Y1YAynGsTufE
         AXdn0XyDTSzH3gfY+1xgE7L0Xh5oLO/TGzWw1q6n2e6LdtpH70MFaUt4aa6VPtbNCfft
         CZpULSvHjjSt6Tr3pxU16Rq3sSZO10Mn3L6COOBNzLwbLL0d3WTWaLxLYKm7jFPoXphf
         Oqug==
X-Gm-Message-State: AB4q+uHF/GaK+mbVhKwGEF+JVzsYYOvzE4Ik8i9t+Zr6/NN7p9UUZb0X
	QbAd2/yOAYZBF5jTrkoIuNQNx5PGygevq4Ocscrv9BatlcF4Rx1lhUyk
X-Gm-Gg: AZFdTZeLrc7Tk3bauLGREvRPHvyqZqBzwxUN1Ku1Sw/owJgV2tcbXKDypjJhNdhoHCb
	CayPZpS88CzFDCi7CgJFOB5uozTYeWjzMN0rKkgDIXTkpNTGa3dTDRLnolz+nHU20MYlvlJ3Pwm
	zYM1RtFDmQ5ICRNu9WWG8+L+lu5vCrpINfAmX1J988TE+lUXlxPt9bvZ2glWj0TgaJOu5mLUrjr
	A1I4PIgUZ3+0NCUo+j+r1Nus18zdQwfudqwD+yaEWIdP5IdTBfOcO2W2hwk3+LIQPEEQt7mFiLm
	/AcUPWJglx5rcV7km403k00xnqLOg8QUriAjOz8wWLi7JSF/dmsQGiuVl/azwnqL1E02I0+FOKy
	7A9AeYqT5YAmMFGlXYLfAD52wVJT9bsLZElnQ3+rBcIQankjEKzJq6MvueefEvtjD5jFrAicVbv
	Y0vmwFnLvP6c+kkFt+YCAKlS8K8/ihKKdRxT/LI88gebvcU11PAdvDrdWX3x0RR1CbMIi2Ae20X
	XDaupnB/HIqm6gt0DbI6Dpb+RnBrQd7Lsmaaq8vHsTIGG1Q5rZUUstrX9sntS0tAe0BgXtpSI9w
	FaDYKyv90+6nKCXce23vY6z+pjFp55LliLCu6cvpIWAO2Dnd2A==
X-Received: by 2002:a05:600c:3e85:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bdcf8cc201mr65693705e9.17.1797981081678;
        Tue, 22 Dec 2026 15:11:21 -0800 (PST)
Received: from localhost ([5.83.201.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm18748071f8f.37.2026.12.22.15.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:11:21 -0800 (PST)
From: Colin Ian King <colin.i.king@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Gaghik Khachatrian <gaghik.khachatrian@amd.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: kernel-janitors@vger.kernel.org
Subject: [PATCH][next] drm/amd/display: remove duplicated semicolon after end of a statement
Date: Tue, 22 Dec 2026 23:11:19 +0000
Message-ID: <20261222231119.4136709-1-colin.i.king@gmail.com>
X-Mailer: git-send-email 2.55.0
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
Content-Transfer-Encoding: 8bit

There is a variable declaration statement that ends with two semicolons.
Clean this up by removing the extraneous semicolon.

Signed-off-by: Colin Ian King <colin.i.king@gmail.com>
---
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
index 384bdb0410f1..599e90e8ab47 100644
--- a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
+++ b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
@@ -102,7 +102,7 @@ void dmub_dcn60_reset(struct dmub_srv *dmub)
 	const uint32_t timeout_us = 1 * 1000 * 1000; //1s
 	const uint32_t poll_delay_us = 1; //1us
 	uint32_t i = 0;
-	uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;;
+	uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;
 
 	REG_GET(DMCUB_CNTL,
 			DMCUB_ENABLE, &enabled);
-- 
2.55.0

