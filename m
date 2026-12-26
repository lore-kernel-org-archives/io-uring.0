Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256565;
	b=hUTrWfudhue4wHFDvJ29mCYZrfr0E0SE1pdm+6eWiZPnw/k9FLokjQ8POLPFy0rCt7+r
	 JF5a9gkvQPm6FJ3uCIyQpKtX9Ia4xFpFTwCwJiMMVuq/9mFx0aihzucMoTLphAxFVkyAv
	 E2t0SjubOBcHEwsf1HicgXuvNkxuPfzy47xyaZ+l5t/AfumaDm+eATfJFsnJAVIy8gVgl
	 dsF22N3hXuzEsw1GeqRSgeaMZMAW8K6Qm95mioL6QT6dnYUMPaB1BrpqxbzN2aylndF1d
	 XGkk4FHZg5BdJQUr3/7ieXRUJnqBXDc48VcK5siD3mr/tKOA8TWnzmOO8psZzE7OkXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
	b=vZjwwJ+YUm/zjyAO1fXEhJ95xBjhXigi0Z/Ao/N+3R1ucxc5PoFecFzoC2P+yCl7QJzw
	 WtykDXnD+GG3pLzGYhqvg86nJtIJBb/pCL/LYraTP9mveH9pVntpUjpMXXNpATSKE1am+
	 og2AJ3P/7L6yNDYNAmS2i7+OS9BiYcZMAIF1IPkttnrWWzCIi9W+aHdeXoVesw5jCNiIs
	 W9hWBVdU4w2ulFccNdY31gTRPoDTMZGFdcN4jUkdJjNST17Hph4lvdvexgjup4oU0syxT
	 ymfMLTEww8uyGWlzZQPGP//ICqu+cKS25YRprk6hE3co1fYVUwOb9lsD2zjDCmTjGTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=t4kYfsKm;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FC1606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FC1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=t4kYfsKm
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-865be8e64d5so2459584a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256564; x=1798861364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
        b=t4kYfsKmQqsAsrCo0ab1TxIg10B2Hn6Sd2V0HC8dRJ4zXortoiG6yzkBcILtF0kIdG
         EQzh79ZzxsdjQtZW/r+rNRw7AQHFCKBZHQE4YyCICjCP72CjDb8AiITP/m4TVM8xS3f0
         68pDJHzMdk5rWPSoxdEo12N4UAuYQZ1GL8ds45zebvAx/AmgLc/Hp1KHsisZQVuCboJA
         kAv6lnWwgPdsM38GPwtfWqcc40959yLsYsvhX1GmEBNef+K7EoCHO2b4Ho70AE1+y81X
         cMG5ph6il9kDnvV0mnr8dxrYXIx5HrePL5e2oKNd1RvvC/l0HPkyePMt2qPbBJ33MhHk
         8nrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256564; x=1798861364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
        b=d63xGvVYTMZQnVy5kYYEwFIzXpMZAnrX1pibZ72f3cof3FrftV8b2Weg6ZafSNMBal
         iz9cKiMtMqGE4Aar/BA4p+8yNbqbEd/ZB/vyYjuKxU5Wb5lGmAzi7vTtySZt9EsoPPYx
         JNLnnCsTR3/SdLRmZ3m+9leA2g8+JlztIhpWBvzxrhl5YSg3kz9SsI351VoJdMskek/r
         PQzHc3bO+s0Gymb+fsRmThLV/w5IzT7r4qm2pKRr2LQo0V8NkEIXCnkFPZaDpfbTmCi2
         EvwFpwzZzSzOPWqNA48Roxy1resiv1zOhrnSIiYbbv97R/gzrbZ1DYzkUwHSd5Fb9Keg
         e9zA==
X-Gm-Message-State: AB4q+uH+Xe1WRlJ9g5I3Ma3CuFt11yxhouCmkc1NSIgXxvhzyIeO8tjQ
	gejKhDPomL6EVvUCHNitfgVkHYpuxi2k5z2Kp5na2OJh2NG4IXmf/cLAv0PEEqQfsco=
