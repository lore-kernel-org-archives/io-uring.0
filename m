Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199442;
	b=ykc/A6ak5E4TXKpn9l6hyeugMWRx/OF9g/CBhJvnpnV88fHuYPxFsNtj3DmBr1YTVgp/
	 zY+r0T79VD6ev8TVIwvKd9KAktjKOeH78wbTIaaoLTssCprmRN3HGOoaDDiltdHgvsUm9
	 soHb2lXOwXRwRB/k2dgNKdy2YqQqpBCsTQibMGCeQ9XRXZfsfknms5/WqbzMZVGmBM95S
	 dBOJJj8tOXGr/05+7JIODImiES8IXy5UD+EclV2BFRs6cV7mKMC3QQWFRATNrhUX6K6AK
	 KcuEKBuPr+hU/TlYyL9fM5mvUbgyuvrDfaav1lFs/JuWhTpQBsnLwDzFhWWdFmmbKKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=R6948NmuC4b3hXChaFagpkFYdOdAA1c979DcPBBr6Qs=;
	b=3rHCAT/wU4zU1uDb9aAK2Wb1xW+SudeOM1N0k/WtBjPMfKnMUy8y3P8oyzh8Z2uxeGp1
	 voPfEA6/QFO33iC4gmh6bhl+poU8Jm8Ge1qXCvZO7IQgFZyixl9f4o9p1cBlAZZW37mhv
	 G94eccCrvpe/K8ux7+AdIkgXO7OjDEeHpNZEoYup+jEkn5Gu0sJw1GRkiQ2ljf1MNlX+Q
	 bPXnbx5KaA3bkoW1yIecGwm8h68jC72NfyIAHV88CFb4kJXEo4uhOuZofFauyGUD6KBhc
	 uB0/1UPUzyI3L8CJrIdrdUzD8dbdhYZEIchsRTG5sMviSg6ou7IGxnNCcaI1I96YliQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jZBFmyIQ;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCA9606A32C
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BCA9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jZBFmyIQ
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-70b875f6f13so3295493eaf.0
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199441; x=1797804241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R6948NmuC4b3hXChaFagpkFYdOdAA1c979DcPBBr6Qs=;
        b=jZBFmyIQaNYLhtU0hhNxeBep0zd1c5mZM0qnU80RoTb+8hXW+A0OJxFZd/D36YuZgl
         I1AVYgIpbwLKnHPMC4TV8h4VxXiQ5H1a0hCYBGXXyP11lBs74zfPS4zG4Gf3dmvyt8Va
         zYJvaL1/DJNZ5KU2w4QvjU4KL9XS1o4kyfWGHhIrgV11wTlTF8bK4FFo3GjO4QWiozYO
         XynaT6uU0UEKO54RXR1++3I2hh5SHqMgRp0qUt9Y68XSY2/rDitqbvMDvH7rjdfXkpzq
         XofP8FIf4XEvWb+YHTQZKkpqc2VmyOBHAx8XlH3mpYISQi058RJ2DajG8IayKSdN22e3
         1BEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199441; x=1797804241;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6948NmuC4b3hXChaFagpkFYdOdAA1c979DcPBBr6Qs=;
        b=SObFgKVv2vfDQuZDOn43eEGA213xFfIQ9BCDyuWwoWaz504u7GMatFkmRuSRLHHfSH
         4UYxGIxu1Pe6IAouNFAuwJm/+Pr3qYVVVFgd2bQv1+SLh7YjM178m3ULK+pKVWwJ2+EP
         /u+ZjJfPoVbOFwemnMiQG5aYuc+Y4HTKfI6W+2iOr2J00fpzJ8HG8KxGyqZtwIUeh7Lu
         0yaKuX9b8EoYLe+lV7S2QWQkeSA9KUswr1IOmu1gijktLb6zEUyB5NyU/REQLYKt/6sI
         DNO/GpxOoUQhORTWAFLCpvGu6TkgUUmXcI4xHAfFKTwaxwl/dpXJzuAMZAwYIytreSJ6
         ahLg==
X-Gm-Message-State: APuU4Z8gf+a3Rnf5bPos76zchLun9vew90ytlSgXu3fRtR6yLI+zxvcY
	OKnFBLuBNy3SKlk4KNB/Ry6vNAhuttLrPbpU5XLv/Lqk61FHTBt0MKGld0cZG9PSXv8NPHXgRs+
	hS64hjwA=
