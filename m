Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.131.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518297;
	b=jGciDuOAO1urE/h88/nWEk00b7dtxWieEGNkcKgJEdEJTzS5KvgThFQfmWtF/5t4Ij9U
	 nk+VcRs5U0/sYbyrZErVxWNxIuMikZv0Duud77X3mTBypFdQBSxblQMCL5QBOU+Rhu5G6
	 kmJqOY8Ko+ZG709pAu6rGSnLpqXvbmmzrhLIghkNuIDBR0jVZCrv//neNMRvXmXNtXQcd
	 ypfhZFtoPByAr/pt5e0u8K2KX+eYIlNnIDxilHMZ+r9EVeHToE3onNytGUroNF5xMQjsv
	 fHUWkvmNQgi7AfjtTB9y5INatmdEz/aqsnsHl4G+420l0+ohjudhgWe+R/EkfNJ2o/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518297;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Talos-CUID:X-Talos-MUID:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=skiD9bjzRzdozB3CaplVsdplleBD0oDbv/Au/sjirjM=;
	b=hHOoRY2ecO0HgyPXaVA0fb0Jg6G3Mgpxj4efaTohtMHlQrO1QWgkd5WZssDOqyelFG80
	 rdpczUDdyDAi3/0Yydp/k4ODwr7Tfd70SqoiocBqai5T1EfAomn+28lfjNN2R5s4XrUtQ
	 bklqhfXzFq76T2HgJGNqXX2CHFU+UT2JnlCv9/vmIRJJKcGMDE4aL23rnyDvCKl8l/72A
	 vQ/fcPVczknhQXpyR+Dbv3knLzSGz3gbrzxjXTqxje4sU2mR7qcITxIiYYzZARj2YBMxq
	 pByw9oxQuJYogyvZhuGr6EVPkr5KbWYhdOPFtPMtH/g4/RY0p8Ot9rJrjsMRfg8YqhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uwaterloo.ca;
	spf=pass smtp.mailfrom=uwaterloo.ca;
	dkim=pass header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b="UW1g7a/E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.131.47
Received: from esa.hc503-62.ca.iphmx.com (esa.hc503-62.ca.iphmx.com [216.71.131.47])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1BA6606A686;
	Thu, 17 Dec 2026 14:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BA6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=UW1g7a/E
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=uwaterloo.ca; i=@uwaterloo.ca; q=dns/txt; s=ces2;
  t=1797518296; x=1829054296;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=8vB4muUZZgWgE7lbFQbOLSg2y0qgcM37+mHGdHgGijQ=;
  b=UW1g7a/ESTMXkdaSOurM1Ull6TQ7D1g1RDdBYoeU4WS5JrV0/t+SbutU
   hQY0p+kBIjfpUGkldsy19PFAduLWuCh4j2d3DU1jWojP23jToWRsM4+hr
   FAGqqy5FyJtYBEXDhiqXRuNNLLVfsJi/eGKnKZhNjDLKaGmrIZ8vozIcd
   Y=;
