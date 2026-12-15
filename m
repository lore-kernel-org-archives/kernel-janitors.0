Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335513;
	b=gCLe2FeqIakXlz5Qi29lfAgkxSKGnz9Wbg/LFH4ju2F5w54e0cKVF+zWFUXRFINmdn5p
	 RsdbN7EPhB1ESGyCeiZ5SD8kgLvp9pxHsvLc0WGVbl0lSMAc4K3re/H160bGMYgDPNlmT
	 OuEs7j7OIrD5DUjBBj4j0+L3wes/VWeZvetUE0VNz92JBCj219CMB5vFRWP1LJ3HCLxqP
	 NVPVthpYONUnfCw2M+LVwaDqUq5J6w1Wx7eItZgDR0egsVun97iQOYzQmzrpxzmKYJiMd
	 2EtKD2YTfHuJIESjDtqp3a4cQRoqTF4QceLvW3I3Xzvkp6/fLbyOFLIHNmCcAigf/qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335513;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=CMRkpyPkX+wEESEtZ0MyNBElDBYsfPiYYt5oIToOdRI=;
	b=zrvDiG8j98hlnPhICV5P3E/3xgsztZPkd6eQmLt7HkQjH5hEk/ovVLXZ0TF0hmLGMLh8
	 tM4OV0wEbVXNcmi+9/jW4hE0zdC8KYPcKHDY+DepfpkI9miyp/ARIdvqFsKsZ0uDGQYKW
	 ufZqotamXPARRs5Pjb/FZ03/lwf34Vh3M3aLHwr00rrIOg2A88h5X1rdkNmahR6fBunry
	 KBXbv5ai2gxt1uEhAFPaibyq5/pVdN0noRlg9Y0TlfTFEQ64Lh+FTxNdbf7cfJIPrf+1g
	 MYmwt6Bmi6GSh2DXrIJ88GrDEqpCzCZ47BX+my6/gWx8EPtRz4j3TEV9Q+JVe3UXJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ZO04+twI;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA62606A31D
	for <kernel-janitors@vger.kernel.org>; Tue, 15 Dec 2026 11:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ZO04+twI
DKIM2-Signature:  i=1; m=1; t=1797335503;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:Lm5HDTXhX02wvXQcyFw++oAoUU8c
   fWfOZ4zqG/d1dUr+bRjXjVo7L7zKHSYICL+Uj+mkgIdeTG0qE0OPkF1mnc5p69x4s+3Yw+AcScj
   At3oX55XVT0tI/kP33Gzcs50xr7BEFXVC+V9ui2k9j2lLoNd5X1mjSkNsfZu7tz2hMTh6xwVY5G
   85UIrhd5UV7VRfMdHyRxO6Q0lkj/tPMfoH3ZfugsRAfntcPXptIG3w5ws06z8rgZEL91Z1xEQFp
   tgM9D+rUpG7+2xL6V7s2Vf+8uL72ew2tsfjnUp4TKqpHpbN4GWLOt0PK6K54e6TaXK2SFco74OO
   MfjW8svQ2hO93A==;
Message-Instance:  m=1;
 h=sha256:
   jQWlwt9S8HETTy4mAsGf/+p5G50mlz8lCjJn4aDpoPo=:
   CMRkpyPkX+wEESEtZ0MyNBElDBYsfPiYYt5oIToOdRI=,
  sha512:
   my051fenG7vuU27DriR33abVL4KfY3oM7LAzs2XhOf2EODdOHvn+7rdedp7PTVJDLfxWQVMS2zc47NWIShGU1Q==:
   NRV5aTtQYpzHIFtUvT9G8Z0mC1XnIEKGyon4qcaUqdXasL5YbmYAXzfQWdvPlbbjT8xRsI+/D6cKSl9hYPq5Pg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797335484; x=1797940284; i=markus.elfring@web.de;
	bh=CMRkpyPkX+wEESEtZ0MyNBElDBYsfPiYYt5oIToOdRI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:From:Subject:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ZO04+twIEwhPE+jT4gZZa9Rh+FRpS65o61PyWXL6iS/Jt90wlHIsXirConq4x3o8
	 jnlOmDab4lVes/iq9KjYbpsrTyCLUw+nWkdcp+Q7oFQocg5uFJA0AHajMSBtsjgwu
	 Ux2q1uYGWIXJcluGOv/eXO679uqaTyuyyzSlV2uqgUA359PJahd2US0LwuCaHIhWs
	 6UQ9E9sOJgDzco8olTsxyKo8TEVlkoFTE6b8TPHS/zmhsnZdodUh8v4vuZWWaGB5A
	 SsTntm08DnfV2uPVmE457EiJvf7WqIy8Krs4OxygsInVN5qr/e5hwRBeEQ1LD1LUn
	 bnNHMwCRSwrT5LotpA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MN6Bb-1xvvos3Q3x-00J3QD; Tue, 15
 Dec 2026 12:51:23 +0100
