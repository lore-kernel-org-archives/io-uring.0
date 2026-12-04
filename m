Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370190;
	b=oetBE+xNgKCkkdTYEp3VZ2LyTaRBvg/BfD0jrkGDzgU/ni7GomxZpNPQE8p0lK0c698N
	 57Rom2xTUUYlhjdwhVberbUBEXJ9KLbjyw7jCOE/KOG0QCzkBxnX5uUWjiYrv1jl26ML7
	 GppvUUK1K0QergbFebtWQAYgM/MM8yZ4h7Sx/+2oUtGLIRisOfcYLt6dpY79q3iPfw+r0
	 EwekjfCiUOf6QgmWdOpLw4QxINA3GVjqdEGQW1otq/5waekQmP2HzYrdPzw6f1+Du1kgM
	 qQLzW77npHqsUgOb+V+BDBVPVC6QaaomtihCXPv5P1KcUu5t3DgyZNH3vp9BylAbIUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370190;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=vOPIU+IQrk1tyPRW5uxiTfzstRqhT3wR9z74ZDkLNYA=;
	b=hE1oUV+NSXNwOmenzB9T082y1zZQxZ2O3Inqp6fH8bjA8Lp/OGyZBoZsCDvGYbmWAxPS
	 pGUPlzFaZTHpxqEYj+BEJBQt8FlINxpfSYWpaq7WwsH5dCtn5oaaKF/b5m9Rx5Hs+XU6E
	 6/ht3zBZcSxsxhLkXOw+xYruNFSSgN1IBT4bLhkaRtEiYGsj1PdWR5SRgUNUVak1pGvGj
	 yH/DGUcW/jmnwzfCcowPGlUeppZtwh8popsqzNp/Ho8dN/hlzfuAPAEAGhFFWKOmTPdfy
	 r04D88nEapCG+PSR5HLf07XJZ3jVe/RqJTTXmF8XAyOZSkk8aKt0jebz9wli/nzrUaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=piJ42Cdt;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A0C606A6BA
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 07:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A0C606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=piJ42Cdt
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261204074307epoutp04771f1edd079de540888e2bc322429bcf~t-Srnmoe31826818268epoutp04S
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 07:43:07 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261204074307epoutp04771f1edd079de540888e2bc322429bcf~t-Srnmoe31826818268epoutp04S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796370187;
	bh=vOPIU+IQrk1tyPRW5uxiTfzstRqhT3wR9z74ZDkLNYA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=piJ42CdtuLJLORRSizwZbhImIcIjDsvguJ9pbZTO/qxhvxsw709F4PqxPoKbnZsOV
	 0X2LkPUIW/XHDqBKCqfwh9bWWHC0FCipAaCZ694LWEMbRsA/aoxGWd/wlZ7SH1DCgo
	 FDJCW6BPGaWtn3r7cNzVyZNoxUkPCOiEpJO6tIik=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261204074304epcas5p328ca1ea9538fd2fa0531fbe432119e1d~t-So1H1jh3006430064epcas5p3m;
	Fri,  4 Dec 2026 07:43:04 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.95]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jgk4R177mz6B9mF; Fri,  4 Dec
	2026 07:43:03 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261204064444epcas5p341a59655d9c8e82565f051f8d2f999df~t_ftIvQOg1697416974epcas5p3S;
	Fri,  4 Dec 2026 06:44:44 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204064442epsmtip20e0009285d2e03a0e2ae5890d2f4b267~t_fsGRkAC2442324423epsmtip2m;
	Fri,  4 Dec 2026 06:44:42 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: Yun Wang <arsenova@a7snv.com>
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>,
	Hao Xu <haoxu@linux.alibaba.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>,
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] io_uring/rw: don't retry dma-buf requests that fail
 with -EOPNOTSUPP
Date: Fri,  4 Dec 2026 12:13:43 +0530
Message-Id: <20261204064343.2668485-1-anuj20.g@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261129183214.3303492-4-arsenova@a7snv.com>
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
X-CMS-MailID: 20261204064444epcas5p341a59655d9c8e82565f051f8d2f999df
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261204064444epcas5p341a59655d9c8e82565f051f8d2f999df
References: <20261129183214.3303492-1-arsenova@a7snv.com>
	<20261129183214.3303492-4-arsenova@a7snv.com>
	<CGME20261204064444epcas5p341a59655d9c8e82565f051f8d2f999df@epcas5p3.samsung.com>

On Sun, Nov 29, 2026 at 06:34:03PM +0000, Yun Wang wrote:
> Leave -EOPNOTSUPP alone for REQ_F_DMABUF requests. The flag is still set
> after io_detach_dmabuf_map(), so io_complete_rw() can check it.

Is it worth special-casing dma-buf in the core read/write paths? With
patches 1 and 2, the retry is bounded, and this only avoids a retry on
an error path.

dma-buf I/O is still new and will gain more capabilities. If a future
path returns -EOPNOTSUPP for a nonblocking attempt but can succeed in
blocking context, we would need to revisit these checks.
