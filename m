Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796254652;
	b=N/6HCwGucerAm84VjeweavV9HAMkZIpzzuQ0hh/8ysTq5FmBFY6J2V1oao13TzkFLIcL
	 /mQXQkRIZzHyfy6vs1QM9tjSTcI0JDKGXBp7c//vGLl2iA+dRL0svZnDbbqx0SyH7nuXK
	 2SdrAVkeEsNi/akKccechI54rQEvpjoqL4Xvmu7y+R3ZFD8N7wi4lqCAf5w2XqY5p9gmt
	 35air6rUUKQRyyOhR+RyW6lfDEJgjU2Qx4PdZDjsv/NP6wMFmccllPGGkbMjkRGFzwyjq
	 AGtWXd2jFyu1SLREYuL6gQKk66027hepQRNIE2L1dR0VYGRkf4ZgK0g4zze3gEQxISA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
	b=45P6zr+JMzY4NLN6LkoLCSIB5aFH+WZOS9cVP6IH5oMsFEgGT0sJ4iLZSQdWj11TUMgI
	 c1Evx4b5+B6gNtQEVHdU1KQHcOiv1oAzzvpywHGvOnx/xlQFaXUYg/K9U+PDUZepxkGXr
	 czJDHti2Iu87s0n3l6xMBHcemGkNP2Y6I+G2FhcUTZuuoSaCGFBfaXUDJOqejZPdLsh+n
	 Lgh1KXzmO/7yPrsIJqCdBNw2ECb0e+icCY+RcJL3X5D+glZfCPSOs1wA90mlpTcbBLIfR
	 kgr9ybC4J7tfpgAuzuc6Kp60vybT81wGmYl8FmuHADj34D/3I/lY5OeI9RaFpTctfmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1FiePUd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85254606A32D
	for <kernel-janitors@vger.kernel.org>; Wed,  2 Dec 2026 23:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85254606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1FiePUd
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5235be7be9so224132366b.2
        for <kernel-janitors@vger.kernel.org>; Wed, 02 Dec 2026 15:37:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796254651; cv=none;
        d=google.com; s=arc-20260327;
        b=KHXnClpywsZpJfvb1UFaXC1a74AuqN3PVcIzUNF0elkFYg/ICuv3//MYiKt3TDd5rb
         3AHchu8a/Ls5KaGpoOPfRGmyZowBdwTMmjAdl+OGaXOzTd+MPvFJRIl6PqApyjUQ1CZT
         2ZQE1VHylCsMhrk15ogUclPl7MM7h66NzVzfEW+nEWwQmO15lcZOCrrzA7x9sHp5XZub
         98rKBHp5Wum4Rhm563/fJORvvwc5ze16KXZuYBjQLBXA22RYe32625O7x2aUew61LpKk
         +9pMbtGQAF0qf0x9arboeVATm/omrXh5h41Wns22uVekdP96v2mWN2kkVlTyldHKboGR
         WDcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
        fh=jpVrpev2dHBVWZK+barpYYwxfTiIoCdGDQ3+GNdmEzA=;
        b=XMWSj2dIHwIjEMtKdDR1GVqaSvPYc9ANxtTe0Hnla6blhaqp952VwWCuG+rDH8gLPs
         1JMn5bpJUgNKwAtRBILI5tvARm9nH2icJe4jxXZc6KaxKgz9G3mQDG+J6ExvHdrOG9Q2
         t0kEWmg4e81CfTWvE/BgY1uweDxi6L4QilosLEXDC1UFiv5aPv+3/2KfpQZ2IX/vTp/2
         mlPCC4JSTwOVsvKHorxtNoJs+VfoxRRbJ4m1PXxRzv4wUdRGB491kSe79OCYP8UdREW2
         iwZy//j7GZbPy5mOJvs6LQUeFxGEKF5HAps+U3XaReCXhaDF6qv5WPYFbPSv2Qm/3jqw
         6Tug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796254651; x=1796859451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
        b=E1FiePUd0LroahfRcmmBf27TyHXcXuqOVfzjHY8zjXoMcuFhdzx4ZU2ZFDAmotwD43
         UpJPqe2daXuSVzXeUMR32XrYf8CrFXT52V/aebmf46MYZC09SQtBYvsw7YzFb5F9RnFS
         yXaYc//JivjZYMCDp2/mKaeLRuDFLUmAY9cOmTZVhbTCxSGfNxLkLGfrmU5KDaavKQJk
         5bNmyZkdm1u1ZnqqjgXOxjnbn9uxgj+9uSMLJRRUdeGNty6B5U5zmKOINUuVcguRXqb6
         YqKofATrqrGB5MibVnUtac+ThKPZP5v6Vss9XA6RlKQQbC/EWG/kB6p3anN/wQ5rJMp2
         7dmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254651; x=1796859451;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KZMZ9Bsw9qL46MezH/Y+EDltgb+G3pt3C+RsVEIr60=;
        b=a6QK2Ulz37mlv/g2HlnfpcFac1SD8yimolEcQ+pgQzIQe4rpc69wr3sFd4lmIn8MuR
         lJ5UViCZVGlHVvsbE8ZWqyroGkmGxaf4Y8sIZ/H9frrFnzXasRpZBZLisSwRlZ4cjqqu
         1hNMIPwtPeVEn4pdBW15/kmFN8fAepWXwS3LyUAVLQmrpjQdAwKOU9+iupYP51IjNX2E
         4EMjOVXfmuSSn2wzlCOA1jKhIRX8S0hSybZBH12uwgbZ8H5x+69M05CeS0VnoQWriyWm
         7Dd7bGhoAmtp3aXHztDwULKhR4/3gbqr5561pztzmvPTBcNYTEfTRcq5nipFnZO4yzjL
         rXuw==
