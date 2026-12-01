Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131755;
	b=S68RtVbyFhm7deB+B3O7XNjZKQpXpgTU66WJA6ltWAAIbAij6SSyOtKiepePXq9iG4nF
	 GKmER+KCEoh7gXDqcpb8+KnYNwk34GJkEkDxOH7Y7FTOZ3Wxrue+J66W2x9Ljzd3tDVMo
	 6ZgmU2jcHQqfVcsUalmQP9338Z+cow8UmprC51u7QpMiEPMa1IXxlpK7vqROs38Ni2GNE
	 0zpGdbpoNkvF54FR1cFhf8bVypvjlDg+sln59vq360zmdW5d9PTVM8V3+CUNKO7vRFf2Y
	 w0Hlnwg6gyr5/yoDmX7vgVj1kuJebtUszsKl9L/OvtVrl+YT4picmyTvs1pf81l0DPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131755;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4cQVByubCDK3oId/fQLmhIbnBuxm0x4+pmuCFESgR14=;
	b=RhY29dPBDFa9XdyQaHfUrJztINsxzCRdC/wWMI1yDb2PlAN/QkRWTspraD4ZHAr1B7/0
	 qiZzq2wKUfxlDhS+gbv9Kh8XM6DamQqJGHg0LWVph8Le+GbqkiHfgqf19rLRq6syeucvY
	 gDRlMumUZe9iDUr2xTVqlpXWZd+ZWP0tO5wA3A8TUR3MuaUyyC0HscnfJivbsbEV2lstf
	 bV+xYnn+txTIBYqt2q+b+o89OdeSS5BZbur77/GG23SqkbDWbxhgUIukNwZPMsVRZ8bQS
	 sn5cg4MqBSqNZV4EN8aLGld2Xokyfm+Qv+nzyeWlC4tn11NLq7jVvYboM+EHx4FSfhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=HG8Qc6s1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hPxhFnni;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF96606A31A
	for <kernel-janitors@vger.kernel.org>; Tue,  1 Dec 2026 13:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=HG8Qc6s1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hPxhFnni
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 97FDB7A0574
	for <kernel-janitors@vger.kernel.org>; Tue,  1 Dec 2026 08:29:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 08:29:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796131753; x=1796218153; bh=4cQVByubCDK3oId/fQLmh
	IbnBuxm0x4+pmuCFESgR14=; b=HG8Qc6s1tUve95ZjeKTtxPnx0lmA6G7ez7pWd
	PNjhwdA6jhAWoFOhuWpm76oyxnRR8o+sipTa3J/6o8aG3irqwkfRURJQJ5DbbsAo
	sh7U1GOTa/jmRqXDrF3qhuA/Rl5N6UWet0NOkwhRZAA+jwTZgvDNhrpT+Z5DSn40
	OD7Dl7Lo7oy042YcmVh+iFL36epKoWbAgnbHngXIoj9qFw0J/w1v8Ts0FbcyWsCV
	ufAk7AuPUtMnP6aY7Fb2ulxFTc357zs8I/1iCkuJE+ov0XUT763wszZBVlfRYRsA
	YmM6H0MBbG1HiXd2amxGQ/5CqMRIOEVhK2PT68Z/DOJMGnpkA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796131753; x=1796218153; bh=4cQVByubCDK3oId/fQLmhIbnBuxm0x4+pmu
	CFESgR14=; b=hPxhFnni8l7eDuN8IAGw/xqL+V/lDxClH9asHOip59ccGRtk61F
	6c/obG9P/Z01cDd4W+SvVsj586uJ4fYv+8iwRwyJ4QiSp78GCLHsXLl6jEmn3lDj
	4Z/I3ImA2P05wPYWPkvo/m98cgLxIGdB0MSaRkdk9q79IihV8PVszly8Lm3Q3biu
	5cK61ct3wZj2dQK9aDzH/+VnrRhl3p9f87gAm1qS9Z7XG3+GzTEEqTIlH7EY5XcQ
	UPqT9zdu417ztZTgqm9n6eU3y5C42MMwNGi7iZbAsf9UzjqslfL6zebER1U5epOG
	tciPSQF2wuRgIKfDATCnEL7Z5wm0M2H50wQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796131753; d=fastmail.com;
	mf=PGJhcmFudEBmYXN0bWFpbC5jb20+;
	rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:eC5eG4u+kaiwoR1ncnkZQginKnbID23A9l2vi0Mx2Mqo9HA
	lUd9yPgk04LIQU7SkqQJ3lan0IkzY/n9savuPH80OaA0SZJXOaJnKhmiEjiXZ3gx
	cq7eahOC/jqjQhS2eAtXMYDGSd3NVvcjraW4Ubjx24660ARomllSkP0bJ1dy/hgj
	HohoIlMjzD/gtvg3lpJ4XDUG4hDunQBSW/uld2JKbtKW0YPvyv9XAqupsAsUph2b
	Q8yFWd5tUkhhMolNLzC3PquoXghWy2jkfGY8baBux8RM8taKqQIDz+OuFE9EQRRu
	IBi2zkXbQdVLeFQr7yC667iS6TgP2SKEBuKS7Qw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:9oJA9hC+cAIKSCfMNmwtTpfijcCjRsVxzcItkg8BF+A=:XwsLCkUNjVpKNGxKe5aHQj4Im9LdqezJO5Ig/aONY2g=;
