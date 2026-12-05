Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512317;
	b=GvKliy8uL+aSMwmTUFqkBU0zMvLNgGEpoMNWd/u24pTTdOeU2WRhLOj2qWwF0WqrvIZ1
	 DiyndaMVYFo+IktqZd7cEroXzjek2Pnjv1q7+b3iyvclEemwcgHWrdZ5+CkBB3M7FOLXx
	 h5L5CSfjyUgOmmfT46KPCmb4gP+H08FhSdxhiQihuh2NdqsI9kulpeGyYEdSOHbIEA8zX
	 sbnkIQH9tEtiAw73fTX5Ak+9c7/7daioLywEGax6bxx+iXbbd6gYEMQ1ng6C3uZsoqR88
	 p7x/P1wjBmp1uqf7SmiDgtaAmVEOuMiLaajTo4/K1Jhne117OUBe+tkCZlw7+WzmCRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qfr7oN8Sq8ILCDwNimOd1tVC9706wWphve4VsmXFZR0=;
	b=Jv5fMCb1Ew+Pe1oj5G4oqK4xETHSDfapoPvPwTIQa46VtW/zvjhQBSURwbf+DmEw3G29
	 s9U6Yaa3d7AGVc8m1qwN1RKgIAGFpTX0ALiI4a0iqnBcoUVGJiS4ynk5JLIoDlw42sncP
	 R8Zm1bLHpbBPmmD0hOQCkWY5W9vPNkLRu5nay30P7TzHTM/fIVOlFSODhoIWvMS0N5jsh
	 P3IxoJxnrTAgpIrtMkGda6moBwxunu0ySXkPa4jBDc3kGoouUSuuUkn7CIaAqLuwCUN96
	 uEvR+JabcuVUDdfFMmZxX9dzN/g9FwjLngqRTDyDhnOX+/pG8Bub22hYf/jiUrU2vNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uANvPWnN;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43927606A31F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43927606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uANvPWnN
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so1392496b6e.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512316; x=1797117116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qfr7oN8Sq8ILCDwNimOd1tVC9706wWphve4VsmXFZR0=;
        b=uANvPWnNBjKw7pqNyQ73fMipW3fIMwNOtBLWu1XDfIvq8p5XW6mJDDQZV903u59/XL
         tYWgidtY6GcprF84rnWwqVYKs/p9lhXXnm8J9X6fZ8FGC11g4qMib1g3VA0ONr/FZnvm
         laOZuUJmHh7M3n0uSMsheqdEA57Y4ZwXYelgbeyp+FBrDIrS3J8wjEskAPr4G6Hr1QOv
         GP4IulMsOjz1ZtSo7EPHdPKbd2uxSplVKg+8MjtBcu01kWBPciPmgXJmWtZ4rvKYvOKq
         KxzKWOpmgLOixYAEMB8evhv5aS9hIpE8trXPdzqiMOBZqEMyN9kQJShX48udp4PcBAwC
         0NAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512316; x=1797117116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qfr7oN8Sq8ILCDwNimOd1tVC9706wWphve4VsmXFZR0=;
        b=Et6ZWB0Fjg/0qldee5hCU+e9Y1qH8Zk+bodot2RvZHA26+qvCupWqKd4Yi6Dt7IZq8
         FzqwZpOk8Fi2EYxyJJTj1gYkkU1q7LDHgp+D+fRQnThX6HXBzkUiib78JLshD+q83T3z
         ow4Dn/clxrktk+Xi8gPduQ/gM5Sg6dQ51oiyxzLPJ9Jqv+viCp/Prx3FCHyDM2lv7442
         wccl1ToxW0V+mZaSPSVp0IcGo1pugDWvxz5RPJDzF/OXRl/oO8ax+Z60Wb80vVjS1rlX
         7+UF975Isv+TtuHb+zI7mnsuRY7ft5P3UyU8kqPPdQCxncPb8OiE5RLXhKaDJEqyp/mx
         4BJg==
X-Gm-Message-State: APuU4Z/Z1Hhy6udx6d+2YZ99JjDkDJKlf7Hha8zRbYDZGSetuzhGqEwA
	elswB7TbDq2HpEGeUVj8HB7D6WyjxxnSfDxODU2CjvXVcyRsAzLcUPWw/sHuXltallX9j/yTPyF
	95GugxtU=
