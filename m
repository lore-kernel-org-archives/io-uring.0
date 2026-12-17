Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.135.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518307;
	b=0+76jdf9xtevTUYszxVIfvvWEe6JDghrww2/qOfMT3opJe6d1jJaT7boSEAQvaD49jeX
	 Aqj/XS2eZkgzLk4mQi3ENcnLpvzZBHMfofw0BJR+O04L2o22wVKiP6cjcevnjsYcvjAgv
	 Z34BRV/s6sCU7FnlhosKmXyPL2GO3d9ZJzSWgqkqPu3xZ8kz1bpmPnvOuckBDe+eSHdXY
	 KZ4UPWnxIypmSglvfqF1ZOLEdYzRVQYkHTep1nAIaHNF927its+eRbwntGkDS+bEuzZbS
	 cS1GZX1NUjbUfKRfdycr7kogSTpaZtbMWsHSOR8dy6vuqwSDUXCGlwF5Gq2ujY32Tyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518307;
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
	bh=99VPjvBZ4LbkEkw/x1I9MLLPVruAQHxB+aEHVraQscw=;
	b=dnInUltPTeoibGS7Mk54QsAqE0Sn+kKavUYzUAEfY3qNuM4tfVirGgMVsjYgMBluG2p1
	 /jcMlz73Bc6TJ3XBhPr9zf9H89fd9LL1DiAXpobQ7KGH59jDbxNf7NtWn6AKnD/qoBGB8
	 vZtqDnvkjG3hTeTlbBQZmby05CZaRyBc+SSvCkeGvYCaisR00LzU47rBYuGWJh7XTbiih
	 B/AmfKihzIH/yr58QuAtQUMG7TEEVrd2zKcSNjrV9dCfPkz1Q4Aayd3097lXDcqe4pK1N
	 XMc8LDOBDJ1Lu6xtDWZCfiOPlBtrn1oItKGHPDEFQ1wa5L274TRFDoJiwlh5RzAT+rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uwaterloo.ca;
	spf=pass smtp.mailfrom=uwaterloo.ca;
	dkim=pass header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=uVg4gBhL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.135.51
Received: from esa.hc503-62.ca.iphmx.com (esa.hc503-62.ca.iphmx.com [216.71.135.51])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20CEE606A331;
	Thu, 17 Dec 2026 14:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CEE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=uVg4gBhL
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=uwaterloo.ca; i=@uwaterloo.ca; q=dns/txt; s=ces2;
  t=1797518308; x=1829054308;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=jxA8fqLpgDC/ImTmWLcbWo+z5A4OIsTpJLqRn/y3y0Q=;
  b=uVg4gBhLgMVEv6fP6s/vhg37OQWKjiQou3eU1DC6SS7m2O8EHI9Ne66k
   XkEMbPS1Gc9ncrUlW04Of4Ao9Cozx99q3sBlKqb2hQYpbk0q91e4Eiw6I
   Igycba5o5O8RIgi3nQnujQojrBh22UtX14qJwiNm5Ur98mu5ZSDf0k1xn
   E=;
X-CSE-ConnectionGUID: 4GA246CcQz+xtjKcugoFbg==
X-CSE-MsgGUID: 0MBJv6OBRa2XciCdCgyAvg==
X-Talos-CUID: =?us-ascii?q?9a23=3AGN67EmrUZA29jqMVS9UhGaXmUZwKWyeBklzbGl3?=
 =?us-ascii?q?7GXpra7aIRli+8qwxxg=3D=3D?=
