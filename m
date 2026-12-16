Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.131.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462145;
	b=zmzxN5uZOIDe8ZEV0mOb735mZ95Vnvn2RIV2JMIVgw0UNbazm0ZQxl3LO471GSDodazE
	 RbEmXkrbRhXQuoSYnJV6nlQQn8ryQov0cP1mRe86oYlNBIlrqIyYEW0JYzXMWSNDcYo+L
	 z63W9PEIaAYVLrnATCq/4s5ukJB9J54xxgcM3tduHeosdM6PlAerZIXrGxDfYSDhYuGym
	 2REuYF6ZrsSFySvwNmG+m0rZx+fuSdPvyxlhK3+hRvNXHAkWDExNuLFsz062yWXhnIxwH
	 pMiK9i7bM0+3qrRL4MYrtpOfvGQ5K+UgCVYPBs89rH/zmJGxEwwOwsCPbcN8UfnwueA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462145;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Talos-CUID:X-Talos-MUID:Received:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:Cc:Content-Language:To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=N4j345CLyYwPneT2xGKljyZJIcQnuuaLkbQK9ixO6Ig=;
	b=JV5YCYNMBYqa553/zQLTgKRpgsOR7Axssc8CwzHsa4Fc+HMWq+wfuyn+CxciLkiTAdxU
	 C+0U3lIq5J60yeJExTRhePaiwp2jFjEuGLOVm2xJy67yDB1noGcQu92cLedbbBUV4IzB1
	 egBT+mLwoZV++IiiKeArsWEQlc2RpB1PkhDEsoixeAPu037EJWmEJUEcOEFtPMWz5213X
	 AzfWWbTXU17Q9i3DZpjy4LR9juRyKWxQGtlBAc3J57YKuJvbvPuNYWQnXv4oI0qrSzacV
	 McdCip27Ocmyt88iPEeHDCzXJf8uoDwX8fEcySvu9ceYLig0IQOkCCF2BE7Nsu3JEmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uwaterloo.ca;
	spf=pass smtp.mailfrom=uwaterloo.ca;
	dkim=pass header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=DkaazfWm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.131.47
Received: from esa.hc503-62.ca.iphmx.com (esa.hc503-62.ca.iphmx.com [216.71.131.47])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBB9B606A31D;
	Wed, 16 Dec 2026 23:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=DkaazfWm
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=uwaterloo.ca; i=@uwaterloo.ca; q=dns/txt; s=ces2;
  t=1797462144; x=1828998144;
  h=message-id:date:from:subject:cc:to:
   content-transfer-encoding:mime-version;
  bh=+s8QABCyBbfU6Oew0uxHNL+zvVS0gG/2GWGes/67euQ=;
  b=DkaazfWm2CQiMQXpq/1skM1Q2nrJ9RNOTJqa3LVlmaHhn1KfVhjQC6+d
   jKWXKXdevo62Sbga26QZ7DMMNDjk6540yuctrLCcLO2YfyNPKKT4F22kO
   fbT+VbONeM1hn2yZuoVKTkUq/WNAHR+wr4sGnBnzFXblUQPpibthOZYV5
   Q=;
X-CSE-ConnectionGUID: 1uAamrRtQKeViWYSObBV+Q==
X-CSE-MsgGUID: BAh9HRhrSzK2j1uC+CaCeQ==
X-Talos-CUID: 9a23:yrZVkGNO+OMVQe5DATRO/UsOINwcUXDjzUjhGGiyI1gqcejA
X-Talos-MUID: =?us-ascii?q?9a23=3AeGrHZQ2+4333StXY/KdFMvHExzUjyY2uWWA3kY8?=
 =?us-ascii?q?9qereN3VtEHS2hR+6e9py?=
