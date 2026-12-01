Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137136;
	b=wHvSM9xr5r3HJtGRQCe1s5Mg0ih85t5tWkGF5x7WzMIARNO5mHVGbmmgSxooq4eMS/uf
	 jnpTi2shHhFFsBQDshn6i0gCEXIfwoJZ207RomlihAzo1kX5VWPn6HZWhMEc87G0YJcOH
	 3C8R8bSwXQXDbjvvbiODwL+TBxTz+H6V7EcZUtUf3xG949Fm58h9xNkeT3cMSy6qKjXXF
	 KEn99AV2S+9alOEUN2uSKs9WvGdyYuE6XX2+Czv6tf+f7ADrYJdhy4xy2VGcOd00IhU4d
	 qG0cMU81zSQ64gOVznViXZEPcW/lGumuLZzZcvT4QC5XSKeouR1yJojVFuWCt4DmyXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
	b=wQxpmsKHoBmlx4vp9oABH6KLSxKWcxLE1rWJ+ntqsUxgIzey8jvmPU5LIAmrlUSooDxx
	 vUMXFxElqxQoGx06wNBQjVtISc7GepyWTLUoOP191ZIwKeHUz5WcvFmnnszKLar4i31lZ
	 LB6nEIB23QF2KqJ68STG4R0fDCRweEisq2TcMTtGXG/0bBIQjW/OXovKI+aHe6k/dJAC9
	 gPYJIY7luRxZwUq2EZR/ykNDpzml/jQppdxFGA4JZ+oVs0KSLu/JkvEJ5axZVrbfnKrWe
	 y6DgzsJH5DvE3WOtlI7Nlp52yub48mLaB8aAnzR8GY3QEc31X5b5nvWY84TONyK9ZVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xav9JIWZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB87A606A322
	for <kernel-janitors@vger.kernel.org>; Tue,  1 Dec 2026 14:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB87A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xav9JIWZ
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-5778f744b79so413781b6e.2
        for <kernel-janitors@vger.kernel.org>; Tue, 01 Dec 2026 06:58:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796137134; cv=none;
        d=google.com; s=arc-20260327;
        b=cJ+RX4lvAsCRnoQv6zMePoGnp8DAMAVC9rObeA3QuYdQMLAEOuGrenzvI8jkpX/PIM
         r96FmqWrZQIh4nQ1PPN4+UBG+D1Hvk4Kq4VH0UX+hUFAmoIjt5ihRNYfvlQl7K/W73HJ
         I70NIs31OeEzBSbGk/WBZAgqbG3QR6bozg8/Kw5lPuBjD0/BGnb+ISpenB+BVyoAx23D
         gXCFr+GPjL4FHSsRodliEnmA5YtKLlSyq9+6ouQ1nWHp5QE929CARsZgE0OdanY7ET/L
         l8td8cl/WuYESLJpghw52vV1Ld9xz2pDpDcdSgamQ+iEpZscXsUocypPPowThq/gD7Bq
         iYIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
        fh=arxM2t5Hq8VLKUedIe5zKv1Q3y1BmFZskjybCFqfNxA=;
        b=DRylOmo6uD9qimsnCcxGsokhTUs+81tjWp6mHDFB7blfkoi+4QvtLS+dJ4ZOfkuTv7
         18y55yE8r8jGNqqEGQJ5Vc5ABhdMFoDEXIi8pzrscHllsc599zMyNvK9hKVEkdag+jDL
         7pC0F5etudSb/eZXNxxHiUPboqkTqI2ZwPsZrfFfph05NrBjKcxS1y0WeTsEjJbDqMm7
         OG54aB/o6eu473bFSwsrnIcbrKCopANrZvK/DaT7Eum5zhm8zp+Gkv666vxI2OoxIrK8
         3BfVrMM97ABLadqEo0zjLudJyRYcxZfspQCR/16OygG2xMqpX52xHQ5N5Av0vvu2JmpC
         38nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137134; x=1796741934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
        b=Xav9JIWZQPnQ0bXM8NJWO6xXu4ILlQmnavVaToIQ+9CEVVU8S4P2bnGibu8rLYCyKR
         3zzWLWaw7CUMju9v7sNkD7z2txaAtQ5qdBZXOW8iq5OLzhcXVlzg8LSgknerenCyX9bF
         0AuclnxogA2FIczQ53PWKFbCA3rlwGclEf9KixNbdd5KMISNvFIhBx4FkR2wH1wAF12X
         61UbUJkIH5PpCTr7FQqrvmVddU9G60LyQEayO0csXVTCYVPStdzlRLR9XsuCp7TsK2Am
         up907jXaDmUmEwUqGp5BWQt4NuWndbzRZAAGw6VjFuXvZfcAXfKLx1kYoXHKxFgemlh1
         +wpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137134; x=1796741934;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXcowFYrFjIN+kDKRjYRzv9yhEc6k//F/CGjIELA0Ts=;
        b=I9WNhnZoWfDoxEeTDKARB/gZ4nY7ASMw4W6eKOeu5Cg1eArytWKAPbCPLtnENIyWHl
         R2VehEPLJoaQ1AGOAT2N1GnFhEtj3/g6tEfgT76/5gHuAaoR1IkqJ4fRYqWzX8trbuu1
         +L51U37VWBFG+MoqaB+/h24znNC56uJHfRytcr7Hf1k4f/9cpPwASkDg4X+sbchlij3W
         /nyNmLDQOa6okpuII9ctU/aIdp0Ls7c4LX5oXse05wa3SdEfQItKeXhwAzEvXEWAg/lb
         wDmfJubJeEFdpvobtx9xf4Xg5U2K+USHDlUDn3XPL7/NPuOKIXDe4CfOpSWF1mCtFLR/
         LiWg==