X-CSE-ConnectionGUID: hM1IzeTbSg6radmXUgp2IQ==
X-CSE-MsgGUID: eb/IcqXjSiK6WKvV7hOTkw==
X-Talos-CUID: 9a23:2vB2DWEhRWjModfBqmJn0Rc1CM0ZeEbSkm3ZL0qINGlxEpysHAo=
X-Talos-MUID: 9a23:T94Tigipjzn5z4UENXv2icMpOc0vwq+3OEI2kLZYhOqaC3NwHAuek2Hi
Received: from mail-canadacentralazon11022103.outbound.protection.outlook.com (HELO YT6PR01CU002.outbound.protection.outlook.com) ([40.107.193.103])
  by ob1.hc503-62.ca.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 09:38:15 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nwch2yZMKKhSGsD2rKjaktvl0fe6cls1dRXPWf68Dkl35ZKdLiXIv3wcW9pXlmXjcR/VohXXIBj7gjbdA9wq96sJqb7S7Soh7Abxvd7LXHYo+lsMI6J+k3cSClPUigPPQfl6rH90SaGsjw3nXqTj/q7KpFSyc79E9wVT/TtOHoOLDKuIVBHp36LtQivgwzktVEkZWVYe3aUegTTKHBrtzwffHvvJlf6Hwx8J3xSXvMZWMmQqatLNp1wPWxPDOFyHOwqCkJN2rXNJbm5jAbCB26dtMaWk1X8YE3ZmBBVRHxXay9THLV+XaTivtKsovEQmBhEcft92YbzXrI0LElhCkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=skiD9bjzRzdozB3CaplVsdplleBD0oDbv/Au/sjirjM=;
 b=QqzWCbtFY/AejfPlcIIUUF890WGHRNRnUtJf2R5vQadnyS18NLcavIdMJ7cT76PxnS0F87nhQAi8OpodWNgpRWCr3nNlOTyYb3Nmbs+lQOyqtG1LCiHuZnPY6VsZ1Xf0XrMsA1b/Xdv90DA4uXvhtlek6uDlSrFOVPjqH6Hfm32e2XBMh8+nqf7hMfF5+PJJZY08WkgmzVrbPn2hSL2LMF6N6FhNo/oQ7dkSzbhza/Lh7biAZjQYssbJYmMLIC+xCKumg3OCcd/cy4rvihJB7/mV68tBzLKZXNKoszPry3iSd4z1hSuxPsezj7RIi8fhnfY2IuhQpvhjcOdZqwMDdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uwaterloo.ca; dmarc=pass action=none header.from=uwaterloo.ca;
 dkim=pass header.d=uwaterloo.ca; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uwaterloo.ca;
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:17c::24) by YT1PR01MB9114.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:cd::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 14:38:12 +0000
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688]) by YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 14:38:12 +0000
From: Martin Karsten <mkarsten@uwaterloo.ca>
To: Jens Axboe <axboe@kernel.dk>
Cc: Alireza Salamat <alireza.salamat@uwaterloo.ca>,
	Joe Damato <joe@dama.to>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Karsten <mkarsten@uwaterloo.ca>
