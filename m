Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798214602;
	b=2rEFHJrJSNpfMnV9uLaqWbKO3L3/2nRNSAUE9BoTeuiGaUD/hxw+ofn3v1SLjNHTeqVG
	 9Vrib9caORUNx0dg9g7TW7JEA7wrvJEKZUh5wmGBFeu087Jo2lvo3aoBBLgCLeq91JHiR
	 5xy2ZGFH29HmDn/0F7/2prMDGxfWDxRyipSxCrry/8RQoTU0DaCWIhAluncN0CqyJ0uYK
	 D1MEtRZrC6cBOxXUdo3mGlQTiaK4TuA+fIez5uC+MJtdS6f1AaEAOWwQcopC48RHv73zJ
	 ySbrpNbLgnCPYt7EPO90zUDxt4KNZ+dUWdw5UcG3b0VtX7ACcEq9Au6sPCq9WhRAxJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214602;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=5331KS8O9qzPSVvVjGPFGG6zhOsLSbf0Tsbhhmyfb9E=;
	b=samuAAu6ixySluLODAZOWrXJOygisVCuUh3lQYeVmWDFzbadFZZXLj+pqwyyfU2+12vV
	 sASfyY/46JmdCXDIcW86RHNsmDR0RdRkZLVD28C8JfE8YuWbr5XFo678x089YprGhL0OJ
	 yawCByIOEc80k+Xq49Fg4NUtm7VK81TB3GSYv98YWdcjs0KuW/iQ/Z0HQ1TP9Ty44NAq3
	 Ks8upPgmw/K8/cXLoXnxlRYg0xOjAiukltB/hbmnEvoYsa28ZQv7KqOGofhdDnfgOBQ06
	 K29b7ULo8dYBg9EJot1fCm8WRkkd05zO1rwkgbo9MaFu+X3SjfOCQ3sN0Vh3kdizNwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=HKlYRG84;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B3A606A31A
	for <kernel-janitors@vger.kernel.org>; Fri, 25 Dec 2026 16:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=HKlYRG84
DKIM2-Signature:  i=1; m=1; t=1798214599;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:YFpInVCUiAlUy4FgJ3LBA3NaIYOX
   2iMOyjA/u/HK3Hm6t5plEkXgkX3poxHS2RerSKlLaSV5E0f5JdOC92HIGmO5KWE+OrYw9ZKcMsJ
   0de3GasZEH/zUjdU5KLmewstsWOntPXIBu7Csk66wG4DvsGAJLiVeYau1WZaBF7KCcpm0bUDvbs
   ckRoD7lrDNY+qZdExRMis0hso+rUXVj7eHDxJH8+Q07mKtPGZqqbUC39r70X54PJkrZUNyw5CML
   3OE69L928ErtL6UC4f9r+PHtd4gpq9JEXejnvAGiT44oIA4u64SGWDELfB6ScGsL1YXxNVRQQd2
   wjzM7EmR1Md6Sw==;
Message-Instance:  m=1;
 h=sha256:
   CCfr9YuhEIjvfeYK64D3juJcMJcWkBIr9WQHQrLp6HQ=:
   FrHucWbFnD8ryOZHEZ/avDUWC7yaMQbmDZuNF4q8q88=,
  sha512:
   IOH4lCpBvUPEZs4mdHYpkzgAd4npecH7dVVy70a6TFtGlNMSJo4tD5gfE/L9ajqkbuGBPddgRNPb+mYm+YQwkQ==:
   epayK7bFD8SluyXIdBpqflOzdvic29+gGzWrJ9lIbQYrtPgQ2OJt6zcFszIU7pRJPN2wuBB7aFw7FT8y0Ai/mg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798214589; x=1798819389; i=markus.elfring@web.de;
	bh=5331KS8O9qzPSVvVjGPFGG6zhOsLSbf0Tsbhhmyfb9E=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=HKlYRG84Q3mGW8qRlIcMW2iu7xRhg/L0wznAjFU3rYjVQJiA32hRcSUZDD1hNj7Y
	 4eA8h4+prvPHGJKU9uibXbgn/LFT8u5WtWYd3exMszAB2eYae/+r9aDC1TlUQotqo
	 QkI08HV1vEECAP942lFHor1XtnyP26TwAbCHPi1MtScjJqdQAOkNX+GWuW1wEeEHs
	 tGxC+VHLDuOnEwqkf4qqfoi1Qk3N61WDiqUVtwzU2AcH2pckp5ol7LQaIeIlF+2sG
	 2Umvk7vhsaWn9+JOU1sJKvB22HmFko1P3Wox0FrwOQ2UlHKU+J87Vq33Lwaqbkt2a
	 FpjnKvXA8n/M7FOWOw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MwA1O-1yWkwL2L24-00qt2G; Fri, 25
 Dec 2026 17:03:09 +0100
