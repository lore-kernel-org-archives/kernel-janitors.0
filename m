Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317140;
	b=WzyapNQ/kg+QcDwuiGMCrd9pNI1edq+Xb74hpJNuENCaKCK3I3N3CUNmcZfIF/nmMp7i
	 4mL/Ouvxhno9IinnUcB/Mu3f2k9UjGkmz3jotez1otMkBO2utj7XCo9+xKXETP/FO6c3a
	 G8Enz4L7R+bkNbxexD4fGJjcKEs82n631/HQLnsvz+v5PfTj6EsvGL9959bhgYUtPuNmK
	 l1+WhLAc9DKY72ag2oCx1VJZPcIkJB9nSXFF5u9Ubyw3GOX6thFOqZWkhjv5CdyyZ/IeX
	 D5fJ4Cb6msKz0EES3QY8m8+M6tXtN3NgMl1C/wqrpAqg2GMgN9+DmVfEkJT7aUCf6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JyDtCcToVqDYEpXzZaCd8g2rHKe9WyEKqtBz+USfQpg=;
	b=F+ChT+g3S86cjOzZMS0sCyCSMGCalvoAMat8gp4jJ+S8WujpsMsHo74Pp0RQiZ9GAspI
	 Dg+1GEX+Ya+5Eybd74vxIFARFmI2si1Ji8GCAXLyRrAMjIlvqh3WhJZQpnCtOXw4Ry7aY
	 xbS5CeO26rwBYjLfkhO+9BpxRQzhEhxRmDx2+gE9gD0APz9Dmq2VgcASryN6xAyoXkDnL
	 cMJ6jFXKVHDq1BaT2oxK7hDZYEBkEtEpzwl2Q+6rykadETZ4XO6GptIFBVLebsbhOg0yB
	 oexngulOingwiBiKbM4b3JMfIx2pxDQe0dnWRLJOpbxFJtHA/vZHmqV21cYPfDKgdTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t991um1X;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA563606A32D
	for <kernel-janitors@vger.kernel.org>; Thu,  3 Dec 2026 16:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA563606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t991um1X
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so121025105e9.1
        for <kernel-janitors@vger.kernel.org>; Thu, 03 Dec 2026 08:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317138; x=1796921938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JyDtCcToVqDYEpXzZaCd8g2rHKe9WyEKqtBz+USfQpg=;
        b=t991um1XpL4pFN0GLs0gRKoilfRb/1Z2rS+GK7IX0TNgh4/fIBc6mSBV5GRIveDIlo
         WpzBJN5HKl/yQ0x8crwk72oJyERBtZgrA69oxvD0TCq2DkKSK3Weprxh6FDWereeOKPZ
         SetIOtMVmBQOdJ8Mx0KWP33D8wMimfsRS98XZv2A2WvgyPgt1elKSMxvZ/F03ujGtmu7
         3q14YujjUkR0fZH/F2i87NijZkPcHkssDf6DGp8yWdt9lKRzwU0v6wdSA+iToFjS6cTn
         2oDpBeeVPdm/ZY75gD8fA9qO8Gsdm9zFeqJ4Zk2dMSStXD1+mZc8lgkk4VoQkKjzGceR
         ZviQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317138; x=1796921938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JyDtCcToVqDYEpXzZaCd8g2rHKe9WyEKqtBz+USfQpg=;
        b=gdlL8zaMWd+HVUaE3PYucCM5MIcwP8f5P1Qgg5qiVm2lk9BuashVwE/B0SqUfH1f27
         tO1aeu9bftw7r44tCvno9BZyUC+Br4hRsKx0F26R4D7VVEzZzeAlvcX2+juQ6lEYOQwA
         NOlSufN2t7GwxX/6Efl6dOjXcVo77TT6KylVvY/NjJUzTmuQ5HWc6aFg+y4ny5BeoBjd
         TEkYHVJ9gBXlNuZNKF0v6u14YiWA/85+WRxBufkmRFWT5rn50KlxhvaLlEB8pSZuSxCs
         aut7ruVjYTtuvVD9WsHU2EWdgyLdK7clgMzGWXb873XehesS4A2ey27WSlN+g3lcRaWX
         Gl2w==
