Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944889;
	b=b7frQp/jORUTUxdVybRyultPhJ4jDGo0wX1lOClq/l+SXo6boIl2zYokcX3EVxcwPwrw
	 Lg3iNPN4Z7SvJWN3U43NF8knHsYQ5+lCTbRuky2IMCaQc8U3cZ3ILMkNdT+1DzEFngNZ2
	 +Z3ehA20zYplhiIRa72VrM7yWPawMJ5Pc1aoMN5EoCH0JfCZvvvgzgYY/rqnz9QKbpFW1
	 6ZSs45DKUGdDYDwh0ektwqrlSjlyqeaPauLjyXrmY6Cwt/Re916jBWsUJ5mZCZeQVv+ZN
	 94Zv23QtGxGxU/lqmgTEZDZ0zbqqDZZ1+HLhVynxDHqtWHt+kjJDnN7puwuHeJVAudQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944889;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=TH817fubGOMXmHAjAgYEFn6zPwts+jlwKoCdY/HhTpM=;
	b=1tCE9Vg/IXGA24GRW9HYCGJb6ikWiWib0OGywI5PlWN7mnxeNe8Hxxyr8H+oepk1rE2p
	 G5HtdJlQFqFs5k0/PhRWofuqN1Ij/pYiU2q6CHFDlJs9OKc1OLsXzYuAr4pb+OntAOceg
	 zt3hxpTZ4Eh8/x/gM/lwKwrX08xfCInpCmtOkjzl+hlb0ucfQcN1D/HJajIyGcwR5D4tZ
	 3t/OTi+Yckt8hCSIUrA+6ka+QsqayHQVguKm2eGrnz/RSb+A4d529Jiq2royYeAx3RdvB
	 cuDLXuMvj2wEdKcjiquPCF8TlFFnoZgdLvFDDV1RHdoor8akfEKUP+sp3EjpBFkBWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=pkQyhhfs;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10085606A31C
	for <kernel-janitors@vger.kernel.org>; Sun, 29 Nov 2026 09:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10085606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=pkQyhhfs
DKIM2-Signature:  i=1; m=1; t=1795944880;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGtlcm5lbC1qYW5pdG9yc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:BxSFkgAT46r3rdnJ28k9X/9pEbFI
   bsCTcImMCz6pgv6JTrk9/S1eFE/NDSqBUL+6WM5MZb0xWn9xkIFBHhF+sxLmZl7jSEacVBOH0o9
   LteCkfV7FtwmoUZD54GScy8D8DvAEPunUcLxl+vMI1Ej1P/lc+ly7FoZIhsNWZ0D53mAjgPe+DG
   WdgycKgbYdMkgl99ixCsec6FDuBJfosAR6JVvc2gw3gmz7I0l6ygSd9u46/STCGVAEX8UB6bK9B
   wV2njoEM9Z69shOzJOxsPtUKQES6pJOAUn71AeWTCJMcUa+LEOp2TibgfTCTd6J4aFbTTrvhmxp
   S4NsJ4W4V7Zkhw==;
Message-Instance:  m=1;
 h=sha256:
   wR5jm9saXhtCdGJqh+GeT7ZIedCegHyAgU8hCHTxZQ8=:
   Pkjg0q5nzm85eIJwb01GGgJkgjcfOeCrCLba8hIKiv4=,
  sha512:
   RDKQv/8mkvF+fKd6YcsUBcc4f1noXslqdpHe0018xKv2jKwVok0o7vXSySCEh5PcUiv48BWk8+iBeqkMnv0LoQ==:
   IRsJqZQwNF+BEb/n3vfmSmqqHje7Py4lWOI6Svmm5yBuB6UDFKtLoG8T5lXXXJwc9pe5vZqVvLHrXtfDW50EIA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1795944841; x=1796549641; i=markus.elfring@web.de;
	bh=TH817fubGOMXmHAjAgYEFn6zPwts+jlwKoCdY/HhTpM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:From:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=pkQyhhfsWy9p0QmH2JYPb5oeGlUPQ7/3/RrkZ4QT43rfO4TRg6QD/S0Iy05o+pEE
	 IFr44NXXMEmEaImtbvNURnsj/XZw1+3+ALc1w3NSqg7rIRWSKMNBH8lAZGe4+D7B2
	 6OKo0Y7zEt3M6mTTk0GLj0hdSebYtOlcfJnq32BqlDpJqTlIMKh10ahIcSguEK1uN
	 keb8k91oYmKV16U0tCvSWasSZUHzIBfaoXFXZUF4aPfVcYmHWiBMqK+WeF3zFa/jx
	 iPLz8r+qVxlKCOdiXSpXYoLlaUOo/TxPa/mwiweYxNJV9lnK8zLIxZdkcNAi3fg5e
	 KvLRaEcLMKMg6Hps2g==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M9Za2-1xd5Th0sPk-006xQi; Sun, 29
 Nov 2026 10:34:01 +0100
