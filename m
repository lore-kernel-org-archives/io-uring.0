Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624782;
	b=qnWKZrIgMOu67G26mY/TMjJHMJhAIAxNjfLJz7fXxy3gr8pVRqGMAnDzpIBKvZCkK8uf
	 D3ljcVVgvpw0CeJnerc3d1x2WFyP5BM2ZxF53QHYiA2bkA2Q793Ar+1tZZPGg1iM2fGtm
	 SuVi4gua7DwhPb1bsxA3J2GggrP/q24YSt88+9dBLVTEbidLbS1mZpZU4kCvF9PR8PAiz
	 JXhrMfyIYXx4OUd1FCanfpyfXmvsBAXZ79QlUJYvRAjePagbN84Y7DOzNfMnp730SF1Wb
	 DQxZj9PpDcQsd7GFG/zsBYQ2EKkg5zvYLbjuAFesEhfLETzQTqj0guwVie1r7jbGK6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w/jCNxetR4AeUZaMLXjgBhtOWk/P26o/GENF1zVuCz4=;
	b=IQrtY5Ay2rKZEwovwdykFFuXHhRwD3E3YM8U7G9A/UhcO1HD2YhjVbQ/hfhmmzlUIQIa
	 MZtNSBptfTjmVMflfCw9f5cQk9dWYOTaW1SvXziwUNlXYIVibkcOVCExzbE4dAiG71Xd4
	 gcaVX8rAw1kYjdHbJexYPmrOPxmFdGu33Wp654WrbrFjhGmRlgzwJqU9cPs9ohUejeR9z
	 mIIsjRgF4yD6PA6G4AEWffsUP+g4UuvDtMFNRTa4zwmnUHRRJA6BvB952v5cJuECu5qdq
	 o0YTCd4ZkWVVJFPquTW8YxgN0JutZPKGLl/gc9wUUV6y1oAWMWAoyZK9rcvg24OuVOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcVBwKSG;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F4A606A31D
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 06:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcVBwKSG
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55e31e33b00so30666821cf.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 22:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796624781; x=1797229581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w/jCNxetR4AeUZaMLXjgBhtOWk/P26o/GENF1zVuCz4=;
        b=KcVBwKSGBhhXU1yyUZFGZlwO6oAa5iULtXoZOQbEkwA3l3ju+jcJcgHGuYp3PGCRuk
         T25fra9CUY6sQwsEDTU6L+Z2XREikl5ulcEnsWAK3r2hQLTVt0PR7+vQ2Apnqq/Jbwl2
         GemNSeIOwK5EMn/1b3Zr+TpoS46KDBZth7ZMDt90b94hwn0J4JC/4hGbq2QgLhVTSoWd
         x2oGGBEwrS8IhAA6ij/sYwAKdKEdqAcmzZYF7f5YVbWqJFUoeOuY8/mYyFV7kh7hrbzP
         bad1UiGoD7JSmn3KZvN9T7jGd4RorAqYeX3cr0+U22GovPyhjWM/pGQaGajDiFNg7V8f
         8iHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624781; x=1797229581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/jCNxetR4AeUZaMLXjgBhtOWk/P26o/GENF1zVuCz4=;
        b=vrKMAwPcIqSYMGB3Jr9P4NRKwrdI+KYhe2odd2MGvap8O7qZr7IzpCsAqVp1sra+PS
         jFp2VEQk205r7Os61vVNMhJIP2cb49BQ0mkMS6RTgfLK8LCqS1fyWr8FGc+ZUs/XRopi
         /NveuN3MEIxLIxNGA1Y813sRX3t0Y0rzKKT/MTi6lGnqk270XbXf+K7Y0vEkPgVoH6FT
         uFdPAOrofbX64s4NxzM97Wmvch+0TVnCwbYmqmRlbd5qdPxa+SECGM22W1bZkov8h91m
         GXLDKI7HA1PkRHVEWSrvSQVSdVqBVeAbCzU4br7U7kJxNaHoBRfI2vni+p3d9EseGc7g
         wJyQ==
X-Gm-Message-State: APuU4Z+eSFig8OVE8X3wxqFS9K3/zvq5G5+v3D9tdtTcQZGBWfPRBP8m
	2kGoc46rRaGhKg5ToAbxxPNR3yH7T1IQ78YLyDJMWq6WC9zCR4tzplNC6r9e6W/M6k0=
X-Gm-Gg: AZFdTZd+jZp4vOSUQ66rqu4U5/oHQHc+4LkYh1UpQKF07kPSsAE6ZIrsS+VjQoJmRVr
	wPYOzZitVFH7+YWwxkwDpC/spxzfwvtCiC4nDQNmc5soc6qDrvqRLGP/N1QEHwRF8joGpDVmsxY
	iQVs5XBvq27wb4ntorAey+4e9qvrC1iUv8eZJIf30SJcjPaLESx8tl346HxZikH0DyvKJUjqJUU
	If03LcBC87X8X3OlDkUZ6w2SCa/tFQZqSfoZArDhf5jmIWSGd/Hzf4FLiUg/556W6kDn7T5RWgZ
	UTaVNSgrUMZtyk3aHLOZbhTviASNV/96yBVHMGgThm3v1vULkRp8/j6X3FcTTOny3qVR9BUOFkP
	ezasKemb8phHESWyycs1DDRrN8afRsFr9FAput14Dfm475mO3Qh4vME6oZMca102lI6uUVzvvm9
	Zih3O2teB8G/J9EkWtCJiqs9WnZhKFAa6o8k7CvXSsGKs9DIwufkwclPv5rcg9Zr1053XD3hTKP
	A5danWlI6vR3iq36i68T6pxmAITLiOAkK/C4AaIoVE/WnHVNMx2ywYQ6kZG4V8UHEoBctZd/IgP
	muj3oQanXrwqNCwbuSI7AoslhJ12
