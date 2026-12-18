Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612462;
	b=i8p8G2RVgwN5zsMCumyAmJa0n7iWm0joOpwjJkXH66IMYI+pjiuTFoLxuNxz2rpcYz2r
	 BU0F4PU/P68OSQWef29/aHLzonnFzFsV27F+Gu1PBcYW0ZRRev1d7lvTWTYadH3FcWTBt
	 1ZDIPL/mEwCIIX5W9R7SbJEB8aDaqETbIdMoPMJ07u3zQ1JJ5k9ZTF4zz5eGt7k2g3kw6
	 XRlmxRMN7uI4DCuy3zgiBOOkzl5YlXo4Prs1lKMz3J5g8VaOvMh/zy8wjdiSlIewB2XdU
	 j0v1UfP91QCqnafBzppqg5JXfSkRckhqZ/dbSO+olL3Mf0aphQ+kPqDQ0iY0ZTf2oqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nto7UC4Us1JaN+qQRk4YlJcWodukQn1yp3THkz5PiUE=;
	b=gL1lWJFfvO0i+ecxu70IDrml2MNbIxP9BZITgM6QNtfffL8Pdh90ymxNcon2/oHX+9/l
	 ChTX1KLFLKJFm4DjmTZhziIwbPz+fwKB1Ee1lGndPwvwvTSBiALlq2hSNfaZQQ4bC+jW5
	 1uLiOB/zHNsR+oZ9IALr2abT9OAiGlEGbTLcZ8JbBIyMOm6TTtoZAZLZJCY5384K7O7Ck
	 QjCkoHvhrWzHFg1zhVvukeq7rzDvTRah4JDUAf8+mVJoMBX+6DEoMyxMP0AxuE+BYTxv6
	 /Wk+kSXHTlAerJScA0HU5bmNTEuhFfk7mDfIcWHzZRyAUmxetspZ5skGffTIG23sjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Q2CiFenk;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8509606A6B3
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8509606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Q2CiFenk
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1283894b6e.3
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797612459; x=1798217259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nto7UC4Us1JaN+qQRk4YlJcWodukQn1yp3THkz5PiUE=;
        b=Q2CiFenk25aER1i7fUIkuZtoWldHKoQtvWePLU3J7NDoR9OEw+sPYfKFv8uCi3Grou
         21F+k3jA8vQ0yILQOP5VDUPepLLSTJBDcKTI46hmlBeFOeOpA0CSdDWUH7bOBVl87Fkk
         MVQbLA+QVjis+UWu/gawhwrvwJRx88YX4+aZ0JlGeJhLf7w/lfhwJq7T7Tz4cvjT9DWw
         x4AX+dp/hTsg1EYbDTGaajxM01c2sb/1shcRPdfMpCeRMnkyyKmVspxkLeO9bgftacff
         4RsyPQLmb6NhOYY3Qn0isdPUc1QbWnTMhv4FOlJYMq5IiI3FUIlMh7SB7dWa7zHwLydq
         cX2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612459; x=1798217259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nto7UC4Us1JaN+qQRk4YlJcWodukQn1yp3THkz5PiUE=;
        b=XmGlc3w6GZgsMBIHlCv3JMQ0YegCPCOjoO9vjWrGSLxbY0GvBQ1xPTK2Hwe0mCbu1G
         eDSS4LtNhk7GTJZeRfgxB7AU+9SYSZI+n6dLNt9oI3d9/tT+bbIMyuo64oxNgQoGlswX
         w7hD0NuoHgb7YS6hDBMnQ30510x1jnc+++YKta7t5JSh8rcF8JAvvV84oasuB8KCjT5H
         0HHxUQ2OEToZz/kHdxbbeHq7ahEedA/uBhs9BWJjXM4DaX6tTYIAZO1otBGwKoarMKzd
         QmEu/FaxpIibSIlIXXmFyF/VrZSEKiTLkNbkEQ5W5LOxBYgOlU9ha8YmhV6r+ZrAdbgX
         culg==
X-Gm-Message-State: AB4q+uFzQspFMuTSsS6UxjU5mo0tNrOQvfZiQ/dstlewvKdpx0F4sT1b
	a5LMOtiuMsVhTt4YdUMpX4U/GmiFHjJTmaKX0U8SkhYkEbYC7HI5wS9BykqaePZRSL4=
