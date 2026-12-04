Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370190;
	b=M5GR+v1+msDmHou7N9BHky1ShIjjN4rLR5cXlyzJwMHdlIce9pN+IFLMjbDq6OyQCzHH
	 mHM2MxR8s7wmrItUqCgiAMnYQ1wPhaKbu23nRnp9I5yl4UTmWAk4bXJDXVuSK8mOGBHNL
	 +GVnqE8p5jLKB4ffuAZvOkFTZ+Cc29xPAesSlINX05TCqIZfLqwG7jJJ0bduOrc7yEs0k
	 LMjFLzgFiiuadDPgjfXIZBz2HAk508f1O2jW6Vz8UoFqwNKXZTBvvk1TPKi8EZtQ+tGOC
	 ZpPsUkgrgZYjS0PnJ1TEzcQDkplCVJvV1J+ICFIu8TVixN8h37CYb4A0DGtrCFAJ2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370190;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=qwJHAKdQp73bahtzQD+Pw85HwxyPx7qgoAm7GTk2Zj8=;
	b=zjnEGanjgvAPrztlJPpU8isTTjvbLLLLlWDRRC98/XJoZwo51G2rS1HrXLCFZZHQGEfn
	 o7YGzOqqkM5WkHbmP5TRhCvTz7LjdLD0RI4zTUAZ5Mm4qT/V+Ri1ffxBykLXA+JN31n/0
	 8hlYaR+0UFB7vb/YhF1dvgwziYPBXh/GiwwOQ8zKmjOg3SP57Jv3BAA+OUDaIp8NyBj/Y
	 m9+u+0mVTyVMj04a5e9gIyF45CiBQlc8+nKWa6Qmw+pFafOQ71zqg+Cq5Vt6+hWQPf73x
	 8sDETTEZ1jPX0N0hoS5yXF/BYuDIg78SvVA2oTpJm6b6tbnjN91mCC0V8TCkmAtuGXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=fAtWSAlG;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95960606A333
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 07:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95960606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=fAtWSAlG
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261204074300epoutp02ec96b88e661b7fc01c9582acd9835f4b~t-Sl2M7ot1285612856epoutp02I
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 07:43:00 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261204074300epoutp02ec96b88e661b7fc01c9582acd9835f4b~t-Sl2M7ot1285612856epoutp02I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796370180;
	bh=qwJHAKdQp73bahtzQD+Pw85HwxyPx7qgoAm7GTk2Zj8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fAtWSAlGs+F57S6VlWRUzf/HKOAMCDo3nMARrZ8YkT3GDq9kclaS9BEMw7A9i5K6Y
	 ocZ//GIi+bXyNAUouug8dR1bu99eyimz52brf4zrb1xLgqMI+JqfLC1KHIHXrOvFd/
	 ppN/FRVwSkgTZ0C8iKbilVVSApTXsdkjRU5S7zIM=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261204074300epcas5p2c9225ac5b2fc4e9b8131397a33e95093~t-Slh26ZD0479804798epcas5p2A;
	Fri,  4 Dec 2026 07:43:00 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.86]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jgk4M3vxbz6B9mK; Fri,  4 Dec
	2026 07:42:59 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261204064341epcas5p1f7e5cfe690bbaabe97ae1fe5f69e2760~t_ezN41SW2827828278epcas5p1I;
	Fri,  4 Dec 2026 06:43:41 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204064340epsmtip24209135074b2804056851e00b1819c52~t_eySRT5o2239222392epsmtip2F;
	Fri,  4 Dec 2026 06:43:40 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: Yun Wang <arsenova@a7snv.com>
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>,
	Hao Xu <haoxu@linux.alibaba.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>,
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a
 request
Date: Fri,  4 Dec 2026 12:12:43 +0530
Message-Id: <20261204064243.2668383-1-anuj20.g@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261129183214.3303492-3-arsenova@a7snv.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261204064341epcas5p1f7e5cfe690bbaabe97ae1fe5f69e2760
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261204064341epcas5p1f7e5cfe690bbaabe97ae1fe5f69e2760
References: <20261129183214.3303492-1-arsenova@a7snv.com>
	<20261129183214.3303492-3-arsenova@a7snv.com>
	<CGME20261204064341epcas5p1f7e5cfe690bbaabe97ae1fe5f69e2760@epcas5p1.samsung.com>

Looks ok to me:
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
