Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212881;
	b=QxcyeUfl5CeN1Y0ye0WTj/mscgFyz9qbOsAAwPZyVzPjUkTeDZoV+RXp/Vqu71oJJ9XF
	 9+BfX/ldP/X3T59kNEDsk5KyaHKygdx+67E09hT3fAMJzjG5JGqEqoqa5TEO0EndUhi1i
	 cGptqLoKwHngoWMuOoSphtbc0skhQtCEU4IO+lrOsuKBkQw50PzcoIgDXOri2yVeQ7+WO
	 Jp7G40V5CxJ3Lb9GDr8BBXqdthdHqR5hnmuvdJK1X5f5+mZHcs0KQxm3WSgY+gPjGMFxI
	 BQJK7zvBK/qowzf2FzeHG3YE0q1aDzwiG8rZzvBXfLWH43hOzY5RmWmXjnYNzSSGG3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212881;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eQJgO64NVr6VnvebnF8e72rUtXREa2dxtHmDpQo5GEc=;
	b=QY4hKOGze4eagkMYitDQQIVmLFWEfkKB5zXXbk9riFLk/tI9QrAcjsyFIcJSDg7Heikt
	 QPNumJhMQsOceZfADAzONfEeYTWr+VeqUoaR7IjFN9wEqJn7x4enVyjuhYNrkMxS3t9YV
	 bR8DEsVMZCAWkCEz33xH+iaLq2+4uCHaemZ8fXUvLMjTcjPdWLDP4rhrX19voCigEyL/l
	 HJXtrFVwaoCaKnQYBqxXy72KEZPL+nGQckdYr/uiNyAU6w4zghDouDupds8XKww6RNahP
	 0BRNdtlUVOtdI5e2W1rbyfE5OIxCNz3MI21nypipGDCIUyYBW+NXFCIdSY+E+8uRxwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="Tdmp/85K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013063.outbound.protection.outlook.com [40.107.162.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2851D606A31D;
	Mon, 14 Dec 2026 01:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2851D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Tdmp/85K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dxtyqg+vABlOTHTbcS+Oj9MjCV5n5PExGeE2PqjN7Z7K5KAuPq8LyzkZc1rzoh8/9NWIrRQcK8MazM3kZY9DEhZbPnsVlQYwnauoUEU+AOW71SMLJqxiVe5kbV17m1/OoIbrNbq2veZl/Rno1z2BQNAenrE+kZkpF9r+q1c4QnRkk/PKQf2Nbag0bRh8WmkdVwhlyy8tXfsG0khCt6hPPicWVGvGzJcXVpOrSrJD7lWCIDEhTHaaueETDo2lAB4piJA46HNmVj0eUkuHSAuMzC/o0JHg0Ej9P5zs9rUHoY6ycLWY+kEpZcR6HUvjMSR0QO/TZyhmYbBYHU1UzsLc7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eQJgO64NVr6VnvebnF8e72rUtXREa2dxtHmDpQo5GEc=;
 b=BMo8Dh5wJqByVchte84U73slXcexEHkRVZ4Bw38coKTI7etLgQ9Fm84tTY3TqmKDLpnXv9cFJb5gDOrIAI9WP0TpUtWsBGKnJV6Jqf9fU9GwXbVBdiiXTVndLrWBp7GCIHAuMXGmtUeeoPMcTugQMdRl8QH8q6JB/R9ivPTertE5TAhY3zdPDq/IfjhncPleG+/OphVb4q9W4nGOdlHqsPRtdtc8zaY/zgVHx716RRr1sGEddVMhQITaGPDg015YOJifHArRvOeR/6WEQiLOWbQ2JhwFKyhFM+/QW7DT30b2xt5TMN0+ac2WYhfQ/FwSu4VYy/QtB3wsZlsagLIjCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eQJgO64NVr6VnvebnF8e72rUtXREa2dxtHmDpQo5GEc=;
 b=Tdmp/85Kgx69EPApH5HOkz47E+1YLzwo2K6DNq3MU3KkQ7f0CPMOG1r9CHJXPQ6zhR8w0YU5OSer7I5VexEC5THLTEC0SylaTIu3fLPM2OD00M2N+KlYdUN+IL5l0TiKNQDn68AIAIqRtdyvYaRqcS8e34ZgXKXs6WvNIhv3jLcuJvovUOSHOWwsYBZziXkYRh9nhfBZDk8qtl2oqMLfnAYrNtl5IQ1UbXNgpDKGcZtZonP77eM0NYpIs7U/4cdcZ10t8s+8u7sjgVWnCjXe+YxiAGDRc02bAQtSfHQK/AIkXONe7IIxd1TnzDVCHCXE+lDwgegYBUoO2cW49uYvVA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM6PR04MB4696.eurprd04.prod.outlook.com (2603:10a6:20b:10::18)
 by AS8PR04MB8594.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 01:47:58 +0000
