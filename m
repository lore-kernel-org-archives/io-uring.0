Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.131.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518301;
	b=MAfHFg38YiU2qod1uHHvARwjxE/Hi/U3t2RzHxYudTY7iThoeOiVMzC9FwMaHHR83wKU
	 rCLwXq3/c4ZV1okfvTVlT5BPHh9W36imENbp5GnK2hUXgH9MmMIzpHtJ2/aeW5ZKUiEna
	 2YEZ1Hzg4dz9VmNP7sQlLfWJ5v+2TgP78IiLiSCza7Ay47A2jYXbuf1+n+rwhgznrIPXk
	 r4E5xJ5TeW1MsaEphkmmog4IMcr2h1bZChK7D328g69nQ1pa5Ys+Gd2RKEn+k4D9E3MIa
	 c19kh+hKsj0HR8SYRiz4PQYPo/ayzscOLwFIwOXIFP/wCMO7nPWaaWin24O2hSZXvfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518301;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Talos-CUID:X-Talos-MUID:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xEn1Q8RlMZz22p2ly1Fm84f+tuPatLOM7VxPPlLsH7w=;
	b=iMGdb0L6K4xVkshRyPI8U6oBqeMrxQ1uzqVmJSRNP2okXyUtCC5eA8G4aVd/b85OWmCn
	 yIE/N6xNmSljQxWRZtm0bakCAR0g0u866Lc1ipLqQbQWoL/35vwdo9yVudyLm2ZDd8dOf
	 ZsAVJsLiD4kD06+s4NArftoGWmr81TrhiaNrCZyTWuhWfm58OaOckWF/QWwwgxu0qXdWp
	 2lTPquMia9nNUIBHWPI5ez9uLXECVZxXolzWxEU+NrdiEEQlUMkcZJ2AxQHNxdWA90gcJ
	 0jjr7GZxPICBukl1eWZ0lklW5TBvt6lBnDEZ+8lWd46R9qEeshVYfWLmjOLDvYXF7TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uwaterloo.ca;
	spf=pass smtp.mailfrom=uwaterloo.ca;
	dkim=pass header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=oMivZWpI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.131.47
Received: from esa.hc503-62.ca.iphmx.com (esa.hc503-62.ca.iphmx.com [216.71.131.47])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5223E606A323;
	Thu, 17 Dec 2026 14:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5223E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=oMivZWpI
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=uwaterloo.ca; i=@uwaterloo.ca; q=dns/txt; s=ces2;
  t=1797518311; x=1829054311;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=P0Z+55WfDZvt2r1myAHKeRaa22qx0dwBc3k1iUgiHH8=;
  b=oMivZWpIT5+C6l5gytll6OiUFRpbXSlbU5yVUrcftQq2KksXX9QbGIuY
   xMo78ShFnckHTbw/HfD1ts7zlHl+bVCuyFx8S+uILWBxJ2pR+c5aw3hQ4
   4zQHowE/zVAl5iqDlqghnmGZE/06okjStEjdbCDmCwNl4T17b22THS+Rj
   c=;
