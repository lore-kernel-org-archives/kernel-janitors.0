Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399061;
	b=1fzqkjaM99WInO463B83iv5TuKP2NckFiAlzq25JcXLd29YNdT0PD0DUECKln3HOtvRp
	 zgq9koldH7Sf/S2Lhmw84D5zDnr9SulYuTcbMYqiDVY0rhExMjC58n2NFcuqGrY88Orjo
	 jn8EBwbqMai0HWxAXd0jUkY0IxKyven8emycty5Y+OIcf+1Je3l1IqRplqdf/yN2JOXck
	 EYWNSD/321Za0Yb7AyTXhY43ejFo2sryChf8tjiyZl3nkiJl0YXHS+RZHsWOkQeVwnpOJ
	 Ib/YavAKHurqVaIrKiSgE3d3S63svBKCa3iVetiYqhAP0ylGpbhbC7dbnLZn3F8/uhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zuv0Q0lUOi58380B2c8QHHiHY5bNWSxlK6UQz9cd+YI=;
	b=nI42SJebicSDunGpOqeYx3U60gbIX+naz7PJDHDlSKh6NUTU6ucCCSxjhJIMN4dGQxJA
	 UdsQvpHi9Qja+usnX59AzYsqJY6bBfRCR+e8AzwXybrylXG4ZQ/QPd51HL/yEyBXG/02n
	 5qPmzb4pPCVwkTodF1WOlYEywi6p0hl37sqG2gY6Lw6VgXu7q70ginh9DrsCtcAwORpa8
	 6WuuAGejqn8+GcO6ob3aEMkZGE9WHAY3S53M5yR3pJNG6ckw8Z+o6v13j98sfBs7hSYJX
	 Diqu4Eaj8voxCyw1NipU+K3+tu3sHzfcixo84J/8CHV5PW6Sodk6MDTIdDF8UeK4lVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woHmWsaZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513E6606A32D
	for <kernel-janitors@vger.kernel.org>; Fri,  4 Dec 2026 15:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woHmWsaZ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51d158acc6so226685866b.0
        for <kernel-janitors@vger.kernel.org>; Fri, 04 Dec 2026 07:44:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399060; cv=none;
        d=google.com; s=arc-20260327;
        b=YV4n4hqThl3hXOZiW2x2rW5/XkIBGnGDU79WtQcH2uzmNxiCbmqSBAAEee8TDsCi2Z
         uWFXXUPDgFfSgh2ZejDAL5rUuI8iA397hwTppzgcpw6PvzFW81IbnV/evIAGtnIlkPN6
         IWB43Kuo2D3XmSmLCPjpggcqzXx1GQ53C8IYfAA1zPivE0smQmSGcy4tiDDRftBaOlOM
         IcxATbx/HI2YrNyjYgfMw1rxHv3oehbruzTkxdywLGqyRNkWw8f+7JsOkdk2XoNLyYmL
         hopy6NcEHif7Z+WOlnaSyYQX0tXkN+ehT+qKCuVirvf+yJzJlnKjVVuvU6+1c0yXBSWQ
         4h1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zuv0Q0lUOi58380B2c8QHHiHY5bNWSxlK6UQz9cd+YI=;
        fh=8URjoXExc77gFTpMGl16Ej+oC+Y2vyV117JEp2j841s=;
        b=i909BmZrrx69CS9gA4IAMFK270HhK3T7VVwCQmTmxL2WOGAM6HMytcio6bKzoNN7dV
         BIXcJSLe26arZSneZxf4CLTXKjOiTXuIbkORdxjSntw3lXv2DEcA+hPq7jFToOoETxGN
         3jxX6qtNyRhiLnuUKs54/AdYJgsCYVT8Z/1XW8dNlG8ftBY5itK26+mFxGTEo8YkvfGo
         OjA1HHnh98MKMUwNDNFRjHiXPr+ZAR+v44iOl64umoWdeB759UNO6Qpiksg1+baQILA5
         bXp5ore+KKsfDJOJ+G/JgquUdSh09xFks9U2Dd6F0uFGZBGfWnMS2vGy5kO05OYMOzEs
         orsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399060; x=1797003860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zuv0Q0lUOi58380B2c8QHHiHY5bNWSxlK6UQz9cd+YI=;
        b=woHmWsaZhgu96OZdkiDoxTVaSGGXUMXDxWoBnOSjWZ4qMuQh4BQ6l6Bg3awZq9vRxk
         7b98VO3R/34UT125e9gQnc7N0MPCSHFNasZTbjy++AoxFMuY5o2EVa8OI7wkdbavE53T
         TJJr/1cNsLbNZRpraztaVdyN5CdaT89B9n3htkB3/WqoUP6m8DBvoPvY9GvnY10mn0ol
         w66OrsouotnHPrPE3kL5EVos8D8IBnVHcw8fQI6vDp+nnUIO3LnRwsRUl8a0FmA4TGZg
         trY0THC5EA+XEBmse4tiKOQYfyMEHNEQgsYWsWTNFEk4Oc9DfA8UxbzT0rYk90Dx1R7c
         ZaJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399060; x=1797003860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zuv0Q0lUOi58380B2c8QHHiHY5bNWSxlK6UQz9cd+YI=;
        b=LP9AxnzxyA/0/5kgki2gEkbpujKEZmbNBtXUndq/ZUmrt63BPSKPyCgBL9wWB/j5zp
         lkJ1hRSXZYtROl+duWj3yzuaEHNgRM4kxrchXPc11989MP5mpWcahEKNHK/fK1JAvr8I
         X+B5DPcutCEZe6xPKFi6TXKPhkIWbGXGzuIK8UDxaXrfeIoI7LnVGw9M5Jqp/IECogvU
         wXttWKLekmuXd9vIM/6QbqxSiSQyUdQabg2yKvVc4wuqq5UJUGyA2QujAvDAdtGYIkIl
         Pjmyd3nJPrWBQRSPWkwVPIn1CPOV8E4oxDOVlrEwEohJgxILcpFA8tYFz4DAmuG9ttnV
         W1AQ==
