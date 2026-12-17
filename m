Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.135.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514745;
	b=vU1SMz9vJsBeNIw+PnEd2dHvGh0vrbUosnu2rCk5/YkzL0fqbNnWJyEw5Q1lS46/k4Ow
	 rQ5NzjHyoXEqzDbDMyRkH7+7pGC5zUQY03TKWQMjDDvvG8Tgm8jFjggB/CYQEo8EwbJB5
	 1AxWOl96sdj89/9zJaNdU6II8GRfj/jkstYGhlvbcwRpcs3JFU2ZSdpqZO1iKjUaTBgGn
	 A0X22fNRA2EW+ZVI00lB0Oc7tI7b89M/dfC14R1DsWLgCoEGKkF3WcrSKeEhdLz/PfRO7
	 GrSQrz3boZXSCo+yPrgjpJm2wl6uaeWL+ObKdjvKU3P8gQU0yDjktiG2hnHSzGdz9NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514745;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Talos-CUID:X-Talos-MUID:Received:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=x8vcZNlPjoB3Z5KqEUDFrwqc3mPPsOUNuwMQXF6Q4O0=;
	b=sB4cN1cM3Z0pqPRE0VGDHG53FVVbuCG5a2WKYMpwvbG8U/U3oqxqzAt1lFoaA7MCWsEe
	 quOb5/b7xxZhpa54O70BewFtHItPMJXqB5R262UiCA7hdhqgtGVR5I20uJ80HIZ7KdmPO
	 mE3pTPwYkZJB9j7aQTOV3rR2XSWlH8p1tFf0lZdjCLjvrCfo/QDyzopb2MoteAchuNRrM
	 p086qmKsYkjmv09tic0nKZvWD5pFh+5iz9fCrVOfkzlSR2mEWe2x45Apon+o5DIFatj1u
	 UjG0VQsHOm0B6PgC9OyvvJdMYxZU0wgamgjzA0aBnCHjo1abu8sLt+8gm0QcrP4zStA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uwaterloo.ca;
	spf=pass smtp.mailfrom=uwaterloo.ca;
	dkim=pass header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=rbkGPTKn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.135.51
Received: from esa.hc503-62.ca.iphmx.com (esa.hc503-62.ca.iphmx.com [216.71.135.51])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27BCC606A31D;
	Thu, 17 Dec 2026 13:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=rbkGPTKn
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=uwaterloo.ca; i=@uwaterloo.ca; q=dns/txt; s=ces2;
  t=1797514744; x=1829050744;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=p/zLk9Ed7pLRTMicttGzDOwwakReM+ANVRgpCfoivPQ=;
  b=rbkGPTKnTzSuRrja9ahyz/ZU1OhghxKabUN0HP9jxgn4iNDH+QXYXGAU
   UxgvsIvFeslcm32sVc+UCgRJQSRoXLVa7g6QKA2GW/nBsVgt2ts81J/j0
   lHD7PKt7BFyXhsoR4W5GGYelRTmTiJ6VXVncpXURH1LRkUC1UZ0IBkrdP
   Q=;
X-CSE-ConnectionGUID: 8C2WAhdTQbCsmm0OOA3MoQ==
X-CSE-MsgGUID: lefqAyR+QhiAqOUwSfovOg==
X-Talos-CUID: =?us-ascii?q?9a23=3ApLhicWg6VT+LILIjomHLnWXOKTJuIlaH817QL3O?=
 =?us-ascii?q?BA01yTbjNbni5o4Zjqp87?=
