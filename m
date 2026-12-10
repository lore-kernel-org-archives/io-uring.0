Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796906627;
	b=Ek81nZInl1P1HhidOJIQzUm7TCpexQLaau/64eodMQbm6O2C/phSK4NFbfLPVzgr8f3K
	 N/y+JXCriMFcztG8eRhkijw4/vy2pv//IGxVVTdYDG4IUe+cXIe/B9t9jf7K/IKmMNI69
	 e5s+PgUeWyfFOZwwr+YCzAbTzHKXsVocjJcuGFe5f6xUZ8E9q3eYvQAHrFGbfplzaI4ij
	 T435c7tFPRUzQ3hoIP1M9F/mvn0/WeiwmMkDZM9rSuVNe0OS3QjMFI1oa4PQsnsCIpWvI
	 7DsDdRabXYW1MwJANVX0U/8uZl6ofCBK4W1d6ZSO9y80+8T/j4YUKpg3rlyl5bV/hsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906627;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=12xgggxDnDJbdYUdhtAGUbjQNKDX3b/zmDzTsiJYF5Y=;
	b=I819tJL33Bsao3T34BcxMtVSEPUfF4I/G6kFl3u6yeWJpOD+ycMWr0zqXf66YfascRhC
	 d6klt/gag4hE9MZUOJ6oVKlYyThNXRROsHO5boF+x3XatbtJOfjA20v1EUhj+13g3Pl1E
	 eknK1WVRUJaiSfh2Mz5+/pDnLy3GEeSzarlT7072rFRS4hZggxhsmcSVu8s4x4oJz9XE7
	 wRXqDU5XqfontgcH32HlvicG4HW8DyhAh24kZT7ENny6+lLBu1F3sZshEsNESdGfQ6Ypf
	 Ir02kKwKIUXegMjDGM9dcGc9ItGc8AxDzk21BzH9iYYCMpa5me5zQxT4vUdCEyQEVNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtcC0Fge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F63D606A32D
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 12:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtcC0Fge
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796906627;
	b=MU7UF122rNrjdIyA8FOtLgO6Zd5r6tqQwIwguRvR57wbWk+CXGIt8yhdvMDWqZU8LRW4
	 mrcQ31ZSQ9+MpqEYT2EWy2uKHASMuUMlUSxgZJcM9fvqEXyjkImXPbqmf2lgL8km7RWy6
	 ZZsuHi8duIW32IoE0KwGHKmv5ndBnAyzb5luEN7SbNKTyZRncnPqZzAtAv9eLpJqWWcBf
	 u8kyqjA8d4clqRPsWc4pSNqwnKzl5Fz4yiG+SGVb8b5qVzFco3uEKgVBJ9f6UCipeA6+D
	 5YVPiKd3wwF1NY3TX/9dYQlWpgtU7xKywPiltMmjVFWiA0bGZsYQxp5IlC8lhhp8Reg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906627;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=12xgggxDnDJbdYUdhtAGUbjQNKDX3b/zmDzTsiJYF5Y=;
	b=qcxwJ8eKdUC3TVhkE1pFmG97XKPf/Z0oXzG5tsXiS2PYnES5orZ389tv+N/BWiZNnUF+
	 lh68po3QFq+bm7uZxS9MN3cwFKmI5KGrt702L5YDo4RLa993yt0ju5tV11ODk8MM8kwBn
	 7wf0Q3emwdq0sSctEaGGjifg/+GeSmeI2l7BkSagyzF+UZcVVFv+EOEMi3kX1utasZVWU
	 VjjKNwi1u2U1H+6ntUCDLVbgEGh11ZROHTuqL4WtMz9k8hK0cMDxJ/UWgmFimxXaOpFfg
	 p1OQAL04VcQRPzHdFz66qKQzdBppQMdK24qH5s2tLGftywrA5gGfkYKZVoWMFxyg8qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97C991F0092B;
	Thu, 10 Dec 2026 12:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906627;
	bh=12xgggxDnDJbdYUdhtAGUbjQNKDX3b/zmDzTsiJYF5Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QtcC0FgevLWabTVRvvOsfLirVq74wgq5nsYeS3Ef+rMgPsHhHfMRETALjSo/RRb6m
	 KXCnCn18rdKYxG8/VFOVvtjXyl4JNqXXTkoj/lLr4ZZ2A6ovOzXwYOLiPlSxwcLXxk
	 PJicSdB15AHx8CyPQo38TIkRIM+lDA7wuiH4PJvflkK339W4bufFl2p7u0sxUvuU78
	 9tttD/rmC9TOYWcSuPRQor2toxshqodipQlbRB0SQm8EeDzorlk+TNQ8mx0hGK/6Dd
	 50/gMfAVO2sBuqcKeVvMzOUgB1UKBTVwvWgOnfigTYF2nV4dgkMbFn6If1inL6WNmN
	 XYmNDWiq4f2rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 27EE352043;
	Thu, 10 Dec 2026 12:43:46 +0000 (UTC)
