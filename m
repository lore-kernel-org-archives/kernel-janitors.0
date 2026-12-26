Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798284775;
	b=asdNFCQN48JNAM7jjbl5w8FlQ13g9vZzHkn+4vMMzj4L+Q0hXUxKJSxEKq+4BZ6ypRBp
	 QU+x4rJW8em79E0YMuBQCULZi/b+9xHsuJbSiFlCqzbTVzONu47oVEph3Lqj1oTHXtuD1
	 FGnF9L/TjjrS4bzlUm6SjJP0F6Jk+Lzl3n52W2/7sh9430Jmw5HsrCef1ygdEoxdCtc7u
	 XYOZ9T6w9RCJThJzoCxwY00dMiaXc2a+dAQt8Vg4ctQmkVsOqBp+Pj5dqQa/fcMMcEqt2
	 Q68tdliEBwSKODKMzBAkseW3RS0RXFV+ng7LA+gHC2J8jNdkfJL4vUF42q0dCD/GwvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
	b=OCpOdQfGQOHfly+Id2laLqUko6j65+o36oUtQo9eL1D8XS+RxARaZxxOAkTLMq1DgQTX
	 7X72AG89MontN8q4kKUxZXuCXQHKVAPBo0QPuGxRPH8ftIGRPoZpUPbPaGDTrPsq0REKy
	 afCVVfkikeuz/UGusF+jCc3vOjh5DBUCPmSF6l+ehdTaddhvlI23yN+RSKde/MQOtDlIX
	 mJ9tbJgNwZGNseOxOdfGR3FSHX3c6Db7KCa9fXe0sIeH45w3Z8DZYepFzacveSLGDzuAQ
	 2a/4oSCariIzFdLtfJZwNFMsgkS2RsMNcsL5q8HEacxexNo6F34bVWYkqiTQHy/ZSlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIYKdvbV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38864606A31F
	for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 11:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38864606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIYKdvbV
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a36f27140dso967821241.2
        for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 03:32:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798284774; cv=none;
        d=google.com; s=arc-20260327;
        b=edtCM88z4tsEI8kCm5QbjzebH04XKhBqvHRwOaqE1cH2b3slzsnW/H+J2XpB/+cd+m
         KF6F1hR/PU+Anv/MaNsJLxc0jptoCYwJ32mmxrA0BzKnAlaRzH9h8dJcHN0Se0GsSjsJ
         FnG0yB9PZyP/iIo2iqr5zPFhjtg2vkYXmkIbcRiYtpe4tKf9ESInSqM7A/NLdrHwk1o+
         bhq5n18c/xTp88BzXrzdk+QiNYb3BcfEVPIdQXU6/p68iqix52SBudmIPzF9QiY5T5rE
         T9hG0TeousEBZ9fxrrlpTNqmwyyF442VjvrAanxC6nNIjPeGArHn42ZNVC6Tx1meeEpC
         rlWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        fh=f20FzKKOg7LBiLN47xM+lU59z/SOi1W4d0mh6Zo5jnk=;
        b=gmM5tMkApdact8oWpq7KHJJr4+4+DxYLsMbwbk2CL5ZkDokGS+lii6ihDKDz0kJdAJ
         /NYrEYhzI9LwXKMIBLktYXz1KplAlh4+BqUaxW/F0dfdZpxTbdTx1bpNIz10QdMqcye7
         VnLacSFIVf6fIcDxTrJx+8JxZw66QjC6f4OsEIiZZXPPNcXLpNwuV6l8GXxXsRN7SZR8
         xRyho5lpsyRsYSd3AOds1uU308IpPpEezHhuJYEN0TKGHue2LzftNKk3E1aVmQ9MhYlg
         XXn/AXQ9a0ruVccd/LsENBCaWgOC7sm4ZecsnU4ZpuDSwhCT0bTnqlB4L/w5qjAo4UEf
         HTnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284774; x=1798889574; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        b=DIYKdvbVZai7yoMDQjbAKtae388maKkCLDoB3zmeIMEUifMuFB954G/fMjDedqlR5e
         RyldrA1D1L8W+j1Eovlsu5748h+0PwbIQ18y59kj2258PbQjd7fNtLBcObzDLEfN8W2X
         pV2LxejBvdha7r/uYZyU0U5Y2nDj0g9VavSafsMTawn2T2DcUOUM2Oqu0Hh6lzJRYECz
         x4e02T7NJqCVl6AcgP2IRnXmcrnlHODPyZB0B9C4+/eK26+1heD6mU9d0bhRmLx+C5qc
         vcOknGgUuAZMf6pFZbAd0VXbyab/oouJzCM4eXzkztB0bOMW76mpshvWGAw8XUSON+t4
         gnew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284774; x=1798889574;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J+0F0B/xMdOJiUDB9zXI3Pc+qhgbc6j/tS8rs9/lgyo=;
        b=N9RbOLEPilexTZ/lHvVQbneYQMMleS69w45oB/OiyNRGtkrGX1PVEkkLBCRWLofNdL
         BpoAJaUpLpcvtAz43uBKOB42Nw6vZ9FJKR5eOrnmn7P2zvUisXR5VpLMEVSwpzsz0M2T
         lWrowuhaUIKqVbPPRoutbHAh3RrXLfU9Qop0N7NMjbzy7Ag31AjPIum3f1eoBwIxr5/C
         ny3zKEEkERvsxFo6DWp/YrcCmCL1gSkrlND08oIs4ShKXHuGK6dsvD8JhqTO9LrXozuK
         DRrSG11Yhlvm2yoVd33USOpvtLSd1cZlK1zK+3RIxNqr+2TuxqxoVxVKDucJqAksz9WA
         Q1fg==