X-Forwarded-Encrypted: i=1; AL+hErGX9s4V+KIKeni8su2Hm5dRts1BXUWdpmOMJTLR/GExeVGktQyAs9SzOJf6G6bsVm4aAIcsl1DFOGNa/RkT4Kc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LiakTS4MSWlLL3HUHaNZ6mpvZdHj4h1w5sLnQR31B9IBFyC1m
	WbFUYTocaExsSo2UxOgZthUyGLmYOxNcIBbdA/o3VKSLfpOsTzQ6YTX6
X-Gm-Gg: AZFdTZcLHAo/US0oRVq0TX8ety4mWNAzXLg0PK9IcayhcN4uvX2k87uFQoTMgoZk7zE
	DA4PLqXW99mId2+sn1E8kXs01XOPxuOldcondneVAKfg+25j1KOln90/fKL7hfH2mHoRRkmXXkO
	SER7dIboeRXk+/Hdd+D/GQL1C13kLkhz7Pdy4FEnmMoTwz6MR7Dcv91Mjrgm1em+RdycHOXSwPH
	0CaBWkuQ2ZOGDl+yPN4WPhzZ3VyvELsiG4UWw9KfbP7FqfWVuacvAZYTOCuBF7dOZxu5fXKAFP3
	xDeFyukmSyD0bTzHXb2rvIBkQyOh9/cIN9HLN7PghsC/RhjzfFX0HiJCQBCYD0V8wJNgt89boYh
	dbGqpwtF/ha0jOAsZYEpK3Sa68B/wh/dqp3UXsqJDL1O6du18v4JA8MEI5cyQwm/dsVsLeQa4Cn
	uI6G8SfgNeUcRqDerINsaX18ZjwqYnLRnGndEHf4Z8IEswRwptsEqt5FO5fw6DlTl8zMAeu2pBg
	u2J1EeBauvg5sNN5kVKTlGsGLwtVqEAek4UcdVdlQlG8Xezk65pUlijTLbD+1riuPokzGrVx1AL
	hK92t3IBZvbjQHr4Kb+P2NXa+JcGvBlg3aGcP8TSVUSOiAGp7jgeQ802igNIKkuDAHJwxxvo2G0
	FylCDnkFifnNEurXeVw==
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr864646995e9.33.1796317138071;
        Thu, 03 Dec 2026 08:58:58 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005fa80sm86180685e9.8.2026.12.03.08.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:58:57 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: richard.henderson@linaro.org,
	linmag7@gmail.com
Cc: qi.zheng@linux.dev,
	akpm@linux-foundation.org,
	viro@zeniv.linux.org.uk,
	geert@linux-m68k.org,
	catalin.marinas@arm.com,
	rppt@kernel.org,
	joao@joaoff.com,
	linux-alpha@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH v2] alpha: cleanup dead ALPHA_LARGE_VMALLOC
Date: Thu,  3 Dec 2026 16:58:51 +0000
Message-ID: <20261203165851.2505535-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Currently, the ALPHA_LARGE_VMALLOC config option can never be enabled,
meaning that all references to it are dead code.

As Al explained [1], the code for a larger vmalloc area set up only the
first PGD slot at boot. It added PGD entries on demand and relied on the
page fault handler to copy a missing entry into the faulting address
space. That synchronization was racy.

The 8 GiB vmalloc area fits in one PGD slot. callback_init() sets up that
entry at boot, and pgd_alloc() copies it into each new address space.
Later vmalloc updates use the lower-level page tables that all address
spaces share.

Let's remove this dead option and its associated code.

This dead code was found by kconfirm, a static analysis tool for Kconfig.

Link: https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/ [1]
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
Changes since v1:
- add Al's rationale and link to RFC (Magnus)
- clarify comment in callback_init() (Magnus)

Link to v1:
https://lore.kernel.org/all/20260816143835.1068971-1-julianbraha@gmail.com/
---
 arch/alpha/Kconfig               | 15 ---------------
 arch/alpha/include/asm/pgtable.h |  4 ----
 arch/alpha/mm/fault.c            | 24 ------------------------
 arch/alpha/mm/init.c             | 10 ++--------
 4 files changed, 2 insertions(+), 51 deletions(-)

diff --git a/arch/alpha/Kconfig b/arch/alpha/Kconfig
index 79700e350603..e78174c8d990 100644
--- a/arch/alpha/Kconfig
+++ b/arch/alpha/Kconfig
@@ -520,21 +520,6 @@ config ALPHA_WTINT
 
 	  If unsure, say N.
 