X-Forwarded-Encrypted: i=1; AL+hErF/n/Z2nJQm9Qja9LBp1qFndjAYwd3Ao4oMWkJtyItQ9YtabNL3pUNaRlYpHiQw/6zwRz3DeRDpj4IsSJrfwGY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KK3wg2TjCDu26oxsnyfErJuV1IxQ29iqMDDipj4rBH3BEt3nv
	U2fbZeARLPaqHxIaAZF4nvqdGiqUyUck+QMQHXFBkC4gRvMgQx0niFiujOMFTHEtVhS/j07kMEs
	DKlQRioxjMcx/NwMn6MxUvISu4eFmI8Q=
X-Gm-Gg: AZFdTZdvD0T9vau3Ao7PAXLmYS+viMzCCEHpJ++dSjFfQ0Q9eP+cMwhwDEw7wDqaZKj
	TBuUIJEJTz07/O9qgBVmQb42gtUiYiOFAn8+Vi3w0n7hOJ1C2H/3OT5HEEGjlQqIxBHuxm++dos
	ow8cxchOv2xHp5B/hGdkThgprGqcHKq9rk+SYv47rwgjQPO4dynw44i5xv/BerWelwsyUgCh6JP
	W1zoSKV+wesJQS7lonn82pmlWqnpptmn5eqKTWd4mPxW6aXTYT2XjmfiSilNp8jVJqEJ1VLfOqT
	2JCmcZaUHALu3V5JhM+d7C0XrQR2Kht5xETH+dXre+eHDS5Sq6v9Mk0T7/8PkTUP2e5lpOzLMYQ
	SZhXFKayqv33ARFels/ERBDb4ZoypjFnpjIoNWRoqyb73sNXbGaaW/rYYLr1wmHinnAlS1Ryrwa
	yp4cJiCkKzHoF4drCzPRUz8A==
X-Received: by 2002:a17:906:1c08:b0:c50:95bd:e491 with SMTP id
 a640c23a62f3a-c513a84b2cfmr2616223866b.28.1796254650917; Wed, 02 Dec 2026
 15:37:30 -0800 (PST)
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260816143835.1068971-1-julianbraha@gmail.com> <20260816174129.GU2636677@ZenIV>
In-Reply-To: <20260816174129.GU2636677@ZenIV>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 3 Dec 2026 00:37:19 +0100
X-Gm-Features: Aa3M54rx2hckz2MhNjDbIbtwPNCSJDFqfG28r29H2jdQ2LGS99vxCPZo4oSZuLo
Message-ID: <CA+=Fv5ROLcA2_LDsV9xBJFOr2GcotTAPQ_pgFBZxKzWzGa=C6g@mail.gmail.com>
Subject: Re: [PATCH] alpha: cleanup dead ALPHA_LARGE_VMALLOC
To: Al Viro <viro@zeniv.linux.org.uk>, Julian Braha <julianbraha@gmail.com>
Cc: richard.henderson@linaro.org, qi.zheng@linux.dev, 
	akpm@linux-foundation.org, geert@linux-m68k.org, catalin.marinas@arm.com, 
	rppt@kernel.org, joao@joaoff.com, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
	david laight <david.laight@runbox.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Julian, Al,

On Sun, Aug 16, 2026 at 7:41=E2=80=AFPM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Sun, Aug 16, 2026 at 03:38:35PM +0100, Julian Braha wrote:
> > Currently, the ALPHA_LARGE_VMALLOC config option can never be enabled,
>
> > meaning that all references to it are dead code.
> >
> > Let's remove this dead option and its associated code.
> >
> > This dead code was found by kconfirm, a static analysis tool for Kconfi=
g.
>
> See https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/

This patch and Al's earlier RFC have been sitting there for a while.
Looking back at Al's RFC and the follow-up comments, David suggested
dropping ALPHA_LARGE_VMALLOC, and Linus questioned whether Alpha needed a
configurable size. Julian's patch is in line with those comments, it keeps
the existing 8 GiB vmalloc area in a single PGD slot, so there are no extra
slots to preallocate page tables for.

Julian, could you include Al's rationale and the link below in the commit
message? The old code relied on the fault handler to propagate new
PGD entries, which was racy. With a single slot, later vmalloc
updates go into page tables shared by all address spaces.

Could you also clarify the comment in callback_init()? With or without
SRM, the vmalloc PGD entry must be set up early so pgd_alloc() can
copy it into each new address space.

Link: https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/

I build-tested Julian's patch on Alpha for-next with defconfig. The
kernel image and modules built successfully.

Regards,
Magnus
