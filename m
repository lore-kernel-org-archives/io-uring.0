Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199418;
	b=af05tDh4SOJC32fhrep4tHjgehzM4lemn8eMRJ2HfsYlEtNXyjF/lDQvsrxgakzGP81I
	 NxM5TZuRMnG1l1hHIyCub8LYAN2m5/Aw9UXW/Jli/gQe4r7w9vSAF4GTfNe/6a88HHzf9
	 PGhD7cXuwLVGUmrOdF3S9O2ilh7rKHLkmrkXMAe+nw3e9dfvDDpky6frzRd4pA7ox9yK8
	 VNjbiWtp4RK5J27yHJSpT4dtM2vHRZIyde+d2HsECjsn/6ijm3kcxaWTRE0Frrl7Lm+j4
	 EFCf9qJw4XGlsBwy6TUYInoBQa5DTCYrzsmHxYBmCF6pUl799XRDCeUnSV7n7MAieQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DVsjZ8Ar4SkWcBTCaGpOT8GAOb0TpoRp+lIYPa7tPvQ=;
	b=gvdCjTCj2GJUlWFzbQdxavtZbkajGAR9b5+MUz5/b+NxIArgWIlG3HdHwZTi/UlZmKMp
	 ++NkZd3qgiepv3THF1eBP9zd+/qwJ+DmjtJRfaIVt2/mAK7XtXz52k5VOK3l+z/7Z6wZe
	 YRLPJOhIhGpn7cPpFbiqgFOgnW3SDa6XOVpS8LggOveaztEaa5CdNvPeFcyDqCxFdil0W
	 ca13VB8jkJ0NyYxS2f6FCEd0dOmbQGMOMl6PAdJlpFQJSGAgSgQu7FknLyANonqg8fFbe
	 7A86xqsqiunsEnugk25Xl2AOkUcdTg5Do/9zQcEXIyGbI5l3O4Zc8QiWd6wN5lAlvSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pLrCArsc;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F97606A31D
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pLrCArsc
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-844a8bf7e25so1442707a34.1
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199417; x=1797804217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVsjZ8Ar4SkWcBTCaGpOT8GAOb0TpoRp+lIYPa7tPvQ=;
        b=pLrCArscxN5pyhOEqrOIR20NZGiNaT/8IW/VkW47LGkCK2tmx1sbjxGnEsvCSf0bDS
         dqPhCdJjE9cyX4m+LuGFssI/qLhbcCj7Osv22+c+mzomdIF62hhTrsGu1sEKXVboJIxY
         UtbOqGm5wTTisTzaV+Rs3vdXknIUt7r0O4cy1W5ddygQoZlaI9J/oIHpU2l1VlUfRRJc
         pbdzzu3EcRiGdFSFXqexXHxvpbE40y85LYEgLwmQ2TynZDVQ8uQYQ4XX01wjww1OlStS
         QX7+hqofUVN3a63oxBb9zS7tbAZl4u9osu+biin8ZFno2MriY/OO6Nt71/usL+hmcdc4
         KN5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199417; x=1797804217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVsjZ8Ar4SkWcBTCaGpOT8GAOb0TpoRp+lIYPa7tPvQ=;
        b=VsW84lfsOSRvw7jrl3PvYJt0kZ+HjZihyMu9AC/d1g5cQKkpYPWeVDDhsXeQrHTWmL
         zDBUFfsPhr/mJp+3VRO/fThLdic6IxCHdWLFBP1tX333VFQjoWCLp8jgObL8yqdHck7A
         i5hC7/SehiPZxGnlFfZZmK2cyG+fKfizH33lJn6DhWRK44xdzvPlNd3kfg05CBf9vRpd
         nuKQsgqA9xRL0Uujb3hqWR3kehSjeHI8johsHDR8iYOsUQJNmuxhkSlI49BydIf3CK+u
         1GX5Tt2bqpoU9zj23E5Pmx0chasxJBAF6y+hFEe4Sv1US8ETg8N2toqCGtTo1iZHLe1+
         PvWQ==
X-Gm-Message-State: APuU4Z+9XRxWXNIWn44OfWYaDmIyZ7EkT777BLdum7hS1p9blzXR9Yyy
	HmzEgpK3sbKYWlDtwiOi7Vz8LkG+0sAsONzgTUNUu0bhN7yV3g9blSUiMebaHvJ+pPA35LbxpBb
	NQnvLWOY=
