Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256567;
	b=pzC0E4+kcAvSo2+LlFgazwRW4Ai4LhR8nX9IxETqoRQCAaKsowNb6V8r9RHrxsstewZ/
	 PrildqzOPr9VsR/jycDmIh5fX/04Kkgj3DnyZ0orLBPf+jxzxlk7O6EufM7CJr7Qfflc9
	 SxPJj8Xn+ehza/CS2kxL54pBzcTSByc3ySZGxXB+IbX8VqwFjGkocdta2GJUIw9YJWIhE
	 ZnlqUxf34NzL3UxRHxCohsZjdw6N0X0zN+Z0FESWzsnJIGwOfvSevrBytIKg5krdiF1oj
	 2q9yM8wE2pTIj2EyR4+zpagx5ggwt88w/5/n/QXIjpBp0UIx3lI03NJlPO+r2SwYhZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bd6YovGWTtnTgUYYmjnPKF61VX/OLPGJPC+uEUVjf1g=;
	b=dvlK0fa6D+5BAF9/n4JlcvbusSFlvMu5o8WH1lwz6feFLWSlyzyRXsN7F2IgRGYVHrRr
	 eenzQAUCZRygYWBULtaUuyPhxVW7U3bFCqjFczeERZVDSC95ZMR/qXZ1ndA0X5HmQjVke
	 aeOkAMIDcBg30miZwjlLp/7vY7qQqdPmtHpF8Czs46qnobNEkA9yB7H8erSf0QWx4Wc63
	 eIod1Om+ObuYLJcGPIXAVVc5xl4CYSaSKnPe+/ZOVJE5rkgnrGXy0mJcWBmlNBR1BGFiU
	 GTeKiYuETnH6vmBAhlQcKSOULBL5gO3NRgOFqMkWDOv5FVaFTYW9iWsiMdW/xt9vC+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=deZp3sNJ;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA5F606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=deZp3sNJ
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6df5e315bd1so4303117eaf.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256566; x=1798861366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bd6YovGWTtnTgUYYmjnPKF61VX/OLPGJPC+uEUVjf1g=;
        b=deZp3sNJtwlTsvIZMMOO5LohE1QztQ8ZAX1gW4mWmfG4CttFtoXBdoPKA5gll1qMYC
         mlMABxooxaGqRo6zp8t8xYPb8pdyBWe90b4F+vlzPhDqlrVvBSX4ftpFAFpaPfXZEXbA
         HqeshH5rjl6EEbGZ0hT2H8s/TwHjcqbBEo5a15pyCQSG+sgD8lgFhHT1jpJpa2MJFy4H
         FHtgH2sfGNdOt01/jgjziq6ukmqNbk6ZH+sAJlXRCFiMaZK7dgrS8t0OI+z+u39OnFW2
         JylYDNPz3JuK+4euTqGF6OXw59ecpjB6vfFxOuJ3LNNA93b2jXaPE+/VHK/FmewWIMs3
         NMWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256566; x=1798861366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bd6YovGWTtnTgUYYmjnPKF61VX/OLPGJPC+uEUVjf1g=;
        b=MauV+GnO0zVUXRPzeXWdw42EzYjdF0BM19KNpQ9+1UySmwbSbuRPQ2gP8i3HodMgRC
         Q/iYL47kwo4wdGlvFGFITCSDl+9aNGqBZ3rImFJsOqY6sQLw+Z8vnaMIW1ymoOjHbLv+
         eyxuu67r7FKUfvJHPqcg1GkdNLAoId6Y+KXaZze0OpTGQREqGzSn/+a/K+LshVhuFxci
         p9xyMJoZPt5gYdMxjDuigJ8Ym2K9OG0Iv4Ik6qZ2aR17eecVfczK+g2eVxc2dp4bKonq
         IF//TXZzOKAQApVZnxvhls2iyW0gY3bKk7KElHut95gsSov2DMc+cPC7XInAq37us6xQ
         T7SQ==
X-Gm-Message-State: AB4q+uGbf1GkTfElaJqaEKcrGUkJQP/Fct5jUDSDN/tnxw3EHrtIjKC9
	cGE6/6/1TarAvm91aiwzBhsu7MZUa9YpLlQphRIhSYZF2giKztH2Z8oeE6xHs9iBnrs=
X-Gm-Gg: AZFdTZdf+vDDRUXiDkZp+at8GCbY8UmRxEn9Rz0nQkHNtysEcI8WeWnHdissZ/LMhA6
	yGBmhdADmPncYDV0Bq6jL1reHVTPWUJPbbq68KWyFIZtTSg8TNRQg1uFno+yr1v6x5C1kjdfy7B
	lmgnIp6Hbzp/UFry8zf6HLvrtem0fRFMJ2wpP+ousE/BoRXdImCIF3nAhdXWz4gRzrXcRwRUTL1
	80MrL21mkB55zm4rul+/OSTtEGNhNtlVcWvxWByjGMtiC98+EDLc5/XPbGIEDRc/Q1GNE6qpPAd
	qyNYGsaI2wj4CSX+W+muejYKQQKGnzWyUchFR3PPpP4u1G4sENQF23cdMNL5U+TLCMoJQyKRxeS
	fNfgpQFsdDVOT5gcvs4INT79QJuOg4XEfT5ASSxaSeB1D+57AsW7joy+U8DIyd2KnqTSNFrhJJP
	ATLq/PwsHTqnR5oEhIajSsb7wDLwAb/2BVobtPCuJxOTt9QPx9flRL8XBzXy3peBjmJ0rk1j9jP
	7skFspSvvaAUBZtryqi6pDyP2QgURQwp5TmhSSP88KBfaQ/gWTWhxH9jnLWrr/pIj9eo20acsjn
	L2w1+eOe+JpeFR/73T41tNzhduqPgryPv74pkarQjNo2vzhE9ofAMuqOY4g/TlYX8RrSFv3OdGH
	G8I7U4eAoac5WX2U6qYaIIyKYualtSyZOCwILEfK0b4IX2oV/2Trp1W7f2g==
X-Received: by 2002:a05:6820:1394:b0:74c:ba8a:4c83 with SMTP id 006d021491bc7-74cba8a4e8fmr548147eaf.10.1798256566077;
        Fri, 25 Dec 2026 19:42:46 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 06/24] io_uring/net: cap a non-bundle multishot recv at the remaining limit
Date: Sat, 26 Dec 2026 03:42:13 +0000
Message-ID: <20261226034232.3326424-7-axboe@kernel.dk>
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
index 10ceb1bbaaae..0500e324360e 100644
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

