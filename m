Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043625;
	b=LRDgxzTxTkxigCKJsz1XVVWeXLqXVfoR1/rU6hmUHji+TzbOz6KI3pi3MiwzlDE/8W5H
	 RT1s0r+Z1ENldHwL+NrqhAP/UAyLgaScntnAJvWL8Ex1tol37Bii+LVdeOZqJAEC5vMMd
	 WUDvdsoja6oY3H71nJVUpwINSKgh1yBayqmv6mbhRIDx8r7faXEZEtn+AD61NkxIClnwy
	 wvEP/awyNAX9WDEh8q35hiM/XIlEH9IkHNruWWJ2UN3vo1XILTr9/X25rodXwPJTgosk5
	 wshdS+qunFM0JkrLql2wsi5BmGTNqyZ7WcPX171qHQFiO3G/PaLpPeYQiGpil0plqfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043625;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Content-Language:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=Ut4mftNjMx3+FJE3wYq2MXRKstW+r4YPn3kcSuQ024E=;
	b=lAZim6e4KUlk+vDVTH72vtT/tuZYRMSQtqBBJgcgE8nFk03bxf95D46JxAIIYu/F0ckK
	 l4YaPhzwwrzLBbM9VFkdC8NI1pb1Ark5UaUeWlu2deD2tHs1n6h/oQZvToc17F+KTgrvG
	 /IyQgfLRyeLgdFzBe4Jf2rx4h2kbiBbK65cWp+CTV8D1U8V4ej/sdi3AsBLFEGBO7rVC5
	 wCfGkue4wcVTRI0BFWQ2irm5ImEmlIXHQvzhVx2Uzv1Q/VJj7KEzpl6IGKY9Rxcx/C0//
	 zHxg5GfW18nQ/19rKKCQ7rvBSFh981QX8/UP7FTxzgZD0OKqSzvmwa0Imm6UjInpBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=QDSCpkVg;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0722E606A329
	for <kernel-janitors@vger.kernel.org>; Mon, 30 Nov 2026 13:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0722E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=QDSCpkVg
DKIM2-Signature:  i=1; m=1; t=1796043621;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:cpWcslqFrjusS9lMXsweYOmxoYsr
   JSaUFrv9UMyDcMxKJr1BdLofrd23Iud6z1lADEA2+OgBz788uEYq7jjgyI5hyLaAT+wbZVFJRwz
   7VzYmSW/xIwcNb2yHxEHZfHR/kZd1IZ+9GCH2D8/u50GqEmFgFTki/buCTtQlcdcdY0ZO2cS8uH
   GLcoSGLUgtHgyBk/VmReGGB2VDWR8fC8W2MmDVr1jNFjOSuGGwg46Uv7TS2yubbtGoTAGAdLFYu
   iGQXPtm1HXVEBQWnOaLAQIYMx+vGb8AX3+PgND9aks4wlz8F6t3eZCgHyBB4V8VA1Wmfjch0CKo
   PaTkU9awu4Qs+Q==;
Message-Instance:  m=1;
 h=sha256:
   GTgMG/YfQlpOtZP1NQtvlmANkAq4+374ATK7Z6H83ao=:
   VSczPr1iN6tHi9cAO1bdoM5bCezLW2Q+qj/HaSQYOOE=,
  sha512:
   fzk69PdcuDKs6PkZBs2M/Ocmea4y/WYI1Ry5azfxMcwV/IZdmzLrt8BEZk7VU8ihqDZ2O6i/d9Ry2GBB7dBO5w==:
   C4K2WMsb8PlBotcBE/fl9QAPRyskiUtfk3+0giV7lU3jiLpOqk9qrasKpL0pr0l9WcoiYfkusa2OV9q0pp1fPg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796043612; x=1796648412; i=markus.elfring@web.de;
	bh=Ut4mftNjMx3+FJE3wYq2MXRKstW+r4YPn3kcSuQ024E=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=QDSCpkVgrGL23JoD5H+c0dEJJ96VlsHhpCrTr/KwAMEPC17IufbYSu4sYmCP9BRd
	 9WyLaLkJhcw568yxTPDCNH+xB9XzAIaPodnmHsvS0ZfR/psqv+VOjcMmFGBtVNYbE
	 GyzEnU1T4YZZA03GhMolb/+xQ+VEGMR9PyXV+ZG6Qdpls/WaTGcjnE5sA/ZX/Lg6T
	 VfRLOcJ7ifrVO9rtMRNtu5bSPdxLsOmX5zy7aESPI83rOG1pCKWiJtdwtbvcvNRxT
	 m0mAf9hTcawCVnU817LKbUNUCtCuQVSshoq3aipSGRf4WH+lwqG/mMqMzf3Xi3Yrt
	 zhqz8BrNpsacroR+7w==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M7epr-1xYpnN1K3R-004TkR; Mon, 30
 Nov 2026 14:00:12 +0100
Message-ID: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Date: Mon, 30 Nov 2026 14:00:11 +0100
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
To: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org
Content-Language: en-GB, de-DE
Cc: LKML <linux-kernel@vger.kernel.org>
From: Markus Elfring <Markus.Elfring@web.de>
Subject: [RFC] Detecting unchecked return values (with SmPL)?
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Vs2LHprNcbk/t7y5bmqigSwPNkVlx03WostniTVRVGSYwDCYmhW
 9SMnOl+gQkeENa2bakBpMcQntemK9GvUvq/carhctyqVlLkHRQ2gdkVUfqOX8dn1/2EubRA
 hGDiln42tWFskPW8++Xvkrh53yi27fSsuttaIvXTKXnx0OaRRId/xf5HznrT6bSob0EISt4
 8+Pv/44t2xu9Gu1IwKV3A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bCNBlZfCU9M=;uoyG4QrIn81NtUJWTCj0QoD42RK
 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
 aJfeve6jB0o8yqniLQ==

Hello,

Macro and function calls for which a return value is not assigned to a var=
iable
can be found also by a script (like the following) for the semantic patch =
language.

@display@
identifier i;
statement s;
@@
(
*i(...);
&s
)


Some developers and software reviewers care for a corresponding topic.

CWE-252: Unchecked Return Value
https://cwe.mitre.org/data/definitions/252.html


Thus I suggest to refine case distinctions accordingly.

1. Identifiers can eventually be excluded if they would denote items
   with the return type =E2=80=9Cvoid=E2=80=9D.

2. Identifiers can eventually be restricted to names that would denote ite=
ms
   according to non-void return types.


Which structures would you choose for such data processing purposes?

Regards,
Markus
