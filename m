Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910649;
	b=O6bXHhZkaaZyIW6jyBATFw/lmmYI+2dHSYbWBoEgC5Z/OTqulkE3jSTKXyoiXEeD/NU+
	 V/dZ/fbvEljG1YDE7WRGwgY38sTeGxo4w4QDC0omekAqB5ZhZso/tTUghwHvHA5jnsvlv
	 BOtlUOF8dFvIlcdJSCSNqVeu7x+uRPZK8IQ4Pc74fPNw2YTjGBRMh+Lj/H6WtFEkXCfxD
	 g+hgoe5UmnctqbqYIdT1L8gtWP8MtygenSCHRbv2RWSSYD0R/bbBdMdgyQhvYLuTHiy/P
	 H1ZLgn5yJnu5ljvGo4iUSHgLoBqZv2ew3JAL9i+1cScGBGbNng46o7U68hWwaYEtGFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQHQdShaiygDHSNTSOJrNaaxF0Z1nuB+Yu8DiQ5rb/Y=;
	b=FToOSSow0ZckMLglsXtnZNzalSEBmTDeZVNyMglNnps4C6vJD/6itG4ICvjry27N6OJE
	 tG9S5SjKlFKfSgYINtALg2yhOXaIeQ3vvyc9eoKBF9ednzg6NbIoCvVmJCx2yyrXMWlFb
	 u+BhOaAvGRHdyFNECo7+Hc8KSVmNMCesRt3ZKfTaJ9gxDE1Q4YE5X9rj5YMTdxw7fOhGR
	 hCtx7MnfC+TT+Z3oi4lFkRSY2SvPNonb5QarQWJZJr22NpHgp4+FCN6bu2lRNEALMIO4A
	 WO4jD9nEoqhrMd82UOBvGPuzyM3ACOPjj9KFFSZC8on6svjfjX2C6sOzu+UfYwftFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HsXueSfd;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29D9606A31D
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 13:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HsXueSfd
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-486f013db83so742830fac.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 05:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910647; x=1797515447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQHQdShaiygDHSNTSOJrNaaxF0Z1nuB+Yu8DiQ5rb/Y=;
        b=HsXueSfdPduez7CEZxmk2xujNeTRCVJ4uZ/rnVTMTOPWYcs8a92pnoE0fmwraQ4VuJ
         4uG97DvyeS23omK+QEQP2mBEQRhB4MR42Y6CEEd3Az4KiWF9VZIVuGtTRLAqIgo9Nf1j
         RA3389RHXW6+skE+t5WRs8uztk/VQZLs1Pt2L2Uob+PfEaoQ51SjAfxHQqq4/JJL/NGE
         vEwHqpdgQo/71E+gYB/SwOMuU4Ev3gwrY4KqGWwONPwGY/09NK3krC8mk/N1BSeC3BDO
         XwrersXzQ1WWeL5xHDd5X2Kie181Ic9wJCULPS2YTymSTe8knIateppf4wtFTBpZYJDP
         4RRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910647; x=1797515447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQHQdShaiygDHSNTSOJrNaaxF0Z1nuB+Yu8DiQ5rb/Y=;
        b=s1+utCrqikmOMkzCZdl2GZOEBlQJtCsFI0VE5li8V+0hd8tINML2K0jXkEF58Cizbv
         cbnn9fJsGfaiiosUrn6hxwJ2ZPQ3qFhoOC+Blj1cCvOi06TUuE6QQiY7ZKkE66HwSL4B
         UKBSTWb9HrjHj1n+Y/4abAjYjmS3azdvOaZaiwpwY4Rw8nl9XtZBsxMgrGe3rmH3wIrl
         qpwyLBcJ3REYG7cfxhJ3eoJIKlsL7vW1CGSWXsarM+xd1F9ebgXtkOBp8xwqwtnSUgeE
         yqZd/o3ItJ2BTQpNYXMiZlU8+cSqW3jK9tTDaHwUuW8acxEm1N7thOJZll5AQwQPBs6m
         xANA==
X-Gm-Message-State: APuU4Z8YNlxgie5F37Ih4XRLFOtx6cmmPO2UpZLCL7E9+6DYHxJlRVU8
	UUfPVAemrYT9WimpTctQuLlOFdBmjFXKsRluSj5W45f3BYk/C2r3qEOGMQMqBWD2nXs=
