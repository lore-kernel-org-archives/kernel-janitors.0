Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F9F606A327;
	Thu, 24 Dec 2026 12:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F9F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lm0c22wm
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798115394; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=m195Iswz+LddoZd4JpyyxJz1WL1Mpeere8qS5d9f34w=;
	b=lm0c22wmYIrz68Z0chh0q7l308wEHQ6AsR4JctILzAlsoHLg23aAD0oPeIjTFtGUgd97KMt1x3pzcQVaS5Rt5Ynq9XDU+54DKp9413+4Xhvy0NZ5QDWCv0FMkFwEgLV5i2E5IDUgffd8h5slpEWT9yob0N3afGjpSIQVkyAXBPw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XIS51hu_1798115392;
Received: from 30.178.68.101(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIS51hu_1798115392 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 20:29:53 +0800
Message-ID: <495b78c9-3cf7-44a1-addd-2024e405f046@linux.alibaba.com>
Date: Thu, 24 Dec 2026 20:29:51 +0800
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
Subject: Re: [PATCH 2/2] nvme: handle sanitize asynchronous events
To: Markus Elfring <Markus.Elfring@web.de>, linux-nvme@lists.infradead.org,
 Christoph Hellwig <hch@lst.de>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>, Jens Axboe <axboe@kernel.dk>,
 Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261224094732.2312887-3-kanie@linux.alibaba.com>
 <dea7dcd2-7bc6-4529-8c7c-f4f236cca51d@web.de>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <dea7dcd2-7bc6-4529-8c7c-f4f236cca51d@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/24 20:00, Markus Elfring 写道:
> …
>> +++ b/drivers/nvme/host/core.c
>> @@ -4865,6 +4865,84 @@ static void nvme_aen_uevent(struct nvme_ctrl *ctrl)
>>  	kfree(envp[0]);
>>  }
>>  
>> +static void nvme_get_sanitize_log(struct nvme_ctrl *ctrl, u32 nsid)
>> +{
>> +	struct nvme_sanitize_log_page *log;
>> +	u16 sstat;
>> +	u8 ssi;
>> +
>> +	log = kzalloc_obj(*log);
> Under which circumstances would you become interested to apply the attribute “__free(kfree)”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/slab.h#L599
>
Sure, changed in v2, thanks.

Best Regards,
Guixin Liu
> …
>> +out_free_log:
>> +	kfree(log);
>>  }
> …
>
>
> Regards,
> Markus

