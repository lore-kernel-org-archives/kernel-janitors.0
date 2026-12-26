Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283425;
	b=MNpUIQLCohQECf+/XHotAUwXaVKDfKhXYCR3fWUJFoF7MyCFFLgb6wco12YSrDg+lsxy
	 kdKD2k7yCoj/+shv2n+emy4y8h8H4WZG/FwyVOoe8lF4X28JPRvUFUUbJIz+oUCLufd7Z
	 dxwXzxWjg4GAjxYRO87yFeVHOwxa1pJJipIxJsZzOxPPdWk8vpzPp/b2mSZE2l8DKrRoe
	 xiuyvyl+zjww4VIm3XCjI8j/q5icJw/nQR8txqdX80kwjTxIQNOQ9E9AsDzoYOnrumJMV
	 omkc900Y9bR1X60qRlefAfTPvP9xAdUirWQ5OHfz97l11PNfQsMzmLHwk62ut25ISBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
	b=D+2rb2xHbuCzHP2C7fqIlOXdhq8CIn7zS12iRLJ+naUnsUfLwoZWPxFPzu9+9EZIzXD+
	 Z7wB2m2Flv67dNS9ohhhpYEeT60rSl04FsQpRRvIS79I9Kfqe0v08KBnVfMMGZvJBR61I
	 4+syIamrQM99k66Q602+ROXAWS/YuVws7l1jdUL23sDCdgVdHfoH3d+AIEblIfqwC5DKD
	 /lpN7wHmFdTLJ+iBU6hrI/CJWyCR9ydXdwnYHvCJFbza5KlTp//1R9BVVr6gnn0PbUao0
	 JKujA696BtO38y3Igx8W2QK7+imBddjkJpJvghRg5jNnW+MYJvfbW8bcUww9WE11rAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B745606A31A
	for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 11:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B745606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so5236264a12.0
        for <kernel-janitors@vger.kernel.org>; Sat, 26 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798283417; x=1798888217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=EVFrcNL0hnWZ1OJ5nL3Yg6fx60DiZHii0SWpTqTMs6BDjxBX0eHjHV6GYQEDGblYKy
         mcA/AKvoDZkIK9LZP/Gki6YgxGG6JelgEX4UZ0pDp+88oep8vD6cWEvLnq8VREtFwNI2
         fssI/Nsx4WtKVtpHOoAtsY3EqlnY7Zpem4lNk1zydoYTGZXGcs7QnvRm3x6goaUN/BnR
         u0WSHot/0VxJrifMeAERJUDqD5ZpoP+jyOnFTt0qArixpDdk6oS10AHhXZM7LboL43vS
         tYKNPVCdcgiGEUbwfBsjmUwnMWXBKdNZJWqIXo1AHMEtY0fFVUVPlvFQWBkYC05RP0am
         7sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798283417; x=1798888217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xWHSjQ+UGQkWolxXeotutN7k2cVRGeoXVu+seQWQvA=;
        b=Xm/sf3sNKISO86v7ltoSG5fULtJOkEtixku4rR7z1VNBMzcZyX2uQcYRr40+7OX3fY
         9nu5H8hTJNblA0OACScRIQeIBmuhSLtr8KET0XhlNEol7bbNLCOvofMYeatiuVapuUBn
         wqrw8TN+282SlZ7FZ69Bj015Uzft0N6sbleobL27s/Fyq92mEC6PAy3NUKh/vqA7gPNH
         O3DKbrTJh7mIAdkgmk4aFmj9BmHFEIKsVwTn2Fp0slE0zOu9kod78oFVN9Kb7IHC917p
         0On5Bo8ST3oMowzu3YdlPlB3Sj4egLmMjqL/S/NbRp7uTjzIN98wPRVcIQND/CdQiN1Z
         yDuQ==
X-Forwarded-Encrypted: i=1; AL+hErFWJajN9nP3FDNAX+wQ+mvl4WxAqN3KAu4se7T2TkuOn1cBtMIriu2X4PoEdAmeiFxyQvKZfrYBOlmP3s0yoeI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7vIpDsHlnyNZyRWOx4ff4z8POvo5Q7eDJ0ftGVQUppXTX+EX2
	ScyWH3FCsA0GfGN2I+DXAKsJaIZSFPRACL3nX75jTeXGo6++Ghf2bWpCbxW//231mfQ=
X-Gm-Gg: AZFdTZdhP00CijwtxI+cAsdBcs/IkcZo1MsTxVM0ii5+o+oGj9w0ooTKD8opvAYmzeJ
	lHPnH3nz+HEhqXHU2RUsp/1+dQffCm0WTx9UDta7HJKddIPg/TrRsj4medAWrEqWMJR1pnQBNPr
	qDD0EJx73EwlYnL6g8KSZESwXxDODAJx5oKVE7dQifAR/6d4Y7EE1nb3Y8Thx/zZm2JFsDAOB2y
	y1FzDl2cclw4ov9uQ1TF27mNxQVr+llGNBENNSta58/dMQUPLOxu6AVq5gpBTRIEtDPqEIYqwaI
	CO0xR76MF5Fc8ZDQfvbJOMOqipjbn7mSynSICygHdtnlIoeuqfKRnSbT5wri99wCnxUxV61in1X
	HpLvwLsQv9Kq/BnJHc7aUVR0xA4X5onx4yIf9fLhR/6vGk0CmUyk2P01NUxxu20A7PpoS9Gkz3b
	AWynjQlOQvGMTPz78pf2gO0+rosaI4xWsMReSIYhVg+b+L/fUq8m5qrpYHVXnWQzSSs3RdXogFo
	3byiibc318lbsVQQbRJ6Jx1/MyqB3zXOFS+2IAVWpb85fHiTa8aUiAvC0p5UsOq0L/02at3HRS8
	gKjZnShzWGnzxdaS8UpNRUWCxlrbHz9k1EdK/sTHxBU9UhfRkoPeJg1W/c/mYZKU1P9qIjT8cGT
	78OjxUc0TKn2dOZ8jtXbb4V4CHECLz/4KoKNjbgTakxbhOOdN9yHqanMXENoBYkpX/pmXFzrUy5
	7gqj6s
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr7074335a12.40.1798283416837;
        Sat, 26 Dec 2026 03:10:16 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm16562033b3a.26.2026.12.26.03.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:10:15 -0800 (PST)
Message-ID: <bc20bce1-33da-43ec-819d-051b5b2ec79a@clyso.com>
Date: Sat, 26 Dec 2026 12:10:07 +0100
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
Subject: Re: [6/11] cachefiles: record on disk that the backing file got a
 hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
 <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
 <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/26/26 10:00 AM, Markus Elfring wrote:
>>> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
>>> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
>>>
>>
>> I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
>> exit, so there is no unlock path that a guard would save, and the
>> memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
>> open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
>> scoped_guard() anywhere today, and the other four users of size_lock
>> take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
>> shouldn't be the place to start a different style.
> 
> I hope that development interests can grow also for further applications
> of scope-based resource management.
> 

Sure, possibly this could be fixed in a patch followed in late future.

Thanks
- Xiubo

> Regards,
> Markus