X-Gm-Gg: AZFdTZdc8nkNuW8lqgl/ak7zI1upuHWDevY0nBK5FYKdHQx4r/8+h3+TscTgG+XmRz4
	5RjbXANsTbGEDniBsvlzMG4EEsay8JwES1zA2UXMvExftfQsOu1YIHra9EpH0cvLff08KR+Dgkj
	ubITWWm/d1o07Rz8mdKyt61ApW1ZjuRl5XhJZ64tCeApH5MmBXoxkD5Vwp6HzsfR6hcX41EUDFp
	Rdl1R97c15mK+hPeT817cvr1wJzBZUebjawX9S5Um1BySOOqO22PkDWhfjCfCUWEtSphRfmPLk+
	D4KNBlJ0yo6YeZ8yauiieK6lFFjpJjw2hUtAZtzgC0G+glJB9IViYdtAZjBmQT6+U7T+FUzQe9+
	AUVWFjz+BF2pQOa5IVeR59AgQ84Tj7asG1enqiE1eyNuDbE/kawkhkCfaEYDfBVRR7LiTcj3cBP
	B3LhHnjdFPpqDz+oAatl/pQMWppnVuX6cxqp31yWXNaFmz0ac98Ymvs5nKeAiqGSod+8cI2pm1D
	mbQd90BHzhDGatLAzpncWqgkUn80TsPg5NqXYB4mdp9Qkevj0aRVzHbynpInvAe3asHgorep9O/
	QP363utHnM17MQgmH5HppFitacJIZyoSXsyJvOdYCeJTCQJGbhzJv4C7bv2ZkFh6k8jsX5w1H/m
	KGVLrJbhdxc3+fkOrQaZABZ10vkHP/lJoKerK
X-Received: by 2002:a05:6830:2e05:b0:863:7bc2:478 with SMTP id 46e09a7af769-8646f55284bmr9039184a34.3.1797199417633;
        Sun, 13 Dec 2026 14:03:37 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 4/5] io_uring: don't vmap single page regions
Date: Sun, 13 Dec 2026 22:03:28 +0000
Message-ID: <20261213220329.2620146-5-axboe@kernel.dk>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit de3b9e2e48190be28473ea84c384bc64931facf7 upstream.

When io_check_coalesce_buffer() meets a single page buffer it bails out
and tells that it can be coalesced. That's fine for registered buffers
as io_coalesce_buffer() wouldn't change anything, but the region code
now uses the function to decided on whether to vmap the buffer or not.

Report that a single page buffer is trivially coalescable and let
io_sqe_buffer_register() to filter them.

Fixes: c4d0ac1c1567 ("io_uring/memmap: optimise single folio regions")
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/cb83e053f318857068447d40c95becebcd8aeced.1733689833.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/rsrc.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index d9cddd162a8d..5c6eb332c246 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -926,15 +926,10 @@ bool io_check_coalesce_buffer(struct page **page_array, int nr_pages,
 	unsigned int count = 1, nr_folios = 1;
 	int i;
 
-	if (nr_pages <= 1)
-		return false;
-
 	data->nr_pages_mid = folio_nr_pages(folio);
-	if (data->nr_pages_mid == 1)
-		return false;
-
 	data->folio_shift = folio_shift(folio);
 	data->first_folio_page_idx = folio_page_idx(folio, page_array[0]);
+
 	/*
 	 * Check if pages are contiguous inside a folio, and all folios have
 	 * the same page count except for the head and tail.
@@ -997,8 +992,10 @@ static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
 	}
 
 	/* If it's huge page(s), try to coalesce them into fewer bvec entries */
-	if (io_check_coalesce_buffer(pages, nr_pages, &data))
-		coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
+	if (nr_pages > 1 && io_check_coalesce_buffer(pages, nr_pages, &data)) {
+		if (data.nr_pages_mid != 1)
+			coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
+	}
 
 	imu = kvmalloc(struct_size(imu, bvec, nr_pages), GFP_KERNEL_ACCOUNT);
 	if (!imu)
-- 
2.55.0

