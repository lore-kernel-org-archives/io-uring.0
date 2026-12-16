Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.135.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462054;
	b=Z4RRNkiGp6UhE7X6C4Xe4ZZ2GcwORBzxgpsXaRbQ1UXGksCeskVx67tC1iAXaycEMynh
	 nYBI/QN1AQ1fK13wPPej+p2Er6eH3+ryTO+GA88jObxqm1o5EGXHhgn1ZPnYz7KQb8Nfa
	 wdoq45wli18k/FYBqMQCG1cn8b86V/+X1R3RYZoRixvez133ZCKI7cmFm9GYC/0wTQxZY
	 W2J8Pk04NaQ80G1nYaA6baPuGtE4sOFucYLoDwl3QqjZXYFdAHosiVDgGUmlV6SmUU2VX
	 joMGChegIvN5yodqYEXUNpMUl4Lr1AgjZpccWbbM/7Cjx4GPVp0/4kd/aNIryM6GHXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462054;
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
	b=ORRYksNW3E4SrzLgbRpSLmKY27StooFvPFsE+F/+zcLQckTiKnco+QEO+WJwh2yH0A2N
	 jVQ0TLPRiWVo+0N+Bq6G7F+iM4WMY5eFbN3I5a7F8rLSRpF0J7sMaKjr8qEypIE9Ik3wb
	 4lxMbINEKyQjC7j5bxj5wPTi19O+GUcSXaOrdCMWDh+WLxzRnLU0p+mIEbRvfpZbcv956
	 bdS0G4iO/T1gmo1brEMh7OCgxdX9MFakSIgbY/q/A+u0LLGZzozejFuzcaj0zt9hOQaQ+
	 StQgiKaKKEcr0B9l43XgIvQWmuosm94XTDXTZTHmo3TuJQuaER23uStfU397M/Kl3uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uwaterloo.ca;
	spf=pass smtp.mailfrom=uwaterloo.ca;
	dkim=pass header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b="qJx/ogqC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.135.51
Received: from esa.hc503-62.ca.iphmx.com (esa.hc503-62.ca.iphmx.com [216.71.135.51])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0901606A31D;
	Wed, 16 Dec 2026 23:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0901606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uwaterloo.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uwaterloo.ca header.i=@uwaterloo.ca header.a=rsa-sha256 header.s=ces2 header.b=qJx/ogqC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=uwaterloo.ca; i=@uwaterloo.ca; q=dns/txt; s=ces2;
  t=1797462053; x=1828998053;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=P0Z+55WfDZvt2r1myAHKeRaa22qx0dwBc3k1iUgiHH8=;
  b=qJx/ogqCy303rB3r6fdHtcid7SFR08+MrqqtX0DVzOx0MiXFCrH6jdMY
   Rtg5hXXUZsmZlo2uOmk5EG2I1jJ0Saz4Rv5uiD4SboTmuZ1SyQ5hyjBpS
   m4bWAQS7t5yyosBEwYUjJ8Q0U/O8viovVZ5e7vf7eGNHpBFu1y5kXIW1R
   I=;
X-CSE-ConnectionGUID: tTjdB65rQF2GaZiFxXYGsw==
X-CSE-MsgGUID: TgcQHJ4wRgSjUYd7tLKAFg==
X-Talos-CUID: =?us-ascii?q?9a23=3AAAEffWn8PGgpkXOI+VsHe7CCKxjXOWHhznv6fRK?=
 =?us-ascii?q?iMEgzZ7SnSHGAyJJLiNU7zg=3D=3D?=