X-Talos-MUID: 9a23:Y8iuHwUiM/U4VBLq/GfJrhN8auBC2a30OEsMupkttNitKyMlbg==
Received: from mail-canadacentralazon11021081.outbound.protection.outlook.com (HELO YT5PR01CU002.outbound.protection.outlook.com) ([40.107.192.81])
  by ob1.hc503-62.ca.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 09:38:26 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oaw7gMXIAW2SD2Uy8+0HzdNk1diYxc8w7mcfur5I33jYxg2QoytTwfe+ayHudQqpJ2Lgnu2S5Um9QNSrRgl8uSDqlvwsRNO+lvCc84vFGB3KMDV3gSCpbSY0VTpivyRUGAcHtf2uu7dnQEEGnSfyviZEPd495HOpDkgmGVmVMPAZtu9gEJEXlNbm4KTXR5hJz3AZVoZAok2cI48JEhc1qoz0m8uddoOJKdJ/LKqRQjweMBqpXAgKQCZcgQTvUktSIIohjCte+0vCbe1P1e0VVuM9dHfVS2hCp86+5HAR4CPtnvqDSmh835gH/vZ9Lf7Repb904XN1G2q7FquO95Mhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=99VPjvBZ4LbkEkw/x1I9MLLPVruAQHxB+aEHVraQscw=;
 b=iw9w7xTFBxGW3lRPsxV+W0QB3zIz5Xwxgr/EHIOSuWKHzcpdx28Suzry3UtSf7n+hVQwLRilEr9QZni6Fy8pfCGgNz54Upf0TX9mdSQ/jRBpA23nCQYUtTLxfo8RKZxii6Y8pEKXaEx6WcK+gbiRWuFIJb2JE69msF8I/Lnflzbldn4gJDTEBx1hFz2Vfq6TCeFG2MkSZvejRcoiFaVnDuZhmCB03NF1RXV/DFVQnCFyGtDm6xZfNVZZSV7qT/lDNvtOqaFJnrktdoqlcKI0rB2vqxegsa24AHkqEPpSNjdpo8pmeGqbDW2UKq07eQDdtTIbNmqQRXrd5WPdkUPoGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uwaterloo.ca; dmarc=pass action=none header.from=uwaterloo.ca;
 dkim=pass header.d=uwaterloo.ca; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uwaterloo.ca;
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:17c::24) by YT1PR01MB9114.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:cd::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 14:38:22 +0000
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688]) by YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 14:38:22 +0000
From: Martin Karsten <mkarsten@uwaterloo.ca>
To: Jens Axboe <axboe@kernel.dk>
Cc: Alireza Salamat <alireza.salamat@uwaterloo.ca>,
	Joe Damato <joe@dama.to>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Martin Karsten <mkarsten@uwaterloo.ca>
