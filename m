Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910647;
	b=i9GUT5bhIs8fVbCjtM20NViUzkEctFOEkrsPk8xrhLitMczF1V5UIK/jQQDg2yZI8nJ4
	 bdu8ZEV6GiTdsh+lxVicqyeAkpF+QVPz4dJXfdmEFLK9s2D6pG5HaBDTgdrl/l8XfyGMO
	 0JlAdI4F5tIMFg8uVlwnoyWHhu/IDdxV+ilMZA+NcFpo30p/LmJstntAoal7Lo64g5MzL
	 fTueoISm5U1Nb0VzCj1xA1D8DHJlBcWpvg/f0eYsC2m9d35eD2quPb0joIEeFCUUtp5fD
	 8AKyyF52Q85d848BUUWiMbeuS1wc0IFk9RlM/JDwaRVupAEXUZWmKeo5EHi/rXWjerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXDOSGWzNfcQNIQfdNuJG6S87fD56uLvn6kmXf8uiVA=;
	b=FrEcSq8AABohpM3YGXTntFMJQszOQ+7KQxqrZwu4YvRJPkk9tau3z82ZpF+/RefEwt7r
	 7DsCYaGO8UthQiy6lF1uuVXgX/BNeQHwYO0K6PWrkEOdOBgToWNfN6rtR2FByeN0fsMBS
	 i64nGxpYNBcPNa1Gs5k8CY79J4KifOTAzKf2I2ki3hnrjwqv0li3fB/PYp7G0BZvo9pvw
	 LhVS3S82gKB98T0o8pDGreSYoD7qPui2fQJ2k6OxGniDOBuEsIimO184eH4KAwaQonrHU
	 bOLresH0k78/8qAD1qBrVxkCxU+Qf45Llsrm9ZkOH6xbgKeR1jKOIx/amD332+OX1wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CBflsBb5;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB819606A32E
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 13:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB819606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CBflsBb5
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4b8587b395aso1373840fac.3
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 05:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910646; x=1797515446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXDOSGWzNfcQNIQfdNuJG6S87fD56uLvn6kmXf8uiVA=;
        b=CBflsBb5LWbnVVXVWv/OcQsgMvuKS5bTD7V7d3knFwwPGutoJ8w1mMZgQyBxeLNOm5
         0hm8s0bPwbU+4J+geyQPf24GrE3jRqG8eFLX6E5s7F7+yMuD3Xh3FxO9JDKjdNnYjqVU
         JGfK80vXDC2HKzmCP4TmkhGhH/o48c41MbfDfTxRK7jTd0F/bpfZjDJ2e5SqJkLDH/f5
         F91NQqpiLuC5LuMMa6CPM5NavZ+g9gH2CI/Wsy5wpCKzLM77tV5kwSRMxLufVGyomv78
         +S1E30y9whcSnryldph+tc8Vuy0i/nCex5nLiB1JGPBWCJdHEaBjfDOTZFfSo2UqBOm+
         AdSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910646; x=1797515446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXDOSGWzNfcQNIQfdNuJG6S87fD56uLvn6kmXf8uiVA=;
        b=PntrtV9a3tTUAPgo1/ESVID/iuXqgqa/Cq86tPIWzyGw0uz+5ODatRPsDW/9Z2BFIq
         tNoNrEgvip7CADzqwKKRPy5MAEbeSlOHvx10I2gRDPZUtx4bDW81GQf1yXn3x88EQWbN
         BJFPOgljbq0La+XY5XPRxPx2d0mACgH6n88zrwJ+BCfw8Qj6OLQzLuupLkCuvV1wjuVt
         TpR43WA0r4QMICnxZmzeGgvfymKex5w97c472zN5aYro0A34TsQqoL+NvKhgU1la8ykS
         w7inZ/YYVY9V9TRjSyxH/hUTarK1JJ+UjlX2vUB5UMFwQxA0eezw84/6XAyZ46SGXQSs
         VgcQ==
X-Gm-Message-State: AB4q+uEtykKFMOYEFPHDbuGcPKXlsR+hpavmdiOAHIABEdBJrXsHN+Jh
	W2eZRvBsh6Lsx5o3Z7fFt4sO4PjoDJJZ1DuSYNtACP/zB153mO+aqCYHTzFvBBhbl9U=
