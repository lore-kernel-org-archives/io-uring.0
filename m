Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199420;
	b=ZuA5A5+9V8Hqm/W7klyTCDzbimDzx1+8Kz7Hq6YOPGuR3Apoy9HJLL+dlMIoaxHmTZo/
	 V3Tb29NLIJr8dR6VTuofA0gWUXdy15HjHLT/z7AhUp9IgI0Ed/h6y26Mh5Z4BtQOsdmnC
	 6QD0Mz7vufr/VRvMu/ue1gAPLoYVdPODoLEzABVR1y+/40shoyyxnMNh1j2MDlgRIeTin
	 Woojrl6WqBXBS+7dRs0FbRhC9ojDNESlEDYB2d4Jid4MEvIuKCtv6thv8QzMVxGNft40d
	 HW4hK+fXaRJG5sYm7QnytolzupQY97i4eNg2iGlb/wRkxHiEUc6gNiIBsOXOKcfgW/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NOPj7p+K2HInVUBNCswJKBcBmWZjaDCzHDFZpoo588=;
	b=pAekSvVjtTX+gcCWN1TnGKsIfVuBDKPj6A+Dx2b15SUTL417HgwxzxhcpGAPeIVwr8fY
	 G+QPd2OMnqzjaR1IeYQHyTaGGbza9UnAC1jysI7+BVCT/s5xp3nG9qaxbAAVSlMNQCdPZ
	 2eaAFjgPlexL2pBvA1J1QoMEGPQDypcO/kUSEPZTDozd1dcGWcVL8UHVvetPqEgX/PlkP
	 PG+3QhQx6qB71uGC/PNemLIko3ACbowVL9qjHphGL/SwLs/FcoUgg60VAZ+nb6BSmkYgs
	 CUKQ13slkUuX4hTEBpiA+LRgtuBuczQDYM+ATamwytzdEF3Pk4+Zp2ThTtPBCjpsHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YiYMFYeB;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D02606A327
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D02606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YiYMFYeB
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ac9e15640so3019914eaf.3
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199419; x=1797804219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NOPj7p+K2HInVUBNCswJKBcBmWZjaDCzHDFZpoo588=;
        b=YiYMFYeB8Ae/vMHbbCQYAaV1W4optbQ75c1EEYG7ht3ByeGxvXP2J6nfgP+qIdi8w4
         rRuCbn6F4oWh+m7YI54XkEgccwyOxn489cxF7ZhKDlDcV5NIyhRWCmvZOq3ZedKT1vXj
         OfB/HChCFoO6GjKHjYYgAJLdSTrV2q4uwMR2m/FsC493MCgmCQA03Li81bstkzo539uT
         a90Iljj5OVzMx0Ga7mneYGnLKVV1MEdAuK4jvjOFnOrXZjDHmPgMAZYrzhn+Ilyknc0p
         3f+AJJcHGp5o4WxHdV92c5IxjCQseSl+SauQ+Jmg95XfqQHTcYWsQWL5MuDYW/gv8FUd
         ioyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199419; x=1797804219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NOPj7p+K2HInVUBNCswJKBcBmWZjaDCzHDFZpoo588=;
        b=udYTtxX2TKW5ThqbSi9FtVVBfqfgK/kVTfKbN4/L9niLw+Dfznd8LtvD1bXwRNQ5qN
         wuvoLV+RY2yT/GVJrg5ZKYp7XU3cmNIVa6bFwzYaagZBRe52Ck18Q0JBTWDoa4TyL+4q
         gt8CFNdStX04lp0K8WQCSeaV1eA35EtvxzKAKcGA6AJFwf4DFGFo2d3EdCRWDjQe8Ggc
         ZIjJiLJBetrmXfpl9FAyu4wZK2w4RVLHX867PO+53RiMxA53fRAzgHoxIsOxzVE0kk0f
         h2JSqfQ7qXJreN6r4Qq8iN92IWOqlJxyhCbJBdpD7YwKJZtVj+pO5OW4gP9Bhq5paNG4
         rgTg==
X-Gm-Message-State: APuU4Z/ZsU45z+wZAhLF+EbSzqdavD+pvvc1PV2ShjAyZgoQP9AVUHOl
	Yc85WRSg620nQyNnNyNiietln0NsrNiq/1UjhMj4urrH8dizAVCIPqM351VfTVaxvTI=