Received: from AM6PR04MB4696.eurprd04.prod.outlook.com
 ([fe80::ad53:be37:8f28:b4da]) by AM6PR04MB4696.eurprd04.prod.outlook.com
 ([fe80::ad53:be37:8f28:b4da%2]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 01:47:57 +0000
Date: Mon, 14 Dec 2026 10:47:49 +0900
From: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
To: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Cc: Ming Qian <ming.qian@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
	linux-media@vger.kernel.org
Subject: Re: [PATCH v2] media: amphion: Constify struct vpu_inst_ops
Message-ID: <ax9KsGoZA9iCI7Wx@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
References: <afb720c9218bc79ddd8d964e6197c9909f24ea87.1797097197.git.christophe.jaillet@wanadoo.fr>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <afb720c9218bc79ddd8d964e6197c9909f24ea87.1797097197.git.christophe.jaillet@wanadoo.fr>
X-ClientProxiedBy: SI1PR02CA0034.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::10) To AM6PR04MB4696.eurprd04.prod.outlook.com
 (2603:10a6:20b:10::18)
X-Mailing-List: kernel-janitors@vger.kernel.org
List-Id: <kernel-janitors.vger.kernel.org>
List-Post: <mailto:kernel-janitors@vger.kernel.org>
List-Help: <mailto:kernel-janitors+help@vger.kernel.org>
List-Subscribe: <mailto:kernel-janitors+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kernel-janitors+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kernel-janitors+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4696:EE_|AS8PR04MB8594:EE_
X-MS-PublicTrafficType: Email
client-request-id: a6afbecb-8b21-4b67-b728-ff5fc2369568
request-id: 5f36e525-79d1-4918-82c0-08df59844748
X-MS-Office365-Filtering-Correlation-Id: 5f36e525-79d1-4918-82c0-08df59844748
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|19092799006|18002099003|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	3XXjLG4AXWf0V2nxNTtbDeA6C5opVMp7h43uAHujPccrOYnp0w4aBvJuesmcrMEZW5UJkl7hycUm2D0MLyZFPNriEIbZOY031Awp8enbNeQYV/Ks9bCz8lctcyfWhUKRQZw0xHHNB5n6GQFO9lFYJA47Rwb/r4vHmLzFVyGUFft/EKI9zrG5gi+w//rIhmvkQWvngDRGOaHL4BS3B9W7Nhsad2+VGybnbOI2OB1bkxyVe9U5qQGtz087M5YVq8wlebqXgKimFuQaLsPMdRBvjitZr3HCJFZx5i7GrV7D7IcPqrUyW8JK3uRhSn5D2bRnORXfz7Xr9GchgaM5PxdzxUPg65TNMHHqUlMWDewaGFZe91hjQHi/0IpZrDWgYSBXysERRBAFfQMQbBKwfGZQaWifhovv7DhEvAmfL+rrlv70vmIc10VKv8NrQUrpY4oZqp2fA02tfBuI1L3zdse8G/J8+bjXmIkL6cB6+b1QOKxG8mkPIABXBXEvVPK6HPxaNHoXvzb2fdIv+mUrwnWJ4RAsfoLJDpYjlqebsZL/DqueORAj8PQV7PADKkb32/5Oa6xdnfQaDKvOhwlIpY94CSMPputFXzZ2OqewMtbyrOMwgMaJ01eaSg87ZXJK4/H0
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SNm2nIqr54O1S8Fb2T/jUXrkB6Y2n4FJQu3ApWE1ESIzdi1Qjwldzn7PRGSm?=
 =?us-ascii?Q?lD9UatQ+eCKntcVSnC0HLqhKBJhk2bFEtmNWhfLyIshTCNwO2xYzb8wRorSn?=
 =?us-ascii?Q?Hd+AQC5aqG988ke88kjytGQnYc+4RuhgPKzfkyzMnISckes/l79irM9sd5KN?=
 =?us-ascii?Q?IqxXvOV4nVc47H22r/GtfQ0Je2bW4qKvu+5AxPJKwK9MYm1GO1KTJRmjuWJb?=
 =?us-ascii?Q?sHiU3gFiVK0p63WtIcArY4mVWxiBu5o7l4aBlrggi46zlpSzTXyQN6ztQLxU?=
 =?us-ascii?Q?XFa6c1iRNs7pL7mrcHS9lbNbwcuaPNisDLKVhjSqjtqq2J0kFsQw9uTGh9R0?=
 =?us-ascii?Q?5iLEFD4xdwJFZKaTi76yuqlp6OYFr9hPBvK9Yue4dlE3RobSaafEB7epuEDE?=
 =?us-ascii?Q?Sba33bBZTi9JMn8iXgrSD78EDpt4e8RLpunAgzm7yVuRiXC/VxbabBN2zdhr?=
 =?us-ascii?Q?hN2yrXp71eyHONZXTy/osajC7F9zNSfI6LtgLqalk3SgCuXJJKVGfOeLLh8c?=
 =?us-ascii?Q?Ochk38EtnQqKJqungKdjfE5llcE/ZTqCpMhg7SFrTMcyv6adLPI/lcN6+SaL?=
 =?us-ascii?Q?P3DgbaEE2oe458k4g4PMo7x+qAYwD9jg3FNErSmC/XtqP+671zDMXPehfQXn?=
 =?us-ascii?Q?ma55cqwJJ2wkfCPTHz8oEvUIy/Jizj9+QYEREiyjBOmptG48TcJC41SssNro?=
 =?us-ascii?Q?2BooTw7LbvpYv44aRx+2Xll+32HlZ9HP+Tq0xa86HwTctYs7aQcpBWTnlq6v?=
 =?us-ascii?Q?I4wyx0jSyi/hUKwjcyut16lSmWcZWvdpIeuzz1sqzvSKLTf3V4EGLgRdnhST?=
 =?us-ascii?Q?AK9cl8oDSf5OVOgAn6FL/DFFNk99CeHrantn4oRjEHxVxn3HNPMMqpDjN8ic?=
 =?us-ascii?Q?MTpAEDaDefD8SoQKIomlwn7Ldp+Tnr67ApIuPnk61qR+4QpTSMauCnrkVopC?=
 =?us-ascii?Q?C46FBZYNTpJgwaNmvRWPAe9+KgnZ3bv6xbQUg9sYCNTBUUXzzOVqLxrcReGf?=
 =?us-ascii?Q?3OuOXgf0vBAf2EduBCKGRSgAojM9BhxBDtItlE+wjExdnX9YM/SqL2tT5u/a?=
 =?us-ascii?Q?rtagjWzSz2p2kClcVrkCjlh21ekLcdwFFdZPQ5tj1YDDzskFpMoALhSWb60/?=
 =?us-ascii?Q?S3OdHIdrv6g6NEaNJs6B34/+o6JGiIeWocNOWz11GkwyojIwC0lB3FEghr09?=
 =?us-ascii?Q?3+liGw3A3VzjcOrHTCBZVUOJ4QQnGDausArsejL05Akq0BoNWfhHWoDUSiGa?=
 =?us-ascii?Q?FBFx0uLCI5eOniJoJ+hBkLO2f9jlBvzZYyV5qxTY0FhrO9Ub/8XBi/0YA6+D?=
 =?us-ascii?Q?7lE1+FXHGw/tHkKKyawqnZmDeZRzG3aL5Cr/8WGxdr5P4F10egJb9oPejcZh?=
 =?us-ascii?Q?33+rWn3GpQIGUHQqMOLB3clhTzWqSU3TjNl9qDz1U3hjaHodbCAUPgkpeVFT?=
 =?us-ascii?Q?XW0JX4YjUyijkOM5altV1o/yneHF1QMFC5HVpimhpDT9hpKBs9kySUfNKUAw?=
 =?us-ascii?Q?+E5CvS3pOaZjml2DuqzP14b3bnlWpTA9Mwa6uGFZzwiAKu6+E7r60BI+V06y?=
 =?us-ascii?Q?TUPMbSK+2Qk18US8gL6nJaxzIIUu5U1JtRGtX9sXGZFABxcIKvbfrPM2W/Jg?=
 =?us-ascii?Q?YI9PLpDaVgsIW8tYDI0KhI5ozfA9MpxzsdoJvy4YvNrc79j3B58BS61MJe2d?=
 =?us-ascii?Q?e/kw8kww7hHp6YIKKNQybw06JX6k3i8RZ0hAVCcJspGVaMKmfZNzxBgI3JI6?=
 =?us-ascii?Q?Y8VCD6MS6CeOYXSXCR/8+fFKkiJ3vFin1Yfi3oqFvgjFP3O756HT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f36e525-79d1-4918-82c0-08df59844748
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4696.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:47:57.9171
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hyvJt0WUCEPIJ6SjL3yOPJfsPZ6uTgCFTtZyw6InWUsWsvRsd8OiO552aU2Ksn4I1il0oFzzX1bOQ0JUD7u9dEtzZ5uapS8kDrLPb+HiVejJykOvijUR9kGGZEuqf8eY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8594