X-Forwarded-Encrypted: i=1; AL+hErGU4yv/654HifwjJUCZgXuk2o7qr7+8dDFB1/PZ0yNQjpupY3lOCU/XUYZY7lB4FVx+uuq38ZfT58eg2HUbJL8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Iopvh40r4C7S6/UU8chc51J0pMMaNxYJLI+9u3h7JR3fnyGke
	KnOSf9FVi45L5tDzc+T/VI0aZ405C4TOWdHut/YtK9L7Mu30vNq7XrpmJVPlmsoXq3yx9fIbCM8
	n8lYWcmAkNicJ0oOhKC5J7SNBDCoiJ+s=
X-Gm-Gg: AZFdTZdteCRkeM6YRhNRSTbJD+TXm2u7VNypEyF23d3vZ++EekJKe/ZNZQjKaeas1ec
	7xVCH5xx5AQhdfhDzah7LBeWZA64aHoDDrcB2oHMtPDA4AnnB5sMQv22kTE/SND6Y4Y3a0w+IEd
	bj8cPdwdZN2dlO2pqeJh2SF6wceDgjcIvj9ok2eEV8xAtIth5JO1RcTRWIxIPYQE70TUT8s8l0E
	STyHl6z1pXlkiFB+uGjtOAzoNzm/eFk/GQqsqRnY3LwOt/2WzCq0JPvEc6dzJ3dcsF2BiKVrlyo
	5nLqAEfEQtF3TApI+XSRbZJb9oAXToDRyCtbAjujdqYCsNNhrNJlCNpur640KUiuR8gKlLrnSIb
	yeSb0tiyf5oH22x/FnPPzIU6yIhB8O5M9QlU32Ei2EOW6CLEad6E/zoUO4nb9tLq76kJSOrf9bp
	4fNOKlEAO0gYBGAYWqCPCdYaI=
