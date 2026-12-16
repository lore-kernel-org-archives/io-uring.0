Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.135.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462055;
	b=XeG1G+mWfZMZEI+T239KZ+EwHr/3kNHFptLZWCqo9Eiof3kXtdPa8OlNha5UZ9MLkqJL
	 cZ7zGgrCQV+Mgy66f62vFH6nrbDWrT1S8yBPvvoTJ01vt9X39U8JYvij6Ne94xVu20um7
	 hiC+3WRR7UnbCAAoyePYibReWaDEw6O7sArBXnljv1aE10eZvJBJrlbeN93HqXhAMKgIa
	 jiqDwMTHekNKMQWkM8cTt0R+cAa8GvE7pJ72z1f7QrKiMFsbSAWbayqKhuD3zUxMdwnxa
	 0fVCRMlUIPXOV6q34Bdmuu/7DEb0ncdECaXwrc+I393lFXt9dFTiyQHXNxopv1NJtag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462055;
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
	bh=IOSYSuCWIW6QfbYkTGrua2c0V3s2/OI8hluzf+mwcn4=;
	b=Cj01Ltml4qCJsk5fTKL8dUhlFnlhK6ZabUxQ/h6eOrlHQmbFTqd9NFMS+BQheRY4T0Yq
	 l/uOpXJwuWLu9+0ogCYUeWtHnMy6wjbsl7PHfmzoTSwnaS7CL177xH55AaNZ0E+5ZHMv5
	 WHw42Jl0ffJUOsfRZU1Lhzk6XSVIJDru3/jSbOR57Tl5iquAOPLIzpTxD9vjzsf37t/QZ
	 4Tsx69X0a0qvyOoNQJfVPqeUekfmpVzQCRntAwcubyFhuE4bb2GuAoaFNLpPTSntcpDCk
	 tmLQwRO+gJUq8Hz7g+bk6BBe1uvkCqajETho6oiy8ijFTDKBa0OYVPLoOSS3Glj1TVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uwaterloo.ca;
	spf=pass smtp.mailfrom=uwaterloo.ca;
	dkim=pass header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=PN7SAQY8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.135.51
Received: from esa.hc503-62.ca.iphmx.com (esa.hc503-62.ca.iphmx.com [216.71.135.51])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4684606A32A;
	Wed, 16 Dec 2026 23:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4684606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=PN7SAQY8
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=uwaterloo.ca; i=@uwaterloo.ca; q=dns/txt; s=ces2;
  t=1797462055; x=1828998055;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=wo49dJRAEFr3on37yf3cG+JaQZYfTx8o7vLLUE4JKF4=;
  b=PN7SAQY8E6VvmoGmD5XS7y/tQW0NKaC4iSWwWFMW+VP4aIj4zplTB+r+
   5giCwX7EgDySGRmNihN6p2pX7M6kU+LOeZo9XPa8CLdsvH4TIX56FoSM0
   HXN02PAlBypyIkxEekc1yCLPzip0lJjoOfYJbDQTDw3Qbdxc7XUSytTQ5
   U=;
X-CSE-ConnectionGUID: O4lj+fH7QkieQutME3FKFw==
X-CSE-MsgGUID: IuZcLkPrSAyvZyApyxeEJQ==
X-Talos-CUID: =?us-ascii?q?9a23=3Ai78kfWqGT27pdczPCSZ7evHmUed5dn+ewlePGky?=
 =?us-ascii?q?5BF90VJi4EnGz1rwxxg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AOssoZQ4aGXFeAunsbEaPS4HcxoxJ/palLEM1i64?=
 =?us-ascii?q?vqte2JAVoKieQoRaOF9o=3D?=
