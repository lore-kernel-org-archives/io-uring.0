Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=95.168.196.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797992100;
	b=dv7iy8oH7GJ1JFale6oVkGIcjYi1bgZ677qbttF6czPeCf0Fy5lxdcqqIiW9S5UtdKsm
	 38TWvXQt+0ASiDQg/fjgmc7yWNDKrxHjMkcHiiIwoIB/jTujQdIGAaBBI8ZEd1E5pgYCh
	 XtzUBWzvA5X3j/N60Pq2QM8oSorfHr28t/SciOyhvn49vF0P5E4R3uMNBN0AblM8nEIJl
	 4YfSRveIeCwjxY+p/dzXNYOs7CVnVuM3Lom0FFermk3OOBPHrjo2/hVo1GyZsWD2j1pqh
	 O8wpjHLlGSaGMomdLHXMRpL+A1P/9T1LZllT3Okjo9cWc32K70lTocEKLPQQb+4X8UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992100;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CTCH;
	bh=i4lJGzx3WUPk0LOlJangb/R20k+IVW/GjX9L7xPHN0Y=;
	b=HywXiEwqogyAXz3droznJtNh+FcUrQlNWlJUILu3q6kTd/HbSWMySaZ6HgkhBxE4yi0I
	 P2t9SX6ycX4r61hF/wPSNCHSCXOuzuXf21y/bFoXQrON0K7OgVEOtHCIPgxqW9wOWoEK+
	 qH5pEL3LTHWfgucKAwhmtAYW8+qLk0lhqMRpuru09MAb4xNMk2oUSrUVBJG2Vi9ytqGK/
	 NyMxpbH01JpMzrm4FCwuoyE6hmZ8GECQzaB4lWZLPWEWiOcJbnOpiyYs9AFN12D43LLxv
	 m3O6ZWQwfabI0f/1qCH+Bo4AtgJpBneoC2Fc3wO82ONTIHHcMNcavA2HvbTj+K33wpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cdn77.com;
	spf=pass smtp.mailfrom=cdn77.com;
	dkim=pass header.d=cdn77.com header.i=@cdn77.com header.a=rsa-sha256 header.s=dkim2019 header.b=SAbaV1kh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=95.168.196.40