X-Gm-Gg: AZFdTZePf7i4JxmHj8w76OP5AFKxwfzZGKaVfpAp4plNk46uE83i2V29Y3UIZCVNaMf
	rETFL0psgkMflllPQKn7GSSj0zgRmUYnZRI4rTg+yDMbWV6NQ+E4rL15a3GKUofIb2EAbHaWV9G
	o+QVm0moQRQLjinodK0KWvm+hozbnKupqZXzu/thXra7BRSrCaiBtERA/ury32NFIrngLO4SKXE
	EziEfwBlNh29yWzf/WiVPrKXdGvCPDyOI0bLbNxbzsH8M7CrBpX3gw2He7+Q8awhOoGVTdFL6pi
	sfMjKFnLZRf06d7gqyoNmmrDXdk4MaWM2ckDUe2i14vFBjSkOE3vG0FZC3yU0EfNE66rAG5949b
	JUj9JHWM8MWJ/lUkHr0A2wxoxShCSNeYH2ifqMsVfh+SWF1SnhoXg4u7yI2FwDi1N324Iko7mML
	Y9MaBFJ+/MiTA6LqZvTBeGaYHM7XHAb+6k1bq2ZhQ3TzGRZDx6If4LTqtygNnhLH8JAcTBbd6FX
	p6pPwMD9BVAqoOfUgW9f45AHC55PYPcHT0xukgiZWIrrTANLu97M8OsQxzD7b0P8v63+DnatooT
	PXq33LCyPQ+C32Y3Fk0Ef/T0tdPCb48LumpwQbJNR1+0u0JSx1ksURxIGDPutrLLEEby564GQks
	mSkf0xgVxVK0oS1st34n1dlRwDAG6fILbWNwYA3DyFNCvwmbkYJNcve3a4aeTjEhF2dI8esh5d3
	q1okE=
X-Received: by 2002:a05:6830:7188:b0:866:ac0b:1d10 with SMTP id 46e09a7af769-866ac0b1da3mr6973113a34.23.1798256564338;
        Fri, 25 Dec 2026 19:42:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 05/24] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sat, 26 Dec 2026 03:42:12 +0000
Message-ID: <20261226034232.3326424-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit b6fc5e287c18cd1c9b5480c76dd0c6f44d0dee6e upstream.

io_ring_buffer_select() can select a length of 2G or more: ring entries
have a 32-bit length, and a request length of 0 takes the whole entry.
When the buffer is committed right away, for a file that can't be polled
or from io-wq, io_kbuf_commit() takes that length as a negative int. It
then clears REQ_F_BUFFERS_COMMIT without moving the ring head, and the
next selection hands out the same buffer again. With one 0x80000000-byte
buffer in the ring, two reads of a tmpfs file with a length of 0 both
get the same buffer ID.

The recv and recvmsg paths clamp the length only after the selection,
which doesn't help a recv from io-wq. Clamp it to MAX_RW_COUNT in
io_ring_buffer_select() instead, as io_ring_buffers_peek() already does.
An incremental entry longer than MAX_RW_COUNT is then consumed
MAX_RW_COUNT at a time by an early commit, as io_buffers_select() does
for sends.

Found by Andres Berbescu with AI assistance; fixed and tested by Claude
Code, I handled the review process.

Suggested-by: Andres Berbescu <aberbescu@gmail.com>
Reported-by: Andres Berbescu <aberbescu@gmail.com>
Closes: https://lore.kernel.org/io-uring/CAAOipkZW2sfxsnbXemEdxENHr4a0rKOBGPkUn44xsNbmarZpBw@mail.gmail.com/
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261206093502.2059824-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d29008919a..1ee021497107 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -211,6 +211,8 @@ static struct io_br_sel io_ring_buffer_select(struct io_kiocb *req, size_t *len,
 	buf_len = READ_ONCE(buf->len);
 	if (*len == 0 || *len > buf_len)
 		*len = buf_len;
+	/* ring provided buffers can be up to 4G, the commit takes an int */
+	*len = min_t(size_t, *len, MAX_RW_COUNT);
 	sel.addr = u64_to_user_ptr(READ_ONCE(buf->addr));
 	if (unlikely(!access_ok(sel.addr, *len))) {
 		sel.addr = NULL;
-- 
2.55.0