Subject: [PATCH 2/2 v2] io_uring/napi: add IRQ suspension support
Date: Thu, 17 Dec 2026 09:37:55 -0500
Message-ID: <20261217143759.21475-3-mkarsten@uwaterloo.ca>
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
X-MS-Office365-Filtering-Correlation-Id: f137b912-cfca-46c4-9578-08df5c4b664b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|786006|366016|23010399003|376014|18002099003|22082099003|261102123227099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|261009223327099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	k2204dAys9uTMyPEyaA+udcYhGbR56j+iJPpbxC+to/ZB8Jrx6USWWSAiqn2g3OzkKPO/f+pnGwfnOPHVy6mAO+MgB+IypR6xChZ8XAu523Gt3EU0QC+tTP2rOj5vZ3zJwjmcQe+n/jAjaIl25UUolUBCBvjD6eizK9LRhNzoeDjbOJUmEfWs5upKJ9oBvcVet78EF0JZWobv0Y92eJsRz1BnOn6WLwsP9a3xkXTpT1JF+wIOjkJeNtIfi2QllJVxzbL7Aw+4gev/sJFmU/ZaOBM2v6GT86VrXhD3Jcg/6wwVHN1moB+qr26CxZS+ZnKfjG//miQ3TbCH+bHvSr/4p3MiWPchd7RouFfqg/U9vpDk5GLY2BITFgzxQw0iBQdBqa2iGZ677pJ30MXOJ2o8dx+ZrUZP+Uf0u/R12azpZmnJPQxySVZhEGETYTSyZkHHqRJVGEn5q8sbEmPpuKIa2s6Uk0MycqdDltc87b3XlYpqAbXHXURqt0JyU/UTJUzHgSkfpRQhlFCgSuSqMIWBgV5Hsn9EAdca5xbJ/VNmNmH635RZiLpfjPeyzDOjlxXKNZrJbp9BcvGnn30wo8IVGHWFgQbV7PNSEOKHXUlcdLj/WQgPTlryj/lyKWQ8GihOC0RBd4aHi5Zn6lfM7lzeOtGc4hS6O3g3Mf69Qle2I8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(786006)(366016)(23010399003)(376014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009223327099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MROj6z5ue4qSDjPQJ8jl8GmBG0m1PRTL6ff+7NZK/2EjXUZuHvESfnJ5OYOa?=
 =?us-ascii?Q?ColtB3+Ku1/SoR3wuIUIOTQkNQZA9vgnZHgmmLPxgho7fNTJWm9v6+fZyUIP?=
 =?us-ascii?Q?XB4n05mVRwVF1VN67FICTTbxW/pElgWagLVaBxhIQ7lXC6fjMTtzdUC1h2z6?=
 =?us-ascii?Q?r455F9s8jD9/5Fy3TFEX0hFaVVBLWKzg284nbfnDW9ummn7gzsatpW6SVCho?=
 =?us-ascii?Q?jiYaUYECvQG9jWVR1k2ie/wzMNVR5RId0cUGWXSx9ruEswyVtcv7z+hEaJpH?=
 =?us-ascii?Q?ZYyIajjfeRjVAkkRWR4PuqoSC/el/8OK0EvflrEYtvuLtY1XkW03qZUHkjFE?=
 =?us-ascii?Q?7k5sH6aPmvhWS6F7+fc+vtQpGGL9IYbqfz2D49gznfi9bskGImH26wrIK67p?=
 =?us-ascii?Q?lOVyXSupNuOjtbC5I7QNxX+LB5V2LoOtBQx9nTtV8leXwv5iWnyp9Gb5WiNb?=
 =?us-ascii?Q?dDd6OoQXGU18nscTOofrnu73N0el4n3QGeHCkK/m1ZFmqIiPdQbMlvFRxT3r?=
 =?us-ascii?Q?VnFqvYG0CU3orqBXR69yUMaDuIi0q2VHhukHJcn46Mwzt4O5mKtUZxtpDe/c?=
 =?us-ascii?Q?BaqF0/LmklCydGk/eT6p2VZgfMvHmlJPfNJmbsn/wg2f98RfSKiKYYoiHnWj?=
 =?us-ascii?Q?YFBC0r3pEnhmsepov2sStsyCRVgjhGcVBTE0HYbTxx/QtjNHrbwxtG3aJwNQ?=
 =?us-ascii?Q?7AcLp+aHsiVG5y0z+mU44wC87oNTdsNRIa6pSygSMc5lzxocO6pKW7o99gOV?=
 =?us-ascii?Q?D9GYe1Nvo65a667AajSBquXfYnLsxkQBgA6eayYvFcw0OZoP56ggsH5SJwh+?=
 =?us-ascii?Q?SCPIqsWmBnO1YjR64nihsKC6BKqJTzQOqQT8l6pncfdorl7WyaRZ+PH4/ROO?=
 =?us-ascii?Q?6d9/IvFXcp9IrLGGSSkTtL+6WFGU4qb0Lfk1B+pusS09VfrkvounFtJNXBRq?=
 =?us-ascii?Q?CRY8xAOg5dWHCG2C5q9gobaBCdkbv09QiKuFtCEU6Ib8Fx1MX2PTtyEnTFHL?=
 =?us-ascii?Q?hoe/6nPbnwP0B2LNVYEqChxEMHP1UxxG97xV+Wii6XtGpMBH4d8fh3w7MAy4?=
 =?us-ascii?Q?xD2a5w2M571bV8Tp0W/ZU8S+Sk5LbxqV9ntdA+F1CifPSaTD/BKUF0Aq67d7?=
 =?us-ascii?Q?OwfVThWCwwM6VIk8qyHdqE6ASwioTI6VAuljSzMZFZ9oKoeZ/X1i7d9k3EDL?=
 =?us-ascii?Q?g6S19rXf6cXOMZx5x56+Aja44U8nQ9FKCV42D9bUadfDDOj9Y7o7mYvp6W5G?=
 =?us-ascii?Q?YtntXcpg+ImTZzzAj26MinIJXXN/YhrSyECFbTxsO9syvbrWTnGNSmkNAU40?=
 =?us-ascii?Q?mfAU/CEzvkzLRNz6PFWnVnmimWDkPtot24+k6iSwDIo0vqM6Fn/ycLSpYaMX?=
 =?us-ascii?Q?x3wrJz6ulcRCIXZ4nHPJQFLu5nK1cT2quqhQ4SanyC1jZq+h9QwGeon2q9ry?=
 =?us-ascii?Q?+HWHdKFxZ5jnzWsjQc8RL2C2DvIv3SOqtzKpK3REa6RuT/cyPeC51W8mzA9G?=
 =?us-ascii?Q?dI1HhVM46yhxQTFvYts60513XaFKt8FF7pjLU/Uq3xSH9gdHNRuFFNQitpSi?=
 =?us-ascii?Q?f5PJ6JqI8VBvr0AKQszGl9mat+yfjV71YOFmWJsgnGK6H1flZErDm8Gg5tKG?=
 =?us-ascii?Q?fEfBAiznSVRQjgSK9mM8LCsqQD1LJu2GSxkh3bWcVI69CqDBjJQrZqWcm8Y0?=
 =?us-ascii?Q?HRaQSoidZXHJmMpM6E+CPS2BS+EssFxqQE0flABMo3/3ZTSNM8x/CotEtsmk?=
 =?us-ascii?Q?j0PexNuP4A=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	a+XFjp+kQggDmxPJz0L4+zpmJQh4a5hddLBV6P1R5RCM6kFLJZ3kBQOPOQkW9cpKpAxbtLQDeCReCPXuqm1At40yF3PSCq2IM0E24G9pCOILxjfZcf4wiyWy3pM4pbTnpe+2CvDw/KdlpLAzdk1UvBemgJAHT3yjNfULsqwR1/kPgm1JUb5hy1VDbXkToIxaSqRbO442+xN4YEPifBOAJK3ZgzcwNfICkKjQmz2I8YxJhr49xgiiRCe3TrBKTspjsDnC0pmN5VQM9rZ029fN8rPJa5DhLPUBx3lS180tmEqMB5AdsWfgO5vrlaEDmim6XqI3IrvMgwKJ48/YnUMGcg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xLPnWXMeTJhT4U2w05sluDFk+pA8y30/vtqnQ+lLPIG3CxqbIO6GOJdjTrgFIREtxzKVTREcE1l3qClhJJgnU4Gle2ol7b8RiUnA4NEjBYorSPz3y8mJ5aAXMY/Do2ZQvpVcXvN+l8wf7x+38fHPsLldh3PVn308AfoTzCCZiMLHaMWr18XObGaumLaKy3jh7hR0o5tQB95btdF1JXBdyXSkexXe9tFOM45RQi1GrqtSiqqBcDT66fS3WVq/fSlcQs6NWqZzydnTnZp3yfs3aEtShBSUiGSoxJNt0TWfCHo74TPn+3PzNa0n2MbPaZMNwhUtjKLnMx27/cxuCTV9GjtnrJu5KKUdBlkkETMR9aWXwPkxdNZdCTlrEDCrHjWwffowcYrGAIYXjZlttnQmQ+66Pi30ZVjgZPjOrfxzgWm6Dq1JhuMHnuLBrxeKJidOqrZyaK+uRgpMjAUEMhYJtR1yJMxG+TvRKuK2is1z9BsQpcJqX+lV1O4piH03OI31z9j9mGtxxPxusWOncY0DABQmX0xS+9ZRTeeMQagcrC6uqMnb7TpQm50+JB7e3giiz60/SV9rNCz0p36XmeFAY34wwG6FBuKGhEpO0ic9JkysQ9l5rF9p45x94GRvKSFG
