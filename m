Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278764;
	b=2GJiFAezy5mLpo9oH8kA5WzIitZXOTuJf/+VGNLx6tbZsKZFzesBpnJpmQU/ANV713PO
	 z6EMBGxGjX+Upbt8VvgtkLZH9TOVRhBAB50OpNdBCMgBxpRT8ZoFBZdnttOrPzFzaUxht
	 HJIw18Hc4mIwN8+z5GutE//5h2ap4u5FnKSYEZr0+bzqWyZAKvotRrwXsU16xIX22s+rD
	 Cp6znS3w+Nzc8KLkla5WjDENNd5jX5/U/gtGU9BYTdOjREfeXoMWo6VXpw513MMZauWl0
	 SNM8WSSc1NwDzYIjBrSTDzruQwTrr327ayfMWJbJLElNkxUt5N1ax5BsUkryk/Il71w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yax4DJiWfsJ8TFMOAQzs8tuDuaAoyYv/D9cl0RDBK0k=;
	b=AaJD/svCLxIGxrsfTrMyEXwTUSQcsgq3sgXbCeFZCL2keHUXKovooconZiw39f09dSaB
	 Kq5a6DtKYm++jd5CPtDFE6dbpdmynXLNFfgjKPi+49JZbjMb37QXCBeQ42Vt4dKeiCLV+
	 pY8Ft5gHaoSyH9v2fTId15Z6CGoiMFjGyOQE/U0tM1b0BDURRXAI/FJ9lKXLyOOvWAGWR
	 814fpIgXKRCIEOYGZ0w7OxCoW2WXw6mxuVgQK6fYJN296Gz4NPaNuSFUZohNuij73syhZ
	 BRQivsKnYsecnfrqJ4Cwo7LY+PDt2YtEvBr7jkfT/JPveXHPFooGTZ0wRTPiepIV1Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjLNnZk+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982D1606A31D
	for <kernel-janitors@vger.kernel.org>; Mon, 14 Dec 2026 20:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjLNnZk+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4e8cea62795so127236f8f.0
        for <kernel-janitors@vger.kernel.org>; Mon, 14 Dec 2026 12:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278762; x=1797883562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yax4DJiWfsJ8TFMOAQzs8tuDuaAoyYv/D9cl0RDBK0k=;
        b=QjLNnZk+QT57GVQPSwzDfX9pGSvGerb/AjHPNN2okA2cfW1svBhJ2LXiSe61SyL3VQ
         JNMNULjIFqM6l6hToVty5viGzNrxJaABU4QcWGx8ganUz8hrUHuTaum1D4AnfNEHd95A
         CShrdfkWjtgArw+MeIsKPDi8X31tnhE2v8HuQ7iOTLT+MJHm53sxN0FcFe8b7rKiI7Wx
         vkyb2d55KmeDMNXjpIw/cN7caYUK/VMYrReM01eB/FhOMCRrcqPDjU7DKgwX09LC2u2A
         BeTnv3nV3cqhPvM9lv3/LKdBmKKidt8JVbxhqANTbKXm0pa+jK/w9LA11rhhdKqQB8Ap
         kmNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278762; x=1797883562;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yax4DJiWfsJ8TFMOAQzs8tuDuaAoyYv/D9cl0RDBK0k=;
        b=AIKvj3ZiRFIgv53wjJNh9AA0Vt0iX4vIhWG4XBeArqO01R50UNPFuF4mbpFPPoiac0
         Tr5wxz8MLNkby4IeFol0gtkgQ8A8qXZcBNisgV1KGtkHqcB2FJAj7jyvLolt93jq/l39
         pAVzC/WmZQ7UvLZYkUsBJDvCjprwp2nNL8F+mluPTIl40vxanKNADTEeLWmVSH3PfQyK
         xza+cHt/iHT+TTj/BJrGanCbj5Mbf4eYNpIZfx/AIHLjuEFdmQuILnzZ42unDmDmMv8u
         vPosr3CXOB5Kb4yqS17oAdAzwVc3d6PRTY/G6k4LuLXp3HCDwzFBTiqP07qTnHWD6qq+
         z4Lw==