Received: from mail-canadaeastazon11020084.outbound.protection.outlook.com (HELO YQZPR01CU011.outbound.protection.outlook.com) ([52.101.191.84])
  by ob1.hc503-62.ca.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 18:02:17 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j9zBXSRQPJWt69nQb5M5HnNzpET71NzU+YRylGav0tk8AhcXVOfKUJ6BH9mTxC7be8l/ICq7DFhakqF1RBIMkS+gWP2Zoecves4VoW39NjVItoTKGvC62EsaaGl/HQgESss/1ECkUjS03sHrQx9cVyPvoV57+YA9YPiSgaG7hSNMm+4QR8JmaV0Vdw8vDCigegVDsH+u5AZpa0PjrmHK6ZrUwzkaknJohs/7G3auuOXYYMPSVoHlPOjkXXz0/xyoINeQ6TOusYnVjjmTQUJn5XqyVK0TMkiMn3kXttKBT1GeYOjLwoeE9u6gg5QZBMDEND20CqVxb1XyvkZen9VTCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N4j345CLyYwPneT2xGKljyZJIcQnuuaLkbQK9ixO6Ig=;
 b=kVPO5kzFShLaOuKBYc7LJcWzHZAvb0U5lsG9a+lwhCO2yV/34gvD+2BCfhDR7/7eUaBFH9NdOaHQzGRWSNdL4/qrosgryeDCWOQSF0Nd53drml88M3bLuT2HyJpcYfy1b6/W5gywYzXYWJH1FYlw4tMs3aJ5jEPOw68BROiw3d9V9RvqABX8GRPb7MR315Ew9Q1pkCUj6s8TMne1yfFFHEPCGabtUzx0WAfGEJ/OVFo1vEiGZEjL19CosXlJGJXyDhbRmNbfd4ofBmpmIF3mb0Hwckl1KbJ0vDiWXCWIYbZFsgTp56LrFOakEurd2y60ElCOvihh7cVNPBlBavahtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uwaterloo.ca; dmarc=pass action=none header.from=uwaterloo.ca;
 dkim=pass header.d=uwaterloo.ca; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uwaterloo.ca;
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:17c::24) by YT2PR01MB526277.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1ca::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 23:02:15 +0000
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688]) by YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 23:02:15 +0000
Message-ID: <47624ab2-ce38-4f96-a620-a73f9b7037ce@uwaterloo.ca>
Date: Wed, 16 Dec 2026 18:02:15 -0500
User-Agent: Mozilla Thunderbird
From: Martin Karsten <mkarsten@uwaterloo.ca>
Subject: [PATCH 0/2] io_uring/napi: enable irq-suspend for io_uring
Cc: Alireza Salamat <alireza.salamat@uwaterloo.ca>, Joe Damato <joe@dama.to>,
 Martin Karsten <mkarsten@uwaterloo.ca>, io-uring@vger.kernel.org,
 open list <linux-kernel@vger.kernel.org>