X-Received: by 2002:a05:622a:1386:b0:55d:3789:8c8e with SMTP id d75a77b69052e-55e3896cdccmr144142971cf.15.1796624781026;
        Sun, 06 Dec 2026 22:26:21 -0800 (PST)
Received: from redserver ([98.14.224.235])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627efsm82824096d6.15.2026.12.06.22.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:26:20 -0800 (PST)
From: Tristan Tamanji-Stein <tristan.engr@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	Tristan Tamanji-Stein <tristan.engr@gmail.com>,
	syzbot+fbbda44f5390494292c2@syzkaller.appspotmail.com,
	syzbot+1348744d623585ce0fc4@syzkaller.appspotmail.com
Subject: [PATCH v2] io_uring: annotate remaining racy ctx->int_flags reads
Date: Mon,  7 Dec 2026 06:26:13 +0000
Message-ID: <20261207062617.215410-1-tristan.engr@gmail.com>
X-Mailer: git-send-email 2.53.0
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

KCSAN reports races between submission-side updates of the drain
bits in ->int_flags, done under ->uring_lock, and lockless reads of
other ->int_flags bits from io-wq completions and io_uring_enter().

As noted in commit 8c557449199e ("io_uring: mark known and harmless racy
ctx->int_flags uses"), these races are harmless. Annotate the
remaining lockless reads with data_race() as well.

Reported-by: syzbot+fbbda44f5390494292c2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fbbda44f5390494292c2
Reported-by: syzbot+1348744d623585ce0fc4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1348744d623585ce0fc4
Signed-off-by: Tristan Tamanji-Stein <tristan.engr@gmail.com>
---
Thanks for the review. Agreed that matching the existing
data_race() annotations is cleaner than restructuring the flags.

v2:
- Annotate the lockless reads with data_race() instead of moving the
  drain bits out of ->int_flags, per Jens's review.

v1: https://lore.kernel.org/io-uring/20261206101453.189637-1-tristan.engr@gmail.com/

Tested with KCSAN in QEMU: the reproducer from v1 now gives 0 reports
(previously 80 per minute), and liburing's skip-cqe, defer,
link_drain, multicqes_drain and nop tests pass with no io_uring KCSAN
reports.

 io_uring/io_uring.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c8690157a..40782ca9e74a 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -530,11 +530,11 @@ static __cold noinline bool io_queue_deferred(struct io_ring_ctx *ctx)
 
 void __io_commit_cqring_flush(struct io_ring_ctx *ctx)
 {
-	if (ctx->int_flags & IO_RING_F_POLL_ACTIVATED)
+	if (data_race(ctx->int_flags) & IO_RING_F_POLL_ACTIVATED)
 		io_poll_wq_wake(ctx);
-	if (ctx->int_flags & IO_RING_F_OFF_TIMEOUT_USED)
+	if (data_race(ctx->int_flags) & IO_RING_F_OFF_TIMEOUT_USED)
 		io_flush_timeouts(ctx);
-	if (ctx->int_flags & IO_RING_F_HAS_EVFD)
+	if (data_race(ctx->int_flags) & IO_RING_F_HAS_EVFD)
 		io_eventfd_signal(ctx, true, false);
 }
 
@@ -1016,7 +1016,7 @@ static void io_req_complete_post(struct io_kiocb *req, unsigned issue_flags)
 	 * the submitter task context, IOPOLL protects with uring_lock. A drain
 	 * request ends the drain under uring_lock as its CQE is posted.
 	 */
-	if ((ctx->int_flags & IO_RING_F_LOCKLESS_CQ) ||
+	if ((data_race(ctx->int_flags) & IO_RING_F_LOCKLESS_CQ) ||
 	    (req->flags & (REQ_F_REISSUE | REQ_F_IO_DRAIN))) {
 defer_complete:
 		req->io_task_work.func = io_req_task_complete;
@@ -2918,7 +2918,7 @@ SYSCALL_DEFINE6(io_uring_enter, unsigned int, fd, u32, to_submit,
 	if (flags & IORING_ENTER_GETEVENTS) {
 		int ret2;
 
-		if (ctx->int_flags & IO_RING_F_SYSCALL_IOPOLL) {
+		if (data_race(ctx->int_flags) & IO_RING_F_SYSCALL_IOPOLL) {
 			/*
 			 * We disallow the app entering submit/complete with
 			 * polling, but we still need to lock the ring to
-- 
2.53.0

