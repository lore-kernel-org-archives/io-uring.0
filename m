Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910655;
	b=5YDQdN2wk7rfGYs059jlEKznRGWMcNuy/ZCKyitr1wz5P0nk6RlJUqYFDo4Xb4gDiv04
	 EbsK0plk81vCD0OG+B0SSCE3pfSZ9GSC24cNuvt4c36laAgU3Pf64TB26/xSWVV02jcjS
	 OFCGpFtuG3wx49g9ZSifna1aJjbLCtxzHK2XH874zjUEFm/qegR3/tQY00uhGVMN8A07L
	 ApLceSmxtc1me6bIb1kJtIHSjzjY+ryBnWKtF0KU3oSKq9tVAESsmVV02qTq5l8Plw4Tq
	 wGlYthBrKGMyiadXc5kNgUzCV62exyjUGM0Ckv6ZlWkbRqFn0I4yRNW4mwA2+T/uSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z/5ccgmNQW68EQNggi3BJ7NZsn122JidAf3DRfkAT4w=;
	b=cxTdvK7HT77tH4ojUJHNimd/Qcpqe4pImhykEjQdm+my6ivr4NthZtDe1GUMBGrwy9SP
	 6yIgXTi1ogQsZtwhlicFYREcpMZ03pEATmraJcCbWWVqdrKqJovVubFQ6mNnAEvUEVfC7
	 nf3fUt+UE5bSzmSdlQi1epFNIPlbqiHJOq96+TJnseOpTjYzdkUE4/z/D3bVevuWlJ8/T
	 fZE0oq/dT6kYpRm+Ol9mv1frI4z4ljhLeycuTeabX1JA5D4qLbLRiwAf7f4N+1acpQrwg
	 syyLx3rXwkWXS20SyNp1Ex5DCV2cENXU3KSOsyKpf06yVXG1vRE5h8qGHGwWq2tPtmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eS1OogR3;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F14606A327
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 13:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F14606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eS1OogR3
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862a5b64755so351908a34.2
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 05:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910653; x=1797515453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/5ccgmNQW68EQNggi3BJ7NZsn122JidAf3DRfkAT4w=;
        b=eS1OogR3ZYDWWWq/4kslHMrpWx8P8ZC8Mqekq8b75oX8jtH1G7YlSJoxifr8K5SbxV
         IzJg/6s8yzzBWQsTvtPLWlu4bMP9W3z/K9iwTvWfqIPG+LQ10BGr+HHdaT3bHgbcmwiX
         s1j7YDICbrmD/8tcs+l2XnX/NxUZWF1uwzdd/Cnte/kyHdUodcJmL172LfZayN/VnkIL
         0Ch39n91hBc0a4PWSt55W+qepIO4c/yu3ISXyDnvPLhzaRzZOk9EOJZie9m0Wi9oO6d5
         A1AeWCKRLvGUs0BI6ONUOLqBm7EyQspgQtEznfKV4hHaK8m8OrkY/BydJFr1FXJO3v1L
         PNow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910653; x=1797515453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z/5ccgmNQW68EQNggi3BJ7NZsn122JidAf3DRfkAT4w=;
        b=PlwukHLiIIkPzQ6A5VQwFzLguO5QCEESvekQhEcfvZtjqBoh/O2gPzqsYTXWOc2gIh
         2wJHHc4vCjQvPaLSuq64WP9sSFMSYAZ+2Fqw2qK+PMkywiPyEYcXvIsse6GXM17f6jB/
         dOkBn8z/7syZi1bkP4wS7hKsypQ6KiWZPwT/XR+KzXAQa4u9qYxGiodGW4MeTxvXzYM8
         IVBoDGsF22Au+i/7EdDvG/IVrsqyI2daWrDeN1mTiTZT4gPRtF+de7v4/2ujkLFIsRq8
         qt60hmm1hUKt0zKkA9rHdkxA+xZSmefwd3K8LmMn2C3kFUewo3w0dvSgoAeWO+thtyN9
         NLUQ==
X-Gm-Message-State: APuU4Z9N+xul08VAr2L2Sv8mwRXBkd4om7B15XvGE5/MKhNvU8cW8Shq
	fldAlTC1ssw1iQhCL1kOwn+rxy8wpbDqMvjvBrj9Pfs7Qi7ki/p1TsaYRr5Y8MkzpKA=
X-Gm-Gg: AZFdTZcrxihZoEj+MTwXjTbJrZPkrVRdl5e3lWfuBSHBLC3TH07g8K2rtsYLoDH3Q7p
	BNxw8Eoxvnb1WTX0ovS/L5TBMrL1t3xzU7HDnX/bVAbMS40KRx/Oulms6e/2+T6z1IsoPAKXD8o
	tIdpJUrV62jY2/Mz3Qy5D9euULPSVluIQ3wMkbnOfPds7oD3qnJ7XIi5uR5GyasKpS4r++7prMp
	gOYV5WSjFWGYzNa05O6VkZxifbgIn2lryz8VfxUHeN2fkL+NYFmx8E7dv4wk4+qN9k+WojoqBjd
	C1pETrZnIR7ERmhk8gqmh9CNeYWPACPaq3JpXi3n/rRWguyIYOtp/qWCKDlbKbkjEnZlY7cT2Is
	oJjKYVlISWgj0w8/+M14UuwAN5yWB2AaK5vXeU/+mpNE35YH6JBlIBRC3Kdu49wG8pAGr3Qa9yr
	ezm7ZDnnW7Bb70QQDm9xbfYaytjASZ7FETk92Q+KhqA3zSPywVxQnrPYzhjiiSvKjoIhQyfGn9r
	Gq2ecvUYv2mkQflTtmdmWrvT9tDW5QlTPsI9jSCpTfRny3XJthxoxrdhil64+4TPP5daQ3h+3pW
	43WcG+gZ5ezXd3UgN6T/RxgrYzG7dkQ6TGQ66yhd93ticwIjvZFdRAVF34b1r/tyWswcu8EPawe
	qG8Jr6xq4AiHVTmlwEpjJLrBJf4X54IDrFEft
X-Received: by 2002:a05:6830:a258:10b0:864:50df:c3f2 with SMTP id 46e09a7af769-86450dfc613mr1019272a34.0.1796910653426;
        Thu, 10 Dec 2026 05:50:53 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98032fsm5315117a34.19.2026.12.10.05.50.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 1/1] io_uring/memmap: fix non-compound alloc fallback with memcg accounting
Date: Thu, 10 Dec 2026 13:50:50 +0000
Message-ID: <20261210135050.1301970-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210135050.1301970-1-axboe@kernel.dk>
References: <20261210135050.1301970-1-axboe@kernel.dk>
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
index d4d716946971..8d88fc7221af 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -180,6 +180,7 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 	size_t size = io_region_size(mr);
 	unsigned long nr_allocated;
 	struct page **pages;
+	struct page *page;
 
 	pages = kvmalloc_objs(*pages, mr->nr_pages, gfp);
 	if (!pages)
@@ -192,6 +193,13 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 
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