X-OriginatorOrg: uwaterloo.ca
X-MS-Exchange-CrossTenant-Network-Message-Id: f137b912-cfca-46c4-9578-08df5c4b664b
X-MS-Exchange-CrossTenant-AuthSource: YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:38:22.1125
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 723a5a87-f39a-4a22-9247-3fc240c01396
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wq1lWUqfJUunBA53mFrqT/MRD/0+DpcUkRKWdQiBUOMTbeiRArR6f6IlYh4jrN9hCUKDGTqJh2mn/BxWam5myA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT1PR01MB9114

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
v1->v2:
- Only call io_napi_suspend_irqs() at the end of __io_cqring_wait() after
  busy polling. Dropping the two fast-path calls to prevent NAPI starvation
  and avoid touching ctx->napi_list on non-NAPI rings.

 io_uring/io_uring.h |  1 +
 io_uring/napi.c     | 53 ++++++++++++++++++++++++++++++++++++++++++---
 io_uring/napi.h     | 43 ++++++++++++++++++++++++++++++++++++
 io_uring/wait.c     | 16 +++++++++++---
 4 files changed, 107 insertions(+), 6 deletions(-)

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
index b4ed1ddfeca1..63d10c78a18a 100644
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
 
@@ -334,7 +341,10 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
 		finish_wait(&ctx->cq_wait, &iowq.wq);
 	restore_saved_sigmask_unless(ret == -EINTR);
 
-	return READ_ONCE(rings->cq.head) == READ_ONCE(rings->cq.tail) ? ret : 0;
+	if (READ_ONCE(rings->cq.head) == READ_ONCE(rings->cq.tail))
+		return ret;
+	io_napi_suspend_irqs(ctx);
+	return 0;
 }
 
 /*
-- 
2.56.1

