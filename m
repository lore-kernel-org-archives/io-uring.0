Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350563;
	b=wJI5ChQ1Y5ZdKSdOnygtxpZT+sFfUT+hbSdJC7Nw0F0ky+YS3NBnFwsoBTUHA2jp0WrN
	 DjOfA+QOqvwVtX4TQssIAnMjNdeMGzziQ/YteNthh54lvVsDameHbl4g12gO7U/zxuUjY
	 xSEU0rm1B9lN+FtP6M22U3CxTyyIjnujkBNlGWwYH4r49ghfwskCQyxshyHVT7/xddmKz
	 OO021iM3clH8DQHWpfTxMt0MNeuQVf3zI0HUC2xC6CnJlaUZZnmn/z6Xx1F1iGJaq/ZBB
	 RlW2XHO68pi6iwlYFFTa5yvIftGdAmqEad469dgQXNgwoEpZZgMKe0KGq8MxJoPznYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350563;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rOfMb48uahFHlFzRfM+441nIlOfzv5iV6AphHPnsGS0=;
	b=c3sJTolFgCYsfCfGNe1UUtX1flSp0jvV0syf5bqKU2fBwK5GkycXe9+wkrIsLUa8TMpH
	 hndZZ4S0VjKCPBBclYQrzgaGm3d3Nms2j3Rh3vpirrvMLBXx8fQeVCSfS2XCU967Lfqmu
	 9NObE/OeClygmDF8dYCTQpk+FdCtC38ssG9niFlG2NqMQEC3jZGMiGfysvVGTVJjhJABT
	 kqoGmnQ3rN6Ww27FN+q5nrWw9+omvjdaPeclx3hoQk/vUr5DLgsQQ/GRtC5Z3CPSO1nLX
	 vwymX44FjDdnblNzh08FixLIjPeQaHKcl1saUV07YU+5pwG5XSZ5zhqPiIqRkV/FmEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PRN4DlI1;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E06606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PRN4DlI1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rO
	fMb48uahFHlFzRfM+441nIlOfzv5iV6AphHPnsGS0=; b=PRN4DlI1DYQc17pXoS
	R3qA4+rq0gHEZgQsmOe1w5ILRIoOT5hndIDVvKyIJDC5YKydx4VVL70vyxwxSBIM
	YxlI66mYsVRilmzGzj3yhwnNgjVqOh8188gKFzvOfkog4UJMKxK9/ErYPdjHhfMc
	rrjGqGs9i8se6mdRGtn2Evsvc=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAHR4+QZCFrjTbXLw--.858S2;
	Wed, 16 Dec 2026 00:02:25 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org
Subject: [PATCH] io_uring: continue bundle sends with incremental buffers
Date: Wed, 16 Dec 2026 00:02:24 +0800
Message-ID: <20261215160224.4102197-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:QCgvCgAHR4+QZCFrjTbXLw--.858S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFy8KF4kXrW7WrWxArW7XFb_yoWrJr48pF
	ZYyrW5Crn8Wr18Ja1kKFWqga9Yk3Z5JrWUG398Cwn5ta17AF929w18ta4avF4UuFn7urWY
	v39avwsFvw4UCa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j6lksUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzxFgZ2shZJFSaQAA3d

io_uring: continue bundle sends with incremental buffers

A partially consumed incremental buffer can leave REQ_F_BL_EMPTY
set even though the ring still contains space for the current
bundle.  io_send_finish() trusts that stale hint and terminates the
multishot send after the first chunk.

Refresh the empty hint after committing ring state, and have the
send-side bundle check use io_kbuf_is_empty() rather than the raw
flag.  The send then continues while committed ring space remains.

Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
- Kernel: Linux 7.4.0-rc7, x86-64, built out of tree.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: a 4096-byte incremental buffer sent only 1024 bytes.
- Patched: the bundle drained all 4096 bytes.

Background:
- Commit 493c20769696 ("io_uring/net: recheck buffer exhaustion after
  bundled receives") added io_kbuf_is_empty() and used it to recheck
  exhaustion after bundled receives.  That change left io_send_finish()
  trusting the raw REQ_F_BL_EMPTY flag; this patch covers the send-side
  counterpart.

Reproducer and logs:
https://gist.github.com/ForestHYS/bba1cbdeae0dbab3d4ea3022e996492b
https://gist.githubusercontent.com/ForestHYS/bba1cbdeae0dbab3d4ea3022e996492b/raw/aa3eeb1d937320d1884a2bf5d0dd905bbe36d98c/console-output.txt
https://gist.githubusercontent.com/ForestHYS/bba1cbdeae0dbab3d4ea3022e996492b/raw/aa3eeb1d937320d1884a2bf5d0dd905bbe36d98c/kernel-config.txt
https://gist.githubusercontent.com/ForestHYS/bba1cbdeae0dbab3d4ea3022e996492b/raw/aa3eeb1d937320d1884a2bf5d0dd905bbe36d98c/poc.c

The patch was prepared with assistance from DeepSeek.

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d290089..2a384fbc9 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -63,6 +63,8 @@ static bool io_kbuf_inc_commit(struct io_buffer_list *bl, int len)
 bool io_kbuf_commit(struct io_kiocb *req,
 		    struct io_buffer_list *bl, int len, int nr)
 {
+	bool ret;
+
 	if (unlikely(!(req->flags & REQ_F_BUFFERS_COMMIT)))
 		return true;
 
@@ -71,9 +73,24 @@ bool io_kbuf_commit(struct io_kiocb *req,
 	if (unlikely(len < 0))
 		return true;
 	if (bl->flags & IOBL_INC)
-		return io_kbuf_inc_commit(bl, len);
-	bl->head += nr;
-	return true;
+		ret = io_kbuf_inc_commit(bl, len);
+	else {
+		bl->head += nr;
+		ret = true;
+	}
+	if (bl->flags & IOBL_BUF_RING) {
+		/*
+		 * Keep the selection hint in sync with the committed ring
+		 * state; a partial incremental commit can leave it stale,
+		 * and sel.buf_list may be dropped once the ring is unlocked.
+		 */
+		/* Paired with the producer's release-store of the tail. */
+		if (bl->head == smp_load_acquire(&bl->buf_ring->tail))
+			req->flags |= REQ_F_BL_EMPTY;
+		else
+			req->flags &= ~REQ_F_BL_EMPTY;
+	}
+	return ret;
 }
 
 static inline struct io_buffer_list *io_buffer_get_list(struct io_ring_ctx *ctx,
diff --git a/io_uring/net.c b/io_uring/net.c
index 1da762f68..4efa8391d 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -524,7 +524,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	 * Don't start new bundles if the buffer list is empty, or if the
 	 * current operation needed to go through polling to complete.
 	 */
-	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
+	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
+	    req->flags & REQ_F_POLLED)
 		goto finish;
 
 	/*