Received: from mail-internal.sh.cz (mail-internal.sh.cz [95.168.196.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95370606A337
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 02:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95370606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cdn77.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cdn77.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cdn77.com header.i=@cdn77.com header.a=rsa-sha256 header.s=dkim2019 header.b=SAbaV1kh
ARC-Seal: i=1; a=rsa-sha256; t=1797992095; cv=none; d=cdn77.com; s=dkim2019;
   b=oZtx0wP1k4YWgyRkHyOfBsdNRnXgVhnSVmFGQZ58txjd9OAeJhkQyRxrXRVuODZ5rb3L2ZhCtVenDntzpXfCrbjFilbq5N6rxc01kpxs2Ho6aBKhnfHoIgbW1oZP3CRtgY6L8/dgodzGi3PDOpD6ez1jOFpAF6Mu7Xc+e0KLSPE=
ARC-Message-Signature: i=1; a=rsa-sha256; s=dkim2019; d=cdn77.com; c=relaxed/relaxed; bh=i4lJGzx3WUPk0LOlJangb/R20k+IVW/GjX9L7xPHN0Y=; h=to:from:subject:message-id:date:mime-version:dkim-signature;
   b=V8/IQTFhUGQ1WTnvNF6WGDJx4rywxDHhcJ3G0o2a/2By1w+d9CObokQjllxMP6m3PWDEgTFZVH99EKcTETQKNtEhpPfUkQUcc0WuebvP8plDIBatsIbom2+ckl8t+dpvMKV7p1m7PIAMcvx5YF0Yb4rVexwOjcxfg3YwE2qcuu0=
ARC-Authentication-Results: i=1; mail.sh.cz; arc=none
DKIM-Signature: v=1; a=rsa-sha256; t=1797992095; x=1798596895; s=dkim2019; d=cdn77.com; c=relaxed/relaxed; bh=i4lJGzx3WUPk0LOlJangb/R20k+IVW/GjX9L7xPHN0Y=; h=From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Transfer-Encoding:In-Reply-To:References;
   b=SAbaV1khZv6nFHPSQqrsoRjPUK1rI5aR3EY3OggPPzFg6alDRwsEDTMFBo0tTM4A6kKYI791/Kx8a8ie5SzEO8U0KwQVTyQCO9QlElgC9cNX0eOv+u5/iHrsXaENeLguNqfUlHgEscyTjvfnvsZE2dEJAuuap3iLvtQD0kj3fHc=
Received: from thunkpad ([78.44.198.142])
        by mail.sh.cz (14.3.0 build 16 ) with ASMTP (SSL) id 202612230314543318;
        Wed, 23 Dec 2026 03:14:54 +0100
From: Matyas Hurtik <matyas.hurtik@cdn77.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 2/2] io_uring: announce the local task_work that a run leaves behind
Date: Wed, 23 Dec 2026 03:14:34 +0100
Message-ID: <95665138e3a5246b81b7cca6362c5ffb51367296.1797991871.git.matyas.hurtik@cdn77.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223020859.321849-1-matyas.hurtik@cdn77.com>
References: <20261223020859.321849-1-matyas.hurtik@cdn77.com>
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
X-CTCH: RefID="str=0001.0A2A0F1F.6B2B2E9E.008C,ss=1,re=0.000,recu=0.000,reip=0.000,cl=1,cld=1,fgs=0";
 Spam="Unknown"; VOD="Unknown"

On a DEFER_TASKRUN ring, io_uring_enter() with min_complete == 0
runs at most 20 local task_work entries per run. They may post no
CQE or even complete nothing. Producers signal the eventfd and wake
ring pollers only on an empty queue, so a task waiting for either
can sleep with work queued.

For example, 21 nops complete through task_work, the first 20 with
IOSQE_CQE_SKIP_SUCCESS. The task reads the one eventfd signal and enters
the kernel without waiting: 20 entries run, no CQE is posted, and the
eventfd stays silent with one request queued.

The limit is from commit f46b9cdb22f7 ("io_uring: limit local tw done").
Since commit d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
what a run leaves stays on the list producers add to, so the next add is
silent too.

When a run stops short of the end of the list, signal the eventfd and
wake the ring's pollers, as a producer does for a first entry. Such a
run makes up to two more calls.

Fixes: f46b9cdb22f7 ("io_uring: limit local tw done")
Fixes: d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
Cc: stable@vger.kernel.org # 7.2+
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Matyas Hurtik <matyas.hurtik@cdn77.com>
Link: https://lore.kernel.org/r/20261223020859.321849-1-matyas.hurtik@cdn77.com
---
Cost, measured with batches of 64 task_work nops run 20 at a time, in a
VM: the median of seven runs, in ns per nop without and with this patch,
was 38.9 and 38.9 with no eventfd, 41.2 and 41.7 with one registered,
and 42.6 and 44.0 with it also in an epoll set; another set of runs
gave 42.5 and 44.2 for the last. The epoll median was higher in both
sets; the size of the effect is uncertain. Nothing reads the eventfd or
waits in epoll in that benchmark.

The test for this patch is capped-run.c, below, indented by four spaces.
It needs liburing:

    gcc -O2 -Wall -o capped-run capped-run.c -luring
    ./capped-run; echo $?

Without this patch it prints "left behind: one request queued, eventfd
silent" and ends with status 1. With it, it prints "ok: the eventfd
announced the request that was left" and ends with status 0.

    // SPDX-License-Identifier: MIT
    /*
     * On a ring with IORING_SETUP_DEFER_TASKRUN, each get-events-only call in
     * this test runs at most 20 entries of the work list.
     * Is the owner told when such a run leaves a request behind?
     *
     * Exit status: 0 it is, 1 it is not, 2 anything else.
     */
    #include <err.h>
    #include <errno.h>
    #include <liburing.h>
    #include <poll.h>
    #include <stdint.h>
    #include <stdio.h>
    #include <string.h>
    #include <sys/eventfd.h>
    #include <unistd.h>

    #ifndef IORING_NOP_TW
    #define IORING_NOP_TW	(1U << 4)
    #endif

    #define CAP	20

    /* For calls that return a negative error number. */
    static void check(int ret, const char *what)
    {
    	if (ret < 0)
    		errx(2, "%s: %s", what, strerror(-ret));
    }

    int main(void)
    {
    	struct pollfd pfd = { .events = POLLIN };
    	struct io_uring_sqe *sqe;
    	struct io_uring_cqe *cqe;
    	struct io_uring ring;
    	uint64_t count = 0;
    	int ret, i, told;

    	check(io_uring_queue_init(64, &ring, IORING_SETUP_SINGLE_ISSUER |
    				  IORING_SETUP_DEFER_TASKRUN |
    				  IORING_SETUP_TASKRUN_FLAG),
    	      "io_uring_queue_init");
    	pfd.fd = eventfd(0, EFD_NONBLOCK);
    	if (pfd.fd < 0)
    		err(2, "eventfd");
    	check(io_uring_register_eventfd(&ring, pfd.fd), "register_eventfd");

    	/*
    	 * The first CAP requests post no CQE: a CQE signals the eventfd as
    	 * well, and that would hide whether the request left was announced.
    	 */
    	for (i = 0; i <= CAP; i++) {
    		sqe = io_uring_get_sqe(&ring);
    		io_uring_prep_nop(sqe);
    		sqe->nop_flags = IORING_NOP_TW;
    		if (i < CAP)
    			sqe->flags |= IOSQE_CQE_SKIP_SUCCESS;
    	}
    	/* IORING_SQ_TASKRUN is clear: this does not ask for completions. */
    	ret = io_uring_submit(&ring);
    	if (ret != CAP + 1)
    		errx(2, "io_uring_submit: %d", ret);

    	/* The first request signaled the eventfd. Take that and enter once. */
    	if (read(pfd.fd, &count, sizeof(count)) < 0 && errno != EAGAIN)
    		err(2, "read");
    	if (count != 1)
    		errx(2, "eventfd count %d after the submit, not 1", (int)count);
    	check(io_uring_get_events(&ring), "io_uring_enter");
    	if (io_uring_cq_ready(&ring))
    		errx(2, "a CQE after the first enter, the run was not capped");

    	told = poll(&pfd, 1, 1000);
    	if (told < 0 || (told && pfd.revents != POLLIN))
    		errx(2, "poll: %d, revents %#x", told, pfd.revents);

    	/* Told or not, the last request must be there and complete now. */
    	check(io_uring_get_events(&ring), "io_uring_enter");
    	if (io_uring_cq_ready(&ring) != 1)
    		errx(2, "%u CQEs at the end, not 1", io_uring_cq_ready(&ring));
    	check(io_uring_peek_cqe(&ring, &cqe), "io_uring_peek_cqe");
    	check(cqe->res, "IORING_OP_NOP");

    	puts(told ? "ok: the eventfd announced the request that was left" :
    		    "left behind: one request queued, eventfd silent");
    	return !told;
    }

 io_uring/tw.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/io_uring/tw.c b/io_uring/tw.c
index a0a8eeca0220..c9fe8c4850f0 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -368,6 +368,13 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
 	io_submit_flush_completions(ctx);
 	if (io_run_local_work_continue(ctx, ret, min_events))
 		goto again;
+	/* Producers only notify on an empty queue. Reannounce pending work. */
+	if (!mpscq_pop_emptied(&ctx->work_list, ctx->work_head)) {
+		if (ctx->int_flags & IO_RING_F_HAS_EVFD)
+			io_eventfd_signal(ctx, false, false);
+		if (ctx->int_flags & IO_RING_F_POLL_ACTIVATED)
+			io_poll_wq_wake(ctx);
+	}
 
 	trace_io_uring_local_work_run(ctx, ret, loops);
 	return ret;