Message-ID: <d14cf248-df95-4d6a-9950-0af6ae63eaac@web.de>
Date: Tue, 15 Dec 2026 12:51:14 +0100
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
From: Markus Elfring <Markus.Elfring@web.de>
Subject: Re: [cocci] [PATCH v2] scripts/coccinelle: add check for cpuhp state
 name suffixes
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>, cocci@inria.fr
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>,
 Peter Zijlstra <peterz@infradead.org>,
 "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>,
 Thomas Gleixner <tglx@kernel.org>
References: <20261215071801.2139537-1-ptsm@linux.microsoft.com>
Content-Language: en-GB, de-DE
In-Reply-To: <20261215071801.2139537-1-ptsm@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:xwyUDdOwnx7Qxlok4uoz1TS2U+hlqyZupfHZf5cgnNJNpdBGCHE
 8ddejK7a05Ds6obyE2FKc4PEqPGMYeswX9shKt9x/1idD9tzct2AjBzIoHO/x5V0KiNix1R
 TKNjlKYxpBsxjWjPcBfFvldtFxkxgjf4avy3aAXFrlCKOxo7hTYJ1mRog/3wWDTpAQ7wxXp
 sflO6yWwavdG9xutJyq4Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:KcDrOirWo9w=;SFOw9Ojyz9IuUW5lC9buZQnz556
 CnjY1SPNbL4E4tzc3R9GvJfa3miYLyw2RzN+NlgpDTlSxAk+S0gcC4ovcV/UxY5h4rAVToUbc
 nupkE09ma371MgiaKF9tqWM9QIoxOrk4THs4osR/J9ILdN1pOWQXKoE9fYSPqe8wgECgLy9ED
 ml/PN+2rrIHslZbDWV+pE5Jx1yj2+XMmkIxJ7abWEzPrjrBbQOyM72eJSrtv6DoJ9jmAGGjM+
 vsDCJajWSNpxzp9RbTZr8Odl4xm7A8rm8EmLHHZMyY+1UWHMudj4ldKwDWrioOWm/onPy//RC
 n3A+TkYrR4bJaPjx9ZWgI1Ntf4/g0Dl21t++Bsx5CY3U0Z+Ls+aIWpQB45Xb9uver8BJPlcQZ
 QHwZKOTWbLkZxiFxO2byTmiuJEznsm2O3sfmlSJEjes4IbpnQdNeGDSM/yaO3BJCcOITVvU7l
 pkWkP8LxeThP4gUjzjsxHDxE3RI43huoXcznCjRZqif4DFXk1SjUkUy90IIFeE/6Ts+1sN6xm
 b77hpxEhlVRbbMsUpd5VR6dp0zRYRDjqZ3+bvx0JM3sW0p9eNcsHzPGUcKrJzGpKpaNUitABv
 U47clad5KUMVb9tGgJPbYn4wJkvVUu4Hjq92boWp6azW0mArrLc2YfhZAA4r35+2zjDRs9TKt
 ACT0BfW10rRx+029gP5nt/Ynb1SD13y9V+He/sChzCqiHYFDXqIDXbbINeRbNAH7SqVRg1ZnA
 45HKPARUbm75rIHn7/w1p7WHQswbR+g5d1mxOJT0SRqFxfCBqe11nKSAb0PmyVVw9hOd9DJrY
 zneTXqgnz6BEQU4q/82SMOSuSaPe95uuzN0CSlgtqwSJEs8tArBjC8Y7JDMvrvLkQZl5m5Zek
 TZm1G6YzkYBNvuE/b4SXVLs1wN4q9Pn6xzkdWvqjRNTVMxdDkwY5s+5ea+7cdj4A/3Dzilpvz
 wmGZzaxF1FuYj65Px0lVbfsXnoVjMOTKYtFR6cVbSnGWYXy/ICbwc2uvxsJ3x5zBJxamvgKcA
 8ZdL39U6dufQwEzZYOfEKyPJccxN+sq29WruR1BruSad9z1uuDGSYjIjJ1eVhq4gM2e1I9A9D
 cy4XbpML3CNf/IzTu2Lb6z5wmzbHFpKAmuRb0bkxJGVP9qHbhw7wTZxvug30So8qzKwaz7nCY
 YmfyKV+rcAspDQepFFqdL0sfRSmd1EB/zjmokt0sUTC8zq6W9hNqzTXBjTIYWedLHGoZcVzm9
 sktalkbocwWVk0Wn5Qpsj7DHbzD/+2pke6eMLKJMml24d84Y2hSZH0UwDbMDzZD5PdivLNB1Y
 XWRumI8o0Sb2Twu9ggTSsF6i3M3ZSSnhlSWOOiQuf5y9dEqqwnaMPTRoBGMNBhqyv4m9+3D3x
 wAGl0s24oU1E3zQLXgiz7hlyDUQnj9cinG1WfBV92EAXAoa2pHrpW8ZO/p82le5VUWPBcVXbI
 konr4yFvaonGB+Mb4dJ3HykuG5IuATPc/ZwXtoDyEqRIh7HFDnxn2OF8cGNflYfJ8mAcL6frd
 xWKiUFaTFTjYBo7nXRV6PpLjWJpmzi80dYXahcAJ6nfTTsgj/VRkn/m08gWB7FHi3wfea/iAi
 /78QGUeGHK9LYwjUYS5qawCBJ8tsIaCsbyo1as+s+pJkVHqIL90wabIP5EvZdH/mrM+zEENMI
 sDTFWYvfDJpOZlovs9fA+W5TGcSoHR4dSgbgCNA65FjVolcN1YV7uxQ0GzQ7WWd9hxUvPJE00
 cQ6AO5+jTUbzy6Y2o9f78on2zzXPus0E5D644ODwNGSQjMTy+7U16NewDipBb4dDPg+NY1Gy+
 t49kga00+1tu+x2w3Nf217VQ/NKjyUAzsrmqXraDvjXJJ8hRUcssdUBUT30J97yLWlX86VNLM
 0XX+xHHCt6vLbqG4XPdAcY04QraVJHfDvdn5zlW2aQB1KrvZrsGclgiaDhQ3m1zyMkU0eHpu/
 3cD5FqjgHKzZAIPDHrPzzlb+FL5YVT3f8jBVPIG/hoaWo2gPL8hgS2CBXwVmrFeOdbfrK9WzL
 cCx6hMpVOHdCO5o+ht/UGbj2QQFOvjopDh+UEuVs4dwqsO+1NIX5KqOvvPsBqXQDx/noykh67
 oV/k9GXS5gW0VKoPSYBHy9wKy8eSHUw2X/WQH/oXKKF5i2qcHuw1KwvKUlkSDn524BdlePDOK
 dVN8bMb2rP53Am03Ft3SYqGTRLo06D4BX5VQ861O24sfMqDl63hJJWWRX6sxUNLMHmu5ZJduv
 D70wa6dd31HC2qZdV9yhLyVBBdrPkgUVvQzMa44ljj9A0LdKOOl/rXRJwa288T2qLElsEmYrt
 KDcIOy3jmWR664PnkOZijuI1yp3S++zuA8bkqZ84R4pJ+RHHW6siEHxCqeDvVH1jY41h8qDSl
 o9hwkKF5Nd0I+P+Er9kDZTT+xtcO9Pa8krjDNHA6i3haoJi+V3FzEnJzIbCoACM2Xd6VKsDWt
 73yvSDqA1y4MrvR/eJnmMzpSq9aqqFbe6gb2dTZwoOGxAqqGFu9HMCkWdOCfWC8UKuKx6m81j
 Uzb1jXzrrg7PCAoODL008pHdMqNGM8uugSzQq81qVUcLDVmt68xoHEv/aKsFyD5l9gw0PaYR5
 KgF7S1I59KXsJ0iMXFUuYJXlYyGVMvAhLrER7a/n/T7/P/ggcoYUVJKXK0WR16HhT6NJf0EDk
 F2sjYB2KVg65ZBW4fSrcvOm/oFEgjC4NgTmfL98mV5led9PyU3+X8ItFh9K6GzWAiVZ/o44nv
 eO293hhAt6bh99oX8gabWJMwM/zE9loN/XmJ42Teaj1YbBroz6Q6tqO8zVde+OX3ChIbrx2No
 d60BRB+QUHHucPH7w+MrCkjzrFq6OEWeUoOEHni9Ycs9dz+KmYdDPAfNoJWMgqeZ512q68Te2
 vY7RigS4HcfI+eEPmKkMnBgNTUFTkJ52DaLMVG++b9TWjoKRyw+Cbu+zbHyVjII1+nnJLbqD5
 zYdH0q+pIN8NRUzq68jzxq31EQIzauS2J0cwuUEei2VG/i2o/9Cmq4ZrnC1KoNJe1/aLZYrJg
 Xq5O6bqqrNATJPVHICorWwTMo+iLn9T/VhEqCnoU+yrTU/xSkg43ys3lCd+jdO/UNBJcZ5CNz
 CdR898sQjpzaXYOf99R7YI5Noh8doA7kfvJ9vyoEM+Fq6N/kDSFb83CK8h70+PIPU61FEsA2O
 fEl95e6REoJkr3r63e8JKhpA1RKbcT1xB+6oOQ8Vh8PUzjJhT3DJhZie+3tm47Pj1TEV7I6+B
 klSnV+AsnJrmj47HuezJSdCSMq8BknnkUIZQYiC+Fj5Qb4Xnn53qnGYeeCNCd1BMAUEdADLbs
 RLektBeolkJCLLwaxUgHFKdmC5ePQ48Kjh9CxOSXEcyHDc+Ai/CZYZv3Ajb2mtiXQBxWs3OYU
 VYAQXIXM3ILXFud2+9qnEl6Im/aRs6uNxVNNv7txjr+Tx3k3IQrfd/tWETSF9hQ8vQHfRtY18
 tXKWrO7xoTySg4fgHJRccod9Co7vFhLaJ+v+ju2PO70vnBsLzyFDgLLENojOFxz6Tm+R/+Ef3
 qFKA4Vyk3YPpuMVcMocB7qkLLKVOs8z/R49ntM6b8rQpzdNtDWrZaXLFDPTHVS4paR4pbja9E
 nWmV4Dl/Ht9iCcgtZHHg8sLgjAdBkO6HFYzh957XrooDtDBwSQ6RXXlqJv04VfWXJ8xqHL6lt
 d7yqarmpdgru1mAVRPZNxSdab8PrbN877q19RB58RRB72uWgj0CbA/+wGb26Yf8TM0ntY5bcW
 wE3PND1Ssx9kvrZpr/0/rqJCd+PZoTrUFFKs7KpsCC/kRuUKXDaTlFaNfFRo3azii5Plg+Dlp
 +R5PPTfrJJGyNIXB4a6Gpvsan8KNZ879kOV5eDOV6r3nExlrFyITkK0cF1dZwt/wp/8m51zQc
 xad2h40jmhf8TfxKH2hKbI69JdoFAoMrPq1+4iwWNCjBwrz7rzEubO89sjD4Vkd6cjx09208V
 eE4AGq7VVYuOf7DtHXj5CN2h+OKFV0vj6Q5JWzo5zWHt7v7BWsCRQMj/oezMO98KpsjTEWlLw
 IHGrzFr/6NQha2L1wjYAGI+72bHGeA94pOwEsoLA99K3ZUpONXo7LkC/HBC+90UcnZjxY5YeN
 diiMBRS5Tf+enK7biJtf4u88PXR/KSdoYl+FYTl0i5XxRc9TrSvvokNZGoCSArdIthSDasMIN
 0sckueTczZQjuWjtkrlEvwJnVcXxGnjhug5ImPDNIg4J0r2WsflqTwpDTEYJEus2JAgeGkxc5
 cQ6EYBmpRmesIqmOKUX7BJm8m6CRH1I8QCM3omfstpyovTfQk3xB1h6wP1c4/ca2UvbzAxPhA
 Jq9VhcVGIlnwJC+R/aALnJcbz0MD0358qg5ku7aNDyTDkgO/gpHgsSlT6CknAJQIvlsZ4TVf9
 /2wuz7nHLsd15gIhgNbtdNmS8Rg8Gibhu0k5firb5u4gAS46zFonq6MD9M7ToNgjGCymrCvW7
 jjO4gNrkB1xS/0b/kqHdTcWI00x6udbXqUFpnZdotX1Mknv6ZddU2Ejzrvqgf4BXpn6SEsgDK
 AW1zKfAJiU+EGP9MSNf0357KB5Q69VajZCkc2lCQ1PNauxNH8HvxafYAMhtdm8SkdT6Yz1CAA
 SvKACn5DQpkxbsJOPESPRwBFDs/RtcyLIydNvtEBab11kRIdr6SbtRzvZmsFHe+95dE08RdG4
 yWkRIinzEAU/Sv1o5GY9nP44L1bM1h4/OH1NZC0rRw7qZTXF9HqZirkJco+1qdJlCqLoCUPZb
 jyhUjDyvdFXfoJsO5qLcDXqz4/7I96RxWaSWgac++iBpI5/kHUgQ81FNVescXf1Fh+dtInn2s
 ULhqH8FEHv7gqVFGggwC0sQL8veQ77air19s5nUHaslRXhWczN+wOJGieQeMvP+Ky3UxY93on
 l34yduPnlg1rKotg+nfnK8///j7mRQw0NIJJ3Nakr+xI42IlxTaGbFm/hj5CXir9LyO8VfxQ/
 OYtfOtygWwmUaACcokv5Qnc21F5hmVQboWxIPmo/xOdwTW483CSZTcwFKbBYOcoUYcQh45GQE
 Ps21Zz56QN5GPwZLW0ePBdNkJ8jI4Z7HkG/BVMPotYiLVwJIwny01Ty/gsY68WCuDbyJLUTQg
 B2uIrSZXcd/ohPT5vxq+XHQzlWMovnIHa7yyJpADKr84QAhcmJEBC3Y2bzbuH5ZvsRkWMyvc5
 Ls/4XqKhK1FLUaptha/FP/FaZJ4Jru/PrqyqDS5kJXbRzbPgdOE4YCMMj3lEAKVa8Mpbp9fMi
 ZVqHXzrtHzQy18d5p2xfRwFpJO8EfcG57zyGgZpqiD2cwSF8A2zhPREhG1gHD8YM5OazN+PNd
 4RKws8mZKcKvqyYcX8WJz2KWOsDdTSgOVdrq+9P+g5k6IgP0w9iieZKaEUn4UInlmyLlqo1LM
 cofPAtrrsklJNZCXG0Ty+H/rJaZC0ccK9FPn3c6V0ELZdZK1Rvl5b7E3Q0lz2bV/OI0lygbuk
 +S5h1QXcgbB0yLKWhpyqgCQS3w7ttfd1OH4OVad6Xu1qhtrBO9dw0Nx5ZtW70Om0w2QjIdyyr
 /bEXrn3vSielzOXebzb8wjUuKpn/Y6Zr4Y9CyUW1tXxVXaix7CWfWSUutCKUa6PkpZlha7Bmd
 oldzKy/IqT3UU0FYUTnso1TJCNsWU0UOihqvAfgl6LfXvTk2KJGANnOzFOUQTtw6pn2OXQmi0
 WMQIIgIdxvkrql4wdWVGiStBnvbmTnI2DktoDuvKtPR939xWVtv96LEf3xAvRlvXZ5Vqoas2R
 gsEY047KETUxbfpB+Y1/KqsNmlnvZqlxH23oqfcSFV04FSDuXrn4InBVppvS2T/sSMTM4MyZV
 i5AnF4aYlltl26BYVptb1hkKxFY+OWSekSQejDOHF8NmdgetmyxyOXiZ/Rd3pEwraarDJEnU5
 aymN/PiIl9yOVM0hoIBC2rmArGBZmoTt1C+SkMdnp9fjV0oQLWwrLwuybSH0YzklzGG8wcGsc
 zybgM5H2uMsM4bXzhHDNoS+2j0i8Qjyed0v0dGobZqfDR7OViPgV6UQN3mezhRBdoDGd4hcRS
 DrstgbYym3K/yiH1qmrq/S2VyYgQGUpWolinVgUEEKIlCB/MgPH/36/BR2TH/Qn3JaZ8g7Vee
 I51nL2xL2zoC3Xcln9ZS0XgFBjykqlCFzZxPFws+9615oadshJOgzJ2hHGucokbSrEavJcA3i
 g/4PQwJyNu1KIv5e0v8FN/Q//J/6pu6j3I5NV08rsghl2Lh+1p/AJqB/rZNwg4Eoc10ddR+nN
 5RtstC5eCQ2YAf89JrVZDkNBGx8ShjFKIEjfgF/bIxL0NnXnwicKlFTisBFfNTGZALQYV1dw4
 +BGkCsU3U1T4KRojRVNBdWPU5qKLlAHwyTWLs9hUaYiUg9iWCZuZtgqAG8Wv4ePhm7eztUPv9
 zomTpUMZmWo38gUz5ZhCub0H9ipZCy9ZnY9/bPK5XcXsFjrZtmszco8TZ6btXFDI/IuVOS5tr
 eJveBUcpLHxMRXGIb84gBLanrzKuJG4/BJZgqD1Nka96JFBOzt0L/5lVL77rUTz08Dh0Ah+Mt
 j4z76GBL7ovviZwXECEXJg67Pdo/jRr6eFt7oSGUTXISMV/XobvOnZPj0zRcdavm+hdQtQun4
 4zo9tlFCJr0lWAPmRZDYS08m5fsMatFTd0B+8rcWA+JLtnea7VDT4/aLwh76ihGITvJJpU2s5
 bfcY17qA7PuzWUH+8gBOwUIW1h9QTw+tB0e7+p6W8WImHnUN2tw66tpds6UBkIe/TiKI1upAx
 DRg068W4hOcdIP692im44dsn6U1vntJIUK4lAe3TGJOEGGrW83cv16b7NKuWiwGU6HdPE9kHy
 s6k6gAhNdlhbQoiAgyH6KEw321XZdW06h0jbT7CDUdAcOi6nsZyasGADWSKus+luHAJhabfhR
 S5pVH8ta+CvwPRKopZQKSDiqVQXb6OAtra20oH0sSvq85U1rXQTxV4AFlv4QZdhW8mtlTOlSZ
 2mfdXQ1+AXoIEtOZ9UVPH7QJu2xQwNpOUJ91hB7xs5o68VOsLtyZDqTNAP/9jxpTC8wW7pLfG
 7TC3lu+r/JsTYjUVOBg16eubDS77YvPwMldPuvg8g/hGae8BmaJEgiWrB4NUUBfpVmj8+g4c0
 miSI8682qWtLDvCZNhlOtfRklKj5KZlnYddWfjLHMST6rHpGIwlW6xTTANUG80se45qC5tNOr
 748X0e/AWiDg=

=E2=80=A6
> Add a Coccinelle report-mode script to flag mismatches between the
> registered enum cpuhp_state and the state name suffix.
=E2=80=A6

Would you like to improve consistent usage of a programming interface?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/cpuhotplug.=
h#L26-L32


=E2=80=A6
> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
> @@ -0,0 +1,78 @@
=E2=80=A6
>+virtual report

How do you think about to support the operation mode =E2=80=9Corg=E2=80=9D=
?


=E2=80=A6
> +@script:python depends on report@
=E2=80=A6
> +PHASE_SUFFIXES =3D (
=E2=80=A6

I suggest to move this tuple into an if branch.


> +n =3D label.strip()
> +if n.startswith('"') and n.endswith('"'):
=E2=80=A6

String literals can also be filtered by the means of the semantic patch la=
nguage before
by using the metavariable type =E2=80=9Cconstant char[]=E2=80=9D.

Regards,
Markus