Message-ID: <d3e23c17-8fd7-426f-b913-9e60fbfbbdb9@web.de>
Date: Fri, 25 Dec 2026 17:03:03 +0100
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
To: Guixin Liu <kanie@linux.alibaba.com>, linux-nvme@lists.infradead.org,
 Christoph Hellwig <hch@lst.de>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>, Jens Axboe <axboe@kernel.dk>,
 Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225082807.1413615-1-kanie@linux.alibaba.com>
Subject: Re: [PATCH v5] nvme: multipath: serialize the ANA state update of a
 namespace path
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261225082807.1413615-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:g6TtdHo462a6mV3v4aTMxBUL9dY83S7eEgf4aoLmkB2Mie3Ig+g
 ZnIVii2H3okO9HvIPrOhxoSvnomh8NiWu6EJyJ0n9p0fUtY0nCvohMoRhVeD0K1ooFOD90w
 8nxewq0I+H4YTnvbJDFlI9WXqTVtuc0FvT4ck7SvTO6q6jwIY2qBB4RE8Zs62djj1c0FbQg
 +umoDpK4HYH321QqqHSbQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:olA584Z5TI8=;u440x7XzOU1BxRC3TBPb2HS7tiC
 lnXQoDxhRoGW/OEwvKxnj4bYOyOm7hwmRgAMSkBBGmAcIYGdP7H1p/ZJiT9DHmV31gzRf2mO9
 LBz0gey7KUJ2SAdFOcDFtWVYrRTYHoB6hNokGNk9L6/f4JFpmDpnUVLjb/NELV0DXzvIa6nof
 qbJtlJa4OrQwLgOqSOBjj4bByYxaSMwOsCzIu2ApKvzWaPJ+idHicY+1686kELv4oyoUTrwXd
 7W0ld3m0F0EryA3w9SiFFeavpOETvHkxRVuEajm8dNNuJP+o20CR3zZSItR2wGbSbGSjV5dIa
 r/GZV3NAOAXhyHgzeMIDVBv873L0dy7X9u75feFPT4VDAQsmJG+lXFXRpFC4cJxQs0H75CjWG
 s3fhew/Ec5U+JpSLqQk81WEs98/g2CmH28oMTGtnaDFAwsrqGa56M+rtAG286xUZrQn3u4ZiV
 wLydnaZCBFavHnAOhVznFRhzN3wlO+eSMWE2Ud2ghmo853IaQ6ZxMNbAdM2r3yanLO0B/RGvT
 64nzz9QH98uNF0foC8sIGQ9U8gwPlfAjh5H0y+QkzUFEVdD1dBszYjNVsD56u2GfdU9thtLCt
 AfSHr8pNBE2EO11PY5cibWuwIQRDntwFV8sN33BRqhMhTvx1OrJfPv4GEljYfjzYiusRBIU4G
 t61IzK+tqRVT8wbeQqhh0FIw5KE5VB6P9UKkWosR6aRk9FPVorkZgRzmciCx24QB68FMNzi+f
 VrD+bZ98xwBT+9YNEK9DDSRKAnk3yGDXEfKRjAbL6hHKgHdibFNPr9J3Yj60vbqLIJlN089TO
 Q3ZwqaQ7wq7OZuzWi4YlQfqdPTsrWN/4ttGRedfFAR5qLfqgZGXziVwn2p8Y3y+kXYd/L3IZD
 WhPJLHRXUT/HnXflvNW7hT8a0lFCzAjNHOVis2AskmpYZXHUhExXQo32OgWYcg8Q0CFbbc06G
 bGPTMqidJ45H9SpUFpcA2xTXNdNEcJxZL804F70cG+n4dTDjvBS3dAcGyBcio9JDe9fd4SS7G
 stNIt3L4gOlMqVagMg6F1SMnTPVwl5oAubLJItSNmzZEwQ5EprTZF8aKHDzd6JiSHVDm54QFP
 zURcwtEoxhSpdGauP6CIt1iA2fU/jkEakwpxtokBqs35bcWJ33rlYF1qzhgppuRqAksGxg6Vp
 A6UfbXblRr5RpwttwNBKLs9IbB7bmxNFeNWn1CLhaz41DX2Ytc8mjPZzcAIFMwBctVAsK5V7V
 /7bI0fuf0wrlWEjAe1d4Bfjv+ZLpuGdZ2lste/rtqbr6N851hnkucGwXeCLyyuJgm7+SY1iRo
 qMO+/gkmyTZMWpv6vH9TzWrea+R5OxovzsytvBIvg9Ur/6lxShW3dHDnD/fbIPAgbEjawvcb6
 XJ3s6900JcWVpwwZFUhqKlF34dVgrl76ucJHbapb4dwah8iG+2P8o3OP/SXyA7uJUiQUfAFnp
 mKkiWSlL8igr4+tiSXByHbxX8S9JUUyZg6gadnkXNyYc0sYTguTeR2KkN0WyTyt3VAuCYy0Ht
 AGFry1oS67A+drO+0s8kMkrOmBumSCn+SQqUmACoN4bfqnnKuyqsbA0+ALAKrtQKWkMPodpUS
 QaSJFEhHIcBl/4ewvDvtebpK9wff5CaYh+hSeD+6EmpUIu+ivKif9a8odOrzGkZhni5EkmYyz
 Uob9zQRkoCuLx7Ibkod7rjVYtOqsHwQLLR5fzy52XmLO67VQBtH38ht2m5oMOLEtM3ZQIhwc7
 NukyXy+gFvq8jZZp5asESOb+sCHJEYY1v/+gmYNkhrYzLvuI0kpDlmjUQ/5CXkRB5zow6OUCs
 abWEp2VS6CnuYfISu6lYUp28orDHnzmgMsNfPt2LybpFspkKNOMKtmv+ukJHox+qFBGJu1OBz
 OTr1/D9OnUWkbLZlcpdV9JRgg+BXjwwI69NuC5XguRM14qGBrCxjPpTX/WbJVOF10e2H/8c7L
 5HIFVCzQJ5VIyVsWMaNAPDJJ79vM4wPqNH0OuwKK20bgBS1hVYsnNop+8g30JJxvK40nIigmd
 +x86s1ix+QmDmayYFQ3gYVAWnjppYq8mm3h3LRtlTAYIGWHtsTSa5Od4J23tukXxT6SUgGyf/
 NqwRFUsmZN8RjXiMLXcw4EwlSd3erCErWgAbfYegjMMl28lvX0TZb4kOkeVUEbLXOL+k5Sphz
 fsrqgyR+2dVuNdwv1ZXPBecLSzyCh4pORSq+G35xH+6bv0md4/mz2Qr+qMaqFBp+UcMf5k4h7
 /UlopLyXKceuvbWIySGZVqFkHBAf5+8BKAV0rT+gg7uKviKPYtzRG6+l795WDjBmtJtq0hpXk
 GciwmUlXNd53ka7pGi40+M+SDOrGBab21mi1jsUsxX7u4tqY4yDDYZGt7nwJNluEAEj6Whgvs
 hmr8QemEzx+OCY7S1mlnraDxnTwRqW7cfMlnBlrOBxq+VTQ+d+AYelgmXE9AHW83QnleliZkE
 +xTjaeUCr2Iq1MXTfkipsm+PnzMKE3Zq03XYCdSQ2T+BYnu1R17ScDV7EYw30hHa1YSUgLvhj
 zDCtp6v1vElWzOkV89IpobRJEpWqBf//CQ1qc7CKaxQohJYaGNdvq2pEY7lkqQ4LVgl2sJGbr
 7vGAIZ3VIQGxuOJArEtq284Zq/GIjY1OUATGe5QwFhAoS2GbRGo/8+Am+QhBOOwiZ9/5lWBai
 aGKp5pwq1WSRzC2MhZt2QE7pOInpYEX5fgohmqhMyjHWTl9BOHvcYEmCxKYWCa9Pyb+Y2atos
 taqWB+UR2BdXVvFvvATVKVXHL6HrzHpmrF2r7WuCaFfBLET3gWWiLLg9uWxUdpuJBNmCz81YP
 L67o/uyxp98Z+gjC8OMrknAZ1x82Sab5OWBXiTiEAX2A+BgiFz3gRacRGjShatrTRP80gKIAm
 JGI1j0ujewbt6/pCi9mLj9iVubeOxXXrIYUiSCys/3bcXOUGFOAS6ce9rRe00ic79iQQ+YQMI
 u4mOFMWV3m+TyH84iQtDy6Gj5jlXljxtlPq4zZ5mzs0OZiAPCbsYHyy8iFYl6f4oJl4uXWuca
 Hl6LfOmjvKCrqoqe4492+Yq3NBiBL5xUc5n8oHMxB8csbX0RHGspr7le9B677/h2/z0KR939b
 bZXzTQQb4sjqiJFujnFdUGfpVUg4ueoqNOSUmZzSDce+DJW3X/oO+ZoP+HhwdD+ZrE3xZGqcu
 EMOsr57zWxTku6MQ7OrcC1Us7w25WPwmwCJtZ/4AgY6KnFLvO5qW6els+T+MAN9mGPVWX4Fi+
 hJfjaEIUcJl2xHNl/Usm5H/vCmPTslJa2ygB76Ul20kxAtbgxatJeTnDoF9PbWUpGakVpvrOO
 y7jYEEPIc5G4jSnGTJpiK/W+E40+OHHYPq7cYMMacJWFMJqqwbBR4ksrV8k93Ge/yit9EHJYO
 X7Yl3SJkXS7+cU7jaYYuoYwVC4SMTTDTu7aTLWcdldS4ify9C9ulxVevJS6x7ZpbBthpaAnSo
 PtqHhZN4svtGovychxrkXGXrZy7wB2q6Lc30TX7CwUAZ+tdT9iJUI4K2lazpmxcDSUazDLWxl
 LUHh8wLSUn+6tnhxNJdNBdpdQgJE8QucSd9tZcz3+LDlJ5YJcYTlvVRN4YOM+lYBGLgI/vlql
 qk2FLTn1fIcOVJ88kun4RIMV/ovzcPrwcHaQZVVgAJQF9mYBQ/n9g01FjpKWg079NKfhyLVuq
 mGorV3qqSXbCSEtGfXMzowSCgtuMhjR3lLoVQ21MoE/upqH9OSbuKkJ5vswz0KR3aJwenyjeY
 NJLp/DMX/+rNuwvzaomMrpV/qPV5r269M3IKp1icjruQQnHnuF2oygBl06eJ00aSgMyYX+wH6
 rsygVPXtpP96xXNI2vcQextu86DLKJ2wQnFSOMDJH/VP1EZFS3hkylduOw2+Fb6cjrXVeaPeZ
 yTOV0zNj+kb37sGyhCfnHkS5A+mdi/vPoZchbCcZu+49rMQmZitEpeDvgkkKyjH4Lwluk8s7Q
 VmHsJ7iDiIVyC0irpVNUem6PMsyEoc79v84zNJGDFIysCCiH3HcHnutornko9PcM0riBwlXEB
 ykqOw1uwQNliLrxb/hfEcU1FlEBMuiAydnt6BkI8zASy+kjhZt141hOCJeE2WyaI15Vbv8KVv
 x1qlKksIf0rYK1XjtS4DWFhtSuft65TNC06eKgoTNqrTPQT+65OFFzHjhwr906Im948yLCd2d
 R79UtkYB281QhV7PA93xNx6vZBxEIypjbns7BmvOBZQjgA5flR3a17nc6AFZqUweqJaRU+nLL
 zrE2OL+ilsDUtr2a33Om8eS+Bz96kOKW7CVWD8TWVDIGnFBW1Gj2NogFdHP8fg6Av9M+Miwn1
 D8R5jkW6G+t/VaWhmLqG+YzMAZMDZXBfj6HR/7ClZ6JL3HM3vNumHn5MI2duL7NCrjgY0QMCX
 wDvmDMXERuSeHMkZrlMuiIwxHB8fi9nc7pl2XRwF0bUybMbY2ZRIBk0PxE/fdkIYcRqWO2cfe
 eLauMNIFoaESk1a1bUKhIveUoCeLOfkwTBmitz456I7KvFj1NxNVlGCva+pdA5jWLAb/55lNT
 hv8wvtDtz7duIWRilJqnfzdiGUeFLZSKr3RB0ug+r993kTACStadvMP4jA8fhg9aTh5a7KNUy
 lQN4P6LwYvGBbEwlOXGV8bs44ZKX08j6UQCImDTBLUrR0q/VUQBGH9DpLqHQPs+rpW5cnV35e
 py8dDkhQ9a4yvZk5ON31lRJ8eaQ480twuvWOMuB0QVRm58lBHZlpZXSIRRIWuOH8M78pv+i9X
 tWrLFpaJNNxbU6/dR+WZOR7IhTUjpQ3oUkA3P6OHCB/be5Fkwqt3MpOpAKUYErqWJXeBh+3wb
 17L3aSXdFo6ezPI8bDg+MTYGuJW/mnMq7bG8Z9VU1wXmhamP+jBGL7XNE9RM00bDpYw6Lo6aP
 uh6D/cxQ5vfoCXhtyTeknzCXPCbA7mtPc7GB/wlGtj+SXUe+i5qNf3M4Lpswpprkjw2PZW0HN
 5vcjfN7c/zPPNKlzYtvncC6XwzhYhcCpR+ImpgunaLLRPIzV+IkAsS4YwYEXT5wmk/aELNWEt
 gNuy07lfUpOmsQKnm5raPN8TVDldv5Gsm3+3iVPVTeGokC2WFWzZG/LNKUkFe3+NA9OwTmxtk
 U/IxieuVQ2y1IqPVvggIXUx7A57FvHzRTbzdFTNSAVERKm4fECO4c1HmP9Ets1IeeK8Dk+iAG
 0L3E+GokgdcDliBxyYyc18mGB3DLdIvKeBirUwNEvaGyH4UYY34Z0ny06yq/FA1fizBjeXbMI
 S7o5yqJ5hMGaPGvSyqdhhIj8/WKDnTTr9SZTN5MKsrHOz60bmnTsSs1ISU5ZlEEMHjxx4rMdN
 GdJwZgIo275zOkuo7rjQe2thEdVQ/LUjfC5FdZHjLLXMHZ3WKiTfaYA560W7j1FB69B/iBxs7
 xPT+1n0rzTM3DQHwNHEmEY7/m2kcT48NuwD/QCIlxV7Uoj5psHKNJgE3p8EvBpqAigDqovSVZ
 HixEIkOiMCCY7BeD7FFKDa3mrW4Qny3oQOtVv+8ogQ5vX4T4Ohwaj3azvpa5EAFQdRxWc3lge
 StJSJnhuluIfYseZC8Wpf1R4kX77lXPbdR4Gtx5WzPmUBdbhIIjhPqojZSJS4UeiSPtNS5qM7
 AC164baxMoC85oEJjrsoInrkFSvGEUW3B+0hjhRB3HOyBo1D4qiumv7z0E7QrRZSa0OYN09nF
 IdFmXXNNmOQOraXW+fCej09HWC3yeCPqxg7c68pBHQ07FvzEB6CxEJ1LTjMe2eIcwe7n7xSIn
 U9WeOOutwIHp2N6G+yIYnu+xWbrSAB6Fv3SeHB/cADCuJUKi8ssT1UYpABvS4ONtl9J8DvC8D
 mUhc1t2HZ/iAUjdnOlecRwgKFuC0SNIfq7sj5W3OqpLhVbUgCOojL7BUxMXjWK45JOf4bmHfv
 pYxUZF0g5wGBf9fMc405ujP567UOmVn1Abnycmtyy6ftXZMfX0LJE82sNnQvYx28BFA8h66Z7
 BkUAm2FwC6ARqfEmi49gS1MNqMraVxQFY2rLcj5Et5QWFAI524Mgb7JL/uKwtNzZWfqv6dNVE
 NKQXMSCZJIp6xblMQZo9C17bpEj7MEM2mbZZGVA/LjcrmGiB12gTNNQijFGd0BiMVpOWH+Em+
 0M0NtmmzLRTiMdDT29yGgBtISK74PZeUyksMMU6S3pHOqP+/cz201WxrjcWazAIP72pmdrBYd
 D2Bwklyb5xKBy87CoqXd81OsEjzQeJkz8yfdWVuyIC+v+xgwEpUKRRnzQN3zHkysCxXpvx1+E
 3r/yvbDfnkMZcECKW5S0kJUuRxN07HiRq3j4hebSkAnSWCbcDTMb9GVQD2Mzs+kbD5mAY1uk+
 XKMjXU+sfALXvxUYeGSZmT7gE9Spu9OnVgzK7NeNTBdcS45WJuOf8TXDOIl63rj4FWsPMY0FZ
 +5FmDK9IzuGMATYdwlsCwq8tccJO1axXzh769EICVesuInzthZFLlHlIssbbXL2Hl04AH1x3Y
 R2RiqD38wMa7os9OdTB6huR+E1oao9C7N8u53ixESc/DzXC0+jRZMHfwnqvrFizREkVtdMI20
 JN2yDDxo7MW21zemDJLwjyFQGABJjHohxg33Ajz6sdsXV3DU0sQgVvrZiA1J1v5/wEEc3DPmY
 0vaYicTkuY6Fb6oEtLLct3xqnB+K89YhxLSMZ9EXxEUVZcYBtsDo0g11ff4w1WNwasWorHgoT
 TH8O+6KhMQX6hnTCyxrAQM6CqVk3xYWQzLbctVFzKL4tm7VYpiWHKHLNg+8LYKFVx0LkbNbVH
 0jv+r97hq2olmRJRlyANqlI2N+MMkV+9ERxjOBp4rAeUiu/SZbqLsSaIOBpwmHHn1g6ti8xPt
 d8luat9wVDOf2jp9v8r1NBm8PkxV/FJmZkJH2++85MKzz6cUNaNdYtqOOaGvm4TGShPB7PA1I
 sJRrRjR2hY/L7N7cc2LwuHb/B+E3NdsoGDJfzasIdkLk5dlbU7yG5OWc54i7vzhEZ2E+WM22o
 Eb9SFN/mX0j5xzDeoDtE/bxAn3onQ7E899XdrRYWQe3/IxwMhqfSjvRYWoApakDjtdrTCD7zm
 TcaL5tGhC4y5BRN3L4zwK4KA+ygWsIgbCFQ9wQkTHwG1B+sHGzjWznZB8W8q0Ed+vul/j5lm5
 Mm05TvwvczZWQY9faVqF75mcvd6GAcqsEZmICfHCExlh0HHH5HohjhylxpDs4XWMxjP9odR5v
 zWm90dMowxu9QDTfr9tiEi21IsPXlrwJgD639WK6gBv1PH9m0SQyV9r8V5FCRhl9mAAcdeG53
 /+tu9/G1bneHBMcDW3FnBry0+U/R2Pu/FNaKykeDwq29wY76l2YmDbbaNCRlCLyKOU0=

=E2=80=A6
> +++ b/drivers/nvme/host/multipath.c
=E2=80=A6
> @@ -1512,34 +1528,60 @@ void nvme_mpath_remove_sysfs_link(struct nvme_ns=
 *ns)
> =20
>  void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>  {
=E2=80=A6
> +	mutex_lock(&ns->ctrl->ana_lock);
> +	ret =3D nvme_parse_ana_log(ns->ctrl, &desc,
> +				 nvme_lookup_ana_group_desc);
> +	if (ret =3D=3D -ENOENT) {
=E2=80=A6
> +	}
> +	ana_state =3D ns->ana_state;
> +	pending =3D test_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +	mutex_unlock(&ns->ctrl->ana_lock);
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(mutex, &ns->ctrl->ana_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus
