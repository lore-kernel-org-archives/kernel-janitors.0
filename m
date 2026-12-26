Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248252;
	b=kU1HS8cztcRrfWk5Q+Abhd+Ijquaaa68IuGIWBVXLszP+3XBcgBB1c/QFgUMEwHapo6U
	 KSJUv3F9s8P6GHn01qN0JT4xDY0KDjt8uhhtCE3m48qVsvU9UWF9/fmscr8ZHVqA8Jtgd
	 ZxAaZ+5i/HXV+m5Fbw5F8PkltPDEFwYVNyDFkwFw8TPTe7x/mzgEYTYJwwDKmA3pqNtT1
	 Mt9YW1bnE+Gs6PaLoDfENpV9OrmAQc/yfDY2SqSa82lL7pmrFn6AgI9E+XcdfXK4hzHVL
	 8o7zkUSM7vVmrtiEWQo8HoFqXXC3DC+vY0EsK11Ltunfd75V3GPX1uoTaZJ8r68yvaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
	b=DYIQu29jfo2JN3uC6hZyKm2tzjy3xHH8tgkxpDc++b0l48agAvB4iATsGcm2ko4ADLco
	 6JQTk7IuEhm5eZjmJKYXHV9VS2ojnWLj4OlVioZPU3DjXePRQATODEiQ3bnjZPK0IF2Fe
	 wy6uLTV66QkcnmgM+BR2dUrGuOUw5TwswrdjXhlYPwOu4/KuVqbOB+TIgo/7renH7NYqU
	 KXlXXIYw+UXTZTPpo1DIFeJ3eSas4y8SB68TNCp7c+2U54CMeFQy0KbX5n+JbhN4+K1lc
	 6x9Jox1Ga4pAUSld9lVbc4azHYOcieUynu66HgXzuFN/nmV7LYTJKZNg4kr//cRWyUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B3+uMcX7;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AF0606A320
	for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 01:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AF0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B3+uMcX7
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so25857275e9.3
        for <kernel-janitors@vger.kernel.org>; Fri, 25 Dec 2026 17:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248250; x=1798853050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=B3+uMcX74hheWZEyB98bt5kygiRTvQ/j3x1Zk6oRU5ElZo1HIgiRAvFh3f5xSRT811
         MZVgU8blBHGjaM+XL6lmOHDO4kVmCbIKMuNqAv+47bwaNeTFXJa8m4TbGUqrNcOwoBCV
         KPAdI26Jcv1ftOYMXvZVXhE//YN//aSdymeOcWd+hyMqxejWhQEPv+NeXPU6qS7W7bql
         lvjL/rLI5f3L5vB8IatcQl2FWmMwTw9z3AfUGW/dIO/6OLYa9UKNfC3LaFhezyJDuK2Q
         MP0sc0IjXugbPVVTLoYuVkEUQwBGtvyUHuIg84OmGhUVSdukqAhkykALuJ/Pkxpr2k5Z
         5JPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248250; x=1798853050;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=vfZjNSbYdSC5s8qpu/qkgIN/hR7cU7spouZAuLGIDRN7g5gWRA03blPE3u8tyF/SZm
         Nea/j8qB26a6VtJkKnLyR3m5pgejUDYNJN080G4EfMHMbeZcFBUhjr5+nA44p/DoLvrG
         IB8AHqIoahhslSmh+Bwg0slLovqu81HtFH9MBpfNoCycrEKs4SlrsLhn5WF2qZmwyr/u
         vGG30hYa3bXThUHg+Scs2Hjr1eIot7Ken3v8L2a5kELKJTjbPz0X+zBzHABl7+u99+5c
         LyF90B4yJYO94lc2+J3HiDOW0HeLm7PNrxJZhJwCBqpK+GYwvnBGMS1Thp0TGSmccPMv
         LWgw==