X-Gm-Gg: AZFdTZfqY4HBpBwXg5fyBLm0RhVwO486IPaDfQVn87iUErkiqfcBxl1Cq/8SfcSoJQl
	YmdLHFVA7DP4OFimw94bGN7aWvjyUs721LIwK3TvvxYRRAXfeSg9yzj6xbshRth2Co9SCyn4/3M
	YeOTSH0CID5mRLPb4m820425zXDmQL+0/EQsrsVtMsTmRb3xNvQP8bEBSQtUnzU7ZT0fGs8OcnX
	7vksXRR0b7vC6qFfb67FIyj2E5/pmCsYRgKfxeltd4sIEJP4i/0tG/OGahCSNXtn1RGSTu1tF36
	55gHT27UsF44oVkIzzWTc+OpHTHGP5QMcgRVoNj+8AVpAmK0K338AvlEg3UaEAPjKYC8IsQGhXi
	El7DP+MRqaAQc/CfBDfoISt/MNOrOHWQZgbFfUt+EhdknL7z6QtBKdNXVYiwyv2fi5IWaC2m91g
	NEp9LGwn/PM9Y/fAIRYlJ0vHHoNAcgT0yOWj+Fq1cWjf1bABDlGVWpOETMfY19BCQxDFjVSZ8Gw
	Tn97xcxjVYYn7EI9QbP7NzahpeAoxrD4F/N403Nbf9IwtCHMSgu1u+XCBGFo3dVepSGBlHa3aZH
	opmNFc0phDbMy3RamTljTX6Pk82jmUOaLBeOtvS+MUki/7z3wt/wswoaqNLTnG4IwJc58Il2waT
	QOwniQyiVIo2n4e88ZM/frK2o6lFQNr1lp4zcADRdLgIM1oWpA42V50eEXg==
X-Received: by 2002:a05:6870:d95:b0:4bc:f742:2712 with SMTP id 586e51a60fabf-4f516fd257emr4271231fac.52.1796910647634;
        Thu, 10 Dec 2026 05:50:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm4241446fac.11.2026.12.10.05.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:46 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 2/2] io_uring/memmap: fix non-compound alloc fallback with memcg accounting
Date: Thu, 10 Dec 2026 13:50:42 +0000
Message-ID: <20261210135042.1301374-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210135042.1301374-1-axboe@kernel.dk>
References: <20261210135042.1301374-1-axboe@kernel.dk>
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

From: David Wei <dw@davidwei.uk>

Commit 68477e4c562e3ec1333f64e010d75b3a257e7997 upstream.

io_region_allocate_pages() first tries io_mem_alloc_compound(). If that
fails, it uses alloc_pages_bulk_node() to allocate separate pages.

The bulk allocator does not support memcg accounting. __GFP_ACCOUNT is
unconditionally supplied, so when memcg_kmem_online() is true, it only
allocates one page. For a multi-page request, io_uring treats this short
result as failure and returns ENOMEM, even when the memcg has enough
space for all pages.

When this happens, fill the rest of the request with order 0 allocations
via alloc_page(), which support memcg accounting. This maintains the
existing fast path, while fixing the incorrect ENOMEM return when memcg
is used.

Signed-off-by: David Wei <dw@davidwei.uk>
Reviewed-by: Gabriel Krisman Bertazi <krisman@suse.de>
Fixes: 1e21df691ffa ("io_uring/memmap: implement kernel allocated regions")
Link: https://patch.msgid.link/20261001181752.537767-1-dw@davidwei.uk
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/memmap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 013a5eef72d7..5948a295b944 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -157,6 +157,7 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 	size_t size = (size_t) mr->nr_pages << PAGE_SHIFT;
 	unsigned long nr_allocated;
 	struct page **pages;
+	struct page *page;
 
 	pages = kvmalloc_array(mr->nr_pages, sizeof(*pages), gfp);
 	if (!pages)
@@ -169,6 +170,13 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 
 	nr_allocated = alloc_pages_bulk_node(gfp, NUMA_NO_NODE,
 					     mr->nr_pages, pages);
+	while (nr_allocated < mr->nr_pages) {
+		page = alloc_page(gfp);
+		if (!page)
+			break;
+
+		pages[nr_allocated++] = page;
+	}
 	if (nr_allocated != mr->nr_pages) {
 		if (nr_allocated)
 			release_pages(pages, nr_allocated);
-- 
2.55.0

