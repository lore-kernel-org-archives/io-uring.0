Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494876;
	b=ysp9weLsrYv5caBKlzeLIVJ9F+ei0bqOIi+fCqh7O2bM28yqgDRjHXyK49Y2i2eKikuc
	 uRWc08OfVJjZZoATJ4gyncOJlHa8HAR9RUJYYbFDD0T59iE+P1Yt1z3kjklmop/pH/e9L
	 9SwqS6/ywitoftGEEc6gAHiMdqXjp8nAkHfauaaeDBLsw4ioaFp+rW67Aj0XeVMFE8r4R
	 AMaS92B8968J6dook7Ei5BY0u2fXSPnyQ1DExK/gNzlY/2heNL1KErQZjS0J7Y1wf4FnZ
	 eLl+X05nekcDnTPId1Qs1j/K/p1F3Xb1SZhjn0IQ14WVdw5R7fek4Jr8WzOqXNaC+3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494876;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7T5HsLlG3zMHPnovBfdF7aiByaZVu3hic+yW4RYS3xI=;
	b=BGGio3AKOix0tWDylkPRm7NKwwzVdmLGt3C3PRCJP1nM8ppEXfIdM/6Vh23Wb+izwgZD
	 EiFXbZ+jULJb7v8H4sH4SAWTkcLGMTrtuA/oBKteOeqXk3OuCjzRtffFG30oyIEyWyYDh
	 jEWDe4x4720DXqTvTsUUrAGjBCyjE94uuWNHhz0ngJ4gxswlpMRIcS6UbJymh83VdWw0M
	 OwjEw4fwqu5i4JHiuasCqVV8AJzk9nNWIvxlPUCtCpEXm9tMYnSuf6YKDo0IrVFRD3fSY
	 7XL0qmIfxfp5AJm/Em4pS62KqNHFYzLaEbvS3K8SBK+gpqDklifNy9oJCJJ8W82hSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dY35gQUk;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA38606A329
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 08:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA38606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dY35gQUk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=7T
	5HsLlG3zMHPnovBfdF7aiByaZVu3hic+yW4RYS3xI=; b=dY35gQUkh5V3k6S2nh
	Ozbl67mGPBLFcpoc7xjsxVPxGU3c1J/Pg6uzCbB9spcfGNcfXAy7jllr6HrJDLfA
	n8rGbIyo6DVbTqYzBKbf4qTBRIfPq8vxcPuRI1y7gZsmZiKzcZmMyKwlT6HkmumQ
	wayGuI9l3KgYZzNJh1FA0uGcw=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3HyBMmCNrwrNcPQ--.25996S2;
	Thu, 17 Dec 2026 16:07:41 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org
Subject: [PATCH v2] io_uring/net: recheck buffer exhaustion before continuing bundled sends
Date: Thu, 17 Dec 2026 16:07:40 +0800
Message-ID: <20261217080740.1878908-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <7243b5ad-551a-4c4a-8ba0-683c965b3167@kernel.dk>
References: <20261215160224.4102197-1-foresthhys@163.com> <eac2ff00-e2be-46e0-8506-a630e58e077d@kernel.dk> <7243b5ad-551a-4c4a-8ba0-683c965b3167@kernel.dk>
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
X-CM-TRANSID:_____wD3HyBMmCNrwrNcPQ--.25996S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1xKr4xKw4DAFyUKryDJrb_yoW5Jr4xp3
	yFkwsxCrykKr17Ja1kGF17Gayru3WfJay7G398A3yvvFsrXas5Kw1jkryY9F4UuF1xurZY
	y39a9rn3Z3yUJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jmwZcUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8g7c42sjmE5-4QAA3D

io_uring/net: recheck buffer exhaustion before continuing bundled sends

A bundle send that stops at sr->len in the middle of an incremental
buffer has REQ_F_BL_EMPTY set by io_ring_buffers_peek(), even though
the commit leaves that buffer at the head of the ring with bytes left.
io_send_finish() trusts the hint and ends the bundle after the first
chunk, without IORING_CQE_F_MORE.

Validate the hint against the committed head with io_kbuf_is_empty(),
as io_recv_finish() already does.

[axboe: trimmed version of the posted patch, kbuf.c hunk dropped]

Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Assisted-by: DeepSeek-v4.1-flash
Signed-off-by: Forest Huang <foresthhys@163.com>

---
Changes in v2:
- Drop the io_kbuf_commit() change; io_kbuf_is_empty() alone fixes send.
- Attribute the regression to 8742f4b5a472 and update Fixes.
- Retitle for io_uring/net and record assistant help in a trailer.

Environment:
- Base: axboe/for-next, de8bc37b3b3c
- Review target: Linux 7.5 development, x86-64, out-of-tree build.

Testing:
- Reviewer, net.c-only on for-next: unpatched 1024 bytes, one CQE;
  patched 4096 bytes, two CQEs.
- Reviewer, 8742f4b5a472 reverted without the fix: 4096 bytes, two CQEs.

Original reproducer and logs:
https://gist.github.com/ForestHYS/bba1cbdeae0dbab3d4ea3022e996492b
https://gist.githubusercontent.com/ForestHYS/bba1cbdeae0dbab3d4ea3022e996492b/raw/aa3eeb1d937320d1884a2bf5d0dd905bbe36d98c/console-output.txt
https://gist.githubusercontent.com/ForestHYS/bba1cbdeae0dbab3d4ea3022e996492b/raw/aa3eeb1d937320d1884a2bf5d0dd905bbe36d98c/kernel-config.txt
https://gist.githubusercontent.com/ForestHYS/bba1cbdeae0dbab3d4ea3022e996492b/raw/aa3eeb1d937320d1884a2bf5d0dd905bbe36d98c/poc.c

diff --git a/io_uring/net.c b/io_uring/net.c
index 2066a80dfb86..aa6a84ffbfc1 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -558,7 +558,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	 * Don't start new bundles if the buffer list is empty, or if the
 	 * current operation needed to go through polling to complete.
 	 */
-	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
+	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
+	    req->flags & REQ_F_POLLED)
 		goto finish;
 
 	/*

