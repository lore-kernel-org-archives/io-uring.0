Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590093;
	b=IVjVKdfi3/xhkF9j4r+kMDOifVWsXL4M0qbn1iEqWp+aRbG2EETJHEDeED1sXVYxPmk6
	 PPGU0ju6LvtUUQ36UvAhGUrfrIS25uSjPdNukcLspOtJ8pago4Lvm1qTaJsUlOM1pPhtp
	 juyqFW293eVo2dmA0lSTch89l9hBfqnJGSjnEVZlA5WozyKkd0GVrNaJlg8/tEbAgaU4O
	 99972j0Ft7pNGhmNrIxSTmW+vVyukkkWEf4zkDwNef0bfsjcAcfoVeo/ZYrp3X8e4VRih
	 rAHl843KMNuy5k5HNPKJxrIziOQycw+zoMxchgHi6RJphuHt2VQLmhznzF0tL7dXo1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590093;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0b00al1+VK+KY1iZSRLqAmHs8O2SWre9ZspYbYDmZn8=;
	b=BmZoh8g1RoALS/8IBX02Pyj3czUoNslv+qvsSFML46WBH5ax69Pn2WNpE8qWFc0KvHxS
	 ha1qtl9xJ5HX+YB1DzdUsA/K+5lVxf441aS7bFW27TbmmPpefzJjRxkmT3f+GALW/kw3Q
	 Z5906VEH8EEfJns8+PybRQOF/jMiBEDvREpUqybe2kSWOhCdpFJABA7Lb4S2HSMCH+Ef1
	 FwUA2/CUaQGTsBcoNmMFST5trY8CWJJKmKiCQmAuMZ/0LQdu9xj9sv97mLJkRpwCwfJdn
	 aHqhmIKWm8cWIarzPp6hRS3e/Uce9d+b/CXjPRrGm1whDoVI9YiNMGV7TZT7Dn2VCnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=XlBXSVr4;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30015606A31F
	for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 00:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30015606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=XlBXSVr4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798590090; x=1798849290;
	bh=0b00al1+VK+KY1iZSRLqAmHs8O2SWre9ZspYbYDmZn8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XlBXSVr4bHsUEQRfOesFl+3WdQhKr0HkQX7T3Y1xhVzZzJ41gQQk3wye5fUCc6s1Q
	 4BGYhMXJ5BmuKCxSoydI+kabY++sfBNGhRpdjVgd/yElxbtUd8GJ0bdu0fAAWcCT+8
	 gEe1TZO+j9v61a6SQr425ScPx562Do4H2YTgVYwcGE2INdn5WzchkZV0UI81IxemVw
	 WUEpYvInNyRUOorCn+hiOUxjJnx3fPa86+Bx2UEpmMq2Ce2+a9gmmMtzbsihPV7bop
	 GjEX/dSAzl3L6x3FxjtpuF4OSDrCTROYOu9EnUu5tAOwgG8qQhbaparCtUdgTIa4Xk
	 XXBnl6nFvMtow==
Date: Wed, 30 Dec 2026 00:21:26 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
Subject: [PATCH 1/2] io_uring: keep the refcount if the last put completes a request
Message-ID: <20261230002112.556973-2-arsenova@a7snv.com>
In-Reply-To: <20261230002112.556973-1-arsenova@a7snv.com>
References: <20261230002112.556973-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 876e56e3095097e6203584fffc343cbbd0077faf
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

If a request isn't complete yet when its last reference is dropped, then
io_free_req() completes it from task_work. It clears REQ_F_REFCOUNT for
that, as the references are gone. But the request may still have a linked
timeout. If that fires before the task_work has run, it finds the flag
gone:

  WARNING: io_uring/refs.h:17 at io_link_timeout_fn+0xea/0x100

There's no other harm, as the count is 0 and the timeout doesn't get a
reference.

Set the count back to one instead. If the timeout gets a reference after
that, then the request doesn't complete before that's dropped.

Any user can trigger this. With a loop of IOSQE_ASYNC NOPs that have
IORING_NOP_TW and a linked timeout of 0 to 40 usec, it takes about 0.1
seconds. It also happens with O_DIRECT reads from a fast device, like
null_blk.

Fixes: 5530a5102e3c ("io_uring: post io-wq completions from the last reques=
t reference")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 io_uring/io_uring.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 32258191424c..660816b65082 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1098,8 +1098,11 @@ __cold bool __io_alloc_req_refill(struct io_ring_ctx=
 *ctx)
=20
 __cold void io_free_req(struct io_kiocb *req)
 {
-=09/* refs were already put, restore them for io_req_task_complete() */
-=09io_req_clear_flags(req, REQ_F_REFCOUNT);
+=09/*
+=09 * The refs were already put, restore one for io_req_task_complete(). A=
n
+=09 * armed linked timeout may get another one until then.
+=09 */
+=09atomic_set(&req->refs, 1);
 =09req->io_task_work.func =3D io_req_task_complete;
 =09io_req_task_work_add(req);
 }
--=20
2.98.0