X-Talos-MUID: 9a23:B6T6MAuRrqTJP3Uxe82ngDxsLe552eeXCEEkiLI7pPKKMjJXNGLI
Received: from mail-canadacentralazon11021123.outbound.protection.outlook.com (HELO YT5PR01CU002.outbound.protection.outlook.com) ([40.107.192.123])
  by ob1.hc503-62.ca.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 08:39:03 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aPZS8hqpsptnY42QsCOGwbWFoLmCzSkHQ7wRdoqE9tzCot7RQu/zp/JeKoU8qCwvTTSZOECe+8/UUK6SwN+jg9uLAIBG7av8WkSkAdqHZN+4zgbHkMOMJykHRjXLZ76k7Aa0Ba3qfhArUu1B1IQeyZIew2j9M/zBr3uz1Rud6kXk950RpMN1OCjMZbDIFoR5jcUrWcXqxukvt5/ZNV5AGXDzLVOfOg0wUfsG6yjKWpsIv6W7YsoMyZbxJgMJoIGduz8JWXSilZVB2YEpf4O2SLGsiK/iA1Ci0EMifJjBlwr++Fgi6XoOTwFKRgmPCI5YQfFqAFVWGyJH9hKNtTmrow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x8vcZNlPjoB3Z5KqEUDFrwqc3mPPsOUNuwMQXF6Q4O0=;
 b=rnSLB59kdZ/FTixiDkxQiDVyl6woLiMwBx22VFoBFWTKvGKHfmsISzWLhaOuGsMLwsZQ6KxyeV9CGG9Im2Brij1jV5Jiy4fY1+rg9no3R8eD09BqS27mbVZqSVT8yvSVZIrWrBsWfdzRG4OKnd9Yk+HxmaD9iKBUcutI+dDzUX8FibkD7xNXHUYSourOzA+5yexAQPMjGRVkNpQb2CUJKYgOxVIsEkv+orDRBglxHNWKPIje7dU7qx1cLSkGMduzfV8DziPzzaavRyEFIJckKibnotts5hLISlFL2dCVDH+/tvvIfcMQ0iM9t5pm1IUuHuW6FwHVLsemH5xfaJQieA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uwaterloo.ca; dmarc=pass action=none header.from=uwaterloo.ca;
 dkim=pass header.d=uwaterloo.ca; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uwaterloo.ca;
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:17c::24) by YT8PR01MB441173.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b00:13::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 13:39:01 +0000
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688]) by YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 13:39:01 +0000
Message-ID: <ac9dfed3-62e0-4b17-904a-63cbb8aafb0c@uwaterloo.ca>
Date: Thu, 17 Dec 2026 08:38:56 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] io_uring/napi: add IRQ suspension support
To: Jens Axboe <axboe@kernel.dk>
Cc: alireza.salamat@uwaterloo.ca, joe@dama.to, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261216230003.65545-1-mkarsten@uwaterloo.ca>
 <20261216230003.65545-3-mkarsten@uwaterloo.ca>
 <3451a250-fa00-46e6-b7d7-0de75172c93e@kernel.dk>