X-CSE-ConnectionGUID: dw4cp7ifT8G3eCxvTDu4PA==
X-CSE-MsgGUID: 2vdzHKFrR7etCijZCswaDg==
X-Talos-CUID: 9a23:hXY+t26QcRm1RS+Zjtss+FFIEdh6c3PhnFiLLmSoF1pFVeGtYArF
X-Talos-MUID: 9a23:E9l/xQT+r41TlBsYRXS2mj1wFORG+Z7xBVwmkJc0kNKbPAB/bmI=
Received: from mail-canadacentralazon11020133.outbound.protection.outlook.com (HELO YT3PR01CU008.outbound.protection.outlook.com) ([52.101.189.133])
  by ob1.hc503-62.ca.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 09:38:30 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jLj28BWnQyg2QklZOufqRXtirqx0lRxn7AJsPX6ONcuyCZ450lPF+6qVVmc1Nz3Ff4zIFc8Ug73kYlnNZ1vb9fPdF7tfcl6mkjkdf3lwm+95MvD1ZdGc+GVZMI0Ikve1r23ZBr7MbuaeyD/T12v9+LDeyeJ1bIxbYlKSiuZu+5FkzJS2bUqu1tMY0PjKsER6RHFooP4RGY3QSkRLjmz5x8HE5NVCJIJfR1VJpCXACnGkClvSRVs0OMecatUs9Pi1X6JDpsHOLlEfNLpT+s+mBf5jVVVhMGIgIK+etxufp+4atJO0nzgMS11UteL+NpyQr/CvDFB0bKD3bzekyZYuJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xEn1Q8RlMZz22p2ly1Fm84f+tuPatLOM7VxPPlLsH7w=;
 b=qAOaYhcGU2qHw1ECJtOYytTaeRy4MUrTdJLOVlEzRMq/IPboIFGmLiAWrNxDAf8yx+PPyu8BdgsplvXGLsoLi/DV5RiC5K8KkKjwToYEJTwuqWsNFm6g+NC8Dk1lhQDmHlRxb9nwYcT3Ei7p3n9mXQX3Q7lGZl01OzG5cWpEZt0evO6/N0QK4qsksx7awOuV/b20PHkgb1xG1Vh7BGeeRQ2ioc4QRh6OpUYu3FYGQTD+i8hLBbORf0RIKV0sXGIBSplM03jKOFpcwuasNAm45jP0g/ErKt90TJm938sDiEf+Nx7aU71UealcNrpD1m3BFkAHoaXXCAV82VmI08brmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uwaterloo.ca; dmarc=pass action=none header.from=uwaterloo.ca;
 dkim=pass header.d=uwaterloo.ca; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uwaterloo.ca;
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:17c::24) by YT1PR01MB9114.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:cd::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 14:38:17 +0000
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688]) by YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 14:38:17 +0000
From: Martin Karsten <mkarsten@uwaterloo.ca>
To: Jens Axboe <axboe@kernel.dk>
Cc: Alireza Salamat <alireza.salamat@uwaterloo.ca>,
	Joe Damato <joe@dama.to>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Karsten <mkarsten@uwaterloo.ca>