X-Gm-Gg: AZFdTZez1wR85W1c2dvyf7RchucdtXplEFOHoLgtK4r7/NLeYGqk7SObnT9ELeypT7L
	CC0cslD86rBvaNbFJ8+gU2NGDM9oFqZXGGxHjeGkeIprGtxHe3OQaXRjexfezOmRcaultHLm6Uy
	tDod5AEo80rEuFoLyNi3VsPV3aKuUOJDs8EjpIjsq0c+19wVNbX/zv/JBuAO3RBCSf5Md1YtSe4
	FSEYCpdCy9Bpj26siy0xdIY7w4Ya2MkFOTJUAbrvPWeiqtCooGXvqpZEXC8GK0dXAFfwkqnvx67
	u1/c5H6xiRwW/b9yH5KXm/S2BD8eZ6TkXwayqU5rv1mkx7S/Smf2KLgA/yghRPGhkkVOv8wcPo6
	DdVAy7sR96NxKzX+Y8vtfuQj+gC83gRMFoNYghSgnyGjIo+TU5zJxcBz9h07E9BSkqg6Iy7qaKp
	gQqTy7x/upUmFSzn8k7IhPe6tK/pPNksDOj4hV0652Ut6JLZYYrVUud4BlTPgZp2yn+g6vBMJMg
	lml4ZGNM9leVnvXpRdz+43GERYVx8I94fyw+cCnqhNBarlGcgY6OQHKvGn2p+sk8kMy3Fm3URui
	M/esGCwfWFokyVBoE3pgEff7srDQUa4D0lKfSrb5WDP8pNjjZ9fCeMvhoyU37xIKxiClrSvmOIK
	zBMCHRvegQAo/Lqghdit9ty5loBvzw2a7x28h
X-Received: by 2002:a05:6820:1ca5:b0:6fb:b922:8d30 with SMTP id 006d021491bc7-71c5f9ddd8bmr5231701eaf.2.1797199441300;
        Sun, 13 Dec 2026 14:04:01 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc3fa77sm5871865eaf.10.2026.12.13.14.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:04:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 3/4] io_uring/net: recheck buffer exhaustion after bundled receives
Date: Sun, 13 Dec 2026 22:03:53 +0000
Message-ID: <20261213220354.2621924-4-axboe@kernel.dk>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tomás Senart <ts@perfloop.ai>

Commit 493c207696962f0914aadeaf14ae6e423f34bfce upstream.

A bundle preview can reach the published tail without consuming all of
its buffers. A short receive into an incremental buffer can leave that
same buffer available, yet REQ_F_BL_EMPTY ends the multishot request
without IORING_CQE_F_MORE. A short receive can also leave unused
ordinary ring entries from a multi-entry preview.

Validate the empty hint against the committed head before ending a
bundled receive. Keep the ring check in kbuf and leave buffer
consumption and the other receive completion paths unchanged. An empty
hint left by an -EAGAIN attempt also no longer ends the request after
the application adds buffers.

This affects single-shot bundles too: with 8192 bytes queued and one 64
KiB incremental buffer, a receive with len 4096 now returns 8192 instead
of stopping at 4096. With len 2048 and a 6144-byte multishot limit, the
first two completions keep MORE and the third is terminal, instead of
requiring a new SQE for each completion.

Commit 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties
the buffer ring") also made these bounded receives end early, so this is
in part a v7.4-rc1 regression. Real exhaustion and other terminal
conditions still end the request. No CPU or latency improvement is
claimed.

Tested the bounded cases in QEMU with the liburing-based
recv-bundle-exhaustion.c reproducer. Bundle/incremental testing was also
performed in QEMU on master and for-next.

Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Tomás Senart <ts@perfloop.ai>
Link: https://patch.msgid.link/20261210-hjct-bundle-exhaustion-v1-1-d2cb10e55d91@perfloop.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.h | 12 ++++++++++++
 io_uring/net.c  |  2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/io_uring/kbuf.h b/io_uring/kbuf.h
index 401773e1ef80..4a7dccc0ac23 100644
--- a/io_uring/kbuf.h
+++ b/io_uring/kbuf.h
@@ -94,6 +94,18 @@ bool io_kbuf_commit(struct io_kiocb *req,
 struct io_mapped_region *io_pbuf_get_region(struct io_ring_ctx *ctx,
 					    unsigned int bgid);
 
+/* Validate a selection's empty hint after committing the consumed buffers. */
+static inline bool io_kbuf_is_empty(struct io_kiocb *req,
+				    struct io_buffer_list *bl)
+{
+	if (!(req->flags & REQ_F_BL_EMPTY))
+		return false;
+	if (!bl || !(bl->flags & IOBL_BUF_RING))
+		return true;
+	/* Paired with the producer's release-store of the tail. */
+	return bl->head == smp_load_acquire(&bl->buf_ring->tail);
+}
+
 static inline bool io_kbuf_recycle_ring(struct io_kiocb *req,
 					struct io_buffer_list *bl)
 {
diff --git a/io_uring/net.c b/io_uring/net.c
index 688db0f4af4d..7ba978b36d0f 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -903,7 +903,7 @@ static inline bool io_recv_finish(struct io_kiocb *req,
 		if (sr->mshot_len && sel->val >= sr->mshot_len)
 			sr->flags |= IORING_RECV_MSHOT_CAP;
 		/* bundle with no more immediate buffers, we're done */
-		if (req->flags & REQ_F_BL_EMPTY)
+		if (io_kbuf_is_empty(req, sel->buf_list))
 			goto finish;
 		/*
 		 * If more is available AND it was a full transfer, retry and
-- 
2.55.0