Content-Language: en-CA, de-DE
From: Martin Karsten <mkarsten@uwaterloo.ca>
In-Reply-To: <3451a250-fa00-46e6-b7d7-0de75172c93e@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA4P292CA0003.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::15) To YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT5PR01MB11875:EE_|YT8PR01MB441173:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a1a57a9-a279-4bb7-79f9-08df5c431bd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|786006|23010399003|11063799006|56012099006|5023799004|4143699003|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vvuGOlT2lJ51C1nP6ozvlKRvjp06X9guAvFITtNKXt/GJdD05q9Y0TQ78Pno3ZIAIYltq+GEp/q+Mvyzn4GrOdOd4y9XdzCZxTQyDPfZx/Pc1YoF+vrNABMPq2ROnNegCD6pRNhaWibsefhGP9vL7f98pPd2ssWxSWLEPPFA8es6MyQCG2qNfYog0UfRbmfsgV2/0/sTAdalsfelidhI6hYbBIwXLBUn4aVRqnmTpGoA+N2+eD+iP9eGSrXhiVcTOzjgMJWRmPdCp2mfIban6/ng+ytOuNMAlKMPDnHlK5MWVJzwmBBhERP6k9WfwHEyfijGsGErhQjZTf5OgHve8BZptiZCDxWt+RN9ctnZUm4jQlodZEvHwagSrPjpQedjsliviMFBRxu7Irym/5oqcrTgMXDrU1LgjuhOBJgBa25HVHCwSBYV9WJ9a2WJNRMgZOmBFek1wqk6AYyWVhB2ZJASY3R+ITPKLKQlmaJSEJzSZFZaLFBVKub8pbUwYkg8hmIa0KrR1sx9xDIMp6/HMxxrBnriDlfbHdKseQ8QgMO7GdmEDkNxH0OD6H/X4Ayqseyr6Nk4rZxNfFxEZxAU4hsTIIaZbcx7sADka2sTGwOB9u94u8BuEzHSMUzEPKs8zevW9Q4EejcQQ1NnCURRr8JooAELnHMMyswukevOJJU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(786006)(23010399003)(11063799006)(56012099006)(5023799004)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cG0vYk1SRXFMcFRPZS9JNGRJTWtDc25QTjkzSGt3YVFDelBwTCs4TURJS1Uw?=
 =?utf-8?B?c2Z1YitDRXZyMU1ZVUlFaXNLYUw2MXNvSDFpV3pMVXc2VlhWNmNVd1pGeS9X?=
 =?utf-8?B?TDFpZGxXSmtVRGZoeDBYMDZ1emRBeWdKZURtWG5MTnFWbkdUcmtTSkdwZWRY?=
 =?utf-8?B?ckZwZTBkMTNDajNKa1BGRGI2QjJFankzYmRSRDFWNW04OEVoN0VEb2Q1b3Jk?=
 =?utf-8?B?SlV0OGttd3QzT2JyVGczY1NkVkF2djg5QzQxRGM4cjRLaG12VVpMUndTaG45?=
 =?utf-8?B?a3dkYmNSd3hhdUJlS0VoYlNseHJHa083S20vakMvWCtyK2NiOFVuOS9VM0hN?=
 =?utf-8?B?d1d2RDFzQXEwd2piYmRGUllBa3F0UWpFUjIzZ29YMktpZnFzOVJ3S1U5dlRG?=
 =?utf-8?B?TnFBSUE1cmprS1pJd0FoVHlrS2RscnY1RlZpd1B5MmlnelRBWFN2MHNkVVBz?=
 =?utf-8?B?WmkyQkVJMVlGSFBNS3prK21sNjhpWFYyZ3VxY1p4WFp5VEt4Qkp5R3EyS25X?=
 =?utf-8?B?OFZUQlRSV24vd3VOOFIwTFJTcHZHcDZEUFRPbHdUWlFRZE9jazhNQ1g4ZTMw?=
 =?utf-8?B?N2kyeHloVkNmMUlmVnRPcFZsNUhzbEZROUZWYkVqVHpzUXpZUUg4SWRROGNN?=
 =?utf-8?B?NThralkvZnUvdU1jQVBxalBPQXFkb1BleEp0ek5ESDJ5Yjl4azIxZHRJQitz?=
 =?utf-8?B?V0drYVpUd0NBYkJXSXBmZ0hpeUJQWmhvNVRFbWNQOEFIQURxcWNwazNMY21F?=
 =?utf-8?B?SzM4Y1VnLzAxVStSTUJCdXdQOENJNkoweFp5Q1pqeTZIdlFZOGlwT3M1ZTNw?=
 =?utf-8?B?b1NKSlVlMGFMTkdUZ3F0S2hrcXlVMmtBbTNIWGkxaXJkN0FpV1hxQ3U2ZjVO?=
 =?utf-8?B?SmFYbnFDWWY3TWNmaStIb2s5cVdSbUZzK2ZWYlJaeEhyaDBoWVdJUDRNTUtt?=
 =?utf-8?B?UEsvQU5pYzhOdkhGWVc3dlNCdHA1WC9BYU93dnVqNXlpMFFjbW1VTlI2aEJy?=
 =?utf-8?B?RytibGkwUkZpOWg2ZFh3YmhJVGVzbTlZWkZ4OE1qUUFHSUsramNRamdrc2Fi?=
 =?utf-8?B?OUxsV0JJbFppR1prMW1Fd1EraXRDeHhVcHNpait0aGlXTW5lK2hwUU1YV201?=
 =?utf-8?B?cWpZWmV2Ri9hbEpPQUdINUxaRWlGb0lFN3hYaW1DQXF0aFVHeTE2VmplNVJJ?=
 =?utf-8?B?Nlk0ZjNxQUVDVnJpeExEVkN4YXNhY1BvODlEcUk4VlM3a2ZmU3VvYkg3T1FO?=
 =?utf-8?B?TE8wK3pFOVFVeXRWblFBM1V0M3FwY2NHTTRTRHR6Wlg3QzVvd0s3WUY2azlw?=
 =?utf-8?B?RHZ6UFZmeUJzNytNYjAvTjJqVGQrbUNlZE1kcE1GbjFER3owNktKcnphMHhs?=
 =?utf-8?B?V2JieU5iSkx4MzdOcTNzTG5kVXlUUFhCOHJYaW5LaGhyQ0MrM1V3QmR3ZE80?=
 =?utf-8?B?ZnNjS2tWdWlXOWs2K2NRVE4wamxQM2JpUmg2TXdBRjNGSEwxRi9xcmRVUmgv?=
 =?utf-8?B?dzhBS0t3TG1qeno2M3hqVXR2VW9RQWxSdndnYjZ1dTd5MkJiOVRYUHNNUkhs?=
 =?utf-8?B?ZEorcGMwclh0Q3pmSzJwbXpQVjdtV1ZXMkpqeHA0a2FReUg3aC9ZSmV5SHdC?=
 =?utf-8?B?VUZIV2VtZUVtVll2OXBNME5hSjFGSXpMR3ptRStjNGJKK3Byak1HaERYdGpo?=
 =?utf-8?B?N0h0U2NiZ2hRZ0t3cmhqUnhiNlZaVERzTEZESWllc055bWtxWXpaam56Qzkx?=
 =?utf-8?B?TmZING1ncjJKam0zdlFsV2RuR1VVNXhXekVkQ1FHUm9jblJ5Y2VFbVh6SFd3?=
 =?utf-8?B?Qjl4UTIvOVNaOGZCYzZ3dEEzNG5jUjZkSmQ5MEMxUHBHZDl5S0pQZmdSTlZG?=
 =?utf-8?B?M2FjNUgrNGQvR1hKRUJrZVhZbm9lTDNhays4Q2E3KzhHbVMwSGsrL0RQdnE0?=
 =?utf-8?B?bkt1VThWOWFPYWJPeVJ4Y04wdkhrQTZKNkRUWk52U1ZTQVVxSWYyNHYyUFVX?=
 =?utf-8?B?MnJHS2grMzh4RkF5TzZWQ3MvbnEwdmptZVlmZzR2NTVZY1JjS2laNXNVYTI0?=
 =?utf-8?B?OFhjZUJmZ2hsUHI2RHlNZDE2YThyamEwZkN2SGc2TVlMcmNObjNXUXI3UjJv?=
 =?utf-8?B?bURCdW9xRWRONVFYK0pQeWVlMkE1WVRiakkrZEhOeVhnbmpvQzdUK2luN3kv?=
 =?utf-8?B?bElaV3B4bnhvSDVndklWRUZuUGhIb3ZmVEJRZlp2T1Y2b0hqTSttSVlwNDZG?=
 =?utf-8?B?RzdhUjNrL1REeEZsY0UwZ1NtYmxJYUcycTdWV0RZK1BFV1JGZGMxbU1YYnJ6?=
 =?utf-8?B?UTdVckNNalNSYkhwcitEcWk5dDJTdzdqYVNhNDhjWXcrdDk2cGNIUT09?=