Subject: [PATCH 1/2 v2] io_uring/napi: configure per-ring busy-poll budgets
Date: Thu, 17 Dec 2026 09:37:54 -0500
Message-ID: <20261217143759.21475-2-mkarsten@uwaterloo.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217143759.21475-1-mkarsten@uwaterloo.ca>
References: <20261217143759.21475-1-mkarsten@uwaterloo.ca>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA4P292CA0010.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::13) To YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:17c::24)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT5PR01MB11875:EE_|YT1PR01MB9114:EE_
X-MS-Office365-Filtering-Correlation-Id: 82b37998-76eb-406b-da52-08df5c4b6343
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|786006|366016|23010399003|376014|18002099003|22082099003|261102123227099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|261009223327099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	FxjkwBRQxZ8nEqOFdtfHyG93MmyqRya2rOUMRPJEFlwVyMxdvdQIwv5UMJQ+v3P8PAFxZYQzyfqzIHaOtooJnldFojsnRn09IXeNT9RC28kYTiU72koKGV7zxVz7tvvEEP1jiV6Vy5AXwd9h7aU12Nsd/H8G1TLXdcjSlrqd8PBSifUdzn9kaa/5v0hTodSBbKU14uCuRJvH8odorOnC1putWIB/otPnKN2CsgHyfvcH7KG3vb83xt4ebf9bcbc0zlf8NWrl+9V+WvpTIeyzJIOIQ2AjpESNGD9Nf9slo4qwO/lZ5DMTU3CA8e6rujFLgni4PaJ6ran41NNIEdq9AruNux8tkMfhyCmM5DGKyA4mftKRAFy7lZdwcKVspthY9SPbmMcmmLIXB1bNfbcY5OtNk4+shW3UiiOQb8QTsfj9xorwZ2DnvKCWFXFi/PTOitwqzuO57vLbmcHZem9PFmujPDh1POSohWy8Dtea8RCYsxQcMw7ApPxV26Tod1SfKJlqh96fJJBruI9klvSdy2IOBInlyHa+UjWZqWI/mFD5pmaf8tkoa0Eced1Eo7wpEm++DX3JZz5uKx4bEnN9DIBl9MiBXxy23evBiLgVVTpHbTQu3nngr25S1C5Eqb01cnN4ED7ek0J81l3VFxhQF1oUeN1crJHr21g7N7LT80E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(786006)(366016)(23010399003)(376014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009223327099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3c28I/dBQG8TdzUolNNlyxc9vN2n/rrGgI359q3BTzKR4sHXxw/vz64c6NSU?=
 =?us-ascii?Q?Dl6hg1LCyFimTNZa/+hL5lSx54aSHNRuNiBbYihkMBrfbdfU2qs83Cpwbp96?=
 =?us-ascii?Q?6foMuJtdaVHjaaW8j97li6frVYruVtcoF/A1GCzt5AYFCdoWrV1nMUobQi7H?=
 =?us-ascii?Q?/JzQNy2WWNS/c/KP1kkC/C/kCQmF6rOrKFt7Meq7CPm0pfMBIqwU/LZRVUJT?=
 =?us-ascii?Q?AzDOl5RdFGlIE9xPByjxmb70rN05Mo2pd8Abc5ACwtL1BANNYKwl0EU3+IxA?=
 =?us-ascii?Q?dyoM/lMDtxUgpEGvBlxXYcNWANoGiHnNib2m9Di3RiEiB1tKzYPuchgyTsRF?=
 =?us-ascii?Q?MfYP/a9C9KuFyvTOERGq5i/5X1j1d0nt1tqoKN5FK9CBvr866PANCTDUe82x?=
 =?us-ascii?Q?8Wt9wYQVgThk9uj3N+SJUB89fFGUjM5kRCxZ+VEilhqNi0uTSarfPMX5KY1u?=
 =?us-ascii?Q?l5ZPMSSZwMMMWRq4qwgze5UnxzjV6fgAmvZFF2dIgIB43djZB/56SKGJPFTy?=
 =?us-ascii?Q?mpMhXzL/9AfSMBnW7DPQhTKblhFp85Q0su5K8y8VGokcgfSWEzocHZBrn4+/?=
 =?us-ascii?Q?w8qp6SZfubTIBYVJszN4VxumF/19Rr3O27M5nHNZwGGfr0M7WFbMA+ipqLxH?=
 =?us-ascii?Q?yHfijB4B1MDBDGdL0jsohZfpLh5AL7DzrxjoX/wax+yTcbmP/9CiV4gXpDgT?=
 =?us-ascii?Q?m5fcp5kAIS27KJ37KwQO2B5826Q+xABSiX+FGYqP6vSivkj8mCJE38goLxDG?=
 =?us-ascii?Q?lyfKtIWIkJCzHumKhjofEbSmRHLOQeEf1tpFstTh6HOE6uUVYoBeIjLNnW3e?=
 =?us-ascii?Q?cafvkLWNDwRIV07Lfn2hIkuxx3sCFUXmnBeg/wHONoSFucNi3sVO0CoAg1k+?=
 =?us-ascii?Q?NxvjimjFkWTXNHYuXmisTwVdk3XvUxYu8BC4dV3/GnEEw+sk7iG2h9M5MUbl?=
 =?us-ascii?Q?gZQmlbsMpq7fqgu6QB6jiYsxYjoMzQWItXEAXqUZfJg/HJlokGvMm8uW+35V?=
 =?us-ascii?Q?xm0EMFs3mnua6xyMvDoW7/W4IBbDyQ6qaQzUhRyREDyG5SvjBS4sToZrkql3?=
 =?us-ascii?Q?hZ0w3XQHPUjhpEhvfpiLsnYtc3i9kfcy8gbqzXGxTmx5RXSVBGkIw+QIfzIs?=
 =?us-ascii?Q?AcWtzc8Per9XAfkL4vmPBSJTzlHFffDNXTIFGefkWuCgCz/p+TwZaJCFEoO7?=
 =?us-ascii?Q?nohRAF+RHQWbovTdr1pVKzP188Wi1cMiVSlvkCysyzNCr00wW5NvL9oEzn9A?=
 =?us-ascii?Q?N+J0IwH6JLA/ZurC5v+CQZEqbN8qwjnlmRDU1B2BEMeyF6B/6aj6WgwDlyF5?=
 =?us-ascii?Q?Nf4nQSmWlx0KCT3NhDSa5lml6gpIWFAThyFSElV3wGlij2oTduEmU10QeVdY?=
 =?us-ascii?Q?ouOMQNv42yp2UWXH2FFPGut0BsHaY6BvPFrw852EZb4pfTPtiswX3OTcvyQv?=
 =?us-ascii?Q?mq6jEk2lG8BqbKd/NiOewoE+SXj/uNYU4sj7CyKXFUtv141RL+KMTjUr7j2b?=
 =?us-ascii?Q?a7hJZjjGJmEAw288X0KTmprkzIybjtdF62OfmiDJ5KsDfHfoI2G3kCvSILgU?=
 =?us-ascii?Q?vbil60VgKUmKXqcX/18yDToKvX4tY7cmrQk7MsRxB5TTDwAADBhdxucwyb4F?=
 =?us-ascii?Q?svBei6zKg19r5flsYBObUQ7RlenJEf6ydd/awWnPpjK8W5sZZctjxF48/aoa?=
 =?us-ascii?Q?9t/Uza4pT6msqR14AosTDhw7B50c4Hf/jQ8Gxp6CUUcMJT1MYmbG+o68Szoe?=
 =?us-ascii?Q?H6CpW9Q28Q=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	Kygyb+dojx1GH9Gor53yyh42fvW/9d+H8TL13WqrlzO/ObYWcZgDNlJYPYrJOmirW97b54t6toHgx3HhdM6wdvItxECs22gAY8ArZMeQFurLsebXrIaUtTvxdNDxN23Pbz7dhFuyWT+Xc87RUyue6cJUJG6MXvygnPaOrQwswYZJlUWO1XiChuVrOeGvam7j/xLemnlrsYEXWo8J1G8JVjEsYuoZLTEVQXD/z2EahISvgPxvf+DLoM2dhmApLQmfJxOrM88s9X+Idt//USn7+YVARRjvyAja/zcnoDG/klksJuU7Y6VbUa7gxgEb7H/r9SPa7J2lDveicktDwdzBOA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	VxBiNWM/p2pcWzwNXaBO1veeN4EYrCEnRUbMepjKqA2fJYQJaowOtb4AIahg4bJ+0s3eTt8vylGrflF9jiengeZPcrRsJe/mCDP8E07x1nkoqoDiVKLexGZxSzZrMkTPV728dCcq3ZH6je4StPjk72o/engAUv6V64UPdVDQi1mD8nhsDebU+sIp3XKB4+0+1pi6GE95TlE/75o7XApn6T5+rUJTv6kWTrHqgVy6EqL4ltipTNUetpFyRos1lmat11+guaQrjwPQBsuZyiQLAdBxJXQodvLyNmbrBNjUGi6xWuXl/ehazV7zDpdXGC/o8nIXYcAglzmYRqJpqOE7uTt8Np9rzPZX1tOpTi9Be+IcNptOAAtlUK+no0AVSxR8Y5RGFndaM8K0HwzZ7rNtnJlIUj6Hs0Qv/bp0gc9pStn4FzD7927qWb7VJbsvHcYENSroOM5wC6ZfMBW3tb2GaLqfbVWXsgwZu3CT8FwBWGKIKOw0CkKShwC1ttOz98iFH7W+/GsEDB2mPldaq3fSthQXOO6OcOIA/1a/Q/jfP3z08nJHlQJeF2rSEGEP/PaplVt9ul9U/JWB0UOywIfQLlFj57dAkEQd9yDCIQb/oPHmX1blXXNKlW8ocQgiHHuM
X-OriginatorOrg: uwaterloo.ca
X-MS-Exchange-CrossTenant-Network-Message-Id: 82b37998-76eb-406b-da52-08df5c4b6343
X-MS-Exchange-CrossTenant-AuthSource: YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:38:17.0354
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 723a5a87-f39a-4a22-9247-3fc240c01396
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2c40dKbAQ/bhR5eVOEenxJlAVDhUOBnxay1iG9rNILbAdhiIqNq7gAvULnu+GRKYE72oiG4XVbYsVRIzhbEJzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT1PR01MB9114

From: Alireza Salamat <alireza.salamat@uwaterloo.ca>

Add a per-ring busy_poll_budget to IORING_REGISTER_NAPI so
applications can tune how many packets one poll can process.

Use two previously reserved bytes in struct io_uring_napi without
changing its size. Zero keeps the default, BUSY_POLL_BUDGET. As with
epoll, values above 64 require CAP_NET_ADMIN.

In a loaded system that uses full application-based busy-looping, the
busy-poll budget determines the batching of incoming requests. The
default budget setting of 8 inhibits performance by limiting batching.

Co-developed-by: Martin Karsten <mkarsten@uwaterloo.ca>
Signed-off-by: Martin Karsten <mkarsten@uwaterloo.ca>
Signed-off-by: Alireza Salamat <alireza.salamat@uwaterloo.ca>
---
 include/linux/io_uring_types.h |  1 +
 include/uapi/linux/io_uring.h  |  3 ++-
 io_uring/napi.c                | 25 ++++++++++++++++++++-----
 3 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 1f8d41c291db..95abdbefc2fa 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -545,6 +545,7 @@ struct io_ring_ctx {
 	ktime_t			napi_busy_poll_dt;
 	bool			napi_prefer_busy_poll;
 	u8			napi_track_mode;
+	u16			napi_busy_poll_budget;
 
 	DECLARE_HASHTABLE(napi_ht, 4);
 #endif
diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index 401b33422f7b..e232fa264e82 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -1006,7 +1006,8 @@ struct io_uring_napi {
 
 	/* a io_uring_napi_op value */
 	__u8	opcode;
-	__u8	pad[2];
+	/* Zero selects the default busy-poll budget. */
+	__u16	busy_poll_budget;
 
 	/*
 	 * for IO_URING_NAPI_REGISTER_OP, it is a
diff --git a/io_uring/napi.c b/io_uring/napi.c
index 0d6877a4d924..40dbb8f62dd6 100644
--- a/io_uring/napi.c
+++ b/io_uring/napi.c
@@ -2,6 +2,7 @@
 
 #include "io_uring.h"
 #include "napi.h"
+#include <linux/capability.h>
 
 #ifdef CONFIG_NET_RX_BUSY_POLL
 
@@ -152,11 +153,12 @@ static bool static_tracking_do_busy_loop(struct io_ring_ctx *ctx,
 					 bool (*loop_end)(void *, unsigned long),
 					 void *loop_end_arg)
 {
+	u16 budget = READ_ONCE(ctx->napi_busy_poll_budget) ?: BUSY_POLL_BUDGET;
 	struct io_napi_entry *e;
 
 	list_for_each_entry_rcu(e, &ctx->napi_list, list)
 		napi_busy_loop_rcu(e->napi_id, loop_end, loop_end_arg,
-				   ctx->napi_prefer_busy_poll, BUSY_POLL_BUDGET);
+				   ctx->napi_prefer_busy_poll, budget);
 	return false;
 }
 
@@ -165,12 +167,13 @@ dynamic_tracking_do_busy_loop(struct io_ring_ctx *ctx,
 			      bool (*loop_end)(void *, unsigned long),
 			      void *loop_end_arg)
 {
+	u16 budget = READ_ONCE(ctx->napi_busy_poll_budget) ?: BUSY_POLL_BUDGET;
 	struct io_napi_entry *e;
 	bool is_stale = false;
 
 	list_for_each_entry_rcu(e, &ctx->napi_list, list) {
 		napi_busy_loop_rcu(e->napi_id, loop_end, loop_end_arg,
-				   ctx->napi_prefer_busy_poll, BUSY_POLL_BUDGET);
+				   ctx->napi_prefer_busy_poll, budget);
 
 		if (time_after(jiffies, READ_ONCE(e->timeout)))
 			is_stale = true;
@@ -236,6 +239,7 @@ void io_napi_init(struct io_ring_ctx *ctx)
 	INIT_LIST_HEAD(&ctx->napi_list);
 	spin_lock_init(&ctx->napi_lock);
 	ctx->napi_prefer_busy_poll = false;
+	ctx->napi_busy_poll_budget = 0;
 	ctx->napi_busy_poll_dt = ns_to_ktime(sys_dt);
 	ctx->napi_track_mode = IO_URING_NAPI_TRACKING_INACTIVE;
 }
@@ -274,6 +278,7 @@ static int io_napi_register_napi(struct io_ring_ctx *ctx,
 	napi->busy_poll_to = min(10000, napi->busy_poll_to);
 	WRITE_ONCE(ctx->napi_busy_poll_dt, napi->busy_poll_to * NSEC_PER_USEC);
 	WRITE_ONCE(ctx->napi_prefer_busy_poll, !!napi->prefer_busy_poll);
+	WRITE_ONCE(ctx->napi_busy_poll_budget, napi->busy_poll_budget);
 	WRITE_ONCE(ctx->napi_track_mode, napi->op_param);
 	return 0;
 }
@@ -290,7 +295,8 @@ int io_register_napi(struct io_ring_ctx *ctx, void __user *arg)
 	const struct io_uring_napi curr = {
 		.busy_poll_to 	  = ktime_to_us(ctx->napi_busy_poll_dt),
 		.prefer_busy_poll = ctx->napi_prefer_busy_poll,
-		.op_param	  = ctx->napi_track_mode
+		.op_param	  = ctx->napi_track_mode,
+		.busy_poll_budget = ctx->napi_busy_poll_budget,
 	};
 	struct io_uring_napi napi;
 
@@ -298,8 +304,15 @@ int io_register_napi(struct io_ring_ctx *ctx, void __user *arg)
 		return -EINVAL;
 	if (copy_from_user(&napi, arg, sizeof(napi)))
 		return -EFAULT;
-	if (napi.pad[0] || napi.pad[1] || napi.resv)
+	if (napi.resv)
 		return -EINVAL;
+	if (napi.busy_poll_budget) {
+		if (napi.opcode != IO_URING_NAPI_REGISTER_OP)
+			return -EINVAL;
+		if (napi.busy_poll_budget > NAPI_POLL_WEIGHT &&
+		    !capable(CAP_NET_ADMIN))
+			return -EPERM;
+	}
 
 	if (copy_to_user(arg, &curr, sizeof(curr)))
 		return -EFAULT;
@@ -333,7 +346,8 @@ int io_unregister_napi(struct io_ring_ctx *ctx, void __user *arg)
 {
 	const struct io_uring_napi curr = {
 		.busy_poll_to 	  = ktime_to_us(ctx->napi_busy_poll_dt),
-		.prefer_busy_poll = ctx->napi_prefer_busy_poll
+		.prefer_busy_poll = ctx->napi_prefer_busy_poll,
+		.busy_poll_budget = ctx->napi_busy_poll_budget,
 	};
 
 	if (arg && copy_to_user(arg, &curr, sizeof(curr)))
@@ -342,6 +356,7 @@ int io_unregister_napi(struct io_ring_ctx *ctx, void __user *arg)
 	WRITE_ONCE(ctx->napi_track_mode, IO_URING_NAPI_TRACKING_INACTIVE);
 	WRITE_ONCE(ctx->napi_busy_poll_dt, 0);
 	WRITE_ONCE(ctx->napi_prefer_busy_poll, false);
+	WRITE_ONCE(ctx->napi_busy_poll_budget, 0);
 	io_napi_free(ctx);
 	return 0;
 }
-- 
2.56.1

