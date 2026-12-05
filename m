Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512415;
	b=DOnqfnSYhjaxaXYazmwe6hNYpVFb+Idk+5goemdqHnlfiMl+uomejHJObhDcaA1iBtWj
	 3o2hRpUvvH21O6Ub4WJ0pygng+9ac2vMZzFBv0VsDp2ZYrjvBqGa3dOL58Z5yuloRZJUU
	 baKnzJj8ut3pT0yh11Ib5pXLtpjHmy/zVq9Ggyday6W2uHDy42KbNCBWU8cWo3CvtZeqR
	 Z/ErRXRgxUcQauj5PFKD6cxVScik7Yk9QgzqI+P/6dA7VqRlmkQIiXCmatyQJs+yxACAA
	 hSaOkPf45Kox6Iy7VNq+I2vBjJWyYbxr5gnPbjL3w9lxeKoSydObL8cK2kThPfhZc7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DTvGSU3seIRj0FQRrysXmeHkNKFbiIJZSBxXKJrJFvA=;
	b=ASu/PCO8535LjBC03MPtxpDN7j6/3S/JyEtLRLOvD629Zx8svTdmO4dkb+RQR1WPkVBJ
	 eFXCTGqBun4hkOkHTYnsyr73XnlSlVdouNSzq4iMlfLlY10p0895oM7C40Oi2jbsR2v8U
	 ZtSd9u5hxgtTOINcfgJBu73aXbym47ZQrPC5wNDsLv9xvIxET5awT1pgopvJyREpTXARo
	 u7XBGikDPjly0p1M9i6Dv97BSlRcDvc/zl5DMeN+z2dN8WPEir1meYE65gIHKL+P8aMX9
	 ar4WLDt9TfgIv/qo01McyXlKp+XZxmwSVxhwyzGPBwMMzqpy22WyKClqNQNL5oa4fxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=N19m7YKZ;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9E9606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=N19m7YKZ
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8633b750a12so1040786a34.2
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512413; x=1797117213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTvGSU3seIRj0FQRrysXmeHkNKFbiIJZSBxXKJrJFvA=;
        b=N19m7YKZa54EGKlljiAko/F+pig6BLByc494P2QqVDEItpNScXyRKo80RoxRG5MFdc
         r9+ipp8m5ckecK2E9TVqqatpmYQd9zYe+M5DPZ4W3+PdRdCpmctZ57P/x9XUaPoSRDfC
         HX/QRfRgNX/PzsPIw76qRrd6z5EUwRoXZ/RDbuxthJ4NYs6Cc7xwPBAPx1cbyobAN/li
         3If5e0YZEGRlWEiLKODHIeOt0ecqjivQVHun+qX6E9OmNwhuefuPiZUYAp7F5vuRy9kz
         LDyySOyMpSjsirCVQ9sbAASO5kOgDF2kvtmTrxBFr3wUwiqybCSj5C7Ut0nHCZWxeNyE
         irxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512413; x=1797117213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTvGSU3seIRj0FQRrysXmeHkNKFbiIJZSBxXKJrJFvA=;
        b=BzXAcJVa77Kq8TK8zK4CTXWHjzmdLg5Re3v8XzArh2qzyMqvyqcvqOKPGB90CpL28c
         waShY7sn+IgMalYCkwZ2mKYaf63VC38dB9ORgQzHHLc43fLGWMiClf6xOkFpGcoFGMrs
         0oDXOGAZFJSbJ28cwhrIL1sZmlhUuCbUCSheSZJ9+j+ComAG/2sDowBRY610qGzPHqH7
         hn4u4mCFWomtjyRPu42s2OtN7bbFfT5aUsr2pD3xti/yMAtaltDeN7OzeCjFPuwrCpQE
         jTeuwSLuVQiwFiAbvPVgOdMS6lMIlqUIaIl58iBA1EkkB+zdmVALUVUDn5JpCGT0M44p
         lkcA==
X-Gm-Message-State: APuU4Z/mdD6DhRlE6+kdARvY5TXZWgSTtyEu698Zg+nkM4hIWtXAJ8Yr
	lkZsSR84q1G3jR+O6aQyXauMYUW1ikg6SX+AYoNSwo8uyHhRHWnAckAx5f6LlS90MxSki8oZhZm
	24wgyRH8=