X-Received: by 2002:a17:906:c3a4:b0:c52:6623:b572 with SMTP id
 a640c23a62f3a-c526624004emr111548266b.36.1796399059448; Fri, 04 Dec 2026
 07:44:19 -0800 (PST)
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203165851.2505535-1-julianbraha@gmail.com>
In-Reply-To: <20261203165851.2505535-1-julianbraha@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Fri, 4 Dec 2026 16:44:08 +0100
X-Gm-Features: Aa3M54otSngAfk1VFFv3ASSSPBNgVgNonikWZPg8aOkos_qEQGg2oK7kKZWwZ8U
Message-ID: <CA+=Fv5SxmxO-ymETUPU6__HX5GZ=YomV-U5Z3yahpvgs8BgYnQ@mail.gmail.com>
Subject: Re: [PATCH v2] alpha: cleanup dead ALPHA_LARGE_VMALLOC
To: Julian Braha <julianbraha@gmail.com>
Cc: richard.henderson@linaro.org, qi.zheng@linux.dev, 
	akpm@linux-foundation.org, viro@zeniv.linux.org.uk, geert@linux-m68k.org, 
	catalin.marinas@arm.com, rppt@kernel.org, joao@joaoff.com, 
	linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-janitors@vger.kernel.org, Matt Turner <mattst88@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Julian

On Thu, Dec 3, 2026 at 5:58=E2=80=AFPM Julian Braha <julianbraha@gmail.com>=
 wrote:
>
> Currently, the ALPHA_LARGE_VMALLOC config option can never be enabled,
> meaning that all references to it are dead code.
>
> As Al explained [1], the code for a larger vmalloc area set up only the
> first PGD slot at boot. It added PGD entries on demand and relied on the
> page fault handler to copy a missing entry into the faulting address
> space. That synchronization was racy.
>
> The 8 GiB vmalloc area fits in one PGD slot. callback_init() sets up that
> entry at boot, and pgd_alloc() copies it into each new address space.
> Later vmalloc updates use the lower-level page tables that all address
> spaces share.
>
> Let's remove this dead option and its associated code.
>
> This dead code was found by kconfirm, a static analysis tool for Kconfig.
>
> Link: https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/ [1]
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
> Changes since v1:
> - add Al's rationale and link to RFC (Magnus)
> - clarify comment in callback_init() (Magnus)
>
> Link to v1:
> https://lore.kernel.org/all/20260816143835.1068971-1-julianbraha@gmail.co=
m/
> ---
>  arch/alpha/Kconfig               | 15 ---------------
>  arch/alpha/include/asm/pgtable.h |  4 ----
>  arch/alpha/mm/fault.c            | 24 ------------------------
>  arch/alpha/mm/init.c             | 10 ++--------
>  4 files changed, 2 insertions(+), 51 deletions(-)
>
> diff --git a/arch/alpha/Kconfig b/arch/alpha/Kconfig
> index 79700e350603..e78174c8d990 100644
> --- a/arch/alpha/Kconfig
> +++ b/arch/alpha/Kconfig
> @@ -520,21 +520,6 @@ config ALPHA_WTINT
>
>           If unsure, say N.
>
> -# LARGE_VMALLOC is racy, if you *really* need it then fix it first
> -config ALPHA_LARGE_VMALLOC
> -       bool
> -       help
> -         Process creation and other aspects of virtual memory management=
 can
> -         be streamlined if we restrict the kernel to one PGD for all vma=
lloc
> -         allocations.  This equates to about 8GB.
> -
> -         Under normal circumstances, this is so far and above what is ne=
eded
> -         as to be laughable.  However, there are certain applications (s=
uch
> -         as benchmark-grade in-kernel web serving) that can make use of =
as
> -         much vmalloc space as is available.
> -
> -         Say N unless you know you need gobs and gobs of vmalloc space.
> -
>  config VERBOSE_MCHECK
>         bool "Verbose Machine Checks"
>
> diff --git a/arch/alpha/include/asm/pgtable.h b/arch/alpha/include/asm/pg=
table.h
> index e96fcafc3f00..afedfda13543 100644
> --- a/arch/alpha/include/asm/pgtable.h
> +++ b/arch/alpha/include/asm/pgtable.h
> @@ -50,11 +50,7 @@ struct vm_area_struct;
>  /* Number of pointers that fit on a page:  this will go away. */
>  #define PTRS_PER_PAGE  (1UL << (PAGE_SHIFT-3))
>
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> -#define VMALLOC_START          0xfffffe0000000000
> -#else
>  #define VMALLOC_START          (-2*PGDIR_SIZE)
> -#endif
>  #define VMALLOC_END            (-PGDIR_SIZE)
>
>  /*
> diff --git a/arch/alpha/mm/fault.c b/arch/alpha/mm/fault.c
> index a46553b5e7d9..1d49776333d6 100644
> --- a/arch/alpha/mm/fault.c
> +++ b/arch/alpha/mm/fault.c
> @@ -153,10 +153,6 @@ handle_page_fault(unsigned long address, unsigned lo=
ng mmcsr,
>         if (!mm || faulthandler_disabled())
>                 goto no_context;
>
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> -       if (address >=3D TASK_SIZE)
> -               goto vmalloc_fault;
> -#endif
>         if (user_mode(regs))
>                 flags |=3D FAULT_FLAG_USER;
>         perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
> @@ -289,26 +285,6 @@ handle_page_fault(unsigned long address, unsigned lo=
ng mmcsr,
>                                                : "access violation");
>         force_sig_fault(SIGSEGV, si_code, (void __user *) address);
>         return;
> -
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> - vmalloc_fault:
> -       if (user_mode(regs))
> -               goto do_sigsegv;
> -       else {
> -               /* Synchronize this task's top level page-table
> -                  with the "reference" page table from init.  */
> -               long index =3D pgd_index(address);
> -               pgd_t *pgd, *pgd_k;
> -
> -               pgd =3D current->active_mm->pgd + index;
> -               pgd_k =3D swapper_pg_dir + index;
> -               if (!pgd_present(*pgd) && pgd_present(*pgd_k)) {
> -                       pgd_val(*pgd) =3D pgd_val(*pgd_k);
> -                       return;
> -               }
> -               goto no_context;
> -       }
> -#endif
>  }
>
>  asmlinkage noinstr void
> diff --git a/arch/alpha/mm/init.c b/arch/alpha/mm/init.c
> index 6c28947d6e2d..d6b9b8418543 100644
> --- a/arch/alpha/mm/init.c
> +++ b/arch/alpha/mm/init.c
> @@ -45,12 +45,7 @@ pgd_alloc(struct mm_struct *mm)
>         ret =3D __pgd_alloc(mm, 0);
>         init =3D pgd_offset(&init_mm, 0UL);
>         if (ret) {
> -#ifdef CONFIG_ALPHA_LARGE_VMALLOC
> -               memcpy (ret + USER_PTRS_PER_PGD, init + USER_PTRS_PER_PGD=
,
> -                       (PTRS_PER_PGD - USER_PTRS_PER_PGD - 1)*sizeof(pgd=
_t));
> -#else
>                 pgd_val(ret[PTRS_PER_PGD-2]) =3D pgd_val(init[PTRS_PER_PG=
D-2]);
> -#endif
>
>                 /* The last PGD entry is the VPTB self-map.  */
>                 pgd_val(ret[PTRS_PER_PGD-1])
> @@ -147,9 +142,8 @@ callback_init(void * kernel_end)
>            On systems with larger consoles, additional pages will be
>            allocated as needed during the mapping process.
>
> -          In the case of not SRM, but not CONFIG_ALPHA_LARGE_VMALLOC,
> -          we need to allocate the PGD we use for vmalloc before we start
> -          forking other tasks.  */
> +          With or without SRM, the vmalloc PGD entry must be set up earl=
y
> +          so pgd_alloc() can copy it into each new address space.  */
>
>         two_pages =3D (void *)
>           (((unsigned long)kernel_end + ~PAGE_MASK) & PAGE_MASK);
> --
> 2.56.0
>

Thanks for the update. Built and boot-tested on my three-CPU ES40.
A vmalloc/fork stress test passed across all three CPUs: 3,300 forked
processes and 13,200 allocation/check/free cycles, checking mappings
created before and after fork. No failures or new kernel errors.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Thanks,
Magnus