Received: from mail-canadacentralazon11021134.outbound.protection.outlook.com (HELO YT5PR01CU002.outbound.protection.outlook.com) ([40.107.192.134])
  by ob1.hc503-62.ca.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 18:00:48 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AjvqQbTCp6petMIwrKgIPFdk8hgC2sRx8bkUzqOggLsStb0+Zug1KXNjDJxQzMKx8PbTJvXCIj99RvC0qMENv3ZW9rnSfYu1gi88uDdFQV0fJszwj3PUenZvlCo/myz0JskEVh+PEKQMxoAz3nHbb70VgF822xc2YMhn8jMabILUxAgEQ0NwIB2uTMEgc25328GxM6fn+W8n68m5+uWAPwPNNgb8Cj1IsOsGg/C74k8nOQQf6Rt+3C4dHzEtc0memOvuk4cO1Vds1/hq4XUqhZHYmMWxx6VqSfdYQmNiftEPhjxEaBsuqWYpSWvDbfXH3qyl5bXondBBtlcCCpE4LA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IOSYSuCWIW6QfbYkTGrua2c0V3s2/OI8hluzf+mwcn4=;
 b=G3MTyqlPctL4BQrS4QJzSWm35YDLvC+9V/jqHI55BWNjCuGvBqCDGqcPYUMGNwHy3e1V595OrjVE8md0Kaz/VTbraCZGoCEQkN8fdahalgTEEOMvyOS0qhF/1AHiV18tL5eQkzh7/Kfr2d01VVPYfSS4HNxAgudZHryDapkqYvVjg0IqesnAIMIUjIzbWeyIAFghP4P55QpR0lMTn37SNllxBnu6bfTldmBWkMY2fQiCeWOaJn12RFdvvPfZQPsUvV4m/L4KlsKskJzDOrgvuo0ao9FDH6Lom/oM+ixCzoe+5nh1iTNs2AHz3/T3qvFq+ZAg3wZK/zB9TsdZmkzzxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uwaterloo.ca; dmarc=pass action=none header.from=uwaterloo.ca;
 dkim=pass header.d=uwaterloo.ca; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uwaterloo.ca;
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:17c::24) by YT2PR01MB526277.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1ca::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 23:00:47 +0000
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688]) by YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 23:00:47 +0000
From: Martin Karsten <mkarsten@uwaterloo.ca>
To: Jens Axboe <axboe@kernel.dk>
Cc: Alireza Salamat <alireza.salamat@uwaterloo.ca>,
	Joe Damato <joe@dama.to>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] io_uring/napi: add IRQ suspension support
