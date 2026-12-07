Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625426;
	b=cC+F7zxKIkmJVGEep78Q7721TiVd13J0iC0/eccHDYdcbRH9oSYfV7RkHuJAm7PZLDpQ
	 qY+tEg60CTGoLQQfglyVK1DVUT8cZgAMRSm1LxDUFTFqtd4FMHKs0iLPzAHhTucYLI4cY
	 lHvCWU7MNUgbbzNS20RSTL5HqlTaGufENZ9lYJ/xIu9n3LBSM5RTclPxpIw/2S8KY99Ak
	 gQtzX+pbUyyoq30PTicvdHRCZYJap0FOP5NCI85J0QRzTWxtau13Xvp27igXU8A/PlOt/
	 MwPnF4qhmKXnEJk8ADL4TsstHGuKtaMmlhZn4x0hG2oVemAenFxSgbwQxMz6yD+K5bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WnMpyEe5etSiIEevT7MYR9Ul05jRYNYYbLMSTYr3+M8=;
	b=g6qqwBx0V0aN8VFXAA058dUX/+FGtODQg+Wu/HwCgGtoaLLyVZXYOw9uVtjIYfP9I7/U
	 26jmlmkx8Z3kKUsdu13UAJM2B2xwZgIE23/X3C5YMt9XFXzGCU6e9QlZ2D/G97kk3AxSh
	 CCL9Ueuw/7RP3HbSKDUbdjHiirZQ6/iXPlYQz68iZoqxW/EgDtO3JDQSc4LWgTC+sVq+s
	 42P5L962Cu8zXuWdM7Bm/ahrZ664e8WW1uouuLryS2e2Vl54+Kob+mZDnvexDsA62APfZ
	 VM2W9IMTUX1lj/0fk2g4PhwZWoJdyFgHgpaax+bGgeBJHQ+/P/eUVLUrJrl5688VvXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o++yBFu;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD38606A31F
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 06:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0o++yBFu
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387504e1934so3172536eec.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 22:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625425; x=1797230225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnMpyEe5etSiIEevT7MYR9Ul05jRYNYYbLMSTYr3+M8=;
        b=0o++yBFud+T6YjHGQqbAl56QPtts3NwYJhN/orWTrY49bopf5d75XP+0drU4EMEArA
         76kIgmA6Yre4wF1LFhGoxYCtLtutx5Fe5Wse1gihM8wYKNcAIsf26ttAok/2vgYvcOSL
         rHeZ7pvGXeQFjTZB1d7BgJ4ISG5retQvkiJrt61XE6WkwqBA2mssrt5Wlci5nzVwf4Yi
         kziXTV+ygar3FUctnmAXbGOzAJdJ7lUAP6t+Hetc3FRXHr0kPNWVah+2CBf2yWDTtIL8
         qxaU/irfLqTnMtGXmNpl9tKEesNzpoQnVYHUGSMHRWL+6znXt09Yn53V63N/iao4Our4
         bVag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625425; x=1797230225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnMpyEe5etSiIEevT7MYR9Ul05jRYNYYbLMSTYr3+M8=;
        b=ekFV7wUQmdt6B7ggACF16z9JEU2zi+MJDNpwg9N56FmM3DiLh0BjDJmuWZfLrPOKih
         tdIt3At7wZ33uBDBQo4VyhwfprZDLUhvoK07Zvqka8JMCOl549DPTihcJqi/WX0saKKp
         Aff0D7uvmz9GQGOCgqoYCZvouLlwkiq9qSDMOBFdYYU/rVviTDmUmFGyC3lAG14tqGN3
         Cwnk0BfNmdThhNmV10OwME7KebOMALEiAbh6EGo34Wgu1DiVLSWsqhsSxq/kXce1D+1D
         etN2QbckG9vwKRTke03KBPhhd5Be43o6uele5AMCl4vaZmLzsh7uNdZhkpCb/H0lcpLH
         Epng==
X-Gm-Message-State: AB4q+uHOjWD9s4VADGfkM10t8RHiON7GX/CFfbSvLeKRzzwWBnFWfOmD
	4V3v1iXi5G+8mBUdUfk2TAzPNRiO1T0jwjgfyWDBWPIex/Fpn+w/7ODK
