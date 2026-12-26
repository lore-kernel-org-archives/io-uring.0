Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254890;
	b=cWzXYJJd4Lmq5eNVAgEjRdmAl33XNaubs1dmJdpry1KVqeYjO5hsRuiiyEFxfhLM4/fj
	 EbH5zAPo/obzXqgVlwKGSur1vPsTyCFCTmsns1wUZpKTsEuIQtZIvGGxzWrF8Nh78vhdO
	 6UiRaILUL6vLQKY0/d4eqF1H/IzulAmQ/XStrOTQDh4Hx/snbB6+UXyJKEI1vWp0d/JtB
	 dDrl/4T4wTEVoRQr7cnXqjEmgKxHjmh+tQCK7CRkByqJak2fNVCMVc5jWH9VFAoeH7SEf
	 4t8r83V9B+9Cdc6StgfQETk/pgTlfMAPIFoGv1cDjc4BUiq1SS8i6EuQzx+XPK/VgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UGdm5o54Mf1YDezx3YbRr0yqQK+ZxePOX2xIXTKhmD4=;
	b=ioTm9m3wYi1VbDEpsiTXO45S3ayo56LdYxZ3A9nkFB9VUeWBeaTqtpmk6mXp0iaOpcir
	 lu1pr2adfOD45Vo09Kx0rHtgeuwIbep0wLqAyzWszKszOdyrbTOMGGD63xb2xMevzhc9L
	 fyWVysYocjdGBWjxtI3CHcUisPM6Hjvqevx7q/qIjYgvH5JwqF4CFbdgGIi+6SaX0DBKE
	 igsnu5L+2VrXmtigjBnbqLvQEEvjQpJ9BljMx4nSo+G6RKB/u+Eu1Y3jxy1jTID+JDm6V
	 DuOU7hfdxiXtcrkseai9lz+LGihDrYViDObSyTG2c5GpM2ufW2Ul3erPcih3Tq4xzjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ISqPhryk;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B32606A327
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B32606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ISqPhryk
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-865e37abe77so2715626a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254889; x=1798859689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UGdm5o54Mf1YDezx3YbRr0yqQK+ZxePOX2xIXTKhmD4=;
        b=ISqPhryk1jjry9S9CcCSblLCyUNZ0yiOeIRmUn9+vh76dl+cjFj6Ll8d3gpxbU2jPh
         ju3z/eLL35Fi+6uTtADNqR7uqRLy5NJ9Rb/t6LhUYgyzLyphjhJ01W00JxwbaQR+nr8S
         49Rlznx6UUEysMhhEWDJeSzSVglqG3YjooJWMNavnt9CJm3Q73FHqYjAf5buGLuzIMy4
         X9FEMQUc1d2JIYJxeuMlRn8bg4WeO6j57at8Oz6R5g44j76jkIyMVolrpIec5r1kAUAH
         Kd3H041VCIY0gWCmcQqjoiOuWeXpTEkec7e7CrmTaKAwHYa9OGO1nUJ1cU4PUXOw4csw
         UEBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254889; x=1798859689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UGdm5o54Mf1YDezx3YbRr0yqQK+ZxePOX2xIXTKhmD4=;
        b=PtgddsCqfGbGp7XB/KDDqTschf3QoeGsCcDLdfZ/bZPAaOcB+qrupM7+hSuiHR0Kpq
         +MDh4n5UuzVOE2k0cCqnH5rM8CWTc0JY9tkXm6xSlSsDr+CPOW10oSOb+xS0N3EQfzof
         B1fl8zjfu8zt3pARUOYQcTAy1b8M8yW/e53iv7IOH2hXflUACBLgd+NqRnnYkYExvpq5
         Wl6TCypYUUwjkf8lRGWRioUQmtyhcRC2ibgYlkXL6OejIjh4TX2gbiSEwTzWxgzP1b0R
         xgCQBKY93OhHgy0atryoFMhmvdb/ueGhNrdLBnbnqSTVRmZdJP2wPGrOBq6JY14zPvq2
         HgiA==