X-Talos-MUID: 9a23:5IPQhAbERKK0HuBTizDnvRFAaNhS7J+sNXEBzokimOCqOnkl
Received: from mail-canadaeastazon11020115.outbound.protection.outlook.com (HELO YQZPR01CU011.outbound.protection.outlook.com) ([52.101.191.115])
  by ob1.hc503-62.ca.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 18:00:45 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=krCqAL1ntpglgFCSi/dXI8s5+21e+FhABQ+QQAjHLJX8OCeBr22CUGw6A/xb0VZ8POabURWg5rlpFdVkBBjmPiPsB+VcPaMgRE1fbjDTIt7pSD3UpnXWabLJSCLkuZWSkde0PO1H7CNxXm1Fr5LvvpD+Muc3He8OeeI+2Dw2u1C1uahqP+5etbVAODGF+UOsA61ue2/HhuAeRpK+8J15SDAlBg7O9AWJPhcwwb0cJf5ncqqdU7QlXJQvXvYQg2Uy2XcltYn8pAuskLbMgrkuIOIbO/V14xsH+WFNJqYdHcEmYVAjZB5dOWCC+9/t9rOwsxeN0sI5VyBwahwsJW8Spw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xEn1Q8RlMZz22p2ly1Fm84f+tuPatLOM7VxPPlLsH7w=;
 b=wSbgv5tscZ25r889abAi4cgyvR1Ccce9vDko3VSVMkMiLcQQ97zHA04KUcHjqfo6JD3SyH593gBCS3zZWq0xXLUggyRreIVQZL06uMfsa8GY33TDxHpl9JWvkwCzkByu69D4B5SmeOrWRxtwYk+jkOaD0U25K7pdAuox5Fjlt3wVqJpfcO7ydTnDetkaXSAZyyY6SewiY9phIepKPqqZnzRV9JuVYBw9SlErqizkFveyjbVLFGnwcLSiKhX4I1rURDY0pAJX437RMYKSNPRUSsVgFfwqNh+3K2iVbEJknfiniUN7fZWK25PEW0LYV72iun1CsJAQJV8lKZV2fd8A+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uwaterloo.ca; dmarc=pass action=none header.from=uwaterloo.ca;
 dkim=pass header.d=uwaterloo.ca; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uwaterloo.ca;
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:17c::24) by YT2PR01MB526277.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1ca::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 23:00:44 +0000
Received: from YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688]) by YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::b6d9:6c24:ae98:688%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 23:00:44 +0000
From: Martin Karsten <mkarsten@uwaterloo.ca>
To: Jens Axboe <axboe@kernel.dk>
Cc: Alireza Salamat <alireza.salamat@uwaterloo.ca>,
	Joe Damato <joe@dama.to>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] io_uring/napi: configure per-ring busy-poll budgets