X-Gm-Gg: AZFdTZcgaNBUoDzcGZyxnrNihkZKkR3td59v78MUEOardhL3d+GpYWFEN+qJjwhoklK
	vwHrhgJxrrW+IWo4pf3iOtK+zCW0sFYp73PpoPoxO8igk+b9I0f+09esAlTxTHcBSbs/mNB86z3
	b+SwHqYzlKI5xtM6n6K37l4MZbF18LIDbJxlq1lutkmxWm5mi/NoQ+zQa/b0dMhz5uGHMcRvKaE
	CatIC6qAQTzzna6QGgbOq8BPCk58dQvA54NEprMvxkfSSKoU48D2M7ceZGDPw6Pj0u2UsRoNBWT
	iBQlBLo2gIjEF+6pjmOiyXa6SQbqBHhbSabDLw0HOn+HRBNgaGo0NDHNz5mdUD8tRWVr10mvqNH
	lf837ctwtyTgj6zVFA655Da4UVZftreb8ML9bOMlTzkyXTGi2WvyiWQz1aYxvWGrcW8GusBahcP
	9OwtKtrY6r7JbneSIfB4//3B/aAWUlfNPOucrUKbJ8ZqSU5ieF7b7nufMw5FGuctqnFnG8c7b5J
	BKbij5URfQNgQpQN9qTpTm4UfevalLwlUnetxSFh+CvIX9vIkn4VXVwamKO3sr178QQUFWNahrQ
	GhIzrdlCDyEugXmswdJ4lTGFQJNPD1rzTDoQTSZy4gNPqfCh3hKfx198K5mgggVv4Q==
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr10131003eec.41.1796625424779;
        Sun, 06 Dec 2026 22:37:04 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm40823102eec.28.2026.12.06.22.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:37:04 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/net: cap a non-bundle multishot recv per invocation
Date: Mon,  7 Dec 2026 06:36:59 +0000
Message-ID: <20261207063659.2460527-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A non-zero sqe->len caps how much a multishot IORING_OP_RECV receives
per invocation, but only the bundle path sets IORING_RECV_MSHOT_CAP to
requeue the request once the cap is reached. Without bundles, the
request keeps retrying while the socket has data, up to
MULTISHOT_MAX_RETRY times. With sqe->len 1024, 4096-byte buffers and
four TCP sockets with data queued, each socket gets 33792 bytes in a
row before the next one gets any.

Count what the invocation has received on the non-bundle path and set
the flag once that reaches sqe->len; one receive fills one buffer, which
may be smaller than sqe->len. Also clear the flag when an invocation
starts, as io_recv_finish() leaves it set when the cap is reached just
as the socket runs empty.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 6a8afb9fff64 ("io_uring/net: allow multishot receive per-invocation cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
The liburing test is sent separately as "[PATCH liburing]
test/recv-mshot-fair: run with buffers smaller and larger than the
cap".

 io_uring/net.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index a062593e9ba3..e7791a87b0b1 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1236,6 +1236,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0, consumed = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished;
+	unsigned int mshot_bytes = 0;
 	size_t len = 0;
 
 	sock = sock_from_file(req->file);
@@ -1250,6 +1251,9 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	if (force_nonblock)
 		flags |= MSG_DONTWAIT;
 
+	/* the cap is per invocation, the last one may have left it set */
+	sr->flags &= ~IORING_RECV_MSHOT_CAP;
+
 	if (req->flags & REQ_F_IMPORT_BUFFER) {
 		ret = io_import_reg_buf(req, &kmsg->msg.msg_iter,
 					(u64)(uintptr_t)sr->buf, sr->len,
@@ -1322,6 +1326,13 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 	else
 		io_kbuf_recycle(req, sel.buf_list, issue_flags);
 
+	/* a non-bundle receive fills one buffer, which may be below the cap */
+	if (sr->mshot_len && ret > 0 && !(sr->flags & IORING_RECVSEND_BUNDLE)) {
+		mshot_bytes += ret;
+		if (mshot_bytes >= sr->mshot_len)
+			sr->flags |= IORING_RECV_MSHOT_CAP;
+	}
+
 	sel.val = ret;
 	if (!io_recv_finish(req, kmsg, &sel, mshot_finished, issue_flags, consumed))
 		goto retry_multishot;

base-commit: b5d802b5bcca3350851e18b3c1a1442affee24e3
-- 
2.53.0