X-ME-Sender: <xms:qcsOa7JrbiCU-2cajegyqlV89Z3HoRTh6j80J0CGh-U_ZO5wRZSGvg>
    <xme:qcsOa1I-4IBGCH3ZjpzbU3z2FptXy5B3JpboSDaRXRy4YCfM8AtpSUZO2pq4JL5yC
    vvHqcNZXJKYz8lsemfCUTqMDiYN1JEeVna13pxZHUuwLq4H0j9k1khd>
X-ME-Received: <xmr:qcsOa-id0Hq5xZ8rS6syCwR0uytkK4oJEOzIZKCH4YjlXEGlTDonwO9H>
X-ME-Proxy-Cause: dmFkZTG3dkYsbpcAIkuOS8wjbbbce9jaTyRmMLQmlzbcJxxy6lKRuqf38jmhKcOjaxXzcG
    cyNZgoZogHgEV7kuxkrLmR0UtWxvidwUXnAkrPw1Mk36wTDbMPzWZj6WyGZ+/BLEFj0Quc
    N0EJv9qHaq6BrzxSh1A4XvVHgIIjGmFtYMsYpcseoeY1yVxT6Wsz7G2/YO62dD5hWLZ5te
    dZZuDpqPI5ARMCu7BLsWBrWaH09cGDIVzOHE58A2DOCtv+MtzsbphT1zsyXlBpIa2P/4aB
    7OS6T1isFrQ9ahFGY0X7MVh0r0IDa05nditlxQFHwyDKvESu1mV9oimLU5wruQq43DHRDe
    bqOkIzYYz69iO47ubd9OnwBp/Pp0mWcaQQoPNCkLFNf3bqeVZ/91IywR2XXk/0CNcAfWBS
    JuKekg0BP7Ik/qNOBZs18BOeKmwbgcMqNBG6rqppYAeG/GMR6ui39cF/Z6NlkwBGi0Vrtm
    UIve/pjUvuW2egDXCtJ7w1R02voOUjqMC2KN0cTKuO513UZsE/lIB8pfTnA+vOUflZZ37E
    abZFPnezTw2ROxt3obGlkvzUFgU3xyQtQOWWpUIvbFp4ek62393yYVAKyJtSoO4n8Y9iL2
    GAHU6UCYFIV2JhRLKQ8yKRVlzBb2AgPoHp5Ly2XG5fCjGkZLNqm37WpURRgA
X-ME-Proxy: <xmx:qcsOa3O8Az0hN380R304QFWBU_qLKMTFGkWIzMtbhS5ycTGkMTwRXQ>
    <xmx:qcsOaxpRZVM5b9AzLs9ZMZ0owiMYWCky6XS9NrzRj_Qn6lWu8ljngg>
    <xmx:qcsOax5qcTv8o7C42Y-2_rbWEDq1357OqyrIprLYXawqgSJhp1rmkw>
    <xmx:qcsOa3hmlwP_OJ4JSMf7WfkukWvPEbXIjiFSed-IxrjmBylDVVAQZQ>
    <xmx:qcsOa9zLgXh05f95PNqbRpiqruLKaKDoHDht88Gg5FrMfpRyqEfiaGCg>
Feedback-ID: i9dce4b48:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 08:29:10 -0500 (EST)
From: Baran Tuna <barant@fastmail.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: kernel-janitors@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amd/display: Document DM IRQ return values
Date: Tue,  1 Dec 2026 16:28:58 +0300
Message-ID: <e859ee87f857611a51494e2ff0184e7370b3321e.1796131563.git.barant@fastmail.com>
X-Mailer: git-send-email 2.53.0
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

Add Return sections for amdgpu_dm_irq_init() and
amdgpu_dm_irq_handler() to address two kernel-doc warnings.

The initializer returns -ENOMEM if either workqueue allocation
fails and 0 on success. The handler returns 0 both after dispatching
a valid interrupt and after logging and ignoring an invalid source.

Signed-off-by: Baran Tuna <barant@fastmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 5b4ff079cd55..067632ba5f70 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -387,6 +387,8 @@ EXPORT_IF_KUNIT(amdgpu_dm_irq_unregister_interrupt);
  *
  * The low context table requires special steps to initialize, since handlers
  * will be deferred to a workqueue. See &struct irq_list_head.
+ *
+ * Return: 0 on success or -ENOMEM if workqueue allocation fails.
  */
 int amdgpu_dm_irq_init(struct amdgpu_device *adev)
 {
@@ -719,6 +721,8 @@ EXPORT_IF_KUNIT(amdgpu_dm_irq_ack);
  *
  * Calls all registered high irq work immediately, and schedules work for low
  * irq. The DM IRQ table is used to find the corresponding handlers.
+ *
+ * Return: 0 after processing a valid interrupt or ignoring an invalid IRQ source.
  */
 STATIC_IFN_KUNIT int amdgpu_dm_irq_handler(struct amdgpu_device *adev,
 				 struct amdgpu_irq_src *source,

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.53.0

