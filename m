Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810430;
	b=FuRg7nZrpIa90LVMo/05j8Yzh8QYFsaUxOynfIYvwY7MmpKo2rCmlFz4kyipQTAKpWcy
	 TFaWic47q1tU224n8iyT03On+8pFBh7Se47PJ1Q3w0WdRFZCZ4ycXyFz5Dib/CN/WU3US
	 dv+AP6mrud1t8Ogm7SJSnbXVIWG1Os4pDgdr1qO20SPo26Ezo/0T2yfSin2g6qVcAev1Z
	 NBmIQF1gSK6yQKr8QkoqY8pH1Cg1SmClx8+CgEpMdHPvgFm0hV9yeqojxHE1VutD18Wmb
	 k/s7aBsZ1fVJc8iWuNL6VkiqZXesaf6zeC7n2DP3+s32SWd4ZUrB/I1f79TQmQlrUHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810430;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=ovheRZZrHZr7FWd2Diiu5t7ygN4aTHaj+76tFHJnIi0=;
	b=CA9jcsFQCHNLekUxhyu6KxvpLx2zz0/azYsfdofL5jP8MxlCtz4blf4gp3Kzi1vbCUiM
	 /AiXB+VcrhXXPZqiHeZ7aElGJG9UUPUgpN6V0M/OJQAhRmwcZwyFo/pxWIXMsOtsv+OEA
	 rbFLuKzZPp5+OlXtpbEji9Blmzb6DaXi6dQ0oBRv9Dub7mu/8gnsqMCsu3IY4scXXrx+E
	 YhrwfCt6vw2sewexR3JmFYB4wGgj1CpkpMEsh1DZ6Ri7F72rcXeHisW53xEMShy0NHoQ8
	 020mh76D4aN4x0zvzO1zuRofn342xp7G5Q7sOlEBB0v5Gkj0bRItGJdfDnVqRNBqOvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jtS7RCYJ;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA33606A68D
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 10:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA33606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jtS7RCYJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810429;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=ovheRZZrHZr7FWd2Diiu5t7ygN4aTHaj+76tFHJnIi0=;
	b=jtS7RCYJfSQJs/wXDYOIRGHfEawwpbj/uD3cgxTyf6G86cXzD/KV4YpaRxwu6pdC
	qO07KyNjgp5z7Xo2XDv4iZ5B80hAMYTnQOnWe+15g14D5kZerRreJtLak8QDfVHXw5c
	qQ5aeo99HCW9JFo+CRgOJ5rF4zC7ndv1euWj+aWI=
From: Customer Billing <support@mslogicmx.net>
To: io-uring@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8B?=
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3f539a-0c9498e7-9693-4b96-a43f-b56a13fc0f79-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:00:29 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8D
