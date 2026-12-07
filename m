Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670721;
	b=Qq/kywgMwlML7EkjZOh5Dzn9+rufJMRdpPhMGnRJkTrMu++jcGhX35sek6msoaRltLdy
	 mggJyWxD084VrzS2YLraM+QASCoNSnO/shCLdGNloyLpj/Bkc3h14FpN/KGMwhtqjqoam
	 U9XOFPKJb7xPw906yXuKgVEcViwBbAwujrgK4ONXNVQ9KqaijjFbjXicMKeXoB3sHVXU2
	 55jlf/crUF4XcP4v5hh86rYZt0URTQ+JNoERNa9RfzRYgw+Nk6+GluFfI4EMz1XGIHI9O
	 mCBxpooFClarjU6gVIHTlAk6MVtY0gQdfPejN85uWY98KLPJ2P+OndK9HUpwxjZKL9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670721;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RsTLN1TEOT9XLqIRGZRtE5CDoNg64xsu8wN8e58FsLc=;
	b=vN/n2XICfGcDhejH22hIcDZ89FN9E/TlhMrNN8gFqSdvLjfLkb1ypiNAUeme9Kq25ssn
	 RXtVJjFOFCpUrUry+eF2jrxc9zNhdbNWz4ZIIR9p2TWBiN49KNLuTITMeq+qUxjm+1WAW
	 ShhyfoHrbq1vl+P3X2KnAaFrL8VBkzrlUv34K++ZWK8mOC2aIAXxRlcH9f3O4HkA0TzuC
	 2UTFrMbmX/REO5+z7fsPo+nNwwEdMHWvpdSOfMGVBaYqhGZv9TKGUwbRa6bc5hIbSqaJz
	 UPxH9O8vcl6vDWkGu6ixo1bkluVJ1bdoiPEFWJWYVMw21wWlUW3moGMQ1g6nphgVWwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=ikbZOayC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lwhro85M;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF1A606A338
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 19:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF1A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=ikbZOayC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lwhro85M
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 67F4F1D001DD
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 14:12:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 14:12:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796670720; x=1796757120; bh=RsTLN1TEOT9XLqIRGZRtE
	5CDoNg64xsu8wN8e58FsLc=; b=ikbZOayCPZq+sInWJN7xk6S+mh9vZVZTEcqKQ
	VLfynyqfQ+t6z8FC7EYBgPPDF5GIsG7Uv8O1FlJpOpyWGAwYPG/vmoGgXIzMcpGr
	E9TvOzGyQTHvG4FRP9iiFUkEFBR7ntUhVjUtKBHNFBJWNL+lXbAFVvf/3+rJZG4y
	mz9HQbyX2WdBjvYFlIMxoYe4FCezLwU+F01JaJMybxwSiRxZkSL22+ymlAGKFX+Q
	hEvnrAu7vppJYI23/Grd08BYzNvjaKUlS1NNV7WbgVRW/hT5MfwgiAEbNhgZv3TW
	U29hTYb6cEEn/FFqAEGDBnfg78Wq78opAMHZMrpXqvc/0dlYA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796670720; x=1796757120; bh=RsTLN1TEOT9XLqIRGZRtE5CDoNg64xsu8wN
	8e58FsLc=; b=lwhro85MGLuyloYIsDvVQnr+KSBh0qXK+RFLQEyHzB2U80QfpLI
	8/UrmQI/saLKfXQ/IU5S6bhxggHCHuTtv8Jyg0gq5jnC7WplSPQIvZgbjcteUfO1
	+zCWJTLCm5NzKDEXijn9nuKo/1fwMZf0BUUnFRrM1fsycvONbVM8lS/g5Q9SSU0T
	la/VlHqN+3QDoTeddYL1VOuo8fxFVkoW43Q9KP+cP+EbmfQB3/2DElCJZbHMhSRh
	ULL94+Bx7mcTJU8a900qJ1QJ/8t/UqD0gL2rvKezct8Gm+DJoO6Xd1MIofn3YGwi
	z4Q/QBGfHnGIeN/KjxQ3nkUqOGoeLIV2cOw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796670720; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PGlvLXVyaW5nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:ctfaHrFKOzLj0WzI0O5Aj0owQ2k1jX6a5UmPJ6wXUMvTqzz
	NyjrnKWpRvML0tDszPMAU28jq6oYCzkR2FGShs42MAeP4ndzYFSZMAU4K2sPGX1q
	c9kXZ0nQHIvUssZZtgZUa8ui7A8sk2OKZ40Zq3MD5/0n5OkBQGQphUFI1wPxjAlf
	16kSJoGjdOOeVwc580LKSB+OtgrwlTY54sk5yRB9Np8zbdyTRYKX3o8htQWdZP1y
	8XTXqzSi3Kf69GAfVKSiQcTYUHeoBoVG+c2WE66Nz6x87TvUs1VjRqXh28fT7Fyy
	qCy6o1irET4VrF9dbaGd9a2Jh+dQjbOHW35aaXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:15UDTBpVIfBMJigkqsbh656d31uMjKdwNZtk4jWVH9w=:I0RH6YhHDfJgxnzRsXZlNrYS1ARR1WsDqsutTQgM/vQ=;