X-Gm-Gg: AZFdTZe2kolBFPd/2qJLb84erZ7RuzKMPkhX3ox8cN3YBWEnP52B7JIo/hRd1Nl8UvB
	JFidcjJzqT4H/F8MKw5YefWzXUirJcx0YTjXkTq82ucWoE3iq9DZgLNN/idwEhostOP8pc1Wc3f
	30QvosYHSGOzpUbUl/L88Kl01xCCRlzQFnfL5MHd/r9+Zk38vdPuOWprsCSRLQKEm+mjYpQsr9z
	SX6aTgQtuB9LQUNFgAelz6/mGji2jIxXF+nD8MR5iPBqME1GC6skpGNBCvLR7XmKtpYH6wn677K
	HW5F0vo6yQ4jXk0NO4iuHtIIe6egICuJkiUweW8m0XkOF3D0J6bpduXS8qjXK0uon3EAJvT33OX
	BvKBOEaPvowEDil3l8MJhig1oMVySTYs6BD/L756ACiMPGRKsMA4c0Yb/VCqgOdpJReHg26ED8k
	bljSqdop9W0f64e77mgr6OxkXHKGsN1WH909eZC5baxtYcW3mEi53AXvC38cMwZ8+VAkKG8DreP
	WF3gKcQ450Q9WVhWZpZmDOUMcMFq+r9TuWk5OXNHR7HbI+LYROZtolnZf00pXr7PH3QHAbyWvp9
	zyYTFICb6us+id8EfFbv5YrFyKYy2NRltlJ14YhPt7tDwLPaCdEqD7kjeRv7MBU4SKPISFDZkRL
	KzicAz1rVBzfxspmvZlsnEm+P5oHNpSrijVVjcQoy6KBnj1WZ1IEzm21ujg==
X-Received: by 2002:a05:6808:179b:b0:4f5:20:d847 with SMTP id 5614622812f47-57f207a5e2cmr5659188b6e.36.1796512316310;
        Sat, 05 Dec 2026 15:11:56 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:55 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 03/14] io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
Date: Sat,  5 Dec 2026 23:11:36 +0000
Message-ID: <20261205231147.4095031-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit 2f70f2cf62e87b908f301fd78b2d01308cbf2ea4 upstream.

A bundle receive with MSG_WAITALL can hit a NULL pointer dereference in
io_net_kbuf_can_retry(), or share ring provided buffers with another
request of the buffer group, if another reader of the socket takes the
data that the receive is about to append.

The buffer list is only known within the issue that selected from it, so
io_recv() has to commit or recycle ring provided buffers before it
returns IOU_RETRY. On -EAGAIN it calls io_kbuf_recycle(), which does
nothing if REQ_F_BL_NO_RECYCLE is set. A partial transfer sets that flag
for the buffer that holds the data, and nothing ever clears it. That was
fine while only a multishot receive selected more than once, as
multishot excludes MSG_WAITALL. But since commit 7c71a0af81ba
("io_uring/net: improve recv bundles") any bundle receive can put its
buffers and select new ones, and the stale flag covers these too:

    io_recv()                    partial transfer
      io_net_kbuf_recyle()       sets the flag, commits the buffer
      return IOU_RETRY
    io_recv()                    fills the buffer, msg_inq > 1
      io_recv_finish()
        io_put_kbufs()           leaves the flag set
      io_buffers_peek()          sets REQ_F_BUFFERS_COMMIT
      sock_recvmsg()             -EAGAIN, the data is gone
      io_kbuf_recycle()          does nothing
      return IOU_RETRY           buffers mapped, but not committed
    io_recv()                    sel.buf_list is NULL, no selection
      sock_recvmsg()             partial transfer
      io_net_kbuf_can_retry()    reads bl->flags

The fix used here is to clear the flag when the request puts the buffers
that the flag was set for.

Fixes: 7c71a0af81ba ("io_uring/net: improve recv bundles")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 6659f56e91fc..1f95b64731dd 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -413,6 +413,9 @@ unsigned int __io_put_kbufs(struct io_kiocb *req, struct io_buffer_list *bl,
 
 	ret = IORING_CQE_F_BUFFER | (req->buf_index << IORING_CQE_BUFFER_SHIFT);
 
+	/* only covers the buffer(s) being put, not a later selection */
+	req->flags &= ~REQ_F_BL_NO_RECYCLE;
+
 	if (unlikely(!(req->flags & REQ_F_BUFFER_RING))) {
 		io_kbuf_drop_legacy(req);
 		return ret;
-- 
2.55.0