X-Exchange-RoutingPolicyChecked:
	LD3pJ2CqEOfME6ZLwmppSOTNWtOFs5OqWMd9sghEL4nV3X0Zsy9UcVCVqsG3dWUfXpaF3Q/5GkUjMqYm2kkjQREbkbrYbyfqPKTSqzxiV5Vw7tcJzf3TPWT0JJHiyUh+ZmZxoqH/faZzIeDuRq0OQ84auVNeLCXaBkiymsVsEyxZ2T7DM4s5s3LcyGE5YtdZo61gipEkWQdAi3/FfOwL7udzhTWHhxENLBCUoo5kpayMi0aPVysh/bo+ICgDGstmGwBet0AbrM69LTv7OXenuvDWzve3BIDbNZ5IpzeJPOfMx2iaminYkH09+OA2h0BhSyrj5EPdap7CU8Lf60+lpg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	/OQqreTP8NfpOD+BVQU6WWD5yVVousJMQNtTBBxNDCxHzxujTj/aJQUvSN1bUB2lrnIreDTzZO5IVEyTMYWEKLOjGSM9temmR/ELPAFYk0hff38h7SThKridRzu5WvcxApGTpV4TzdCuTbe+HUftdU1885QDsFcvqv4tXcAg794hWm46gsZG62VJTLJFMfHgqz+bIkaQIynUCNP+UbcTf5UyS/DfCDVe8kK6VvmpFzL6F/mbDtDjdKyThW7zdUvDj6FHlhE0R3ZBywWt8zU/+LEhyWSWYfhgC9g0shZJWziC9drjkh3Y5MySh3LjTD0j4BFm9d14k7TQbwYAR8ih9jh049BtI0kPR7CAgUEmJ64x8pE9nw92l79qSCo4y9m8GjybVGvcjDAC5XyqyXXxaCgqF1ftLVFO/Pg+DYz/KuzlyUf1TrEf53QK+usxQkbLmN8Vn8lB6eykzELlXFeASAw+LVIvGdm5ZL8XXhigghVZBgfwyIB/8H1PpCgGTnJw3pn7wSOOynSvW8/tmXX7wa3HARCVVZ55r1pQ8VmfL5iRiyYmcTzih2VWnTa2O2qCO1nTJTUd+imJav6aE1jf/magaVHV+UQ6c5SGrAxGYkxFwswg6Ahc51D/IrxDb3/s