Message-ID: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de>
Date: Sun, 29 Nov 2026 10:33:48 +0100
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
Subject: [PATCH net-next v2] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
To: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Dan Carpenter <error27@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, Jakub Kicinski
 <kuba@kernel.org>, Julia Lawall <julia.lawall@inria.fr>,
 Linus Walleij <linusw@kernel.org>, =?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?=
 <mirq-linux@rere.qmqm.pl>, Paolo Abeni <pabeni@redhat.com>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Fabio Estevam <festevam@gmail.com>, Florian Fainelli <f.fainelli@gmail.com>,
 Frank Li <Frank.Li@kernel.org>, Tobias Waldvogel <tobias.waldvogel@gmail.com>
Content-Language: en-GB, de-DE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:XoHoFvPwaPy+BEoPzoDedmecuE7kRwtCsVBWzAOyBdYPitPwBfZ
 TIW7EMV0L69UIGmfaGuYS4L2vCDW+sZ8VtRW77yjPA1u4surHJkxATPEaMJ3YUWWaEYN65S
 iLzZ4yXJqEoFHlxBov1gU9gaE34KfPXglSsIbXf9zWZt84lRx5tDDV6CIsmR0WCQpI+7mbM
 bs07g9tM+8kNE2Dhm576g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:fFjBBrs6NbQ=;blpJ8ZM/sPu9BKnf9LsDSKWrVbz
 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

From: Markus Elfring <elfring@users.sourceforge.net>
Date: Sun, 29 Nov 2026 09:42:18 +0100

Replace the combination of devm_clk_get() and clk_prepare_enable()
by a devm_clk_get_enabled() call.
Delete a clk_disable_unprepare() call on an error handling path
and in the implementation of the function =E2=80=9Cgemini_port_remove=E2=
=80=9D.
Drop the label =E2=80=9Cunprepare=E2=80=9D.

This issue was detected by using the Coccinelle software.

Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>
=2D--

V2:
* Christophe Jaillet requested to take another development concern
  better into account.

* A different change description was requested.

* A message recipient selection was extended.


 drivers/net/ethernet/cortina/gemini.c | 32 +++++++++------------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/=
cortina/gemini.c
index 3ed8b1ae0bbc..29d94be68701 100644
=2D-- a/drivers/net/ethernet/cortina/gemini.c
+++ b/drivers/net/ethernet/cortina/gemini.c
@@ -2390,7 +2390,7 @@ static void gemini_port_remove(struct gemini_etherne=
t_port *port)
 		phy_disconnect(port->netdev->phydev);
 		unregister_netdev(port->netdev);
 	}
-	clk_disable_unprepare(port->pclk);
+
 	geth_cleanup_freeq(port->geth);
 }
=20
@@ -2517,25 +2517,19 @@ static int gemini_ethernet_port_probe(struct platf=
orm_device *pdev)
 	port->irq =3D irq;
=20
 	/* Clock the port */
-	port->pclk =3D devm_clk_get(dev, "PCLK");
-	if (IS_ERR(port->pclk)) {
-		dev_err(dev, "no PCLK\n");
-		return PTR_ERR(port->pclk);
-	}
-	ret =3D clk_prepare_enable(port->pclk);
-	if (ret)
-		return ret;
+	port->pclk =3D devm_clk_get_enabled(dev, "PCLK");
+	if (IS_ERR(port->pclk))
+		return dev_err_probe(dev, PTR_ERR(port->pclk),
+				     "failed to get and enable a clock\n");
=20
 	/* Maybe there is a nice ethernet address we should use */
 	gemini_port_save_mac_addr(port);
=20
 	/* Reset the port */
 	port->reset =3D devm_reset_control_get_exclusive(dev, NULL);
-	if (IS_ERR(port->reset)) {
-		dev_err(dev, "no reset\n");
-		ret =3D PTR_ERR(port->reset);
-		goto unprepare;
-	}
+	if (IS_ERR(port->reset))
+		return dev_err_probe(dev, PTR_ERR(port->reset), "no reset\n");
+
 	reset_control_reset(port->reset);
 	usleep_range(100, 500);
=20
@@ -2596,24 +2590,20 @@ static int gemini_ethernet_port_probe(struct platf=
orm_device *pdev)
 					port_names[port->id],
 					port);
 	if (ret)
-		goto unprepare;
+		return ret;
=20
 	ret =3D gmac_setup_phy(netdev);
 	if (ret) {
 		netdev_err(netdev,
 			   "PHY init failed\n");
-		goto unprepare;
+		return ret;
 	}
=20
 	ret =3D register_netdev(netdev);
 	if (ret)
-		goto unprepare;
+		return ret;
=20
 	return 0;
-
-unprepare:
-	clk_disable_unprepare(port->pclk);
-	return ret;
 }
=20
 static void gemini_ethernet_port_remove(struct platform_device *pdev)
=2D-=20
2.56.1