From: =?utf-8?q?Tom=C3=A1s_Senart_via_B4_Relay?= <devnull+ts.perfloop.ai@kernel.org>
Date: Thu, 10 Dec 2026 13:43:46 +0100
Subject: [PATCH] io_uring/net: recheck buffer exhaustion after bundled
 receives
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-hjct-bundle-exhaustion-v1-1-d2cb10e55d91@perfloop.ai>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMSwoCMRAFrzL02oZJUFGvIi7y6TYZJCPpRALD3
 N1El/V4VRsI5UgCt2mDTJ8ocU0d1GECF0x6EkbfGfSsz0qrGcPiCtqa/IuQWjBVSlfwevROM5+
 YLxq6/M7Esf3C98efpdqFXBm18bBGCG02yYUx8ZoxUSuw71/M+j5NlQAAAA==
X-Change-ID: 20261210-hjct-bundle-exhaustion-94dc2ff5ff82
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, 
 =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796906625; l=8991;
 i=ts@perfloop.ai; s=linux-zswap-send; h=from:subject:message-id;
 bh=47//t1AGKUhuhpn9Bu6SypmDP+qTOH4iwRHpwYib2bE=;
 b=mMp3qNzCt7Q5ogEUdW2SN7DQis6tl9TkmAYv4++cr57jva4163TIzIYdxk4sjYn0ITyCqmU/q
 cb20VJRNPv7C0DShW9Eo6LXUM58irXHutu1VAMQjqjjyweRIte3tX+D
X-Developer-Key: i=ts@perfloop.ai; a=ed25519;
 pk=b+DBayzsW8pO9vRMlsrjlegfP4eogiqFEXM4mEKusH8=
X-Endpoint-Received: by B4 Relay for ts@perfloop.ai/linux-zswap-send with
 auth_id=1492
X-Original-From: =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
Reply-To: ts@perfloop.ai
Content-Transfer-Encoding: 8bit

From: Tomás Senart <ts@perfloop.ai>

A bundle preview can reach the published tail without consuming all of
its buffers. A short receive into an incremental buffer can leave that
same buffer available, yet REQ_F_BL_EMPTY ends the multishot request
without IORING_CQE_F_MORE. A short receive can also leave unused ordinary
ring entries from a multi-entry preview.

Validate the empty hint against the committed head before ending a
bundled receive. Keep the ring check in kbuf and leave buffer consumption
and the other receive completion paths unchanged. An empty hint left by
an -EAGAIN attempt also no longer ends the request after the application
adds buffers.

This affects single-shot bundles too: with 8192 bytes queued and one
64 KiB incremental buffer, a receive with len 4096 now returns 8192
instead of stopping at 4096. With len 2048 and a 6144-byte multishot
limit, the first two completions keep MORE and the third is terminal,
instead of requiring a new SQE for each completion.

Commit 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the
buffer ring") also made these bounded receives end early, so this is in
part a v7.4-rc1 regression. Real exhaustion and other terminal conditions
still end the request. No CPU or latency improvement is claimed.

