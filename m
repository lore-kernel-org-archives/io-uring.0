Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357912;
	b=DKWqj6+2Pkfc7mDoklzwUsoah4R/O9fjQYwx5xHrkdFWyOZ2TMKjFNPIGeNEZNBf9iat
	 kzLg6YrH8CGJWAIeEf48qhhnKEjt48U9i2AcfSfIUurKD+Mpuua8S/AtVGsurx++uWwt3
	 BR0LkjqD/2rpbY+ni7Uvpbo6+Pw43A6/NZrP3b4RKwHiKaYpiEsSWVKRglRI37VdeMX5E
	 CZ6i+WH0ZwxlXqjAiuge2FgmnxZxL6V4rXAHZEHHGs9CLDCr7Lt11E4a4po8pit2sENv/
	 qDCyxPoe2SpvgGrXLBbHY7nbJKjFR03okg+0DAHefUreQHNS+RKm8hneDoJWHFCxLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357912;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jqiOWLUDEVmC3OVS51SqaT4pDXnpf+1hFV8iNl5oeLg=;
	b=xWCZywsRcBkap7BMavIJ/ps306wYs+vcpV9LIRyKGWpeyObaZsTRN4/V7+8Y8ZESF8Du
	 /0mzOdbHbKvhFQLGKja+sMNLOy1eAEMCDesWuPFiGbL0jeDUMqipNxn8OhSt0FZCmrVlF
	 VI4rFLMb7euKLB3kmfQcyVhSyeWsaOJTCSKfxYrlj1oJO7gyP5xmkCsSdU2PgvAy/ruxn
	 9MfH9dgMO93wZZVyFWGbYConEkDdkMFrqSHeXrY3yr1ypY8V++j7FyWhbJ4BQzmbsNFLe
	 fKB/YWVGCq7B3i2k5CwUYNw6KfHnnKGeWCbDCBgAn/EycThn9WncjsZCx/YVCRufdfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=oQtcBELO;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D745D606A31F
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D745D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=oQtcBELO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797357900; x=1797617100;
	bh=jqiOWLUDEVmC3OVS51SqaT4pDXnpf+1hFV8iNl5oeLg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=oQtcBELOC9wbwBuA4in2w4V7O++eEW8/5F//kVgwnMkHw6p7X+7s7XPCM0WcnPv+e
	 MZOQzmDbjOLghRpiE68rcUO+uMa1KDtBSrsC+cqvYE7bDAJX7HkSrQuxIlVjjhVlzq
	 ZTOuQLLepmQCs+ZNwE1kN06TG+Hddpevh/sWA+36/nfHhxW2aTyO1j3u0kYG+wHYCq
	 88rIL8VVDkM1Tpio2SeN7yHWviB2zXhKYe92uVScPC+woLCAnTQKL5BOm+WWAVMFPc
	 JxDs1MtHD1kYzBmT7NSRp3hURqHzARITtbCsN3i49MR3UCX5GSMVzZZX7BcEuT5jA5
	 M+yQIGpUV1Dkw==
Date: Tue, 15 Dec 2026 18:04:55 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Hao Xu <haoxu@linux.alibaba.com>, Anuj Gupta <anuj20.g@samsung.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
Message-ID: <20261215180229.100214-3-arsenova@a7snv.com>
In-Reply-To: <20261215180229.100214-1-arsenova@a7snv.com>
References: <20261215180229.100214-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: f7712397d2bfa9a47be5beed6e31c94efddb77f2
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

When a read or write is reissued, io_free_batch_req() clears
REQ_F_REISSUE and queues the request to io-wq, but leaves
REQ_F_FORCE_ASYNC set. For a request submitted with IOSQE_ASYNC on a
file that implements ->poll(), io_wq_submit_work() then issues it with
IO_URING_F_NONBLOCK again, so the retry that should be blocking is
another nonblocking attempt with IOCB_NOWAIT set. io_rw_should_reissue()
allows a reissue after a nonblocking attempt, so such a request is
still reissued forever when its completion keeps returning -EAGAIN or
-EOPNOTSUPP.

REQ_F_REISSUE means the nonblocking attempt has been made and the
request should now be issued from blocking context. Clear
REQ_F_FORCE_ASYNC together with it, so that io-wq issues the retry
blocking. The request is already being queued to io-wq at this point;
the only other effect is that the retry no longer sets
IO_WQ_WORK_CONCURRENT.

FUSE regular files implement ->poll(). With a FUSE server that has
FUSE_ASYNC_DIO and FOPEN_DIRECT_IO and answers every READ with
-EOPNOTSUPP or -EAGAIN, an IORING_OP_READ with IOSQE_ASYNC is still
reissued until the server stops failing with the previous patch alone.
With both patches it fails after two attempts.

Fixes: d803d123948f ("io_uring/rw: handle -EAGAIN retry at IO completion ti=
me")
Cc: stable@vger.kernel.org
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index a12d5f4ccb3e..ec89fedc9473 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1185,7 +1185,7 @@ static __always_inline void io_free_batch_req(struct =
io_ring_ctx *ctx,
 {
 =09if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
 =09=09if (req->flags & REQ_F_REISSUE) {
-=09=09=09io_req_clear_flags(req, REQ_F_REISSUE);
+=09=09=09io_req_clear_flags(req, REQ_F_REISSUE | REQ_F_FORCE_ASYNC);
 =09=09=09io_queue_iowq(req);
 =09=09=09return;
 =09=09}
--=20
2.56.1