Date: Wed, 16 Dec 2026 17:59:58 -0500
Message-ID: <20261216230003.65545-3-mkarsten@uwaterloo.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216230003.65545-1-mkarsten@uwaterloo.ca>
References: <20261216230003.65545-1-mkarsten@uwaterloo.ca>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0001.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::7) To YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT5PR01MB11875:EE_|YT2PR01MB526277:EE_
X-MS-Office365-Filtering-Correlation-Id: a3ea6b09-8aca-429c-db15-08df5bc86be7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|786006|56012099006|11063799006|261009223327099003|261009220027099003|261009221727099003|261009221227099003|261009223027099003|22082099003|18002099003|261102123227099003|261021123027099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	65m9e18vR812BSXJj5yX9qdVU9i82fqRo31lvWSIES21vpCW4HoFwoxHElwYE0pG9J0j3SQyiBA9n18kdlFlVw4w6tgFOsX5pqdHyVogob7CyqNKXPlt6EMqV4Ehi6Npfz7jEqrbxegTOQ3QW19CWIR9ha8ysaqJbpm6RxMyJnUIcO6gOdzGzefJ8fmkHLMEaGdQ4cQH3lrlW3lNcm6gsGjWezBIqoUiJz3A75Y0SsSkjbtBMb+bRjguZjnHlq2l8HA86Vzs81bEFaIhBGgDi2+k6BHEa408sHQV++pWJwfyRe7f1c5NJ7M24CMlkhwu0xSdnG5zLgiwuvVQU5YpQk/2LvMmu/PX4msmpUrvasQ8Etw8bsUTvfZ6EZ7nhZ38Lsd/BsP3ALbHazC1jG7zTGd/Pl5qL/Hia8PFt200pIx2BLMUMwO69C78vrY7RwiC8pK6ZuBqyz3VSq2+vUIUbGtp3EE3BJBaHkDBW+C8woEh4Hh/vemGmGyBKqQLfBc6Bq6/OC23MmDZ4uud4hBTyCyFjYOdQZ3HPoaVxxL/86nX4KglydxMe+PxEr4z6Dp78WnkahgEwc+cfsM48bzUakKIlY35mZAWTF6UPdMGZLMC0k5MvjqyV8n/B26mL15uWrG0BAymxF8OHzzSAaq7lcK8AwBfrj8vtWI1bE2LLeQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(786006)(56012099006)(11063799006)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6KBlsKlxNS9vYAcm3Cd8CzuDDmnGfzcThj/okeISRwcTb4KVjM+muS/4m8k4?=
 =?us-ascii?Q?nWcj9rTWcjWOPya2Knark6QdKYc/SEu2Nx7SZ8coKt69oMZ2ylPJxCinFQRo?=
 =?us-ascii?Q?TIbh8ULRuEyGRSD87WWEyIO/1qD/38ekmD/yYmhvDbORq6itKFU0RnS7vrt1?=
 =?us-ascii?Q?qAvYNd50kXFyMZIdinhaXmaZPPB1DmIhIm8dhoCjZHmvXh1W9nnGRlPriryk?=
 =?us-ascii?Q?otqDB66k0FleXwHOb5orEwsP8+xIvQ6NrK6JBM/IEJg1H6WaUiiHYqgGaEGA?=
 =?us-ascii?Q?VODc+C03yYj7Nsn0znou1KYNiDaF3PQik0DF/zsgXZYMarzpV+goWNS2s6Rh?=
 =?us-ascii?Q?HsAKmhThcVc+PCrEmLIeC5wvKTmf0wKc1zsQ7KlU/MCKdZX9liwxaYHcXKzG?=
 =?us-ascii?Q?gi4QIZTcWkocu9OVjK9ZcMknqBrCSCH9stdXyWuZ9ov4uzJwZrHZC8veWORM?=
 =?us-ascii?Q?jmIB4c6Q+RgkRkK8FZebeEj8wJG9r951oBFxAPNSiH4iwQweVRf1dP0AE92x?=
 =?us-ascii?Q?cr7VuwNxYmc5AIc/MxoaxvFfHEUdQ+ZyEZn2idItQSu52omk8sd/FnwRzLMl?=
 =?us-ascii?Q?fSLFVVDPHEYiiCdO9kKRt5MUJkrmFFudo3/wq8HRizMmEcRI8yPilK3eg/GE?=
 =?us-ascii?Q?RrxILhBRCYG+VQf6vmcOwpEJaMG+XczVGYXQXOkjMa+/9KJ0I/wdthkicEYM?=
 =?us-ascii?Q?JQ74tRHmmRxMvZw3l9bjPrfyMdxRAViH5kC1WFQybNvyKBaX2+itPMzAhuTt?=
 =?us-ascii?Q?8GjS0ACi24bc9ql6jbHK/xuqccbMplN/RyJIgSerKRTv8OW/69swAkcNULDp?=
 =?us-ascii?Q?w47d8CM7SNbIk7234OLm9pEMyh2AH01BFnTBbRClS5fx63CDYKffcbrKIoTc?=
 =?us-ascii?Q?WJqNnOfFyJvexERcF0RjRJtmOOcTE8XNHzhKJqtb/6F4ZuZLdBZn5GYWOcBE?=
 =?us-ascii?Q?Gf6GVIb5vfzlxy++fUAEFoANo1Cc08gwQ2amGfPqilTFIQlKSPsOMhIA420h?=
 =?us-ascii?Q?DMke6E2Z5MTzkHyY3ExqbrTgUp/ZIqRHR8fPKSS+iFdpe9oVIR7gHoAHwbPb?=
 =?us-ascii?Q?U/1+6TtnZX7XoTjbH/BT7HhV9v5BEbBxFDQpA4rfUAQt2aHyp+amF9/O1b25?=
 =?us-ascii?Q?SXUGygdzWYwN+CMIjZFiqkHPB3EEzzyZYT7OcOt+w1gcn0lj5jvlRgM7eurr?=
 =?us-ascii?Q?rgKgW63i7UCDEhDjtEn/ps8wPZn4QBV7uz92pmROW3m/+jQj2KBmxGEHg5RW?=
 =?us-ascii?Q?CEktSCijdgMBQHLrjk6WPq3qNQ3xGBvHIb6oW32fPlXfU9cUHYboKDx2q6mR?=
 =?us-ascii?Q?CgWwP5PZ4JPpEPlQEJL//PdCpJ3cTuZWUjqTW4cWDkJTc7Mi2gljiKRXoACl?=
 =?us-ascii?Q?2WXeIPm2BCe2RjwmTDaLJbgiWt3kT3MhQ2qsnYeqdko1Y/H0U71lplV5eS1+?=
 =?us-ascii?Q?BHy0Oalh2mgXejcvsfAhQPDhRm6xmss/5qc+D8X+l97+mCdVoj3i+S0f9Jsr?=
 =?us-ascii?Q?gJn9/Sk5JyYOQXBQnOPfVkm8/ybquH7tPED2R1cRigW/gaZkLgwZud1Ik87u?=
 =?us-ascii?Q?lVRwTzTjZMQ/296UAchYOJ7duvyEAAr8xR/5VwuhKtSzgcTXh/FfdED93vBK?=
 =?us-ascii?Q?LVVkOah7F/YHG1JG8e1KXA3ZEzO6jmYE4UTSx4Q4n9Ht4rt5Sd88VQ4rQnan?=
 =?us-ascii?Q?eQGAUC2ldKrPVvM8ZQri7h+E6tDtUa8ncW5T3sT+ogXVOHhfZsaTuTqHoZtV?=
 =?us-ascii?Q?aW7SGCCOiA=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	mqrVeu2FS3ygDaTX6k+9BVsLkDMl8lpk8mv7yPhxKHnJuZJfY9cpjohs7Ciy8OfeuCwfwqjppXH3W3WsJdJSVmo1zcLLjTmSj2s30gPHY4/TUlBIVZwkLoHcfqG4wwaGcRv4KI7riUkAyRwTbj51slzlmiUgYa3MK+y3xkPcP5RXVNy1L4DHZt8w/JrIluFJEbqK+MuAahfETUQD2gWWAAhLU0/PsrtwGm4lDVyeZQ72zinEB+VN8F/mSzjCRDB3Gzq6WecCXCofGzbILdT7EJqL2Pqv4BaTfTU4hhVJaRQW+NtgecnM0lFh3hTbF06ZIRXarq+6dfoLrzPIc2zpnw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	rsUwBHBIxQ/A22GksDS8E2GQi9rYcG7X4bvMlMFGjsdW4Q81mnvjoE+IlzikwC2trMxrHtIqyaJZDqC5UQ8Ye8vck+Nwv9P6erpqbsEyN5KWD98Y3dSlMikADk5W62bXogcFUS/pw83fvX9q7whe3TNDB210/+X0SGPAVIGuO5TaU1M6ln1PAZqoez/NnqtLgZtv4N9uxDxiohcZ2BUcBH7MUHasg0pQcVldKDvFADTk4w/XOMgJGV77XLyZ1wxoouW25CH5TWbNQ64VmhSVvOl5rF4JRD+lbrNUOKQtxP7SbLmgZs8Mh8gVRpEe8Gs+TaC+uhrEoAMFFiisGgaVSfvhlRMDrInawYDEOV9ocKCU0vcZSEQeiArX+OwzTy2oCGgY0L2HKknesjVebLu26l8TsErwnXYPJSpeV108qayW/MkTeNfzqNNO6FlLXwzC1OwDtOvqC9p7Nsdh9xLqKmEK2x15dEluxN8/6Cmaxs0s6yJEya0mnKKewjw6XUfk4kmG/QUFnmoZbRODRfqUfb6M0Qb158oxlwt0x7DXtGXq6zPdRjFEue2Vd1Sqsy7Iv9OJk8RlTC+6h4ywZRAHiIhaz24Vv3XoHSCj8ViOcw0Jhs4cSGgUVluBImDNRaP9