Tested the bounded cases in QEMU with the liburing-based
recv-bundle-exhaustion.c reproducer. Bundle/incremental testing was also
performed in QEMU on master and for-next.

This patch was written with Perfloop, an LLM coding agent, and reviewed
by the sender before submission.

Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Tomás Senart <ts@perfloop.ai>
---
Related work: Clément Léger's 2026-11-23 "[PATCH v2 3/3] io_uring/net: Add
bundle support for multishot recvmsg" changes the same branch for
IORING_OP_RECVMSG only; whichever lands second needs a 3-way apply
(`git am -3`):
https://lore.kernel.org/all/20261123213952.824008-4-cleger@meta.com/

Strict checkpatch (`--no-signoff`) passes. The liburing-based
`recv-bundle-exhaustion.c` cases pass in QEMU against their expected
results on unpatched master, master with 8742f4b5a472 reverted, and master
with this patch. Payloads, offsets, buffer IDs and BUF_MORE are checked as
well as the result and MORE flag. The reproduction uses one 64 KiB
incremental buffer; the stale-hint case publishes a second buffer after an
empty-socket attempt. This is correctness testing, not a CPU or latency
measurement.

Save the following as `recv-bundle-exhaustion.c`. It uses liburing commit
`c63f4aa6f930bed36589b4c738a9da5a6cd564bd` (2.16 development
headers/library). With that liburing installed, build and run:

```sh
cc -O2 -Wall -Wextra -o recv-bundle-exhaustion recv-bundle-exhaustion.c -luring
# On unpatched master:
./recv-bundle-exhaustion master
# On master with this patch:
./recv-bundle-exhaustion fixed
# On master with 8742f4b5a472 reverted:
./recv-bundle-exhaustion revert
```

