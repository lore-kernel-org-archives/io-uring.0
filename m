Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893734;
	b=t+l5AVWiJIYiCg7dB0RbDMJmQPqNaYgnbIG880wIVzFchjaCvA2GJlyic4OewvPRVeeg
	 9a2WnlarYPom8qgHgZ+D8o7PPFp96UQbbw2j/ZUytifZc8aVkAvm9PCIAYXx4PnJEyFmm
	 P4ojsiK4YTkzUynn4QUVpp2zK1b0sAXAhy5lHyrGp1713dAEXUWSTxvyTg976+AuiRgCK
	 xsIx9w2FXfa/Hd8/VIlhPltQifBOdFFxoEF5VpRUSnr+YXi9s2F9DKrliGDPn4p8kDlEp
	 30lgR6yQ8EPJnN9B9CiK4hIEfXfDRzGHwAgEt//rVs10Wf3ll3PNEYSN8fRs6jqJDKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893734;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=pQubsbD8iX2V7M1ETqB6EBEJTHtixa/sfmFVcqCPrX5Eq2WxN3VTzVbfOdudok8CZilm
	 W6qg8JEZ4W4BngsQnB+fYLeno/Imd9/xk5pmKWVa/FsbvrBU4TjBhXik9c1XGqKxooQVl
	 1q59sf3XuRs357fnTTm4pHYjYdRJwZWkemLCXBJQxqQCZanJbV4+bosrueIWH/uYXzFsd
	 ux1HBLrdgiCwOID7bqdkU+hLeX9N89Vsuzx0FSAGmXzNixbw81bCh5uGstWuHJz6g79I3
	 ExCtBU1r2nDv/yRNSisyLNgJSyrGMrxE2lKArAynudKlT3ldXplXzqeFzxa+TSiYuTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=GxuuMqbl;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b="s49hI2/e";
	arc=none smtp.remote-ip=23.251.234.5
Received: from e234-5.smtp-out.ap-northeast-1.amazonses.com (e234-5.smtp-out.ap-northeast-1.amazonses.com [23.251.234.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36551606A31D
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 09:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36551606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=GxuuMqbl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=s49hI2/e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893733;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=GxuuMqblIqcdQ+u8SyVerIjZ8HHjMMqVQqkfYFi6+7wAUdNYL2iAJHRB6CkAZwfR
	CkuTPc4+UGnuHKgnsOaCq4nhfy6sycUpEnb1Dq+H2V7/UCMZUN262IGdcqMReEn6ZdJ
	9J4IDW7lH3Ja7b9BQNaT2Oj+foDamp045InDsHxZSHfQzKpzNFzcSWiQ5Cu6PGmkNjv
	/I7Gmy2DEIIhDJzs8QUEo1B+3BOj/dfK2GRQOOzro6kdOuDCh8NahACiP2F/fVeNJNe
	L+fSJreN5GNhBnVsxeVxKNPq+80yo77Dg59JTZtRkubk82mr3wqB0T2apoVHwAB5c8p
	DqnbiXRyNw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893733;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=s49hI2/eiqZtG1TzCJAOmTVqAeuQ9vjWOkJLKL2UJG4K7SVCALhkfF7Sh72AIseW
	ccowQhuy8k6uPHTQvi//JA5N4qJhEKhCNSoEMkNGXFCbpOBhh/r5w3pHIrtoAC5v01Q
	plOad5/sP1GaDO/TkBnMziYiSHJsu3uD7l9GKrTo=
From: Customer Care <care@chinamailservice.com>
To: io-uring@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8B?=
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
Message-ID: <010601a25f3670d6-6094fd7b-3426-4ccf-9474-f5b7f8db8319-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:08:53 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.5

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8C