X-Gm-Message-State: AB4q+uG0nf4OEqmJoYJk8Bmh5x90bDF0jIYfP5za7t7cXbOFMdhCYv8v
	zNGJeL0RWHFzImP2zZXu2nvzR8p+JNj/sP8qQgNZIDLU83C1Ffg61YFUjp6g0fNCGF0=
X-Gm-Gg: AZFdTZcUykJz6kwcAfxSSI7imhifMaIUqVheZOC+qnqm6HTh7urnIvdNsL+OViXcvh0
	aS7vpG0YUTNaY0MD0QNfnF+I6J+2FAxlm4//UJEjpruCtNt0BW/Xg1GnluBh0KWde1NX9qVXi9t
	lQMbAdv3ZfYDHT0nZdbrRbxVWCUDF/zKIzUU6UvMn40niVhIfcZiUBxsftnx2WM5VK6Afvw6DIP
	TZyZZ/a4jtGlOCQPNZDlCepkoQEOWLmG6J0j4zPArJG92HTUw/NAsGWzAryMMDkdGm2aN1+uYT8
	9TPDzChsG7uiqmqXFFhanQ1J1jI+ThyRfqGx42PIDIXFn9bz5mjtoP6lzq8CqJeGaGywfFpK4xl
	VQY+KN82mqBASjR6B3ObmsXXraLolmDYi7qHpNevLu5OpfjCoNqWLj0i/We79z95yoW6WhsZgrU
	hd3L+A+a7UqXK7jMGLILUcdWxw8TT4Kqc+2sojUsm5qNo6KvnRZV5algYijPIjCCau0WTQkaD9c
	eNjfN26D1uXnt4gI2XhuDGP/RKiuPUfGhCkGMZ9959rrEc48VCpAa5T9Y/zTApYNpFm1D++4gjm
	J9KNgGaHl+KeOhyzZpwrvnbiOI+oprwAh+DPc6CDBB+pZhqZV8NQhmosJVhqCM6g0QSattRyXeI
	KTuZ+m5xVGw30yC8+Jv4W2Btl7SnndGYVuWwjkv1IATUb/QK1fKzSGS4a8ZaJY/ptJGPep74E/K
	FUPNA=
X-Received: by 2002:a05:6830:4c0d:b0:866:13c6:1fb4 with SMTP id 46e09a7af769-86683d6fd93mr10545038a34.0.1798254888730;
        Fri, 25 Dec 2026 19:14:48 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 06/21] io_uring/net: cap a non-bundle multishot recv at the remaining limit
Date: Sat, 26 Dec 2026 03:14:18 +0000
Message-ID: <20261226031434.3144574-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

Commit 7b60ba6c09720e1c730f759b46654713fc3091ef upstream.

For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
total number of bytes the request receives. The bundle path caps each
receive at what is left of the limit. The non-bundle path receives up
to sqe->len bytes into the selected buffer, or up to the buffer size if
sqe->len is 0 or larger, so the last receive can go over the limit by
almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
provided buffers and 8192 bytes queued, the request posts one 4096-byte
CQE.

Cap the non-bundle length the same way. On a datagram socket, the
datagram that crosses the limit is then cut at the limit and the rest
of it is dropped, as on the bundle path.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 0ebc9a7ecf6a ("io_uring/net: Support multishot receive len cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261206042127.2023162-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index b08608877c41..7678bc8961df 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1211,6 +1211,9 @@ static int io_recv_buf_select(struct io_kiocb *req, struct io_async_msghdr *kmsg
 		len = arg.out_len;
 	} else {
 		len = sel->val;
+		/* if mshot limited, ensure we don't go over */
+		if (sr->flags & IORING_RECV_MSHOT_LIM)
+			len = min_not_zero(len, sr->mshot_total_len);
 
 		*sel = io_buffer_select(req, &len, sr->buf_group, issue_flags);
 		if (!sel->addr)
-- 
2.55.0