On Sun, Dec 13, 2026 at 11:03:59AM +0100, Christophe JAILLET wrote:
> 'struct vpu_inst_ops' is not modified in these drivers.
> 
> Constifying these structures moves some data to a read-only section, so
> increases overall security, especially when the structure holds some
> function pointers.
> 
> On a x86_64, with allmodconfig:
> Before:
> ======
>    text	   data	    bss	    dec	    hex	filename
>   96168	  19184	     64	 115416	  1c2d8	.../media/platform/amphion/vdec.o
>   57253	  10056	    128	  67437	  1076d	.../media/platform/amphion/venc.o
> 
> After:
> =====
>    text	   data	    bss	    dec	    hex	filename
>   96392	  18960	     64	 115416	  1c2d8	.../media/platform/amphion/vdec.o
>   57477	   9832	    128	  67437	  1076d	.../media/platform/amphion/venc.o
> 
> Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>

Reviewed-by: Ming Qian <ming.qian@oss.nxp.com>

> ---
> Compile tested only.
> 
> Changes in v2:
>   - Shorten paths in the 'size' output to please checkpatch and patchwork
> 
> v1: https://lore.kernel.org/lkml/61bc20c9258bca9ddd8d964e6197c9939f21ea87.1797097197.git.christophe.jaillet@wanadoo.fr/
> ---
>  drivers/media/platform/amphion/vdec.c | 2 +-
>  drivers/media/platform/amphion/venc.c | 2 +-
>  drivers/media/platform/amphion/vpu.h  | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/amphion/vdec.c b/drivers/media/platform/amphion/vdec.c
> index 75808482d090..1d8c2da58c5d 100644
> --- a/drivers/media/platform/amphion/vdec.c
> +++ b/drivers/media/platform/amphion/vdec.c
> @@ -1878,7 +1878,7 @@ static int vdec_get_debug_info(struct vpu_inst *inst, char *str, u32 size, u32 i
>  	return num;
>  }
>  
> -static struct vpu_inst_ops vdec_inst_ops = {
> +static const struct vpu_inst_ops vdec_inst_ops = {
>  	.ctrl_init = vdec_ctrl_init,
>  	.check_ready = vdec_check_ready,
>  	.buf_done = vdec_buf_done,
> diff --git a/drivers/media/platform/amphion/venc.c b/drivers/media/platform/amphion/venc.c
> index 2ba4ae20f829..8b89d1ff76e4 100644
> --- a/drivers/media/platform/amphion/venc.c
> +++ b/drivers/media/platform/amphion/venc.c
> @@ -1242,7 +1242,7 @@ static int venc_get_debug_info(struct vpu_inst *inst, char *str, u32 size, u32 i
>  	return num;
>  }
>  
> -static struct vpu_inst_ops venc_inst_ops = {
> +static const struct vpu_inst_ops venc_inst_ops = {
>  	.ctrl_init = venc_ctrl_init,
>  	.check_ready = venc_check_ready,
>  	.input_done = venc_input_done,
> diff --git a/drivers/media/platform/amphion/vpu.h b/drivers/media/platform/amphion/vpu.h
> index bfd171a3ded4..780fe9251599 100644
> --- a/drivers/media/platform/amphion/vpu.h
> +++ b/drivers/media/platform/amphion/vpu.h
> @@ -256,7 +256,7 @@ struct vpu_inst {
>  	unsigned long cmd_seq;
>  	atomic_long_t last_response_cmd;
>  
> -	struct vpu_inst_ops *ops;
> +	const struct vpu_inst_ops *ops;
>  	const struct vpu_format *formats;
>  	struct vpu_format out_format;
>  	struct vpu_format cap_format;
> -- 
> 2.56.1
> 
> 
