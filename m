Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199428;
	b=XAIXyL/WA0xy+Gz+5lStDPW8noiV4j1tVvfIrN40fpxuZ4RtuRCWayCrBuZX0C64UN+g
	 B8HTNWAf1c/PWdfJ/ENfKf6LQ5isaaUeTteh06VOzd1D43acKYAi/RRqZnNUI9gPnt+nk
	 pqlxdbZSKyYU2idJcT6YUZW/iVWWJGztL4QR4+tWkTN3ECnLZ4Gx9MDOn0gn54UEShbmf
	 IBEvaS2EJnL6GhDtmubdFGe1eLXPi6tU4z3h4zP+AaZM3dzUN6ZqZm2r/CvDNaMUvjMjN
	 +9DJJwKdCwioni5uAYP6FXmSFsyqT3A+sNmt9R/QjSq12p0TkoaVsqo1fuZqxSKDO7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8OcF7Ay4BthfguNdaRRuT5/f+ctJwIGkcILtBYIHuqw=;
	b=pYzhn5k92vkAR0hHQoykgCur+i4xsuGD8fVYezW1EHDzCskjSYzbVeUsCjDYGgCJ0nIp
	 TtnpNmbW22Y1unj7VtMZNvyCwyKyPs1br50k2l921y4MD4rjbG8bmXEX6zr5Hl0euN7cM
	 JmERAENMS8ODdK+cRjmUqHBUxDkLIKNRIQjflrUqy879pD5baWQLLt5YfeCHPSNHEBdLe
	 2uucsR0J9vKIdpfRT+jNsEpttyuDhTwJ1ot2SGnoYpipjU/i6RXWurFm8s8Gn2CcNsfiJ
	 a8AA5ivGsRIz7fiixPn7+78nHlZ166MbCG4yYO11HLUYA+zcV7HCQGpmVsZ7TA0musg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=H0GK9K4D;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A945606A32E
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A945606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=H0GK9K4D
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1596006b6e.3
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199427; x=1797804227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8OcF7Ay4BthfguNdaRRuT5/f+ctJwIGkcILtBYIHuqw=;
        b=H0GK9K4DM8/LySP9Qb6mY/M4iO6T94OQH7qO1gxaRLgEzl/dDO0ZVjO6YvJN0NajuO
         Bwop3EVoMw0QZ2jbjoJiiDBNrWE5z8TBTkwDivBMkgvQhxagFgi3iOo3oOSAPWyO6RWX
         rNvK/ypjclEiThRM+Fr+PHVx1K4oRN59WoDMIWLH95tO5+FZ64dvncITye/gbeuTf1He
         mkP0a8Xz0gMofP18tkBaewFyK+YkLKp9+FnnjwirO4SWJG84YwFXKgl+K5FT2XQA8g8y
         U6jVCFLCGfztGoU96aYdR2YeEvat/Z2oVr0UvALXaHpx92ZviWipjj7GXGL+Axp3Vh+H
         0Ixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199427; x=1797804227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8OcF7Ay4BthfguNdaRRuT5/f+ctJwIGkcILtBYIHuqw=;
        b=lGznbcexugKN46NkVyh08kzXDzi4K2aWLgn8taazXkXSfAaANvjaboMbGhld9zRPnj
         usnmpeCZQ3B7wzD2JIiKv4HHd/SPGim89tGqjZSP4LQVEgG0eE3ffO3YAXOn71Hwfns/
         1Ezroqc/ChBQyvmoINm9XjR4Zwvifn7h3aZedbt/YdU2ELfvsMp+WHuWBYb8Wdk40X0f
         wCfkHlP6O4P0kpDmC315p4Wx7zXlfSctAoXEeiNn71DNlwvb8fZOANDcBIgv98dQFL/m
         x/NYAPE4GX46Eh7TKOy1fWg4GcrwykuhJcwMN9qH1VfJ8nq+RedKLNKmHdTefTb68Fxv
         fY7g==
X-Gm-Message-State: APuU4Z/+5u+KwJ+0CmYomOD8kvCAKHbpy3t9NFLPA12mGKp0pHip2JTA
	FBrXUBPzvw4T4Gbk8UdnhD2fPfPVfJN9h8SSfMBc/rGU7KrFqOgRiIMXdWgIITTps0CnziAm0yZ
	EzuYmVKc=
X-Gm-Gg: AZFdTZdXnGXOPwLQbwlucVbYXiJ2GGcTwih918RUoTWOKz4G6Pp129QivJEbim+Ig1A
	NDCLUawnbCJRB2HVUrAE1HR9oIoDnoLFtQvN/mu6CcoTx9Uz6kvBipX5wY4fNNHyllWHIcElelZ
	1QEGIlFCpzTkKyELD5X63t2OT5hA2SVKY31/joE64H2HTL3WMjFDgvXIoLXPs29GyROxesXwudQ
	A9OW5VY4XiZAc6ZMhAo4htAjWEJjl0OtPqNhX9v6NCR+5U6pI/932BDZPljtCAMMEhWR9jcYrqR
	OO65KBehIpwMnO/u52v/FRu7aA9IY69/tmY2AfYgse7BXs9swljymsZwxrvGAwsR19T+pNZnXvB
	D74ZjfyR7K692KotZUqCQQAduVItZyuCEcqF9WLaludHVEjAh2nEfGJ6teGZ/ll05pn5FhFov1Y
	7Y1qs3ur757IDZYFkb9X51pdqQc6w6DvSXgItI7BM/R/tl4jz8IQdkuGjiFPYyIrhyJUr2py2rd
	/B7OrnU9foBerIOnERylJY7dinmZkZRtMvM61dZe3FNT0rvP0di3zWSYzi1iM19wRWX3pqR942g
	4VrvUKePxW7X6ChgollXmib4uIG+jI1/iFPvoJ43ZzxYDociM5ehTIGl+qqQttSdQGxwg5+WXFm
	UeeYNoFqbiLJw+RHH2hdjmATyfufMB4q1qpdHaVdlldQgqz1UgxxbaeW51g==
X-Received: by 2002:a05:6808:2516:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-58014a3a1f2mr496198b6e.14.1797199427470;
        Sun, 13 Dec 2026 14:03:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm4774028b6e.9.2026.12.13.14.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:46 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 3/3] io_uring/rsrc: don't coalesce folios that don't fit in a bvec
Date: Sun, 13 Dec 2026 22:03:41 +0000
Message-ID: <20261213220341.2620734-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220341.2620734-1-axboe@kernel.dk>
References: <20261213220341.2620734-1-axboe@kernel.dk>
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
index 36a9bc279e74..42b8d7193f2b 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -808,9 +808,15 @@ static struct io_rsrc_node *io_sqe_buffer_register(struct io_ring_ctx *ctx,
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