X-Gm-Message-State: AB4q+uGcgD1iMFqNikGv5A50UkebgoUvbCqZSI/zSTdeoeHhBufEJVOl
	9aduCmgRdLaT7hYbCXwMl58Njg2Ch38P8JJTm3g9f+sVHhUa/0wgEQgI62d4SRgO
X-Gm-Gg: AZFdTZfSy09QZZ2peenl0lMMNRDlGzTWrIwfQ6XmciOOhkitNfiNbTnVBTX0rUk6DC3
	9GOO8U3pWDS/mg8EwzNHXHn3UlJ3ks6hgX9xF+GicqV65PHOiAZR7nlgdsbE2mOO8hAqjdLXpod
	4Pc7vbGNyXLmua3958168PEIijxpw/aWt5ZlKRv7FCF329dzq9bmGzIdQclUTC7YnvUnoxlJ54X
	5yP7np6qzrYS43Jv4/F4dujx5A7jzTpg+FDAN/ovMKMcCi9F81Un9lZsXKa9JzCtIy398n6DWum
	lshxvjmJ47rbKiLQq2jA6M47oIu9yMpn+ym97Va/cuANl86B9cIONLAn5FadArR9oPLcs2Rc6oI
	E1HGi81N0pGf83HepdlRFyWxdW8Qy40bkD7UbX45tN6nKAF3+2mbWM5+T8cDPmfc+ldpFkwIzi+
	hbm7dnzjWjvLKRNsqjxbRqTkXVFUJPLhswOJfBbmSv8xgJVkOtUuI6rcZm3Ra7MvP9lfRfn/8H4
	oATFwO2Cz2/lHeHnv+OXxnkf85RJkxpkb4rYaZwNWwx7vWyuRtnwYUx+4XKCQrn3gbqxichxX3m
	XxL8sGlTs2MM/bkQ4nh7yM3qKjM=
X-Received: by 2002:a05:6000:220b:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e905ca95f8mr93556f8f.25.1797278761527;
        Mon, 14 Dec 2026 12:06:01 -0800 (PST)
Received: from localhost ([5.83.201.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9043acf52sm99554f8f.41.2026.12.14.12.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:06:01 -0800 (PST)
From: Colin Ian King <colin.i.king@gmail.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Cc: kernel-janitors@vger.kernel.org
Subject: [PATCH][next] perf/arm-bmu: Fix spelling mistake "oveflow" -> "overflow"
Date: Mon, 14 Dec 2026 20:06:00 +0000
Message-ID: <20261214200600.404230-1-colin.i.king@gmail.com>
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

There is s spelling mistake in a dev_dbg message. Fix it.

Signed-off-by: Colin Ian King <colin.i.king@gmail.com>
---
 drivers/perf/arm_cspmu/arm-bmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/perf/arm_cspmu/arm-bmu.c b/drivers/perf/arm_cspmu/arm-bmu.c
index aa4ccbdae7a2..aa7d1fc383de 100644
--- a/drivers/perf/arm_cspmu/arm-bmu.c
+++ b/drivers/perf/arm_cspmu/arm-bmu.c
@@ -284,7 +284,7 @@ static void arm_bmu_pmu_irq(struct arm_bmu *bmu, int imu)
 		if (!(reg & (1U << i)))
 			continue;
 		if (!pmu->evcnt[i]) {
-			dev_dbg(bmu->dev, "Spurious oveflow on IMU %d counter %d?\n", imu, i);
+			dev_dbg(bmu->dev, "Spurious overflow on IMU %d counter %d?\n", imu, i);
 			continue;
 		}
 		arm_bmu_event_read(pmu->evcnt[i]);
-- 
2.55.0