X-OriginatorOrg: uwaterloo.ca
X-MS-Exchange-CrossTenant-Network-Message-Id: a3ea6b09-8aca-429c-db15-08df5bc86be7
X-MS-Exchange-CrossTenant-AuthSource: YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:00:47.2752
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 723a5a87-f39a-4a22-9247-3fc240c01396
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 541O9E2H8d9ZjWpJDca6pJlApm6FfnJ+rfM3T2o6pnjR7nHZOj2g0DHIcj6Rgb/ZQ9/+eRQUwZnHoMzlNjxXtg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT2PR01MB526277

From: Alireza Salamat <alireza.salamat@uwaterloo.ca>

When a CQ wait returns with completions, refresh the IRQ-suspension timer
for the ring's tracked NAPI instances.

Resume NAPI processing before sleeping and when tracked entries are
deleted or freed. On unregister, resume before clearing prefer_busy_poll.
Leave SQPOLL rings unchanged. For those rings, the SQ thread does the
NAPI busy polling, not the task waiting on the CQ.

Resume NAPI before checking for signals. Resuming can run NET_RX_SOFTIRQ
and queue task work without waking the submitter. If NAPI was resumed,
retry the wait loop so that queued task work is processed before sleeping
or returning due to a signal. Track whether NAPI has been resumed to avoid
resuming it repeatedly during the same wait.