X-ME-Sender: <xms:_wQXayntAglew9xBTzS7skMKs1sMZgdB4K107OEwctVdxpc381ftcA>
    <xme:_wQXaw2RTAqewkLKZYL2-tNE81OUc0JNTl4tIN9_1UvwfBt43FUKwXUzhOe7Awm8Z
    5EQVE9BXC0H3UPGt4O6y1t6LzGz9bamP1_plriCtXcYQ_JZ2GvW8g>
X-ME-Received: <xmr:_wQXa1p-0ZhCsYIu1BnztCB4MmAuHJfMNvubgJn9pdf7unMvAHkGmSJPmUHgQbWi35cUQ-qZg01VtK_1vzk>
X-ME-Proxy-Cause: dmFkZTFUGfa2j10ZZG4zqm3OhByw2Y9QJ2rP8bgzNQFOzQyN7lBvWAGEz8XDlW7WxlZNBz
    TrIp0+OQVrG/vlQZ6lMp4RUsACQuK/MShwKCxNPuL3sUVEBsOni3m2kYKe7cDHxVhekO4P
    D/B0T+hQJubm21W4ssJUm8UuoBvFnC3LcxIJYtwNWL38VOCflJJUb19E2alowQodiubbpt
    FaM9b6NJQfdc/O7gc5HoI8e3sWy4DXdC9V++2WgdGZFvTxmlsclcoXaCWsFs1lISr3FvRI
    l58cUjGOpfDUPv7jCZlRn+K1JEBz0iUhbQHKAG/+Vi8inRh7Px2UZLh3NiloiNdaMvOOQM
    ibHW7tHbDdCBdVHZdLDUiqaCZyEy41deOftKCgbhMtCgFAHiEe1kVSQaVMqjUFV/DGMSB+
    ghtf5gE8I5kBy87h9Ze/35y6oy2ROSe2UkWKgg4ghCHQOVrWy840ecX1c7r9XNC7K736F4
    oOVDO7GI6VBBfkGapfR4qcJ8lzSR6mdX2IxJR32mfksZ5B71y9eBP0cGvs8tCcNT3/8wK7
    nLQ5u0nLitIoCsw5u2wIkWsWx9hu8FLbJqwpeVB24n1Jq6ZWa/189LeuFVOeOQVTiw/+Xh
    u2JGjS7CVZ3pKcO2xyw00U5zmklzVrGUcR1IX8kr9E39zPpiyvR4kZomghkg
X-ME-Proxy: <xmx:_wQXa1e2z6hwvA76dywBeWvp8QMH4YdSMKAkZpPDt9dsR9kJPHFxeA>
    <xmx:AAUXa8oCuLV6bSJChj61uLwZZBLSiFvBSN-iXIiOtdPjlR0H5N1Whw>
    <xmx:AAUXa-H5qL7YKEMvgC9PhJKZsQARH-DjLQ3YbzVEhmYqXybJaZldsg>
    <xmx:AAUXa0ueyf_M3IYNK9qAF_1kBs9t18VXCKFWOsTOlwBaTOCHDFRm7A>
    <xmx:AAUXa5yA5EDQ-uYnb09HohOogr_4F5tYL0XzC2Feip1mxUd_zu6SpSDJ>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 14:11:59 -0500 (EST)
From: Juanlu Herrero <juanlu@fastmail.com>
To: io-uring@vger.kernel.org
Cc: Juanlu Herrero <juanlu@fastmail.com>,
	axboe@kernel.dk,
	asml.silence@gmail.com
Subject: [PATCH liburing] test/zcrx: cover fallback reuse of queued returns
Date: Mon,  7 Dec 2026 11:11:47 -0800
Message-ID: <20261207191148.1995653-1-juanlu@fastmail.com>
X-Mailer: git-send-email 2.53.1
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

Check that NODEV copy fallback reuses a queued buffer return when the
pool is exhausted, without an explicit refill-ring flush.

Link: https://lore.kernel.org/r/20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com

Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
---
Companion test for kernel fix c0711eab8db5.

A/B validation with the same freshly built zcrx.t, 20 runs per kernel:
- 7.4-rc1: queued return produces ENOMEM before; consumed and reused after.
- 7.1.3: the same failure before and success after.
- True exhaustion is verified before queueing the return in every run.
- The original ZCRX suite passes on all four kernels; optional huge-page
  tests are skipped because the VMs have no huge-page pool.
- Withheld data and terminal completions each time out and report the
  completion phase and fill-buffer index. These temporary controls are
  outside the submitted patch.

Codex assisted with test preparation and validation.

 test/zcrx.c | 103 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/test/zcrx.c b/test/zcrx.c
index 210ee61a..75fb10c6 100644
--- a/test/zcrx.c
+++ b/test/zcrx.c
@@ -619,6 +619,103 @@ static void clean_server(struct t_executor *ctx)
 	clean_server_noring(ctx);
 }
 
