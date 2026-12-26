Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248238;
	b=aVnDjuzhC5G6aNx2eD4lPii3fAU5RY9lnZDETb54L+HVb8WXHcTSvWpjWgeBgRxR7QW8
	 d4Fk6Sui8mpg0c4rjpb4n/noGu1WOqR9flmIUcRoZ12wEpJivhLCgSMDYg/y/u0fURLqp
	 Kk0jNWnPYdj/oXR9cBpvfsq4NmTMUfRZjZzUJsh9JFYXzVhNksR1mGDehxOvMbXPx7gMP
	 0TsNPTeT3qvSQctG4J282ypOspFjiAXOuQ/ONS9I7ctDDb1yPTkex1zdocohPRz1C33Wu
	 1rJPDjS0wvkJyMFVj7pDnncDQvN3PSNTXYvlSG3336+ibqjnzURYqhEeOWarNwsRFjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
	b=zAyy7WvwHL+GfmKt2S12kAx6QgFpWhnvdLK0JRuk2pAHOAV9myucjFeDRS19l8CoHj7v
	 HQ0SSBAq+jUEjJT0eGKMyzsAM6uUxXu6f99anuaOXlE9mMQVhbmuuQLJzOEGtxVbOPbzb
	 esh4C6V95JwTmvAAPTZwq8a7hG3blBzdFaC8Ky1jS+nSsnHv4YOfe3kmQGGN678Okf5mR
	 /VVVwRRzJYftyB/pZx338nkT3Mo/klGr0RIv+CzW+1vczO6pAr7ho7200RPgrRkImhs7b
	 hzxD/YrbhLu4mDhUg4cCOaVlRJ48A0jI0hpIxFFfyYldKJDHjJ6uXdLtQbBVpq0tZOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AHliLtDI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40584606A321
	for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 01:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40584606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=AHliLtDI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so25457315e9.1
        for <kernel-janitors@vger.kernel.org>; Fri, 25 Dec 2026 17:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248235; x=1798853035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=AHliLtDIsgyGq0RDmTyZdgJQ6D4fwLK6gcfM/7LKGHL+jygclhRJ2M6yLvv8l/A88H
         hsPX0dhuh4KOKu8QSDGRXyp72hME7vmMD4DSql6/84gvYTBoeb62Xp3zRdFawzInIxVH
         e5pLzSxs4JkzEmorrt9j7mNQpoMDVxG1SGZm+91IJH9I4Eh5L/wmg0ZCR5NcqJ3ytIyx
         nBBrWorZjdC2PDJ4iZws8nQjJROsEo+sdwtVcNwkXv8aGAsA/2bAdiFUL9QmrOHD6oYb
         ItgAghlRKkbz5Nir5wisXZ1QUMsAUxCl8P1oYnZvampUP/GDP3Jyp3vImRwL/cC8v07l
         4myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248235; x=1798853035;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNcgCRWN7T5CnUY+nC/Ix0yJRms60g0TBDPk8EtevVg=;
        b=wTfilyuWxJyBFdxmCximC0O2/EtkVRsOkgpR0l8ISGZxt6IwwdjTijCRWCCfBujpec
         hTBp75ndZJVkgfZWPsf+64+iuMqg8LAPmi1y8J5KuACDMgogySKSI5/Ko++Q9YSwKMTY
         Y+wAuSgApHc/H1H4j6ttlo6fFZHMwQcG5cgUQhdvkh3InR+9Yj5B4HSO7zmMi+khc+Tq
         GQ9uwkIEDix3KPYIUSP1xoCaufPrmx6nhTavd7ax5466qLSn57SGLVnC/Cdnwu0BgECx
         NTwpS4XkiMYq5YPw7HiPL5gqzR7QBUr6+Mioeh2NamYS+Rkri82ZVAeqtSvK6i7dpl+x
         dfUg==
X-Forwarded-Encrypted: i=1; AL+hErFrJzJaiq5rsWSzWMOaeh9KmFyh7A4d+fc5OwgyzicHBuyzZO6wMYI2pQLgQT3cW8SuukT2tstSczsHoDPbnqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsHEnK7yOiK4BYaC2zARH77SJDGZN0d03/IdKc87zZKH/dxKiZ
	o4+eHnFK8bWx1wqZp6UBxFa6BfyDFCzGF3/FLZfQk+lE3UtdoCef2t+uhsYJhg+fhC0=
X-Gm-Gg: AZFdTZfb3IfDnofJiiZHx1ftd+Msw9A3EC6VSPtWta8M9gWljW77Yhn5EtL/OuIv6hk
	Af8/ZERa7As5dGpSOBdmhKzfY85btf9BtXHV94oa32zb3Nrswg1gtXZEbwh7pufO+2RIFFrG4Xl
	9UQs7+LHEhymdnOp6g4cfIbN0IgzTuc3a5l+wB1iia5PuUY/7uPHOiyzbuyY6cJRfPBjd9C2lnL
	isZkQZMrdgud/AMZV9jQzrjiCrf4d84WHry2aAbSYWCpoioopHicL80HHe+/4n3ciO8Ns286w2t
	PspDGbpFyVquZxOBVHIr4fvS2/B5XCauQi+ykQP0kRjmSsQUC65hJlZLkZMl88uT6U34fRa27Sr
	taxO3xoIjLzxv53elcVYBJuHXRdtTIYpTS0P1nkNbVvlcrwFY5ovkG4oe+bFza5lGrPj3fVl1Mi
	OLyv46L7VODC0RpE5Vl/yQruAZBAsN+t3gZgViPxANekhG2l9ePte813XvN96Ypc6WvAm6Xtx/c
	NC4pJre4UeRAKMZHGidQB624nsewFgcjy51AqfZ1wyHvLKsrnhavU6pH4zgiUOpC+cKx+h639oW
	7T56CPJDcLRp9R6VA5nlzoMqTTf76u5TKJwCD2G2FHWzBvKQdLDthTta6GdRBRTkEPdOjv7d3Wo
	6hHTLnBQ+cCRkXWhWmW/aLBgLP8xMwZ9wQDJRhojqloJooHOr57smEfWEUMLcyNb142t1yURTMl
	Om7Mr7IrPDaLdWUJH4tZUU22ON7w==
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr231439795e9.19.1798248235106;
        Fri, 25 Dec 2026 17:23:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm132417575ad.70.2026.12.25.17.23.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:23:53 -0800 (PST)
Message-ID: <790426ed-e323-457c-b8e2-4704cb74897e@clyso.com>
Date: Sat, 26 Dec 2026 02:23:47 +0100
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/11] cachefiles, fscache, netfs: fix wrong data read
 back from the cache
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
 <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

On 12/25/26 4:01 PM, Markus Elfring wrote:
> …
>> ---
>> Xiubo Li (11):
> …
>>        cachefiles: fix the accounting of parallel copies of read data
>>        fscache: mark an object dirty that is opened for writing during lookup
>>        cachefiles: record on disk that the backing file got a hole
>>        fscache: report that a write to the cache failed for lack of memory
>>        netfs: read from the server if the cache can't be queried
> …
> 
> How do you think about to sort (and group) desired adjustments by subsystem specifications?
> 

The patches are ordered by dependency, not by directory.  For example
06/11 (cachefiles) skips the xattr update for a cookie that is in use
for writing, because that object is marked dirty on disk, and that only
holds in all cases after 05/11 (fscache).  They all go through the same
tree, so I'd like to keep the order.

Thanks,
Xiubo


> Regards,
> Markus