Resume IRQs in io_napi_free() before taking ctx->napi_lock. This also
covers re-registration: the old NAPI IDs and busy-poll preference
are still available even though tracking is already marked inactive.

Co-developed-by: Martin Karsten <mkarsten@uwaterloo.ca>
Signed-off-by: Martin Karsten <mkarsten@uwaterloo.ca>
Signed-off-by: Alireza Salamat <alireza.salamat@uwaterloo.ca>
---
 io_uring/io_uring.h |  1 +
 io_uring/napi.c     | 53 ++++++++++++++++++++++++++++++++++++++++++---
 io_uring/napi.h     | 43 ++++++++++++++++++++++++++++++++++++
 io_uring/wait.c     | 30 ++++++++++++++++++++-----
 4 files changed, 119 insertions(+), 8 deletions(-)

diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index d5a9534a4bb0..fabe1566f0ca 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -142,6 +142,7 @@ struct io_wait_queue {
 	ktime_t napi_busy_poll_dt;
 	ktime_t napi_busy_poll_end;
 	bool napi_prefer_busy_poll;
+	bool napi_resumed;
 #endif
 };
 
diff --git a/io_uring/napi.c b/io_uring/napi.c
index 40dbb8f62dd6..d2abd24a3338 100644
--- a/io_uring/napi.c
+++ b/io_uring/napi.c
@@ -19,6 +19,39 @@ struct io_napi_entry {
 	struct rcu_head		rcu;
 };
 