+static int recv_byte(struct t_executor *ctx, unsigned char value, bool transmit,
+		     __u64 *offset)
+{
+	struct __kernel_timespec timeout = { .tv_sec = 5 };
+	struct io_uring_zcrx_cqe *rcqe;
+	struct io_uring_cqe *cqe;
+	struct io_uring_sqe *sqe;
+	int ret;
+
+	sqe = io_uring_get_sqe(&ctx->ring);
+	test_io_uring_prep_zcrx(sqe, ctx->fds[0], ctx->reg.zcrx.zcrx_id);
+	sqe->len = 1;
+	if (transmit && send(ctx->fds[1], &value, 1, MSG_NOSIGNAL) != 1)
+		t_error(1, errno, "send byte");
+	ret = io_uring_submit(&ctx->ring);
+	if (ret != 1)
+		return ret < 0 ? ret : -EINVAL;
+	ret = io_uring_wait_cqe_timeout(&ctx->ring, &cqe, &timeout);
+	if (ret) {
+		fprintf(stderr, "receive data completion: %s (%d)\n", strerror(-ret), ret);
+		return ret;
+	}
+	ret = cqe->res;
+	if (ret == 1 && (cqe->flags & IORING_CQE_F_MORE)) {
+		rcqe = (void *)(cqe + 1);
+		*offset = rcqe->off & ~IORING_ZCRX_AREA_MASK;
+		if (*offset >= ctx->reg.area.len ||
+		    ((unsigned char *)def_area_mem)[*offset] != value)
+			ret = -EIO;
+	} else if (ret >= 0) {
+		ret = -EINVAL;
+	}
+	io_uring_cqe_seen(&ctx->ring, cqe);
+	if (ret < 0)
+		return ret;
+	ret = io_uring_wait_cqe_timeout(&ctx->ring, &cqe, &timeout);
+	if (ret) {
+		fprintf(stderr, "receive terminal completion: %s (%d)\n",
+			strerror(-ret), ret);
+		return ret;
+	}
+	ret = cqe->res || (cqe->flags & IORING_CQE_F_MORE) ? -EINVAL : 0;
+	io_uring_cqe_seen(&ctx->ring, cqe);
+	return ret;
+}
+
+static int test_fallback_reclaim(void)
+{
+	struct t_executor ctx;
+	__u64 offset, held = 0;
+	unsigned int nr_bufs, i;
+	int ret;
+
+	ret = prep_server(&ctx);
+	if (ret)
+		return ret;
+	nr_bufs = ctx.reg.area.len / ctx.reg.zcrx.rx_buf_len;
+	for (i = 0; i < nr_bufs; i++) {
+		ret = recv_byte(&ctx, i, true, &offset);
+		if (ret) {
+			fprintf(stderr, "fill buffer %u/%u: %s (%d)\n",
+				i + 1, nr_bufs, strerror(-ret), ret);
+			goto out;
+		}
+		if (!i)
+			held = offset;
+	}
+	ret = recv_byte(&ctx, nr_bufs, true, &offset);
+	if (ret != -ENOMEM) {
+		fprintf(stderr, "held buffers must exhaust the pool, got %d\n", ret);
+		ret = -EINVAL;
+		goto out;
+	}
+	puts("Unreturned buffers correctly exhaust the fallback pool");
+
+	/* Queue the return without flushing so allocation must reclaim it. */
+	ctx.rq.rqes[0] = (struct io_uring_zcrx_rqe) {
+		.off = held | ctx.reg.area.rq_area_token,
+		.len = 1,
+	};
+	io_uring_smp_store_release(ctx.rq.ktail, ++ctx.rq.rq_tail);
+	ret = recv_byte(&ctx, nr_bufs, false, &offset);
+	if (ret) {
+		fprintf(stderr, "queued fallback return was not reused: %d\n", ret);
+		goto out;
+	}
+	if (offset != held || io_uring_smp_load_acquire(ctx.rq.khead) != 1) {
+		fprintf(stderr, "fallback did not consume and reuse the returned buffer\n");
+		ret = -EINVAL;
+		goto out;
+	}
+	puts("Queued fallback return reclaimed without an explicit RQ flush");
+out:
+	clean_server(&ctx);
+	return ret;
+}
+
 static int test_invalid_recv(void)
 {
 	struct io_uring_cqe *cqe;
@@ -1225,6 +1322,12 @@ static int run_tests(void)
 		return T_EXIT_FAIL;
 	}
 
+	ret = test_fallback_reclaim();
+	if (ret) {
+		fprintf(stderr, "test_fallback_reclaim() failed %i\n", ret);
+		return T_EXIT_FAIL;
+	}
+
 	for (i = 0; i < 4; i++) {
 		bool iowq = i & 1;
 		bool pin_zcrx = i & 2;

base-commit: 60cf6d195693f5b79b650431227e9318d85f98c1
-- 
2.53.1-Meta

