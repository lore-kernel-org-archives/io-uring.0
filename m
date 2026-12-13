Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199444;
	b=u5v5sb5PY/jQCNnaRUi0lk3DV3JPqAxPlvSIOvmjKej4U8/aLuF1cBI3Ag8afSQFEhxi
	 sUU/Zn1XSBcj9x43/XK1dgDNQe56ibhsw1bDUatR9zkDfVK/PGApXIJF0O43KRA6iy7q7
	 0ZH10/WJDowdjU6k6O5qW/NlYo9gg6UPThlzWD9QVhGHmU1PgNHofo/1FVU8XqQnqKMGZ
	 UNhykVjD6cKYvNFLkxBkuSWdSR6XSot1o5tLTXDEVhX/uz3So+LUKOD6o05QQW6PjH4uY
	 QQGiRywJZVOgLYmoOb3H6vVyu6IdbGNxbtGCDBpr1MIOAObGwegxhtDITNw1idldkXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I8HMV57WYb3iLfn7EeFGS9j0NKLvmVYn0yN4HXQhAic=;
	b=5X3BsXIKl616i1ZpKtmLwh6viLPJSY3mPOra8KqycvXF5TAcx3kUyDWkgIyswY+MgWxR
	 QIl4v4gqypEL+YO+Mj6wz3oqY7+ZbCk5DB6P63Xzo0ww7LEWrx1P/nVjqzdSrK/W9vA5T
	 sSGT52lSPZy9z1xfvbCrnoSubJqW1nPhvjIOithNXYoz24jGKVAeFVQ241jMhMlFoiAyL
	 ZKkdPJZj2u+pcHL7Zt/IFcvb3st+G1rKWabxiRGwtwAcRHQAax+ez/nsDFk5EW6NhPLSd
	 WDbNFnP9fFiSxPrN7mcDhjjK0XrFBFFPbjD7yEZ3S0r6KcdIV0kjtXy6wo6G7FN3VUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zdujdGWZ;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C634F606A31D
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C634F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zdujdGWZ
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71b7b706946so1074800eaf.3
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199443; x=1797804243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8HMV57WYb3iLfn7EeFGS9j0NKLvmVYn0yN4HXQhAic=;
        b=zdujdGWZfPXplAxMzLOJiiSXyPnkQM4aKPTKuzJuoF5diqTXZ+m6Cp/TbzAoyxEYET
         2QhXtJ3x7nsXuS0oZWtuLANzmHz7BNIl0sakzSMGoGaBL/7OHbiOeWMsZA2/f/BnyCIJ
         PBVXCGIhoRRjuMxI2xGJpXw9aG00xZkaKF/lTssVcL6Rjr+buQq933z82GPnE4bTjV6v
         Jefz8n10NzJtY0Ym5nxqk4XPtI2Q6TjFNfFj7N8noHb49L13D+mbQRdd3yw/do29ncCc
         jUokgqXotJLdEOafIWMjWoDOUxUx9zlYD1ujxOrLSPlO3Ext2UC95vxLS7eEkRSUwxAF
         bg9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199443; x=1797804243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8HMV57WYb3iLfn7EeFGS9j0NKLvmVYn0yN4HXQhAic=;
        b=O40BskqASU40Fi41eAjuOIoqYDHWTt9G3laZYAtQh9D0alRRBwI699k2UBsJ04dAPG
         zn480MprAzhp89i2VP4xbbUXLPJjdfNnA7dFKNXzXZChdSbSxCMy9T4cgxgTLpchtcvH
         KwQbfq5upD0k3grCI6fPe6wyFj519KBP9r3mYujjC88nSeUSUJRWe/5llgDk8kjFPrEW
         C/APxLG7syc/dWh7Fiu1u4Z1EoQW1COnmj1gAEbhhC8fPw986eH56jA3VXqvuYoBCPpW
         2e2cAkMeQ0rm2ciXCUx36pgw1D46PHxixX/GP8h/75i/ARHUbsHm8eni92F6l3mbP0Nh
         81pA==
X-Gm-Message-State: APuU4Z/mpMYM1VR0eNiLQf0nBcEZy4JarrEymHvlPK26jtC2c6HJ+Gvz
	zdMqeYmGyI88so7eRiI3kgPRIvYJNuM12ArdkPoS/mMbWlxD7IrkFzzGa7/VIrLct74YlGZcuqe
	SnLDHpY8=
X-Gm-Gg: AZFdTZeo5xgwh2/Hdv1RA6+ErkU04q7eH04lYfVe8xqxcsS7I88GQvFzxT//24gGRLW
	+RnnCSwJWMAcMm0NcGAMCMAPbu2iyEpH/1lF0+UVWODELAgeODJQ98Oo8YF9f1D+ZHUB1E8q89c
	E+SwXbG+JWYmUgWvXYyJ77Cko4SuKNb1kxeBcil9X7YGGx/l4QlABUrUIs6aDzyqrcz79fYK+Ee
	1yO0+pueqx4yn749RA6tHde1v76yZOIyE1n6V+lW4xO2L6ei1TfLAN77Ad7GtAobM8do4km0Lc7
	a/+mlJ9uFZXWmC3ZCUSxEFOWdQU0cghpUz5IyRie3PhAp3QPlJ8bfAbw6cmmwAgn1lC+5ttK5R+
	EVZ3v2na/63vXdIAKL/QbKKPnq/h61T3F6Sgzz6CAoveQxBhUSGqLfF+p3sOKag0Lbrk71tL3hY
	3Y/qIbPtwjekSsrIZbnc+UTylq6qW3wWn+y/2bRvhpKMmWEh82YNRd8eXsgKzPUw3XmtTSbCNLU
	cy03n4DBqqPbO1yy6wrUzfPf2JjBX+kxHKDtOqw/I7w/EycLuQdBq607RnmNwkZju9oLd3hPhn8
	NkfZEcl8+xxNTdbcq8Ut0GRyql6TGtXzwcTvW7sTR+XKvN2P8UQ6PkvYe14Xp6pKvwc1vwZRXkL
	RtZa3Du+dLRkUbJlPg4fmSCogkQ/sCzVuyY1j
X-Received: by 2002:a05:6820:310c:b0:71b:16dd:fc2a with SMTP id 006d021491bc7-71c623b6a2amr4736759eaf.50.1797199442826;
        Sun, 13 Dec 2026 14:04:02 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc3fa77sm5871865eaf.10.2026.12.13.14.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:04:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 4/4] io_uring/rsrc: don't coalesce folios that don't fit in a bvec
Date: Sun, 13 Dec 2026 22:03:54 +0000
Message-ID: <20261213220354.2621924-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220354.2621924-1-axboe@kernel.dk>
References: <20261213220354.2621924-1-axboe@kernel.dk>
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
index d1ba00390c58..082482df5ace 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -903,9 +903,15 @@ static struct io_rsrc_node *io_sqe_buffer_register(struct io_ring_ctx *ctx,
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