X-Gm-Gg: AZFdTZfR/sDOgqQigExbRcKbdyjmMbLPcnPEDvJAqQD8yTgTdOkv5ezJt4gmXCpEAG9
	4gxkD0FEqaaiQfGqCLsOLjgW7Jfvrx68z7N1ZNUOKTOeaAn6Wanem31imrnyJhTZbfH9Hir2uf1
	LFO3NkuCnd7GLiTb3DHE9/n26cYvUl2jMMtrrmA1a1DHap8QiKbLIzY7rWeuw9bm+Puv4emis4f
	SqeuXmHLNHW5x6zbzbXM2H03q2o6J2vmCng0GhPhgK7xknvUbwanBQrFeIxjwGAQIPh162gYD10
	+bKF/CS61IAm/0YThFJ5LJiv610mqe7C48YH3kV+oP0VRHngCoGC70metuF4IMBN24bQpSctWQz
	uvfqv4BO7MlnQ/bIN0OPVk7i4LyAz7uHPOB4jHHQ0aPMOIJfBoRnU2MwZDaFZ+cLtLqCUI+0RGo
	+EFnb+bv79zF7cYCYWo8A9G0I0vae3TJU0Jk2TbkaJ54p5SSm9RAIr2Ryt+PLmKBJLdkz+YVsQ4
	3G99+ocVKsMfxZ4lyU87ezDoZoZzOZxdFzf4ZsKudCWReiLizEJmICqWZwZMjgqVtbqJ8vLSB9h
	mYIEJPXGmRixUZGPPmf4sGD+HdkLzUpsGVqR0ERcN8+OcvbPJR6JM+TfnvXTSrciIn+bLNckN9p
	0nMwdkGdUm4EBpYChshkPpT02fQFkm6w9iBoSd5F+L1y/wzku3lTROYUvOQ==
X-Received: by 2002:a05:6808:13c4:b0:580:506f:9702 with SMTP id 5614622812f47-582730c4188mr4892480b6e.39.1797612458632;
        Fri, 18 Dec 2026 08:47:38 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58424b8a72bsm1122885b6e.6.2026.12.18.08.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:47:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 1/1] io_uring/waitid: return -EAGAIN for a non-blocking pidfd
Date: Fri, 18 Dec 2026 16:47:34 +0000
Message-ID: <20261218164734.4152225-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218164734.4152225-1-axboe@kernel.dk>
References: <20261218164734.4152225-1-axboe@kernel.dk>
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

From: Nickolai Zeldovich <nickolai@csail.mit.edu>

Commit c82621eb2c9a00b514a459951609e04843d467bb upstream.

IORING_OP_WAITID on a pidfd opened with PIDFD_NONBLOCK completes at
once with res 0 and an all-zero siginfo when the child has not changed
state, although WNOHANG was not requested. waitid(2) with the same
arguments fails with -EAGAIN. An application that submits the same
request it would pass to waitid(2) and treats res 0 as "the child
changed state" sees si_signo 0 and si_pid 0 instead.

kernel_waitid_prepare() turns an O_NONBLOCK pidfd into WNOHANG in
wo->wo_flags. kernel_waitid() then maps the resulting 0 return to
-EAGAIN when the caller did not ask for WNOHANG itself, as added in
commit ba7d25f3dff6 ("exit: support non-blocking pidfds").
io_waitid() uses kernel_waitid_prepare() and __do_wait() directly and
does not do that mapping.

Do the same check in io_waitid() before completing the request. Only
the inline path needs it: with WNOHANG set, __do_wait() never returns
-ERESTARTSYS, so such a request is never armed on the wait queue.

Reproduced on x86_64 under QEMU: with a PIDFD_NONBLOCK pidfd of a
running child and options = WEXITED, waitid(2) fails with -EAGAIN and
IORING_OP_WAITID completed with res 0 before the change; it completes
with res -EAGAIN after it.

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Assisted-by: LLM
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Link: https://patch.msgid.link/20261018025824.799245-1-nickolai@csail.mit.edu
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/waitid.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 197b831c5e79..f783ca1b4c19 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -10,6 +10,7 @@
 #include <linux/io_uring.h>
 
 #include <uapi/linux/io_uring.h>
+#include <uapi/linux/wait.h>
 
 #include "io_uring.h"
 #include "cancel.h"
@@ -399,6 +400,9 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
+	/* a non-blocking pidfd implies WNOHANG, report it as waitid(2) does */
+	if (!ret && !(iw->options & WNOHANG) && (iwa->wo.wo_flags & WNOHANG))
+		ret = -EAGAIN;
 	ret = io_waitid_finish(req, ret);
 
 	io_ring_submit_unlock(ctx, issue_flags);
-- 
2.55.0