Date: Wed, 16 Dec 2026 17:59:57 -0500
Message-ID: <20261216230003.65545-2-mkarsten@uwaterloo.ca>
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
X-MS-Office365-Filtering-Correlation-Id: 9c031934-8f66-42e8-c2c2-08df5bc86a76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|786006|56012099006|11063799006|5023799004|261009223327099003|261009220027099003|261009221727099003|261009221227099003|261009223027099003|22082099003|18002099003|261102123227099003|261021123027099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	civCEtQ4nao0SQKDjtVCBkQhsMhHdpCJfMB0p4NWV5dyT2Z6m99hzKwCbbAYXdvLKMIhE8C+ztSF3O4VimN3KetxiC5fN1C8wtXqaJrsZFxQTVdc9xeIXpMIu2AmxL9Sea5WxM6nsK/w9bnhq+zzRn6DLyuwndb4FfNoCv1e7SdcYRFsSPSHbkxGb7eszTAD6Pt81UGnbEjAnj1+PnWjZPXazARxkWhHQcaW+I+YyS8K5vJB/gidSfRKTu73gYEbyhJG1BYi+AApgV7hYQ8dBjGrarabQIJZn7SAvvDhk8oYOLZ/MmK0uLC48vt2UrHpr8wTg6pYUnqzu0xaRSLO1MBfPZD0sfQQevJdVpJQIsY/Kx5EJ4563pttUmrvkqrrg2sE8U92vz9A6/SN/NGlQx1xWWVurDkXSkgblI6AgpSL37n4qdYP4n6a1L2M+YmSfclkympwwJTQx8gsmF9Tk1DCNg/qDObcCAD1JWl/kA9VpweH1ncd9BbZ+eNNPl3LDxreIfAOdIERkOl1JBupD6WNiTgcM159iE8YnN6fO3eAd59O1UCVJ6GpbkvFCFldceEH3xtXv81pKzYkraV/gSuPdWQMbQvr09QejunNgZlMhy7AQav3t/nF1JpA+b7KFxJcEYEP6mUM7uKjM0HEuTvBTJKoXMY3z+Aw0Qz9sYc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(786006)(56012099006)(11063799006)(5023799004)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NxlMiwo7eGF1AvQ5o1v94F0k596Q/W3hg9w2DOky0Q5F50CAwnzZNlkUpp/B?=
 =?us-ascii?Q?DnZjvBN0/8apkF+1UeBxmyjz0SQfe5rJPDg0O9ec3y5DFfQe5QkP+bYmlZut?=
 =?us-ascii?Q?QKgBVsOrtwtOjW6d4BubXrvzasn1NrjuDrHlqCSUDCNWlQbvhAEklX7RL55H?=
 =?us-ascii?Q?QODuCciO2JLQjNW2lhILLqE80HRC+N8xeJgaalwDU1Ogdjt7mk2TPoqfDZFk?=
 =?us-ascii?Q?BhGU8fWd8kZeNU3qAj0p/vxoCkVAjXnYzksFM/eXDHwNVFOc/E+rNxt/oUNQ?=
 =?us-ascii?Q?0O5W4RIZb7VimFbHWHYcbS1vIZoXbxTx2rhGUU7qvRaBnBxfXJ+0OnGl2j/Q?=
 =?us-ascii?Q?Xv+wXFX6cnJUcLpSJBSNpAKs56Px6qqnCaRotDvgXPLSlpVYnJnZyAdrihRT?=
 =?us-ascii?Q?A/eDiyE9CDeUhqj04HhN/q6GTWa6j6rgQw+0/dxOgR/X14D45gpsocbbkVyg?=
 =?us-ascii?Q?a0MSq/H0zfyWw8+j/jr34TTi2E/8gyVAdSwx3VOg+G1kxRjR4kU9P7cLWAcY?=
 =?us-ascii?Q?I3dyp5pM26GgO8oA19PqaG2CoVhKurrlsz4SGwlV71FphgcpRGqy3WnKxzwc?=
 =?us-ascii?Q?a09VLMI2ISETyYmP8UMwr0meieuA8FDl2AwbdZDS3z0blGmZKgjOGVeBlXmO?=
 =?us-ascii?Q?e2R6Qycww5i+5c0xUXT4ltSmaX1y/GvUQtQ/uVkyqcOQ54tmkAb/iDUib1Aw?=
 =?us-ascii?Q?2FhgNqwavvZTGr/UYwugsKXGQU0ASbi5woStZn16a4uJ2OoKGZtmgyBcvNBf?=
 =?us-ascii?Q?ofXgbpeswI0iS546/pZooCjMZmddWV2RyQO4vDK2SBxWRO3toc5/lkkj3wEj?=
 =?us-ascii?Q?gAdEM1qDRlbyWw+I0hTF2+5eq2z5tW2oXdov+feC70vM6lneDWhdQcHs95YW?=
 =?us-ascii?Q?OW/D78bKB8z8E1+XA6wDL16AvgfluG2sPyJ0a3QFIEsAQi8x9qWVuMNhuKcH?=
 =?us-ascii?Q?rOyP2rdfvFDaTeGzMea2cDvvHRXmtISe6NFEciD2sPD9pB/sOnkb1YWNLW6f?=
 =?us-ascii?Q?sMhsxvITMPr+PTHV2FC3THBXUV3fRK5slArlKdX1i34mTI9M9P7ZLO2p0AD6?=
 =?us-ascii?Q?dUN9KzfQFpA1D6PR+KY4pjHjIsKQpO820xrDCV7PTvVwtJc6RdEPxL3HTPDM?=
 =?us-ascii?Q?fsZ9kaaJU3TQfSr77qB36T0Bccc2lpkoCCKZ6eKZ9awmb40umZgeJmBcTVar?=
 =?us-ascii?Q?g+8WKXfhDcm9U6GvmX6ZoOcnSf4QTEk3aKRgRh3aYMlYVA4/3MCGCZd1Kxsz?=
 =?us-ascii?Q?GYzz1zaqaQLcDkMTsYOUHnjYc1qlThfJMPuA10ENujRa+qX0Zo7FKE47vhVG?=
 =?us-ascii?Q?CJTX2z9h5eOlR8fXHhJwvmNIa7aQm2LLZZnRZw/xgvcOyQNfBL/7qpuDh7HC?=
 =?us-ascii?Q?lmkWqh7mY2qGnUMy6PGXVyvL2CCUqFwoT1oV6oJSHGj0JZAud9rAFFO9xzoe?=
 =?us-ascii?Q?1aS/SGZdu14jof6h7kFA6Xceb3fiinFIEnRQlxlWEymX3Fm0S1AcfDbpZHqU?=
 =?us-ascii?Q?x/IiAtdjl7ig2KYqBrE/INglsHLi+39PNJOiBKvj3ibfauXuKQT3Xb9ONeW9?=
 =?us-ascii?Q?sNIYFkf6EIGrSXxkBUc5isHHj1qVZaXf535mu6puYZfBsndbLFisWmuRQC6t?=
 =?us-ascii?Q?uC/hQVsqJUi5kuOQMYD+U25qvT0JdioNDoiLkPukOy466tYqvYm10vPzRA0F?=
 =?us-ascii?Q?y1Caxpqd0tvAAq0Qs8+fzBnxvzIrNRASxK/OvaqYMRYMfov33K4P3nirWP2k?=
 =?us-ascii?Q?+KkpzTWdNA=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	hMMmtvJ28eVaFuCQeNRuzVDwjepcDl8XUoC/MrkwyytOHHeH2ufUSiHXX1jKudw40XRABMhtts/UWQRBNgmzLvHbJx+rUKS4BjVB2f8sAG3c2bMtlL4t5g4GDNiw0lT2F5HWj8DXpKDl5ta9JAxEk5svN0n5KFY4Xu3VNvQqKwwVK9pGUI+YAQBsXZccrv3iv/tALzUHhRRx0Uf0DDjZxX7VVKHfwtT0a0acQhMHiG4HDEV8XNoolcK2qiO1FQxYSvRiMLrQYXiXhtRMXDEXJ21GCOb4YQGaSIAOXcGm1QjeTwXxlm6J7GSlI80xnzn1ManfQBdb9Z1lDOKkl7AXMQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	VXkrrhlzdFd3n3BJdfJ/tSSmv00adjdTkENaW44Z4feSRLGGIqe+rfW3s2NxxBURgrnzsjmeA9m99AAu2jWL77wIxdsrJsx94aZVyq7Bk7eGV5x33Q1bXIWpJm2/B/q56qQaDTkZ98UrS6+XW6YRuMFAeaj/A8aEECcxEy6UjxPH0+HjTS6JbTBLQUT/zhOxudGcma3Dw2M/qB9HvaWUc+pZmvrQQhoPZmN+Rx6xfOEYiqxEYAMUcd7/6XKb+5W2SmYtlkCE1DaYPfU8zDBmVe+9GBrcRj6bH5LUGNaRBRgnr4hCANeNa+cSVXc8wwS/fQJngdCVAm6blaPv62O2ssi4fwpOW/1Mbch07pQ4AS3R8TEP3ugJTO/oIJj+FRJTaFqoaovKQ2oWp+hI3I523Cb6OZ6RDX9gU7OJM6D9AV8VLYl5HXlgRJ/hpPUngzyhq8nkQPH7FdIAFKAjqi4FbxQv/jWn6FuFwoGTXqX0lhVerdf1kE7TZgXM0jLorZgWkV0/md+zcfFNQn655eKqvtuEAellODMknHyagdu7DoJzFfBf0BW4W0YBUxcJ/ejJxBQ29cdTq7nW3Y1kgvUyQYwi/Wqyncv89ghi67VWMpY04D5RMwQFlptJghUTPs43
X-OriginatorOrg: uwaterloo.ca
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c031934-8f66-42e8-c2c2-08df5bc86a76
X-MS-Exchange-CrossTenant-AuthSource: YT5PR01MB11875.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:00:44.8498
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 723a5a87-f39a-4a22-9247-3fc240c01396
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5Pl26901nbD4AoyvzZ0pzD6At00Jn0e1mcawfp2a/yNck3X7NYr8OPFkE1LObFWiL8g1pbSlUULJHpmsG+dmLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT2PR01MB526277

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