X-Gm-Gg: AZFdTZfnS3wplriLJk+hXqTywlDFw6T9KZtNicTPCVtvnUZvs295YwZMk9VDEGYD5S3
	tkPLVgqbPqCpSpb+9Fl/30dg8HjzmF8TEGY42KerO4lwmAhrg7rLeNRONSfyTSX+24XQ8tGzena
	mk/VEMJdWsk/dA+p5n9/Ao/6rEimk23yQ1w5jrDIw5iHhIlTH+gv9kbQrFqOCMcB65nkyB3PdXj
	tqWrIgZdm0JEEh6Zt+ysR6WIUx6FaHLghRQyUxz2gKk58soQUX3SaINOAtJQ6yf6Bisu5qXr39e
	6wu/3neu5j0PVQiLIB732m8mqNlRn6ecLGrqyu2rrb6YnklrPZ2L0GjEuQzAHejjRE/fffUcnNr
	Tu5Npj38KW4F19LWc4VeCSnVMPlWhC/gIN/qX/vR8v+Z4VmOChzMv53/2dDl/70nWDcYLqLVHEn
	vJpILY/Fofnrpxo8sSEKXWnanFR0v5G/7DXoZk5iw6hdYlZ0pT0wA9XEsxX0kGuwAZYM0WX0ODW
	iTbzbzd60bfM2+/VcYD4c8QX+gn1OStsqd5VWJwwzQAW3PeXLv3QyRBcR2riNjNHwy/1BDnljhT
	os33y0ru9lRI2yzpNkMILpFLdo29+fBts9uxsZgTuS0hHNLP215KxHtwm2WWnfzwGPGAf+0YqP3
	NUi9Zl++D9KWYunKfRjI0UvrpJ1aM/CbtTuki
X-Received: by 2002:a05:6870:21c7:b0:483:cb42:3979 with SMTP id 586e51a60fabf-4f512dcd5a7mr4908857fac.17.1796910645843;
        Thu, 10 Dec 2026 05:50:45 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm4241446fac.11.2026.12.10.05.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 1/2] io_uring/memmap: return bool from io_mem_alloc_compound()
Date: Thu, 10 Dec 2026 13:50:41 +0000
Message-ID: <20261210135042.1301374-2-axboe@kernel.dk>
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

From: Caleb Sander Mateos <csander@purestorage.com>

Commit 4b25b75c30d90a2ad45eb6c79d4c71fdbb06bb4e upstream.

io_mem_alloc_compound() returns either ERR_PTR(-ENOMEM) or a virtual
address for the allocated memory, but its caller just checks whether the
result is an error. Return a bool success value instead.

Signed-off-by: Caleb Sander Mateos <csander@purestorage.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/memmap.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 3855452f48e2..013a5eef72d7 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -15,26 +15,26 @@
 #include "rsrc.h"
 #include "zcrx.h"
 
-static void *io_mem_alloc_compound(struct page **pages, int nr_pages,
-				   size_t size, gfp_t gfp)
+static bool io_mem_alloc_compound(struct page **pages, int nr_pages,
+				  size_t size, gfp_t gfp)
 {
 	struct page *page;
 	int i, order;
 
 	order = get_order(size);
 	if (order > MAX_PAGE_ORDER)
-		return ERR_PTR(-ENOMEM);
+		return false;
 	else if (order)
 		gfp |= __GFP_COMP;
 
 	page = alloc_pages(gfp, order);
 	if (!page)
-		return ERR_PTR(-ENOMEM);
+		return false;
 
 	for (i = 0; i < nr_pages; i++)
 		pages[i] = page + i;
 
-	return page_address(page);
+	return true;
 }
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages)
@@ -157,14 +157,12 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 	size_t size = (size_t) mr->nr_pages << PAGE_SHIFT;
 	unsigned long nr_allocated;
 	struct page **pages;
-	void *p;
 
 	pages = kvmalloc_array(mr->nr_pages, sizeof(*pages), gfp);
 	if (!pages)
 		return -ENOMEM;
 
-	p = io_mem_alloc_compound(pages, mr->nr_pages, size, gfp);
-	if (!IS_ERR(p)) {
+	if (io_mem_alloc_compound(pages, mr->nr_pages, size, gfp)) {
 		mr->flags |= IO_REGION_F_SINGLE_REF;
 		goto done;
 	}
-- 
2.55.0

