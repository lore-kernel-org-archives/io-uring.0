Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512395;
	b=n6WCWIkl39fFI+RwqEPhdpo/wrxj8Q3nzhYf+t6q6ALD6x26TL+CHpHHKSk75z5QZ7go
	 TzjTDWlHjw6f5XWqr99IOM50RrmN1JDbbJQeuIiXNk/rODEgg2bPp8QMbhvq/r4sStw15
	 rVWbiUQ3PQURP0OoZKrp69NPz1bPMVLVpZmPZP140PSaenF8uL9qJrTLzstMXH8VAVd/z
	 PN8bt8MZ5BzOgUpnOjm56+6Kqs+8GYvb729mkmAQnk329EdbTDCznMVjIHZCWezIncvBL
	 70GUbznFMziOIa+41IHr5dJtO0i6R1SHJDMIK67t/eT0lJ+BiMvdGgSEo8dOi1YEJ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=raUcrBN2Xgn6pp3LZ4LXbvDeZvKSnvNlURi2orIxVKg=;
	b=e0CP/NnphiVNbSkK0UFKHVw7+pGoAuEdziZzKn5KylHQDuiEFQq8S1q+wTW8xqvaAHX5
	 2gKQHZmT32W1wqfOjP7XXdBWHGh8AOBe0ibJ7tkZ+J+Uphb9zz+t5oPGyE01p/zKVbZgL
	 9jnF9QjcdmrNB8gfZuq6AV+fkf7KYTkoG9uzjAwDDrxWu9DPPUTTRuBs559IwPDL0OgUs
	 Gi7TgD+wdulwQ0qS8BeM2+LnBbwuMefrG2IOWDxS4M1MKYrjUE0I9RuB6xRNH4XJf87fc
	 IzSloNswG+eZd2NLYr9Sc3MCGG0bHtUfGUrQfYLqnvNkBJHLEm+2QYexL89CVFFKb5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zBYuzn+S;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E348606A330
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E348606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zBYuzn+S
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86210f31496so1413301a34.2
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512394; x=1797117194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raUcrBN2Xgn6pp3LZ4LXbvDeZvKSnvNlURi2orIxVKg=;
        b=zBYuzn+SWCKXgwybm5tg+eaQ3RIFw4NBpON51+1fdbT8JPItDmAdAbM0nYj39SuAmz
         ZO3eSuj3wlzUoE080rGn1F+8z9h8vFObvbHr+Merry38OSMSwPo4wMZI4f/n5ZMArmwp
         /1284UePGLz+Fcy+sUD3fMdHO8F/rPL0azVDJetWdArcS2jeNvtCkGfTkVza60ZVNeOa
         T2DkNF8Qy1NKvWd8nCqo7B5IaDDDkrtpqWkAIQeRS/HxKvCv0YheRv2tQ0rgofr10X/E
         CJGyuTfYmS5s8Eb6ZkCg34AmEz27gJ/CGoc7e2Yt49ge4VLMcXacQjcGd7As2Hf/m+sA
         g/sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512394; x=1797117194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=raUcrBN2Xgn6pp3LZ4LXbvDeZvKSnvNlURi2orIxVKg=;
        b=fq9Go55bTOm9S8W9VjMSjR4TGxi1Zo1N1lrVVQ7V/qBDrvST/rkEzl52ZpxmsuqaiW
         GOL7qAdkJ7y8piJSyD/75fppZceJuSFlWJlRmsrOVmLUX2dYUhqXYbmBnGO2P522/0Oj
         KR1+lpHLoeA7B62ECX5gNDT9UosIDLLVBr/iYs84k6AXG5+toup8R1MA8VSNzIuBvucm
         OzMu6BNhT0K9L1rpm/LLWBc4jYXRwxWktBA+M6xRuQm58uA5nPQc8fkR/N08MMY/P8SZ
         Rw3r6sYZUodVBzCDFm2BB6WTMLpCbKHvZSHgv4rnDEI/kxI5VbDkvQFitM7hHfek2ZDn
         pa3g==
X-Gm-Message-State: APuU4Z9f6IK90bxm1iCNibu0aB3+cUTaJ5wrXgUig3fu8sjZHHgEakFc
	dE5qDYkjx5yH4EPlpCNP5zdJpSOYXXvcduZaoo+gF5j1BVGLYAWw6cu7wRERexhKggY=
X-Gm-Gg: AZFdTZfrRP182zfY/lY7eWTnlL0vTqIi1nfRgFhlS2HVZjieky1NG3lvV58AIjmeAZ+
	a3rKMInSzicb9ydeP4eMtAWp6SCR8XH8yVO12VB4JzAXPHyKYm3vPun1G3WUtrw3I9eYe1RovSG
	06aUjHRnTdbwvjPuBS4OpeX8A6MM2EzZaRcMu9qFsUAcfxmFuov2oZeju/zlkrgsBoRiMDK7JIg
	lfYuLgHLOA/wc6KCeJ2+0eI3migcnUJAvDzUIl5T+pXSYs0lymsADTV4gYPrfKlSfvgkXMSFjZV
	lfWYkhENZgAiTxxlQskk+gSl24Mwco57Oud3os+d3KRqeVmiAUmkBt/jMduCaQqE0/fibgdb25v
	JpOVb+soTeR1P13NSBQKfX7iZLdu3106g908k4oAiAkD3MzHTbY9ybBAxY1YIAr30PWHjLC9HBW
	EXvn3DhTi1gxIiSkCe6B1U2sIdDEZCqQmK9+3ySY1kOa3m7UIvNAZQw+Ro8dbUTGvHZQoPGG/Gw
	UpGzUNJcgKoI6C5jdyq22nnvA2UXdgNMGk/F+nunfKkfqRlFp5/SXUIc+3BCMhap1puRMpvD+CT
	iN4IzfFRp6kCjadTdxMYZ5f9IwbFGadVZd+IyfUzSS+ivoImPMgQqAjCnFD9d7ZdoViXYT4iGTv
	r3ej7QvZL0fpDS892MILpuWW/QLxH6Y0Cciyn
X-Received: by 2002:a05:6830:2702:b0:862:b76e:3a73 with SMTP id 46e09a7af769-863f89f0a19mr6723612a34.29.1796512393981;
        Sat, 05 Dec 2026 15:13:13 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 03/15] io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
Date: Sat,  5 Dec 2026 23:12:53 +0000
Message-ID: <20261205231305.4158103-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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
index 873d66a06b36..78d29008919a 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -428,6 +428,9 @@ unsigned int __io_put_kbufs(struct io_kiocb *req, struct io_buffer_list *bl,
 
 	ret = IORING_CQE_F_BUFFER | (req->buf_index << IORING_CQE_BUFFER_SHIFT);
 
+	/* only covers the buffer(s) being put, not a later selection */
+	req->flags &= ~REQ_F_BL_NO_RECYCLE;
+
 	if (unlikely(!(req->flags & REQ_F_BUFFER_RING))) {
 		io_kbuf_drop_legacy(req);
 		return ret;
-- 
2.55.0

