Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275050;
	b=QA2trjwecwHXENWtqG13TjvkGuNGaTeMRhuoJGgZfNqyD1SBXhKp7bNDVZrn5R7CZ5T3
	 pugpdXsUt2OGl0ASLT7CbibdQ2jFFgA/t2+fKp253LWAkNDZPDVSOmKGf9R97NhPB3gvl
	 fVL2Srgo+6SJne3WbX1sjK3VPNr/9YV5qSmK0qw5I4uBdyHmnOv+IqPYr/mvb3jrgD/Ym
	 qRGtWDsG7hl41YEBbN/pfRpbrATdBAgao9wgQHsyHYlP/b3BUnrddLs/a2GWjb83Adpdd
	 huOH8S3IE7UdPe3XhVc+9t5xj+buUjoK2fakRsJtbhQum3/5ZhLcRPfjN0CROE/ljLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275050;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=srWpXfrCcVsCl8Yi6+/TIn8Xbeg9Jt2729G/q6+BDzs=;
	b=sMzIpx5i6jZHivJ42X6OAQuR4G9IVPPAsSoBOiYo7JEMKx0IdlWt/XpqnQrBIvoxTvRP
	 u5xKpIcZs6PZogPZdZ3lTp4Qf2veQPZFNTKKUYrB8rZ16/zPQbkkwJqIHkiwJwmuwSxoS
	 7p9vp0LLsD+p0Vjrwb2GYSIfuG1Bx8AfRk8aSgZVfGt/yrXvSLHhkJdeu5VoDd3/iernl
	 BVIeTW+5G0QHf/Ka4Z66mw61l/gpAgNhlf1h1M1gNaQVRHvgiULCHqpu/OqzOp9+x6dMM
	 v75z0XlEEXfJK1nzcb+5+dzEEGCD1wyS7xwZg+oJVY9ZqH7vg9Vig1dni+uckly2n0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=lWBtDOVM;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A40606A322
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 05:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A40606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=lWBtDOVM
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261203051721epoutp046018b31fe44d50b0995a9fe201e3154e~tpqIEjRYW1647916479epoutp04m
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 05:17:21 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261203051721epoutp046018b31fe44d50b0995a9fe201e3154e~tpqIEjRYW1647916479epoutp04m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796275041;
	bh=srWpXfrCcVsCl8Yi6+/TIn8Xbeg9Jt2729G/q6+BDzs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lWBtDOVMCVyzYpM/wKXl2koZ1+ZAJy4XPgXi1hoaKtc3SlUrBH5QIYJuDsRhtSL12
	 VPi6wCgdED2jXs7FsRHbGqWvFPeCOabL7+XREYpIE32xFafCPB1xgLWOQTAWEhSj3k
	 Tjkt58+L0bqNx85dFUd12bnOmkgJ9662Gp6TB9tM=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261203051720epcas5p1556a298be707699898548d3dd03181b4~tpqH0CTyI0584105841epcas5p16;
	Thu,  3 Dec 2026 05:17:20 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.87]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jg2tm0WQvz3hhT4; Thu,  3 Dec
	2026 05:17:20 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261203051712epcas5p4c1e58cf6006d0e5e48c5487482eb8fca~tpp-jQwFv1676816768epcas5p4U;
	Thu,  3 Dec 2026 05:17:12 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203051711epsmtip1af0420cce29eafed8477b186f17f8348~tpp_2qbHF0613206132epsmtip1C;
	Thu,  3 Dec 2026 05:17:11 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: Bilal Hashim <AeeSec@126.com>
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] io_uring/dma-buf: reject dma-bufs larger than UINT_MAX
Date: Thu,  3 Dec 2026 10:45:52 +0530
Message-Id: <20261203051552.2611770-1-anuj20.g@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179610714926.42980.6300011710027404841@126.com>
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
X-CMS-MailID: 20261203051712epcas5p4c1e58cf6006d0e5e48c5487482eb8fca
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203051712epcas5p4c1e58cf6006d0e5e48c5487482eb8fca
References: <179610714926.42980.6300011710027404841@126.com>
	<CGME20261203051712epcas5p4c1e58cf6006d0e5e48c5487482eb8fca@epcas5p4.samsung.com>

On Tue, Dec 01, 2026 at 02:39:09PM +0800, Bilal Hashim wrote:
> Reject dma-bufs whose size exceeds UINT_MAX during registration in
> __io_register_dmabuf().

The block layer already rejects this at registration, in
blkdev_init_dma_buf_io_ctx(). Adding checks for block layer
limitations in io_uring is not a great idea anyway.