```c
/* SPDX-License-Identifier: MIT */
/* Build against liburing: cc -O2 -o recv-bundle-exhaustion recv-bundle-exhaustion.c -luring */
#include <errno.h>
#include <signal.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <unistd.h>
#include <liburing.h>

#define BGID 1
#define CAPACITY (64 * 1024)

static void require(bool ok, const char *what)
{
	if (!ok) {
		fprintf(stderr, "FAIL: %s (errno=%d)\n", what, errno);
		exit(1);
	}
}

static void run(bool multishot, bool stale, bool master)
{
	struct io_uring_buf_reg reg = { };
	struct io_uring_buf_ring *br;
	struct io_uring_sqe *sqe;
	struct io_uring_cqe *cqe;
	struct io_uring ring;
	char buf[CAPACITY] = { }, extra[CAPACITY] = { }, data[8192];
	unsigned int i, offset = 0, submissions = 0;
	unsigned int limit = multishot ? 6144 : 0;
	unsigned int len = multishot ? 2048 : 4096;
	unsigned int expected = master ? 4096 : 8192;
	int sv[2], ret;
	bool active = false;

	require(!socketpair(AF_UNIX, stale ? SOCK_DGRAM : SOCK_STREAM, 0, sv), "socketpair");
	require(!io_uring_queue_init(8, &ring, 0), "queue init");
	br = mmap(NULL, getpagesize(), PROT_READ | PROT_WRITE,
		  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	require(br != MAP_FAILED, "mmap");
	reg.ring_addr = (unsigned long)br;
	reg.ring_entries = stale ? 2 : 1;
	reg.bgid = BGID;
	reg.flags = IOU_PBUF_RING_INC;
	require(!io_uring_register_buf_ring(&ring, &reg, 0), "register buffer ring");
	io_uring_buf_ring_add(br, buf, sizeof(buf), 0, reg.ring_entries - 1, 0);
	io_uring_buf_ring_advance(br, 1);
	for (i = 0; i < sizeof(data); i++)
		data[i] = (char)(i % 251);
	if (!stale)
		require(send(sv[1], data, sizeof(data), 0) == sizeof(data), "queue 8192 bytes");
	else
		len = 0;

	printf("%s:", stale ? "EAGAIN then publish" : multishot ? "multishot" : "single-shot");
	for (i = 0; i < (multishot && !stale ? 3U : 1U); i++) {
		bool more = !master && multishot && (stale || i < 2);
		unsigned int res = stale ? 8 : multishot ? 2048 : expected;

		if (!active) {
			sqe = io_uring_get_sqe(&ring);
			require(sqe != NULL, "get SQE");
			io_uring_prep_recv(sqe, sv[0], NULL, len, 0);
			sqe->ioprio = IORING_RECVSEND_BUNDLE |
				(multishot ? IORING_RECV_MULTISHOT : 0);
			sqe->optlen = limit;
			sqe->flags = IOSQE_BUFFER_SELECT;
			sqe->buf_group = BGID;
			sqe->user_data = 42;
			require(io_uring_submit(&ring) == 1, "submit receive");
			submissions++;
		}
		if (stale) {
			/* Locked submit has tried the empty socket and armed poll. */
			require(io_uring_peek_cqe(&ring, &cqe) == -EAGAIN, "no completion before data");
			io_uring_buf_ring_add(br, extra, sizeof(extra), 1, 1, 0);
			io_uring_buf_ring_advance(br, 1);
			require(send(sv[1], data, 8, 0) == 8, "send after publishing buffer");
		}
		ret = io_uring_wait_cqe(&ring, &cqe);
		require(!ret, "wait CQE");
		printf(" result=%d flags=%#x", cqe->res, cqe->flags);
		fflush(stdout);
		require(cqe->user_data == 42 && cqe->res == (int)res, "completion result");
		require(!!(cqe->flags & IORING_CQE_F_MORE) == more, "completion MORE");
		require((cqe->flags & IORING_CQE_F_BUFFER) &&
			(cqe->flags & IORING_CQE_F_BUF_MORE) &&
			!(cqe->flags >> IORING_CQE_BUFFER_SHIFT), "buffer flags and ID");
		require(!memcmp(buf + offset, data + offset, res), "payload and offset");
		active = !!(cqe->flags & IORING_CQE_F_MORE);
		io_uring_cqe_seen(&ring, cqe);
		offset += res;
		if (limit)
			limit -= res;
	}
	printf(" receive_SQEs=%u PASS\n", submissions);
	/* The ring owns any still-live receive until queue_exit completes. */
	io_uring_queue_exit(&ring);
	close(sv[0]);
	close(sv[1]);
	munmap(br, getpagesize());
}

int main(int argc, char **argv)
{
	bool master;

	require(argc == 2 && (!strcmp(argv[1], "master") ||
		!strcmp(argv[1], "fixed") || !strcmp(argv[1], "revert")), "expected arm argument");
	master = !strcmp(argv[1], "master");
	alarm(20);
	run(false, false, master);
	run(true, false, master);
	run(true, true, master);
	puts("bounded and stale-hint observations PASS");
	return 0;
}
```
---
 io_uring/kbuf.h | 12 ++++++++++++
 io_uring/net.c  |  2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/io_uring/kbuf.h b/io_uring/kbuf.h
index fecfece1f..3073b686f 100644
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
index bd4c7c903..2066a80df 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -951,7 +951,7 @@ static inline bool io_recv_finish(struct io_kiocb *req,
 		if (sr->mshot_len && sel->val >= sr->mshot_len)
 			sr->flags |= IORING_RECV_MSHOT_CAP;
 		/* bundle with no more immediate buffers, we're done */
-		if (req->flags & REQ_F_BL_EMPTY)
+		if (io_kbuf_is_empty(req, sel->buf_list))
 			goto finish;
 		/*
 		 * If more is available AND it was a full transfer, retry and

---
base-commit: cf66aba29e9025f1fd6b0ac06a1bff282f473d64
change-id: 20261210-hjct-bundle-exhaustion-94dc2ff5ff82

Best regards,
--  
Tomás Senart <ts@perfloop.ai>


