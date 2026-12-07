Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642966;
	b=CWwx7KebxN7WOarHtxIZ4EWopLbLThHRdjMwTh85SIySU0634D9CbYXn2FGO/RbMnMTl
	 EeFRBouTcQwGjcMhb0/IlB8pprA5UYDDxQZi3kedgyLVdIxvXCW4t4zMmVZOBJK4mKG3N
	 V529zEqtvxGOA0hefSC2Zb8EM+lnkUqcnUWLAObG+i9z0+14Mx056fL6RPww3Kink1r19
	 c1AGjrusJg5tYbAtQuZW8dIKmY2itXAPMPkj1uzbX7NzCrWzCZ6tnOlwNI8h7v9YVOsKb
	 AlyAVqYgkGPRSaMsaZLI4UHXRPDGLzaoeW354KMSXRdwcDt1nyy1YFzHiGmeAmrK/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642966;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZUXJ8qcMIq3ycoXJqNKg+JPbNM6uzz1nSCK7PcE8Ab0=;
	b=YgQg2Ad5ZmxmtpSe1XS08U9YaZuPSbgrYOEtBEBaA7RRmvz2gnzMgRN+AvVinV5TXHxI
	 8fsz2Clytk781qm66lzWvY+j34jgCNtMdCWORJx3NFXQ64uNhD4Az276bBtVFcIA5OwhT
	 373gOGFhyauzDRYskt5dh+BnThG7enL3LabOxR8XYhHsBxd2jiQ47iqu9xTvfxORdS8tA
	 g9KZ7wrlTtNU9k3z4R+pSm2NWPOrpG3XazfZF8o5Z0/PR6hvY3a8I72aoaU/a1obB77Xr
	 x5Ij8j9A/bnFr8VjEjukZnjTi/hZY0dVxVhZjv9GrhcjSgAXSyqXxtiM9Bb0vPGIz0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=h149oc2E;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7489E606A31D;
	Mon,  7 Dec 2026 11:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7489E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=h149oc2E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1796642963; x=1796902163;
	bh=ZUXJ8qcMIq3ycoXJqNKg+JPbNM6uzz1nSCK7PcE8Ab0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=h149oc2EPpF1TPlPkd2XNj8gQVCW9GdGY3RLOuX27V2z7i1/p6kY4LyvGIP3TY4Z/
	 TN+El1IPAEHqrZWxenlTYwEaWHG9mBt22y/HCVUHV3eD441EiLqD7eEBy0K4/Q+UqZ
	 zDjS0yG5lNsGo4tpf643625+A/tKLtihsGN8p0YSZ1Fr8BN/LOxkJP8KL2OPc/uPXZ
	 2G/w4QWJWLXKKibItJjh4P+hQuxAe5qgpf36RPFcQFc/QHWu9PvGXoBcX1qFvDZ2sr
	 do0VC9OsWHoHjYT9d5+lF+iGG+yxWtEa2x372Rncm6OUxz6dhNo9mI3IB4pzrvMH2B
	 co0mtdCDHYzGw==
Date: Mon, 07 Dec 2026 11:29:14 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Hao Xu <haoxu@linux.alibaba.com>, Anuj Gupta <anuj20.g@samsung.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
Message-ID: <20261207112821.1026630-3-arsenova@a7snv.com>
In-Reply-To: <20261207112821.1026630-1-arsenova@a7snv.com>
References: <20261207112821.1026630-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 6ab075a9dd46871359654e2efee9f896e3b9b68d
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

When a read or write is reissued, io_free_batch_list() clears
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
index e04c8690157a..c71ee65b85f4 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1187,7 +1187,7 @@ static void io_free_batch_list(struct io_ring_ctx *ct=
x,
 =09=09if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
 =09=09=09if (req->flags & REQ_F_REISSUE) {
 =09=09=09=09node =3D req->comp_list.next;
-=09=09=09=09req->flags &=3D ~REQ_F_REISSUE;
+=09=09=09=09req->flags &=3D ~(REQ_F_REISSUE | REQ_F_FORCE_ASYNC);
 =09=09=09=09io_queue_iowq(req);
 =09=09=09=09continue;
 =09=09=09}
--=20
2.56.1