X-Gm-Gg: AZFdTZcemIEk9XnmwYl+0lz8eVRuaKHN2eYBr4YUtY1UjYZbrnNOh4dah1ieigUkmNF
	zy15LYBlAFC+VcKk3/JA7j4SqlsbjtPYMCr1JK1Tcfc+/lIgUgeuEN9T0SqGBcTTUj9YyHItbro
	vGxf3Q5HxAuWonJnJZO3ncBFni7BzrzeT+91j7jXjCo1j8knLRe5uVQKplypW/hS9Q5ExxajsZ2
	F/6qYz/r8RM4k0FnXTNLJ1gGBfgjIiLShRGllDH1ATvnIU7AQKHrlaWETpD1TTW7YqfdItYP4p/
	7poJtQlUiKDbgKBYpmbC66/LxH2ZRfm2EwGKl4TdQScN2yn2lySdYkjAYoQkPXNK+KGGhAsNig+
	PTbOTWiuLkciptVz/QN0nCc8e5IFRvrwQzsZ4AcT8GWuRRDBBugs6X6DuUgfhDbdKPpc1k8R2pK
	iOYp/x9Or+gPTkuJ3uDGZDCvoTBl+B9jaX1JQ+9/2kI9fGygc7MPIyPrJdhVzRIKP/eS5x1Uk9X
	sJrP9JWnBsiBhDfPaF1wv9aA4v3U4stBOakUWz0CeMKe1ygUJ4LbMsKk3ZiHTXUj9PbCniV4EOX
	InaAATwzPpZU364jtcxUFfSHZMpUY6RK43f/gFlhOI902TIppG20R54bGqiZZCOy8V0R1DQWcMC
	p6sCVxcyokyO9vQpWoa8HtZaD/U0k6pzZEPOP
X-Received: by 2002:a05:6820:4df9:b0:71a:f543:d4a1 with SMTP id 006d021491bc7-71c5fc332f2mr5055473eaf.86.1797199419053;
        Sun, 13 Dec 2026 14:03:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 5/5] io_uring/rsrc: don't coalesce folios that don't fit in a bvec
Date: Sun, 13 Dec 2026 22:03:29 +0000
Message-ID: <20261213220329.2620146-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220329.2620146-1-axboe@kernel.dk>
References: <20261213220329.2620146-1-axboe@kernel.dk>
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

Commit b24e8943f90105a06677ab3c187ee8f93a4f2183 upstream.

When a registered buffer is backed by huge pages, the pages of each
folio are coalesced into a single bvec, with the offset into the first
folio and the length of each folio stored in bv_offset and bv_len. Both
are unsigned int, while the import side works with the full 64-bit
folio_shift.

For a buffer that starts 4G or more into such a folio, bv_offset is
truncated and fixed buffer IO goes to the wrong place in the folio.

Since the 1G cap on registered buffers was lifted, bv_len can be
truncated as well. A buffer that covers a whole 16G folio ends up with
a bv_len of 0, and io_import_fixed() then does:

	if (offset >= bvec->bv_len) {
		...
		seg_skip = 1 + (offset >> imu->folio_shift);
		bvec += seg_skip;

for any offset, which isn't when the buffer is a single folio. A folio
of that size can't be described by a single bvec, so don't coalesce
those and leave them as one bvec per page.

Cc: stable@vger.kernel.org
Fixes: a8edbb424b13 ("io_uring/rsrc: enable multi-hugepage buffer coalescing")
Fixes: b4e41050b212 ("io_uring/rsrc: raise registered buffer 1GB limit")
Reported-by: JongHyuk Kim <malhyuk97@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/rsrc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index 5c6eb332c246..b9d023b5d6bd 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -991,9 +991,15 @@ static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
 		goto done;
 	}
 
-	/* If it's huge page(s), try to coalesce them into fewer bvec entries */
+	/*
+	 * If it's huge page(s), try to coalesce them into fewer bvec entries.
+	 * A bvec has 32-bit bv_len and bv_offset and can't describe a folio
+	 * of 4G or more (16G hugetlb on arm64 64K pages and powerpc), leave
+	 * those as one bvec per page.
+	 */
 	if (nr_pages > 1 && io_check_coalesce_buffer(pages, nr_pages, &data)) {
-		if (data.nr_pages_mid != 1)
+		if (data.nr_pages_mid != 1 &&
+		    data.folio_shift < BITS_PER_TYPE(unsigned int))
 			coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
 	}
 
-- 
2.55.0

