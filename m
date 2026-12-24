Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115304;
	b=bocn58KYEK4uwdeML0CbrDIK+MgrGnySH18kUVau6I7y1ZfSGVlU0IOQfAzFoq6WikRB
	 NbIUBKWwhY2/J3ulTeQu0p1ln2dsFaWVO/8EJp6tbrfSD5fe/0eP57tm5WHjdQely7GyI
	 xckkofXbWhLg/oGbF/KzyUZy5Qgddw9ua1lROO285zgcMmwi8fEJKFx1aHe2M9OOxxEe6
	 Mqq2cAa8fp8+kfT5c7mVnSsNHyJHlC7bas4cMCUYAwX5O/bIDhiSJXco1qrD+H2kKAKmu
	 3L6fOfnqRChgdvkLwhw0MHQkFOMIjWb+2Iv9XJSrSH70ooqhjUoPTnMWMIgOjME/4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115304;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2PIh+8ZAQSwOToh0/SCtyomF4S+HufqoG8AiuQXU6Pc=;
	b=MdfrQHQ8jB4TueGt20OJxf6dwdnzOdms5JZvR/MXhUAVRorVLRSRS+nK9K120IHtg/Bo
	 2PJk4V+eaCjBXA4QoAf/r2qDh1EAUGQZG+lkMJ4ZHQ25B17qP3BauaQ2OqYNKWoxBBAYT
	 02ZwdDmfkxUxIP1ucuFtqU1ybV0YJmGGpWhrrNDhawQn4koiAJuEdzjq1e9OjwaVQR2bg
	 ejwPZ0+uvMHc6n1fySFpo/XhDQdBJdsqGgeXtQYAwGlm4vR1xEaFx10mL9f1E1BmMPGIW
	 nV2emIX7dl72KQ6SmYUuyXXk/FWjvbtn+SeRiML/sJUVHUI9J+MCVyKXsZOyQ6e7oEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kUeb425M;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E253606A31F;
	Thu, 24 Dec 2026 12:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E253606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kUeb425M
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798115292; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=2PIh+8ZAQSwOToh0/SCtyomF4S+HufqoG8AiuQXU6Pc=;
	b=kUeb425MkErG5uoTwi2jXeqUAJNz1PlNsaqLtf7rEDOhvv+3GMd5cHt51fVnHuUICCx6vJHjz3uXgbyYnGp0uACJTU2USC8MN/i2Z28nrjXcDylcKi/Pt519R3ssegq6MCzDRzXD+yJElIlNJN+8Dm86N/RuuYMm+oid3Rh4Fr4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XISJPaX_1798115290;
Received: from 30.178.68.101(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XISJPaX_1798115290 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 20:28:11 +0800
Message-ID: <df460acc-0ea3-4a8c-bc4e-63fddb56922a@linux.alibaba.com>
Date: Thu, 24 Dec 2026 20:28:09 +0800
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
 <b42dfef7-fb55-4c9e-b59c-3037b7ec90de@web.de>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <b42dfef7-fb55-4c9e-b59c-3037b7ec90de@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/24 19:36, Markus Elfring 写道:
> …
>> +++ b/drivers/nvme/host/core.c
> …
>> +static void nvme_sanitize_work(struct work_struct *work)
>> +{
> …
>> +	bool live;
>> +
>> +	spin_lock_irqsave(&ctrl->lock, flags);
> …
>> +	live = nvme_ctrl_state(ctrl) == NVME_CTRL_LIVE;
>> +	spin_unlock_irqrestore(&ctrl->lock, flags);
> …
>
> Under which circumstances would you become interested to apply a macro call
> like “scoped_guard(spinlock_irqsave, &ctrl->lock)”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642-L645
>
> Regards,
> Markus
Since hch doesn't like this macro and it makes the code harder to read,
I will keep things as the are.

Best Regards,
Guixin Liu