X-Forwarded-Encrypted: i=1; AL+hErG9Xf7i6pDpENEgj5iMcm1t4Qw5wfef2i0N4C43lx+HRHezIdM95E5cHUXnT7a1VIH5y81tOPpemaWD0j5JRN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeg8EmBct21nCCg2naqq9HbOGJ26vooWOuGX3jlaJLQ9ff518R
	gMB42MZi/RParVG04xJZ6a2igmESSLCxIJCPVteONhEYpXG3IprBOFb8b+lfnA0PGUimnUe+IhQ
	Wz8+zEFALbgOtDyPEKfeSq7KX6bkJGZ0=
X-Gm-Gg: AZFdTZfljGaBtoO00voCc+w/qWAzDy9iyLQB6kpUQJHwp/HPL0090z/xfHzAobZAEGq
	1Vc1TJpcURJBwVNsh4PKYDhpCXSbSdxGV6j3kdrOFiXiZQkDDcFGTPJzgmpoCnM0LWui7MItREI
	Q5ziyuh0NR1c2Jy7aLTDDyaVPRAaosYtmvExROEiLX9TVwxof7Bld+iihLZ9eYecB0bQXvHH/4T
	s7LpQOPBK9VAWDUsX4QfQRnXVu9ia3lJ4CphDBRzxnxBI69fFr/xObOGQglInxfqLWDsudH0toC
	v3DtOKX0vaPOgN3wcfgT8bAA37gfvZ9ESNUFCuOKtzl/DqBx2mS511QbUJrVKn/gTtfbFquIade
	AqBRVC72GCvm2szDh4QcwuMVPXZytkVaA8XtIzIRj0OdyUmj3Rg/8CL1Mkrw/bbpLB7Mlz0jt1M
	8EWpwesFdSehPwbK0mhJR4GpFwQp82GWBvHZWRmgpgNZH7a7vAIr0vGzpctIY=
X-Received: by 2002:a05:6102:2c1c:b0:7d2:d45e:5c9d with SMTP id
 ada2fe7eead31-7ddbffd7947mr3652092137.13.1798284774127; Sat, 26 Dec 2026
 03:32:54 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 26 Dec 2026 11:32:53 +0000
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
In-Reply-To: <567a7129-df2b-4b63-b823-7f44b0a8c394@web.de>
References: <20261226001341.211005-8-mauriziocasciano7@gmail.com>
 <584d94cf-05f0-4b78-b830-09f326eb5e15@web.de> <CAO7O_xj2BN4j-Ltr0-=zM=F3C9DFR99uzFA-DJxy0Dg5F6THnQ@mail.gmail.com>
 <567a7129-df2b-4b63-b823-7f44b0a8c394@web.de>
Date: Sat, 26 Dec 2026 11:32:53 +0000
X-Gm-Features: Aa3M54r1hYVW7mdeScvv_yjQRJM8lKLV48cDUeoxEtCDWJFO19mZS0X-23u7HGM
Message-ID: <CAO7O_xiGigStTvCLHFOHJbXjMR65TNSDDJ3w-h5nSMu9iX=C_g@mail.gmail.com>
Subject: Re: [v13 07/10] ASoC: rt5677: Provide a bias path for headset buttons
To: Markus.Elfring@web.de
Cc: linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org, 
	broonie@kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, yung-chuan.liao@linux.intel.com, 
	brgl@kernel.org, cezary.rojewski@intel.com, dmitry.torokhov@gmail.com, 
	perex@perex.cz, kai.vehmanen@linux.intel.com, lgirdwood@gmail.com, 
	linusw@kernel.org, oder_chiou@realtek.com, peter.ujfalusi@linux.intel.com, 
	pierre-louis.bossart@linux.dev, tiwai@suse.com, jekhor@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Markus,

I don't see a need for another variant in this series. Both callers
pass a struct snd_soc_dapm_context * and use the runtime subclass.
The same local guard covers both. Neither caller needs the card
pointer form or the root subclass.

The firmware transfer deliberately drops the DAPM lock and takes
it again afterwards. I'd keep that handoff explicit.

With Best Regards,
Maurizio Casciano

On Sat, 26 Dec 2026 12:10:09 +0100, Markus Elfring
<Markus.Elfring@web.de> wrote:
> > Yes, a dedicated DAPM guard would let rt5677_set_dsp_vad() return
> > directly if snd_soc_dapm_sync_unlocked() fails.
> >
> > snd_soc_card_dapm_mutex_lock() uses mutex_lock_nested() with
> > SND_SOC_DAPM_CLASS_RUNTIME. I'll wrap snd_soc_dapm_mutex_lock()
> > and snd_soc_dapm_mutex_unlock() in a local DEFINE_GUARD() to
> > preserve that lockdep subclass, following the pattern used for
> > snd_soc_card_mutex in sound/soc/soc-pcm.c.
> Would there be a need to add further DEFINE_GUARD() calls for any more
> lock guard variations (to involved header files)?
>
> Regards,
> Markus