Content-Language: en-CA, de-DE
To: Jens Axboe <axboe@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA2P292CA0008.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:1::13) To YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: 015838a6-5dc0-477c-70f9-08df5bc8a087
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|786006|56012099006|11063799006|261009223027099003|6133799003|18002099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261021123027099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dzCCzAXJ+dKmQynTThNPx3ORMMlpnIXSIt9QBX9s8XbGYTDHB9Ks57BdTDo7jGGtxi4ds4sPgAUs3+0HNDzXX6TigIf3QGMc+nriNPUPPYTK/Tpxr4b0Jp/9TREGHbWxtlFWrT466FkP0N4NS0rXLSW5jmsGsICIcN2NgfbJpDoujrsTpyzl0yZXZtxbgEW4iSooke1G4BKcZ8H4hc6dr0zr+l+FT0Lbmtih681BAxsUA0YIGgV2Kzd0sC6ewgQw1O8ShbRhL1dRJsBZoHm6tsof4aBDjsivBU5w+ef5FBvHA9IGiFFpIbsGy/Q0DpWXVepwRo0GxGMzgigPIyiMXC8A6exBs7AHK8osA8iZG6g7woJuONw4j6IXQxJr6l1GAOua8OMFrJghIcDl7gZi+8NepqUbCM7nZiBNq+1biOuVV6RbbiXCY/DBVnv4Q0rZJQoYvVB1nL4zuve4OX09UUMkq3cUqYYBPrM9RnY6bOSfwwCTCU2FXovAAzzO2tyssrw4SsfXorqQSNyFCQKgnfisv/9mgc9+tL4GuH7i6bS3flQGRs77BAndVtrDgeJk5Pp7hN6B3eRIaXnmisRfdtaoYt6SHXzFLmZDpLP04/EabwmyHw/cdGtjTXeTNsT3eR5a09Bb+0ohhCWneBT0ee8FmSaeosbReGo9n36EoHE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(786006)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TU4zdlU1ZXdTcURudDVBVXB2VXVTMDZaTFlQRVdmejJyK0pScTF6QnUwM0hR?=
 =?utf-8?B?eXNLb2RrN3kxYjQxZVRGOFBYdkJDMzN1MmVReWkvN0hUb29ZTCtXcHZGaWNJ?=
 =?utf-8?B?RUdoK1VXRURBd3VNTHpKSmpTVXZuaGpnM3kvVDhYYUFGZXJKTW5uelFtcWdm?=
 =?utf-8?B?Yll6RnVpdlg4WG9XYmM4WUZrcE80TjBreFY4UG5aNVZsOTV1Qm5iZGpQQkUr?=
 =?utf-8?B?OEN0OTU2TnBlcyt1Y2RnQlJITGtCMFFIS3YrQTZDU3NVMytudFJub1ZlWkVF?=
 =?utf-8?B?UlNFeFJzdUx4bTRMZHJPSlFyS2NMYmwzanQydjNkU0greTZFYmt2UFZkOVJn?=
 =?utf-8?B?dFU5bE9lSHcvTVVRZ3RNaXNaeVJmOFRCalBpNGc5UUJhUzFrdWlMd1lTVlpt?=
 =?utf-8?B?UWdlSzQrbW96QzhWWEJVVHdoaW0rVjRyVFJNcyszUGxsbFdXWmU5MDBmcW5O?=
 =?utf-8?B?Q0U0THF5NU1TTy9FOWFvOElrMHdsRmhROGt0Vnd6TkFOa3ZYbmx5WlFKZzZB?=
 =?utf-8?B?WTA0aDQvd2YrZ3YvUks3MmRGaEVUYVNBcFRKL3NsL3JaQWdNcjRKWVBDZ25x?=
 =?utf-8?B?d0JkOE9wWFRxbGtIT2JRaFdTY2Q3dE4ycVBBS3FQWUErblQ1dVhQQ1QzOXZR?=
 =?utf-8?B?eDBTVk1KcklEdDRDUFFVNWVZUHdBSDFHa21KOFNCb2N1c3craWFXTDEvUk1i?=
 =?utf-8?B?RjlvclMxNFFra2dqek5SZk04d0ZsUWlQbGM0NTN1TGI2WU1iMVJmcFVlaTFQ?=
 =?utf-8?B?Z0tEYXU2eVN6WFZybU1OSEN5c3ZTbjFsV1IxMWFRY0kybnZuN3VvdzRsS1E0?=
 =?utf-8?B?bWZvVVdMNDJ3U3hsc3FZN3VtcUliOGhWaEFzN3N2VVdmKzVJcVFjbERDZ3V5?=
 =?utf-8?B?WVVXcFYyeHA4N2RRNktQRnp6ODhGZWRTRGE1eHBoL1JvOTMwQTNabmp1bFJI?=
 =?utf-8?B?ZEc1UDhjbi9FTmZmMWhuZU9keVR1b0FZY3M2QUs1QjZZRlJOSGtzMGsvL1Q4?=
 =?utf-8?B?aGRWYis0N2NYajk4SlBxdUp4SUp5dWpyZjE0b1cwbFJ4cEc1ek5wZHk0RWxi?=
 =?utf-8?B?MkhXUlNoVG1qVEp4TFhOa0NWeWRud1Z3WFo4OXdDOFpQOWJTZGp2VEtObTlH?=
 =?utf-8?B?OENXdUtSa3Bhb3NKWitNSTZMSWE2ZUs2Z2JjYTFaSmV2WEtYOEh4TG1Rd2Zp?=
 =?utf-8?B?cHduMDRpMWsvQVlteDZtUWl1dWhSTzJmQjNGOThaWWxlYk5Va3dIUisrRk9j?=
 =?utf-8?B?QXZBaXhvbTNiK2ovYXRBR1JlR21lZC80UkZDU29TMXA1QkhVSG9WZWY5MDcr?=
 =?utf-8?B?S1lzcWdWUHdORVR6UE1iYzhYaUxINzV4aCszZFdSVEdOS2xSWUtEc0pXY08w?=
 =?utf-8?B?MUdlbmtUUURUN1JzWmZMT0N2L0tqVktwZEgrR3NNaVUyY3pEeTljT0VSUUNS?=
 =?utf-8?B?Nk55Um1zcGNiOWJNeDFqdVhpYit6TG5nVXByZVZLNkNYNkVGNUlYeGR2U0N0?=
 =?utf-8?B?NFZYRkRUaDVNU0Qvc1NXcVVLUEdOMDVwSkxxZWNqakZpUVhJTkJrSkdFaUky?=
 =?utf-8?B?VllZSU5aRnBUUEZJa0Q1WWovUHRsamNsRVJBVHhRcjFobk93Ty9aRy9FWU5w?=
 =?utf-8?B?Vi84YmNPcnI0RTUwQTNDMVR0cHlMbXVMN3pmZHpHNjdLazhHWFNIZkY3QUk3?=
 =?utf-8?B?NVR5WDE3Nml1dStIQzNFWFhZYjBEbUNBWkRaMFRraFhMeFk1d2svYTcxS2VH?=
 =?utf-8?B?UFgvN3VnWVBuaEVnV0NWaWhWQ0RDeHVGVjlRU2hrQVJjNG5nZCtHZ256eVFu?=
 =?utf-8?B?RzBPczZkRHNueVd0QXQxaUlQMElzWG1kcVlIVi9wckxqSWpJNTIxUlgyR2Zv?=
 =?utf-8?B?cDhLOE5ZbXlhbERRSWRwclhldG80L3YwaXlGN0ttTXRLOFVReXRKZzBpakkv?=
 =?utf-8?B?bEZkSVFwamNhZnVSb3FBcm55ejRXeTh5bXc5aFVxL1RjbVlIU1VUYTNrcE14?=
 =?utf-8?B?TDdnaFlEZitVeVpZNVVRemE0MlhoVDg3KzhORm4vN1MzZ1dEWUtidDJoMHl3?=
 =?utf-8?B?bkZaMkZnOEV1L0VOaGRPdFczVGZwaUxFZ2hRQ3hQMXl0eGhCcUhYNHF1ZkNm?=
 =?utf-8?B?Nm1XOGlvdVU5VERjRnpTWUVGMGZiOVNlT0pRd0RkaEpmbzlNa3hkMFNiUGll?=
 =?utf-8?B?RUMwK24vaFlCeGIwYkx1cHpQeUNSQVZobklNd0VNZzBSRkhtL2MrQzRDVTB2?=
 =?utf-8?B?ei9vTGhlZEE4U2VmcnpQODAxVEtHY01MYi83NURZeWJ3TG11NkVpMzVkNGdp?=
 =?utf-8?B?WFZBZUhNMlQ5b0h1REkwRGJKeDFKVVFxNzBoMzVkbE9Yc0FNRmNldz09?=