+void __io_napi_suspend_irqs(struct io_ring_ctx *ctx)
+{
+	u8 mode = READ_ONCE(ctx->napi_track_mode);
+	struct io_napi_entry *entry;
+
+	if (ctx->flags & IORING_SETUP_SQPOLL)
+		return;
+	if (mode == IO_URING_NAPI_TRACKING_INACTIVE ||
+	    !READ_ONCE(ctx->napi_prefer_busy_poll))
+		return;
+
+	scoped_guard(rcu) {
+		list_for_each_entry_rcu(entry, &ctx->napi_list, list)
+			napi_suspend_irqs(entry->napi_id);
+	}
+}
+
+bool __io_napi_resume_irqs(struct io_ring_ctx *ctx)
+{
+	struct io_napi_entry *entry;
+
+	if (ctx->flags & IORING_SETUP_SQPOLL)
+		return false;
+	if (!READ_ONCE(ctx->napi_prefer_busy_poll))
+		return false;
+
+	scoped_guard(rcu) {
+		list_for_each_entry_rcu(entry, &ctx->napi_list, list)
+			napi_resume_irqs(entry->napi_id);
+	}
+	return true;
+}
+
 static struct io_napi_entry *io_napi_hash_find(struct hlist_head *hash_list,
 					       unsigned int napi_id)
 {
@@ -107,11 +140,18 @@ static void __io_napi_remove_stale(struct io_ring_ctx *ctx)
 {
 	struct io_napi_entry *e, *next;
 
-	guard(spinlock)(&ctx->napi_lock);
+	/*
+	 * Keep BHs disabled so napi_resume_irqs() cannot run softirqs
+	 * until napi_lock is released.
+	 */
+	guard(spinlock_bh)(&ctx->napi_lock);
 	list_for_each_entry_safe(e, next, &ctx->napi_list, list) {
 		if (time_after(jiffies, READ_ONCE(e->timeout))) {
 			list_del_rcu(&e->list);
 			hash_del_rcu(&e->node);
+			if (!(ctx->flags & IORING_SETUP_SQPOLL) &&
+			    READ_ONCE(ctx->napi_prefer_busy_poll))
+				napi_resume_irqs(e->napi_id);
 			kfree_rcu(e, rcu);
 		}
 	}
@@ -254,6 +294,8 @@ void io_napi_free(struct io_ring_ctx *ctx)
 {
 	struct io_napi_entry *e, *next;
 
+	io_napi_resume_irqs(ctx);
+
 	guard(spinlock)(&ctx->napi_lock);
 	list_for_each_entry_safe(e, next, &ctx->napi_list, list) {
 		hash_del_rcu(&e->node);
@@ -299,6 +341,7 @@ int io_register_napi(struct io_ring_ctx *ctx, void __user *arg)
 		.busy_poll_budget = ctx->napi_busy_poll_budget,
 	};
 	struct io_uring_napi napi;
+	int ret;
 
 	if (ctx->flags & IORING_SETUP_IOPOLL)
 		return -EINVAL;
@@ -328,7 +371,11 @@ int io_register_napi(struct io_ring_ctx *ctx, void __user *arg)
 	case IO_URING_NAPI_STATIC_DEL_ID:
 		if (curr.op_param != IO_URING_NAPI_TRACKING_STATIC)
 			return -EINVAL;
-		return __io_napi_del_id(ctx, napi.op_param);
+		ret = __io_napi_del_id(ctx, napi.op_param);
+		if (!ret && !(ctx->flags & IORING_SETUP_SQPOLL) &&
+		    READ_ONCE(ctx->napi_prefer_busy_poll))
+			napi_resume_irqs(napi.op_param);
+		return ret;
 	default:
 		return -EINVAL;
 	}
@@ -354,10 +401,10 @@ int io_unregister_napi(struct io_ring_ctx *ctx, void __user *arg)
 		return -EFAULT;
 
 	WRITE_ONCE(ctx->napi_track_mode, IO_URING_NAPI_TRACKING_INACTIVE);
+	io_napi_free(ctx);
 	WRITE_ONCE(ctx->napi_busy_poll_dt, 0);
 	WRITE_ONCE(ctx->napi_prefer_busy_poll, false);
 	WRITE_ONCE(ctx->napi_busy_poll_budget, 0);
-	io_napi_free(ctx);
 	return 0;
 }
 
diff --git a/io_uring/napi.h b/io_uring/napi.h
index e0aecccc5065..a562ab6ccb51 100644
--- a/io_uring/napi.h
+++ b/io_uring/napi.h
@@ -18,6 +18,9 @@ int io_unregister_napi(struct io_ring_ctx *ctx, void __user *arg);
 int __io_napi_add_id(struct io_ring_ctx *ctx, unsigned int napi_id,
 		     unsigned int mode);
 
+void __io_napi_suspend_irqs(struct io_ring_ctx *ctx);
+bool __io_napi_resume_irqs(struct io_ring_ctx *ctx);
+
 void __io_napi_busy_loop(struct io_ring_ctx *ctx, struct io_wait_queue *iowq);
 int io_napi_sqpoll_busy_poll(struct io_ring_ctx *ctx);
 
@@ -29,11 +32,35 @@ static inline bool io_napi(struct io_ring_ctx *ctx)
 static inline void io_napi_busy_loop(struct io_ring_ctx *ctx,
 				     struct io_wait_queue *iowq)
 {
+	iowq->napi_resumed = false;
 	if (!io_napi(ctx))
 		return;
 	__io_napi_busy_loop(ctx, iowq);
 }
 
+static inline void io_napi_suspend_irqs(struct io_ring_ctx *ctx)
+{
+	if (!io_napi(ctx))
+		return;
+	__io_napi_suspend_irqs(ctx);
+}
+
+static inline bool io_napi_resume_irqs(struct io_ring_ctx *ctx)
+{
+	if (!io_napi(ctx))
+		return false;
+	return __io_napi_resume_irqs(ctx);
+}
+
+static inline bool io_napi_resume_irqs_wait(struct io_ring_ctx *ctx,
+					     struct io_wait_queue *iowq)
+{
+	if (!io_napi(ctx) || iowq->napi_resumed)
+		return false;
+	iowq->napi_resumed = __io_napi_resume_irqs(ctx);
+	return iowq->napi_resumed;
+}
+
 /*
  * io_napi_add() - Add napi id to the busy poll list
  * @req: pointer to io_kiocb request
@@ -62,6 +89,22 @@ static inline void io_napi_init(struct io_ring_ctx *ctx)
 static inline void io_napi_free(struct io_ring_ctx *ctx)
 {
 }
+
+static inline void io_napi_suspend_irqs(struct io_ring_ctx *ctx)
+{
+}
+
+static inline bool io_napi_resume_irqs(struct io_ring_ctx *ctx)
+{
+	return false;
+}
+
+static inline bool io_napi_resume_irqs_wait(struct io_ring_ctx *ctx,
+					     struct io_wait_queue *iowq)
+{
+	return false;
+}
+
 static inline int io_register_napi(struct io_ring_ctx *ctx, void __user *arg)
 {
 	return -EOPNOTSUPP;
diff --git a/io_uring/wait.c b/io_uring/wait.c
index b4ed1ddfeca1..841af92f6abf 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -200,11 +200,18 @@ static inline int io_cqring_wait_schedule(struct io_ring_ctx *ctx,
 		return 1;
 	if (unlikely(task_work_pending(current)))
 		return 1;
-	if (unlikely(task_sigpending(current)))
-		return -EINTR;
 	if (unlikely(io_should_wake(iowq)))
 		return 0;
 
+	/*
+	 * Only resume NAPI when we're really going to sleep. That can run
+	 * softirqs and queue task_work without a wakeup, so go around again.
+	 */
+	if (io_napi_resume_irqs_wait(ctx, iowq))
+		return 1;
+	if (unlikely(task_sigpending(current)))
+		return -EINTR;
+
 	return __io_cqring_wait_schedule(ctx, iowq, ext_arg, start_time);
 }
 