Subject: [PATCH 0/2 v2] io_uring/napi: enable irq-suspend for io_uring
Date: Thu, 17 Dec 2026 09:37:53 -0500
Message-ID: <20261217143759.21475-1-mkarsten@uwaterloo.ca>
X-Mailer: git-send-email 2.56.1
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
X-MS-Office365-Filtering-Correlation-Id: 60eb454a-3a61-4f2a-b000-08df5c4b6091
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|786006|366016|23010399003|376014|18002099003|261102123227099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	E/VLr83Rjnglk6+3GG7877T7n2jwo2rwO2bjn7aiBQBS7H3dz2NGErVnf2QZZOgnCySUALyS6mfUQO0gsfW7+ooa21+g1zckGqSAfNlImG/7ZB9C8NdyvWo9cYWfGM0NORjmKiiDAN1rWwzx4+Mw6ZrjvMrVO51LDCg8Jk0az1kkyj7dX9fFbxN9KPTGpoSrYPwHrbYlhjnQ/ltw5Rmv1kIZHuOhA4GS2W/w2opyksBDA+yfdnNqELmTAhdlb7foenYq1lG1LpiHNlRKp5QZmSNrHECeqq9OncP41PUZWiXjEG3x9U7V3oGmYvB1sPrqIEMQAqCBcgBaV1AXGEh4j7nUlAiAYNLlfVnGrlCeAKIB/C5mrGyFdXlNoUjlw90HEntdkKeNUmB2s+Kx//SELFGwb9Bdu+JM8mfDolTr0/XaOVp175Q1lu7bl9MPg4W+EAw6TS1CkuwGTzgR/JuWcSCvL9v35jUge1fHsZJBVM7v1rM7qrhlirQg5S1Tt6PuFW31EJ9HoNSme/sLYDD74uuCZQ0Zq3hBvFCFiZ9GMv1RZGPJKrmuesLwA2rDw4Zu/cFGWF0a72Z3nf9fez+SJISi0B+A2gSifzeba+TaTsSim0LT7v2NqQ3MbFLUGAxK
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(786006)(366016)(23010399003)(376014)(18002099003)(261102123227099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fVLgHot867oLId65O0OIShS6H/ufWQMKn6V0T3qqUPPoL/jrGr0s/1dgty//?=
 =?us-ascii?Q?sAGfcW3ee+JjQYtGcplXqMm0OhTtJSSiUCAaDueFYhZaOSmAaEvbnYXevT9L?=
 =?us-ascii?Q?oUe2Dk4vTw4Re8H0bBBNEJfWTz86Q9NxD74WYqh1h7Fwy/ybq0dL5uccy2fY?=
 =?us-ascii?Q?+wRTnbACH6WdO4fXRiGAaiGFHqlcQo+v5FqkbCfDOBClUTZG7F7OGIamW8Tv?=
 =?us-ascii?Q?KEPFcL9oGEwx6DwncRAnIlwt9/CC+ut3buCwLsxw+6BDkBTFGRfNDWkHBixK?=
 =?us-ascii?Q?j0WoWRcqwi+g/LmCKVVk92FdkswP+1IqyAXZWh0XCwTtS8RZu829AzFDmt/8?=
 =?us-ascii?Q?gCmtHWFKZRORxTLbp3LOmY7u+w4KFB3MbBb0ujxnIS0PDBmOu5lcxFbEWvmv?=
 =?us-ascii?Q?GwlPGybeuRWzaoWA8h+Ccx55yHOrFt5gzN4c+leaGGvkrTQt/8CBmpGUBaMk?=
 =?us-ascii?Q?pjoua3AC+kN05rv5Vn0btF+zpcicj3XxSr9v2FfmQoN0JVysdsD3gUBdfdRv?=
 =?us-ascii?Q?uvuz+EYmo3N3ROXKHJNiDEa0vm55AnlMtC60R0cIcKRopac7wljR+C4cjBP9?=
 =?us-ascii?Q?WH5MPrjPFE2vhqxlibc/uLe6/48CCcYgsxyPSczYrQ/rrZ9BmiaItcIhes5C?=
 =?us-ascii?Q?mkLbFLInWprgRFQH7ClQe5c9g/mde2AmskNWoXmccJx9P4ox03W6fsoNB1HF?=
 =?us-ascii?Q?srFffaZUa7vJV6FhuLevleU3HWo5hPoQeN27gaTk12o0nhg8XQiRAMvlBzMm?=
 =?us-ascii?Q?yZT8kn0nRUDXVshtMEeM2JF4U+wh1jA0Z3jkXmGJiLagVo5/67mKvGE/kHCd?=
 =?us-ascii?Q?m7AnnLnZTdqWOGAlM+7yr1AhqojKZwm5KxOMIu6DCTOT6GRKyUHB1revcJ9D?=
 =?us-ascii?Q?sIMlcwpqWf6EFwksEbcRz2nYk1l3NICRrI4oc+oJWTm/vWcAOwjUNptXjnlw?=
 =?us-ascii?Q?TkEUj+NyWXq5ADgp71EylGYENwouV83aYarvqonjUXPqWFLI1KsRfZfrOlIE?=
 =?us-ascii?Q?Ps8nk9dpgJORih/aVw8lg8W6/h8m7fXZOLE6HFiecJ1QoAKp9yARolR0Fc/p?=
 =?us-ascii?Q?JaiVHi7Y+dkyGUmbdbGO5R/wukbgqXLf9FemfAxvXMSJgS06luW8f8vFZlRb?=
 =?us-ascii?Q?/0XZoSxV65fDkXuZh4ngwMDo+t4V7A0LwJ1urRK5DgL4jjDUWcc77lhqo8zE?=
 =?us-ascii?Q?c8304xgSHmPZxCsYKwDDsIvJB6ISmpNf6EzuUtf6IE6PWwrSQETz8BhdkhqC?=
 =?us-ascii?Q?RrDRArZbzFOpLzN4/FgRwQb21kBqvKk3oRNRtZmObQsnceJ4OG6mMl8PHFzF?=
 =?us-ascii?Q?EhvsknD4HjCx4seee0AcMzHKhVbYhgNfHxz2rGymnCwBXMIMcNORu2R+rMzn?=
 =?us-ascii?Q?HA/VudDWceGVZSWXwUeBc6h357EKuTXCZesc76fZZ5TvMZk/0diOywDc5qSb?=
 =?us-ascii?Q?D/6qdA3Um2XaobgNDu5ttgB6mm8hnq+PlDjcd9L7VCgSoTFhbt/nsah0FSVp?=
 =?us-ascii?Q?tKjzYPXU5xQGlfpmkGHg/Mr08AmVvcXsL5JXU4BkOCj35FNkaZB4LspUDW4+?=
 =?us-ascii?Q?mF0BpK7D9fG83azTBKYg2PQAy4jkz17r5Wiwh4QaMOX1ZU6ZNMQl77779oXC?=
 =?us-ascii?Q?Qq5F96yQyQxrSjN4bYLzfGwpMF+TnXaZRcLhdX56jEC0jwgfyRIov8KIbJqE?=
 =?us-ascii?Q?EwMHt6omGLUCTnvhpyYN/wy3vVZs60zhi1v4PQhURx8UNs76I7bRhmKRojKg?=
 =?us-ascii?Q?p/sqh4AuUg=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	GkMl/d4SjPoxGJ39dSVpZ2O2RUO4B7komVlUEmfUutFfX+uvDgeWu9bmmSmrUeyCtUjaYug0z7LVNJYcEJVuIORZhrQUQYQ+LfU7/KBlkP8vhJmPNOV8puGHmr2NbL6ZKoOSFe/grd7kfQKtFAKFh97oAMO+Lm8CJg9R3etwjMR5PBhPGt0aXJ79sj5PNfiIZyA+HlMrb874hJ+t/CCDlmoXNZ8oCdJ84HsMoTpACAvf/y/Bxv0E2iGSl7vSFvU36N+jrftqTt3E/W2hbS4khoQVYvHUXS0SOC/luMJDqbjYSAXFyWBH1OrsGqOtl6v/ftExEXiFvN6gfInqFbjojg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	WlsSHy6pCPBdQG9wq3trMPAgef9kJLyKhbVenIoS7YMEWy0Hz5Pen2KfRkZN9pJ6QC2rDQWx2SLbG6UuLgE9WGmokXqzz2IT4AiknBC3jUdsjxwZZxNZcUN9jxHB+ux5FkxaZlAFak5LHxNHLr3noNHY5CGl7BOfpHSGzR00KPDhD6jvbx5xDfMrmZh35C6OjRA7Ydi20jXoNA5hvujklQbxWtADTkVqsKWvHYCnJ51Qgioeg8Rs3r4MJSWDc7/TKap2mh4nzbJngLsjXEecY3u3e0Bx9mWv+PXgha4mdzCw2HHwo4RdnAqmY6vqhuOiHeQRDWt2dsJHa+60crkqryuQ6neus9/kt4hHDTYh4iikbgVxxg8dhd3TUDGMEpLRWwmkjki7e1inKp5/0pRgxPg+DRSZlXzBdPfwrWnBr1p10auTQXZlaRSb9b8OylLBmsD/uBtpvpPl9dmlXjLbVvrz33G8iX73dUtRhURhKjwOBrymf+d/bVL5RpOEHS7UqrUmVPNWH9jbXYoF0X50tsmwVmMBrOXJNlXF1XS/4rI5FnfCt0I6WFCIxLzFNSJzMIPHDvayTYBNj7BXnPiSoUa40Gj1IQklnpTf6BUY+19u2zEGoOfMMRf16fbR01kn
X-OriginatorOrg: uwaterloo.ca
X-MS-Exchange-CrossTenant-Network-Message-Id: 60eb454a-3a61-4f2a-b000-08df5c4b6091
X-MS-Exchange-CrossTenant-AuthSource: YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:38:12.6311
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 723a5a87-f39a-4a22-9247-3fc240c01396
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0ZK+Y1WISXSUzli6wSxwkggh4fLIQDdu/M/gWGT0jiHXD+YQSREDzuaU3qm9KcoiEJTV+iK8ztB7rZ3eWwX8QQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT1PR01MB9114

This series adds support for irq-suspend from commit 80b6f094756f9a
("Merge branch 'suspend-irqs-during-application-busy-periods'") to
io_uring.

The first patch adds a per-ring NAPI busy-poll budget, matching the
control already available to epoll applications. Applications can
set busy_poll_budget with IORING_REGISTER_NAPI to tune how many packets
a poll can process. The field uses two reserved bytes without changing
the size of struct io_uring_napi. Zero keeps the default of 8; values
above 64 require CAP_NET_ADMIN.

The second patch adds IRQ suspension support: it refreshes the suspension
timer for tracked NAPI instances when a CQ wait returns completions and
resumes NAPI before sleeping or removing tracked entries. IRQ suspension
works with the default budget.

To enable IRQ suspension, register NAPI with IORING_REGISTER_NAPI and
set prefer_busy_poll on a non-SQPOLL ring with active NAPI tracking.
Set a nonzero irq-suspend-timeout in nanoseconds for each relevant NAPI
ID using the netdev netlink family's napi-set operation. For example,
from the kernel source tree, set a 20 ms timeout for NAPI ID 345:

  sudo tools/net/ynl/pyynl/cli.py \
    --spec Documentation/netlink/specs/netdev.yaml --do napi-set \
    --json='{"id": 345, "irq-suspend-timeout": 20000000}'

Use a completion queue wait that can block when there is no work. Set
irq-suspend-timeout long enough to cover one userspace processing cycle.
Use a shorter gro-flush-timeout together with defer-hard-irqs for normal
IRQ deferral, as described in Documentation/networking/napi.rst.

Experiments results are shown below and the scripts used for producing
these results can be found on github [1]. At low loads, irq-suspend
(suspendD20) has similar cpu utilization to basic interrupt processing
(baseD), but similar latency to full application-based busy-poll looping.
At high load, irq-suspend delivers similar throughput to application-based
busy-poll looping.

    testcase  load     qps  avglat  95%lat  99%lat     cpu
       baseD  200K  200019     125     224     388      59
    fullbusy  200K  200006      63      89     124     100
  suspendD20  200K  199978      83     110     147      61

       baseD  400K  400037     217     494    1116      82
    fullbusy  400K  400025      86     139     188     100
  suspendD20  400K  399979     102     155     208      89

       baseD  600K  581419    3399    5195    5463      99
    fullbusy  600K  599997     279     580    2193     100
  suspendD20  600K  599908     308     676    2221     100

       baseD   MAX  590529    4527    5205    5480     100
    fullbusy   MAX  647359    4150    4678    4812     100
  suspendD20   MAX  644850    4156    4762    4830     100

For reference, the vanilla/epoll results look like this:

    testcase  load     qps  avglat  95%lat  99%lat     cpu
       baseD  200K  200047     133     241     435      63
    fullbusy  200K  199978      66      94     128     100
  suspendD20  200K  200039      86     114     161      63

       baseD   MAX  563291    4777    5462    8627     100
    fullbusy   MAX  609403    4406    4799    5054     100
  suspendD20   MAX  608335    4398    4808    5133     100

This shows that the io_uring variant of memcached delivers better
efficiency and higher performance across the board.

[1]: https://github.com/martinkarsten/irqsuspend
---
v2:
- Patch 2 updated following suggestions from LLM review.

v1: https://lore.kernel.org/io-uring/20261216230003.65545-2-mkarsten@uwaterloo.ca/

Alireza Salamat (2):
  io_uring/napi: configure per-ring busy-poll budgets
  io_uring/napi: add IRQ suspension support

 include/linux/io_uring_types.h |  1 +
 include/uapi/linux/io_uring.h  |  3 +-
 io_uring/io_uring.h            |  1 +
 io_uring/napi.c                | 78 ++++++++++++++++++++++++++++++----
 io_uring/napi.h                | 43 +++++++++++++++++++
 io_uring/wait.c                | 30 ++++++++++---
 6 files changed, 142 insertions(+), 14 deletions(-)


base-commit: e2497e33c45ad8ab8368a92b8160f68f8b18b730
-- 
2.56.1