X-Exchange-RoutingPolicyChecked:
	Jbu1oKfFvrLrZi9YtOfR89CgB2u1Py860jsSTTdo7LcQAaTGVmyfOSsxjE20JVpUq0lujOUle4eTltUgTrsh0vl1xdBG/TMaahGPpFLnM87PvvUSvFW123K0cUarzDStHmrlgoZMHjk/19jNmOi8Ji/q6EZ73vfNtxA7yxxAEza8yWRjyFzjwZoBL5kFBWJqC+VJRIqUxLxi4BgygQ8ysKa58/6V2ZJZ9evxJWrv33oGYBuFea+Hpi4woncp1IE7hKyllGr6N9eM29CyyzdJlCbwjzELUKfpA0BUQKicAX5sIG5q97Qn35rNlzhtyAICuY6CxhvT8dA3w/NFGwB1xQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	fOV/TePHLw49koofVoME2LM68X7B7w6prEWEcj32M/3tyXHJSg+O0dJjeHAv2sjMxk+tVsYiYLwk6Tn96eSCtnPCgG0/Cy1wbBu8Dg/v5mVsTZf1Iq0P87qmX9YAnGuAZ2/cl4eKJ/CTDhtYt1qZd403GDgicTiAPTAgdREONIpdlnALq/jpCus+QRFiokl9Z65ARNV+FEAo6AqzDHYAx0+ElWcu7DKQee9IOvOnvxDqHvvgVKSsfLH6qqMho2nnU+43FWwO3rRljHsd+KdUbNUX/0cF4YACVA2GR55B54RmtfRRb6jy6yBougkSAhU5z3DV7xRKOLguUqg4P9uKNhwZ/r0y0yOwOTzIyB/lQVp3qNmGMTilqRpHdwxgFa+0j1Cpocyb7ADjVHzaUjksXiAsqiG6jOPLQ5VqxJq1vis3vzLMmG56WEDswrC90x8FDhQZu/rDyoFvIPpAyH87xrYuI3VghimcslKwENsvBST84+TMTvXRfGhzeI8Um5pn55mOz6y9x7whC1vxdATVcHWhG7Kd69g0WjgxMukU+ndxDzPXJb/38ORBot4x2H8I3+C6YodmKM8mmR/aAdYRsJFPDt7j7FUQ1ZU3uZfSE3JCTkXuP/25sLoHbhF+1W9g
X-OriginatorOrg: uwaterloo.ca
X-MS-Exchange-CrossTenant-Network-Message-Id: 015838a6-5dc0-477c-70f9-08df5bc8a087
X-MS-Exchange-CrossTenant-AuthSource: YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:02:15.5389
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 723a5a87-f39a-4a22-9247-3fc240c01396
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hF1YO5STk9rgF/Uw0tK3nvF419fNXJ334J5WbIx/Bezt5Z+3EgHBXz7KtH4xHgqs3FIkjVdt64NfCCs+UFg4Cg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT2PR01MB526277

This series add support for irq-suspend from
commit 80b6f094756f9a ("Merge branch
'suspend-irqs-during-application-busy-periods'") to io_uring.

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