X-Forwarded-Encrypted: i=1; AL+hErHhaMuYz6LT4ZF0FH2V4VozO2WLGegbS16j7fYHJ30SL6LtWyriKqrwbIVwo/9ag2dPDzmHyQO5LWL7sQRC6xI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YHNLj0awVcp0Zl54necPKF8heC5oE2cwT+sXeuowxH32Bybmv
	wMxUbJYTFxTWiJa+2gYwyLIAYHXlm8UfHrHlogNhed25KQQmHi7+/ioCoDwvDSdyuzZronLivZv
	xz7ulTmscCvvmY/sU4Y9s8qG+w8IX2UU=
X-Gm-Gg: AZFdTZfjfyegotLuLP1QMADc26ZcF2LW/y2iJk8KCjXwO+4b6Urc0iI2yFfaogP/+CP
	L8ebX9uZT0bIMzGdYEhH08bvh3rz5C5ul7e+wysgv9IfxIXP3owxO5/aMU8jtg/2t/+82dj7TAW
	Vnxxwadmyb5YciL/vtcvgLmaUJXouTqeicDWvFf1jZHReZnSs11n8de6xh2fG63G9uu3As0fxPk
	bCPFuKrmU5Gd7Cm7rRlU1ecwKPGGgn/NhYUGTqQ679j3T+9gnkJzn4nL76ZWcc4WWWUWTGSC5Ur
	5K9nTXwR+Ubk8BBfJOXwJSB6PLUSMRr0HnaorqqMGozh+9/WRxfCtsgWw3J3+Mejw6HVv5btJbx
	dizCzIgoNy7fifydbaDJIMT8nPrRjTYVNyItbosHFHnyjG2jsmtkY0al5n8K5P6QOkrenRZ6niK
	OV4R42H5OQ2R88aEGABZsebeoC3ZIpxkehzsCUdWoW4JQF7hGJ6zi2bnlKVHQ=
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id
 5614622812f47-57a0bb52760mr55855061b6e.6.1796137134559; Tue, 01 Dec 2026
 06:58:54 -0800 (PST)
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <e859ee87f857611a51494e2ff0184e7370b3321e.1796131563.git.barant@fastmail.com>
In-Reply-To: <e859ee87f857611a51494e2ff0184e7370b3321e.1796131563.git.barant@fastmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 09:58:43 -0500
X-Gm-Features: Aa3M54oTGFHhYGnmbdn32p17EolkfhPYZitUrOCJjWXSVq0HRr6u0qsl2ABpLe8
Message-ID: <CADnq5_OGd9LyxfE8UGVVe3_5GsFiwT6yvXFWTKoAsfcm+uLu6Q@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: Document DM IRQ return values
To: Baran Tuna <barant@fastmail.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
	Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, kernel-janitors@vger.kernel.org, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed and applied.  Thanks!

On Tue, Dec 1, 2026 at 8:46=E2=80=AFAM Baran Tuna <barant@fastmail.com> wro=
te:
>
> Add Return sections for amdgpu_dm_irq_init() and
> amdgpu_dm_irq_handler() to address two kernel-doc warnings.
>
> The initializer returns -ENOMEM if either workqueue allocation
> fails and 0 on success. The handler returns 0 both after dispatching
> a valid interrupt and after logging and ignoring an invalid source.
>
> Signed-off-by: Baran Tuna <barant@fastmail.com>
> ---
>  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 5b4ff079cd55..067632ba5f70 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -387,6 +387,8 @@ EXPORT_IF_KUNIT(amdgpu_dm_irq_unregister_interrupt);
>   *
>   * The low context table requires special steps to initialize, since han=
dlers
>   * will be deferred to a workqueue. See &struct irq_list_head.
> + *
> + * Return: 0 on success or -ENOMEM if workqueue allocation fails.
>   */
>  int amdgpu_dm_irq_init(struct amdgpu_device *adev)
>  {
> @@ -719,6 +721,8 @@ EXPORT_IF_KUNIT(amdgpu_dm_irq_ack);
>   *
>   * Calls all registered high irq work immediately, and schedules work fo=
r low
>   * irq. The DM IRQ table is used to find the corresponding handlers.
> + *
> + * Return: 0 after processing a valid interrupt or ignoring an invalid I=
RQ source.
>   */
>  STATIC_IFN_KUNIT int amdgpu_dm_irq_handler(struct amdgpu_device *adev,
>                                  struct amdgpu_irq_src *source,
>
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> --
> 2.53.0
>