X-OriginatorOrg: uwaterloo.ca
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a1a57a9-a279-4bb7-79f9-08df5c431bd9
X-MS-Exchange-CrossTenant-AuthSource: YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:39:01.0910
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 723a5a87-f39a-4a22-9247-3fc240c01396
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z93l2S9aSmSk4NdDPKdohKu6NwMzUEKqiavrWZ7/meiguVkN0Z+kTXnp+ugTcBXwecpVAxXFeOxWR+KPLPrj7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT8PR01MB441173

On 2026-12-16 19:44, Jens Axboe wrote:
> What follows below is an LLM review of the patch.

Thanks for the review!

> 1) Can this keep a NAPI instance suspended forever? (reproduced)

Yes, I agree this is a problem. We're currently testing with the 
suggested fix and this looks good. Once we confirm, we can post v2.

Two quick questions - sorry, they might be documented somewhere, but I 
couldn't find it:

- Is there a 48-hour reposting rule similar to the netdev list?

- Should we credit the AI contribution and how?

>> +bool __io_napi_resume_irqs(struct io_ring_ctx *ctx)
>> +{
> [ ... ]
>> +	scoped_guard(rcu) {
>> +		list_for_each_entry_rcu(entry, &ctx->napi_list, list)
>> +			napi_resume_irqs(entry->napi_id);
>> +	}
>> +	return true;
>> +}
> 
>> +	if (io_napi_resume_irqs_wait(ctx, iowq))
>> +		return 1;
>> +	if (unlikely(task_sigpending(current)))
>> +		return -EINTR;
> 
> This isn't a bug, but this returns true whether or not any NAPI has
> irq_suspend_timeout set, so every sleeping wait on a prefer_busy_poll
> ring now goes around the wait loop twice (re-arm, task_work, check_cq)
> and walks the list with a napi_by_id() per entry, also for existing
> users that have nothing to resume. Could it be skipped when nothing
> was suspended, e.g. by remembering in the ctx that a suspend was done?
> Not measured.

Correct observation, however I don't think this can be fixed without 
changing the napi_{suspend,resume}_irqs routines in net/core/dev.c to 
return whether suspend/resume has actually happened. In a later patch to 
netdev, we want to introduce rcu wrappers for these functions anyway, so 
we could propose the change at that time?

Thanks,
Martin