@@ -215,14 +222,19 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
 	struct ext_arg ext_arg = { .argsz = argsz };
 	struct io_rings *rings = ctx->rings;
 	struct io_wait_queue iowq;
+	unsigned int events;
 	ktime_t start_time;
 	int ret, nr_wait;
 
 	ret = io_get_ext_arg(ctx, flags, argp, &ext_arg);
 	if (unlikely(ret))
 		return ret;
-	if (READ_ONCE(rings->cq.tail) - READ_ONCE(rings->cq.head) >= min_events)
+	events = READ_ONCE(rings->cq.tail) - READ_ONCE(rings->cq.head);
+	if (events >= min_events) {
+		if (events)
+			io_napi_suspend_irqs(ctx);
 		return 0;
+	}
 
 	init_waitqueue_func_entry(&iowq.wq, io_wake_function);
 	iowq.wq.private = current;
@@ -334,7 +346,10 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
 		finish_wait(&ctx->cq_wait, &iowq.wq);
 	restore_saved_sigmask_unless(ret == -EINTR);
 
-	return READ_ONCE(rings->cq.head) == READ_ONCE(rings->cq.tail) ? ret : 0;
+	if (READ_ONCE(rings->cq.head) == READ_ONCE(rings->cq.tail))
+		return ret;
+	io_napi_suspend_irqs(ctx);
+	return 0;
 }
 
 /*
@@ -349,6 +364,7 @@ int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events, u32 flags,
 		   const void __user *argp, size_t argsz, bool tw_ran)
 {
 	struct io_rings *rings;
+	unsigned int events;
 
 	min_events = min(min_events, ctx->cq_entries);
 
@@ -368,8 +384,12 @@ int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events, u32 flags,
 
 	/* Common for submit-and-wait: don't set up wait state if we're done */
 	rings = ctx->rings;
-	if (READ_ONCE(rings->cq.tail) - READ_ONCE(rings->cq.head) >= min_events)
+	events = READ_ONCE(rings->cq.tail) - READ_ONCE(rings->cq.head);
+	if (events >= min_events) {
+		if (events)
+			io_napi_suspend_irqs(ctx);
 		return 0;
+	}
 
 	return __io_cqring_wait(ctx, min_events, flags, argp, argsz);
 }
-- 
2.56.1