X-Forwarded-Encrypted: i=1; AL+hErHP6Dmn5ZHqXbj1WBd0eYwMh7j5R5a6rTYC6AWz5KVwVo+Mfa67XNnv9jeT9XGeKcvu1p9VOT+18fUCHq+T/o4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYE44uQP11dcLOaoSjGMHJZxIyjvCEiHPCjqGNDcMlRp9ucpHP
	2YUPs2f7YK9HBwPqkxzzIXWUF0OKGeHSMY9FcLigFO+NFLIvMJFFN9op6ml+vc4LaXc=
X-Gm-Gg: AZFdTZdAcxcRGNG2i5EPY0s1P15tXiyHjnTXvIgLC/gYe5R1EgKmK3LOrTK61eI3i5h
	NSrBsO7kky1hwO0Csih4ED+qZgJaDXXqZONSpRuoOoIXLFGt0BED90R39u+24VzoIi8+pztrkBe
	yKlQa9ygsnTv4vP5yuhd0g2hF9wA+r+iBrP5vML3ZdbS+Q8erDMpof9kddm7QUf0PKgvUo4+IiZ
	L13i3O6kuo93U3HFJQG8DOSPVDMK16meatYNdVorBpYcoODx4Ju3yicXpWVGatzvi2yttfQ1/zS
	3IHrhzR4LF+zAb4QBNBghU05wMpPgShf+tkI96UweYlziN5CP+g734WA4b0Fele8STmiV24NBDD
	bXoYYurGJz7IaH/MxsZt5wnRLtzTYjgfokEg8TGFw7K7BSEy83jXrClo6Qcs6zq5rgei+yyDk2B
	L0ZOEbORwZvPfjq5iYp3VkRA5GEndl+NW5dlhoAj9YkAKtwgv3azW2Ue/cfERl1aUk+Gxxz9EE/
	1blCYIUUbOcA1hNDkaYAWCtoQAylEAkA9QkJ5WEdtoKyUiMYgRgnL22ybL8tMhK+evRrl2+wL8s
	t1SMoP1CV5q/PkM1InVUIlzwjGeoShSqjsjZD+R8eXHCJjTzG0Oe7Z89cg+4jwFt2uwnEVPrRlT
	CGN8nGehA1qgaoZneUilfGrs+NV8HL7hUlLdJBw2z6E1n75o1dNzYUx2Mhp/Z/hdC41ivQM47/L
	wzInv4KZJPbNcBnd+5LYKWvKndeQ==
X-Received: by 2002:a05:600c:3b8b:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdcf8913cdmr198171125e9.5.1798248249995;
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17714248a91.1.2026.12.25.17.24.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Message-ID: <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
Date: Sat, 26 Dec 2026 02:24:02 +0100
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
Subject: Re: [PATCH 06/11] cachefiles: record on disk that the backing file
 got a hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for your feedback so quickly.

On 12/25/26 3:10 PM, Markus Elfring wrote:
> …
>> +++ b/fs/cachefiles/xattr.c
> …
>> @@ -264,14 +265,20 @@ void cachefiles_prepare_to_write(struct fscache_cookie *cookie)
> …
>>   	_enter("c=%08x", object->cookie->debug_id);
>>   
>> +	/* Don't let cachefiles_note_hole() replace the marker. */
>> +	nofs_flags = memalloc_nofs_save();
>> +	mutex_lock(&object->size_lock);
>>   	if (!test_bit(CACHEFILES_OBJECT_USING_TMPFILE, &object->flags)) {
> …
>>   	}
>> +	mutex_unlock(&object->size_lock);
>> +	memalloc_nofs_restore(nofs_flags);
>> +}
> …
> 
> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
> 

I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
exit, so there is no unlock path that a guard would save, and the
memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
scoped_guard() anywhere today, and the other four users of size_lock
take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
shouldn't be the place to start a different style.

What do you think ?

Thanks,
Xiubo



> Regards,
> Markus

