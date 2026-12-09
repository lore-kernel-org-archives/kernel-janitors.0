Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800421;
	b=JE6aKkM3oQUdxk7xHVgmMozBA1aZc0koyYwFWkhDsLBefQj3PO8p3dPXlom8WuVrNg4/
	 VPUrKngyeckTexaNUJ1jnuSUjL2TlnzSYP9DuYLWhINyNFrb34yfiJydHF0B2gasi/5aS
	 JVXbwwBEVEhxw2dbZw5bJPFMduI36Ck6755Mj04BQg066dVEmsDjhq2PMs/SmkyxgOR11
	 S0eO9LLUd6/u1q06Z/lrJmE1jrzh6I81eW8iZoQzlhjNtvNdNYs0KUL7Bj0kr73egCzLg
	 RKmmOibyvXU1X/+xCASDusWFL6VecBySqjh0qTkmOLFR8LgS9v0vxSYbGi7ondONnQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800421;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FUKfHly54XuD9LXNiVRUfGc4oz45qx9/pBAd+ko4c58=;
	b=Xm5fYeqOShaUgXg1RRWR7RMCAz4RXAKFkmKoTabtPPp98V6bZNrFmYL9ukZZvizL4YiM
	 d0O16DbwEthhq3pG5lsNeG3LjELGUUd2NoUWC7FGlHsORBAz6sfoP/8WD+gxKppUYKYVo
	 A0X7HsIFGaqcmI4n73QKkZfwuhbedFWpbdr2dNcTn5dAuZuqplLtR4nrMxnQne4V3p6Fz
	 AVV5ubUbytMNiggyHBWT1zLmL1iowUyX48pOFP9oSTrapkQ64JPUhX3uG11yP0VIrKxtd
	 dQvTN0YHXAqMgOl650eLvwgstReragjODYcNtVP33tILhZV4sdW3/LW2mrijcBSh3nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4aueviM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB04606A32D;
	Wed,  9 Dec 2026 07:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4aueviM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CE891F00A10;
	Wed,  9 Dec 2026 07:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800420;
	bh=FUKfHly54XuD9LXNiVRUfGc4oz45qx9/pBAd+ko4c58=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=N4aueviMuXvKpjYfeKQoeOxiOc3LebM9EaBN6/6cnbCqxgHIcU/X98CVyvx0ezfO2
	 su9goByQMvcojbjQroZ2RcqqUhaO2LOKnFyNvrmblB4Tb3RPpNVji0T6FNpYOsLXEB
	 jNFOQyHBCLO41MHm154/c2s9CtID7qNOOvNe1UHzAbAkrn4QS5W28STrSL6Mau43lq
	 /3V3Un5MO1X3QkTBTPjKc+XwyBr37PSLv2TSDGPSuv4zRVcL+918roReDGPzQfXPsF
	 wS5g4mGCkMB7/IsiKmmssJUPhQdX4jpe8UfkuGeO4sC7DHpqU3z4bBxxkZHT/D0cNg
	 BzoLcmRDD7lcA==
Message-ID: <c4f86350-f8b7-486c-b941-e2b5224640e5@kernel.org>
Date: Wed, 9 Dec 2026 08:13:32 +0100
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
Subject: Re: [PATCH v3] powerpc: remove dead 440SP code
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
 maddy@linux.ibm.com, Julian Braha <julianbraha@gmail.com>
Cc: mpe@ellerman.id.au, npiggin@gmail.com, Frank.Li@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, kernel-janitors@vger.kernel.org,
 linusw@kernel.org, kees@kernel.org, colin.i.king@gmail.com,
 rosenp@gmail.com, joao@joaoff.com, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
References: <20260901152341.1219343-1-julianbraha@gmail.com>
 <ar7J3nl2pNW-B7AO@lizhi-Precision-Tower-5810> <asOo1HzrYIysrWF_@parshuram>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <asOo1HzrYIysrWF_@parshuram>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

Maddy, will you take this patch ?

Le 05/10/2026 à 15:40, Vinod Koul a écrit :
> On 01-10-26, 17:00, Frank Li wrote:
>> On Tue, Sep 01, 2026 at 04:23:41PM +0100, Julian Braha wrote:
>>> The 440SP config option can never be enabled, making all references to it
>>> dead code.
>>>
>>> The only board using CONFIG_440SP was IBM LUAN, which was commented out by
>>> commit f65573314e4e ("[POWERPC] Re-organize Kconfig code for 4xx in
>>> arch/powerpc") then removed by commit ff5f483f3091 ("powerpc: 4xx: remove
>>> commented out Kconfig entries").
>>>
>>> Let's remove support for 440SP, since nobody can be using it anyway.
>>>
>>> This dead code was found by kconfirm, a static analysis tool for Kconfig.
> 
>>>
>>> Signed-off-by: Julian Braha <julianbraha@gmail.com>
>>> ---
>>
>> Reviewed-by: Frank Li <Frank.Li@nxp.com>
>>
>>> Changes since v2:
>>> - cleaned up preprocessor condition
>>>
>>> Link to v2:
>>> https://eur01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fall%2F20260901150645.1199097-1-julianbraha%40gmail.com%2F&data=05%7C02%7Cchristophe.leroy%40csgroup.eu%7Cb4423620501240e1cc6608df22e63fc2%7C8b87af7d86474dc78df45f69a2011bb5%7C0%7C0%7C639268044447684864%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=tqFp%2BMGkstOmnpl1t3wZKYD1M7vKW%2BYM6Kmtr930mxg%3D&reserved=0
>>>
>>> Changes since v1:
>>> - added historic details to description
>>>
>>> Link to v1:
>>> https://eur01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Fall%2F20260816125615.985387-1-julianbraha%40gmail.com%2F&data=05%7C02%7Cchristophe.leroy%40csgroup.eu%7Cb4423620501240e1cc6608df22e63fc2%7C8b87af7d86474dc78df45f69a2011bb5%7C0%7C0%7C639268044447712109%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=NW3GJ0gnGEvKD8pkJILnIlUo6iHUFV3mz7fNhpz8qAo%3D&reserved=0
>>> ---
>>>   arch/powerpc/boot/cuboot-katmai.c   |  2 +-
>>>   arch/powerpc/include/asm/async_tx.h |  2 +-
>>>   arch/powerpc/include/asm/dcr-regs.h | 10 +++++-----
>>>   arch/powerpc/kernel/cpu_specs_44x.h | 12 ------------
>>>   arch/powerpc/platforms/44x/Kconfig  |  3 ---
>>>   drivers/dma/Kconfig                 |  2 +-
>>>   drivers/dma/ppc4xx/adma.c           |  9 ---------
>>>   drivers/dma/ppc4xx/adma.h           |  2 +-
>>>   drivers/dma/ppc4xx/dma.h            |  9 ---------
> 
> Can you send dmaengine only parts please.. or if this goes thru ppc
> tree:
> 
> Acked-by: Vinod Koul <vkoul@kernel.org>
> 


Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>