-# LARGE_VMALLOC is racy, if you *really* need it then fix it first
-config ALPHA_LARGE_VMALLOC
-	bool
-	help
-	  Process creation and other aspects of virtual memory management can
-	  be streamlined if we restrict the kernel to one PGD for all vmalloc
-	  allocations.  This equates to about 8GB.
-
-	  Under normal circumstances, this is so far and above what is needed
-	  as to be laughable.  However, there are certain applications (such
-	  as benchmark-grade in-kernel web serving) that can make use of as
-	  much vmalloc space as is available.
-
-	  Say N unless you know you need gobs and gobs of vmalloc space.
-
 config VERBOSE_MCHECK
 	bool "Verbose Machine Checks"
 
diff --git a/arch/alpha/include/asm/pgtable.h b/arch/alpha/include/asm/pgtable.h
index e96fcafc3f00..afedfda13543 100644
--- a/arch/alpha/include/asm/pgtable.h
+++ b/arch/alpha/include/asm/pgtable.h
@@ -50,11 +50,7 @@ struct vm_area_struct;
 /* Number of pointers that fit on a page:  this will go away. */
 #define PTRS_PER_PAGE	(1UL << (PAGE_SHIFT-3))
 
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
-#define VMALLOC_START		0xfffffe0000000000
-#else
 #define VMALLOC_START		(-2*PGDIR_SIZE)
-#endif
 #define VMALLOC_END		(-PGDIR_SIZE)
 
 /*
diff --git a/arch/alpha/mm/fault.c b/arch/alpha/mm/fault.c
index a46553b5e7d9..1d49776333d6 100644
--- a/arch/alpha/mm/fault.c
+++ b/arch/alpha/mm/fault.c
@@ -153,10 +153,6 @@ handle_page_fault(unsigned long address, unsigned long mmcsr,
 	if (!mm || faulthandler_disabled())
 		goto no_context;
 
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
-	if (address >= TASK_SIZE)
-		goto vmalloc_fault;
-#endif
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
@@ -289,26 +285,6 @@ handle_page_fault(unsigned long address, unsigned long mmcsr,
 					       : "access violation");
 	force_sig_fault(SIGSEGV, si_code, (void __user *) address);
 	return;
-
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
- vmalloc_fault:
-	if (user_mode(regs))
-		goto do_sigsegv;
-	else {
-		/* Synchronize this task's top level page-table
-		   with the "reference" page table from init.  */
-		long index = pgd_index(address);
-		pgd_t *pgd, *pgd_k;
-
-		pgd = current->active_mm->pgd + index;
-		pgd_k = swapper_pg_dir + index;
-		if (!pgd_present(*pgd) && pgd_present(*pgd_k)) {
-			pgd_val(*pgd) = pgd_val(*pgd_k);
-			return;
-		}
-		goto no_context;
-	}
-#endif
 }
 
 asmlinkage noinstr void
diff --git a/arch/alpha/mm/init.c b/arch/alpha/mm/init.c
index 6c28947d6e2d..d6b9b8418543 100644
--- a/arch/alpha/mm/init.c
+++ b/arch/alpha/mm/init.c
@@ -45,12 +45,7 @@ pgd_alloc(struct mm_struct *mm)
 	ret = __pgd_alloc(mm, 0);
 	init = pgd_offset(&init_mm, 0UL);
 	if (ret) {
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
-		memcpy (ret + USER_PTRS_PER_PGD, init + USER_PTRS_PER_PGD,
-			(PTRS_PER_PGD - USER_PTRS_PER_PGD - 1)*sizeof(pgd_t));
-#else
 		pgd_val(ret[PTRS_PER_PGD-2]) = pgd_val(init[PTRS_PER_PGD-2]);
-#endif
 
 		/* The last PGD entry is the VPTB self-map.  */
 		pgd_val(ret[PTRS_PER_PGD-1])
@@ -147,9 +142,8 @@ callback_init(void * kernel_end)
 	   On systems with larger consoles, additional pages will be
 	   allocated as needed during the mapping process.
 
-	   In the case of not SRM, but not CONFIG_ALPHA_LARGE_VMALLOC,
-	   we need to allocate the PGD we use for vmalloc before we start
-	   forking other tasks.  */
+	   With or without SRM, the vmalloc PGD entry must be set up early
+	   so pgd_alloc() can copy it into each new address space.  */
 
 	two_pages = (void *)
 	  (((unsigned long)kernel_end + ~PAGE_MASK) & PAGE_MASK);
-- 
2.56.0