X-Gm-Gg: AZFdTZe7FIaC9rz0xmot0KJ4+Nvf7LjlEQs+OZGJjIl8XDgsaQOacOznJvGS8g5cdM+
	ps0xssvJVpzMQ349bBjwIZAPjTJwNnfZVVEfXIY9ECQEcEFrjQ/3AwrnQ2btPt2OGf3enuK2oXa
	2V7514XvX6I+Warj9nqyO4bGllIVHfbShV1A9AShPw+7IaQEY/P59HZ3piZ3Jz9Kh+qOFNI0bcR
	e873TsRUW2CAwGzj/Heq+QaQXajuQgGTgpnVUEi7vPu8g3Im36+v60pKqdfhOYvQws8owkNJshk
	lRWZAfJSPiBerSQipGMiNspcP+ZV3LJuaemhXP3QogV3bf+HDaiUabtARkOGUKTySa8SxfFAEf0
	+f8noJWPnMjQ76DNuUc4oEKC6jEzQ1nAGUOvEaQBxMcCkOUuIHug4+AosHSbTBzhfleYU04yryi
	lt+cF0pUEgPzwTBxjQVvhpXXjEh3GgJPpheN2HZfuYBznb+/DZyPqCt2YVuG10XwCMLGT2dklLC
	Qb1V1YTSV+3X8PHzq2hLXXHF83V0aIhXo+hXblgd5PdkBi77YRBHj/zd6DBLBNOB84ARU32Tcfz
	T2vAEGZ6VQkMLLf/LLI7jyfKorCXqSH8hjy/q7J95z26JdmUHvxzCW+GeRCfpaJKsk4jbX9iDX9
	DGxMoI/C2t2nZMbhhGl2SLjTH/hj7EG7BsJRGQg==
X-Received: by 2002:a05:6830:4c0a:b0:862:cbe7:668d with SMTP id 46e09a7af769-863f89152cbmr6834494a34.2.1796512413092;
        Sat, 05 Dec 2026 15:13:33 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 13/15] io_uring/cancel: arm local work wakeups only for submitter
Date: Sat,  5 Dec 2026 23:13:03 +0000
Message-ID: <20261205231305.4158103-14-axboe@kernel.dk>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit 709d9af776febf3a0773727939742460a55e14e2 upstream.

io_uring_try_cancel_requests() arms cq_wait_nr on every DEFER_TASKRUN
ring it visits, so that io_req_local_work_add() wakes the caller.  The
wakeup goes to submitter_task, which need not be the caller.  A
cancelling task can visit a ring whose local work belongs to another
task, and ring release and io_ring_exit_work() call in as well.

A cancelling task can also visit a ring that is still disabled, where
submitter_task is NULL.  A later ZCRX event then passes it to
wake_up_state():

  BUG: kernel NULL pointer dereference, address: 00000000000008e4
  RIP: 0010:_raw_spin_lock_irqsave+0x1b/0x50
  Call Trace:
   try_to_wake_up+0x51/0x790
   io_req_local_work_add+0xbb/0x1b0
   zcrx_send_notif+0xf9/0x120

On an enabled ring, the same arm can replace the submitter's cq_wait_nr
batch threshold and cause an early wakeup.  If the submitter is not
waiting on the ring, a later local work add can still find the count
armed and wake the submitter from an unrelated interruptible sleep.

Arm cq_wait_nr only when the caller is allowed to run the ring's local
work.  The submitter-only rearm before cancellation sleeps already uses
the same ownership check.

ZCRX could skip disabled rings, as msg_ring does, but that leaves the
wrong arm on enabled rings.  Work that ZCRX queues on a disabled ring
waits there until the ring is enabled, or until io_ring_exit_work()
drains it.

ZCRX events are the only local work a disabled ring can receive, so the
NULL pointer dereference needs commit 0719e10d826a ("io_uring/zcrx:
notify user when out of buffers").  Older kernels only see the early
wakeups.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that execs with
an io_uring request pending while ZCRX copy events target a disabled
DEFER_TASKRUN ring.  v7.4-rc5 hit the NULL pointer dereference above.
With this patch, 1000 runs completed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: 360cd42c4e95 ("io_uring: optimise io_req_local_work_add")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204184949.185716-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/cancel.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index b2fa12354499..e0eb66ec33ce 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -543,7 +543,8 @@ __cold bool io_uring_try_cancel_requests(struct io_ring_ctx *ctx,
 	bool ret = false;
 
 	/* set it so io_req_local_work_add() would wake us up */
-	if (ctx->flags & IORING_SETUP_DEFER_TASKRUN) {
+	if ((ctx->flags & IORING_SETUP_DEFER_TASKRUN) &&
+	    io_allowed_defer_tw_run(ctx)) {
 		atomic_set(&ctx->cq_wait_nr, 1);
 		smp_mb();
 	}
-- 
2.55.0

