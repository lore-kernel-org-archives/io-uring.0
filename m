Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=95.168.196.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797991779;
	b=5F2olFg9FtCWDjvwkkf4NM0uF9fyVJILYEJfed2FwqdzmRNK3ewdcB5KevI0HXj+Ekri
	 N4Jkl41dN5RbdueKZliu+v8NWf7o3AESe2S2O30pWYRzuapMjn1IWO5xvI9g8SZFVfBFY
	 8zXtkGmWeEXAlZrQPmnfNZEArHeqvc5IyEZiaIZKltI7logxT6CcLs1273jmFy4dT27ys
	 eVONqYw+01c67mzew6ak1B0E/9Fsl/pXCylwi3XwF+fbe/aP5j+ESxLFHoqSqwXgaBhSy
	 6TGDyYEkmYmref3vWtFpVUiLRTmJs9S3j+aB7qh7qt4JOPXc9XMJN8fIJ4iLscA5kSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991779;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CTCH;
	bh=kg/W/Hxklod477sBdEXkPwIeXBf1mC/eKEHALd/faWs=;
	b=YZ5LPaNlvlHe7Slzqjw39SfHZGXWO3EPqE2UdhbF2CVPweMBx30prrr72m2ZSBW4GI7J
	 CsbPpE2UPzGeUDIart0Lyuu2gpW4l00xsGnxT/xPdh3aTN+O3TKeND8Gd8ck69DjQWlML
	 kUWJJOmzwjL9x9EQSUPFK1/vv7zA86u5rn6vHdFYvniXnfR4BVhMtmTS+ZJZbaHYPHvQr
	 EkOu/x1BdIH6qRDJWgPcpJGqodLM60R6q1XvTX4YTSqS0zjSEF5/jSZC20LyZd64L0YFH
	 WYpsGICP61gV3G2pTv9oN3xeJR7syHgtPXWZlB8h91RqD/0ECI9uoof070EjmmuFq+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cdn77.com;
	spf=pass smtp.mailfrom=cdn77.com;
	dkim=pass header.d=cdn77.com header.i=@cdn77.com header.a=rsa-sha256 header.s=dkim2019 header.b=8QV45zOH;
	arc=fail smtp.remote-ip=95.168.196.40
Received: from mail-internal.sh.cz (mail-internal.sh.cz [95.168.196.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FA5606A334
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 02:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FA5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cdn77.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cdn77.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cdn77.com header.i=@cdn77.com header.a=rsa-sha256 header.s=dkim2019 header.b=8QV45zOH
ARC-Seal: i=1; a=rsa-sha256; t=1797991769; cv=none; d=cdn77.com; s=dkim2019;
   b=tItS66xkDPXegnymR9LF5YwE6jEBGWyLDOF+R4OggfhVvgW+ZpzoxqZ955t64ZheDJzUiPaAhK7hv76xuq09Q2Mk2tghPSiDQDrL1XD98Nog5vyoKNgJjJ075qJAz3l2sRvhLwygnx+Pwg09MdcrFqkUYYoYERNpeo1oBlec0kc=
ARC-Message-Signature: i=1; a=rsa-sha256; s=dkim2019; d=cdn77.com; c=relaxed/relaxed; bh=kg/W/Hxklod477sBdEXkPwIeXBf1mC/eKEHALd/faWs=; h=to:from:subject:message-id:date:mime-version:dkim-signature;
   b=XOHtaHw5XBuMYlPRjVkp2ggLakrf8Xy1psDVkBRbIaSPbayZ0q4bSwckODX2g5vcs/xtV+HAgPnrFathUIXAHph807eRhUk4lkDgA89m7vFLzC44HOAghAVrrzZqf3XLLd09BT0gUcPfo8kGsyBp+yrmgH1F59xQt+B6JMfnu2g=
ARC-Authentication-Results: i=1; mail.sh.cz; arc=none
DKIM-Signature: v=1; a=rsa-sha256; t=1797991769; x=1798596569; s=dkim2019; d=cdn77.com; c=relaxed/relaxed; bh=kg/W/Hxklod477sBdEXkPwIeXBf1mC/eKEHALd/faWs=; h=From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Transfer-Encoding;
   b=8QV45zOHqD6jQxKgTlxqjvx3w/XzCyIit8vnJ/rZF4YnbsnnX4nIPtmiFrPV+KShFCTyNJ+c35OEMuG+DJgDWmEz8uiO5fLMt9Br9yJndHs2FwkPCMrmgB4jCsrS9BUnQ7PxALqrzb/PaCm47XV5V22+C058xubpXbKNmbQe2gg=
Received: from thunkpad ([78.44.198.142])
        by mail.sh.cz (14.3.0 build 16 ) with ASMTP (SSL) id 202612230309280978;
        Wed, 23 Dec 2026 03:09:28 +0100
From: Matyas Hurtik <matyas.hurtik@cdn77.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [REGRESSION] io_uring: DEFER_TASKRUN eventfd wakeup lost
Date: Wed, 23 Dec 2026 03:08:59 +0100
Message-ID: <20261223020859.321849-1-matyas.hurtik@cdn77.com>
X-Mailer: git-send-email 2.56.1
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
X-CTCH: RefID="str=0001.0A2A0B70.6B2B2D59.0042,ss=1,re=0.000,recu=0.000,reip=0.000,cl=1,cld=1,fgs=0";
 Spam="Unknown"; VOD="Unknown"

Hello,

while benchmarking our proxy's integration of io_uring, which sets
IORING_SETUP_DEFER_TASKRUN and uses eventfd to wait on the notification
before calling io_uring_enter(), I noticed event loop stalls in
epoll_wait(), that were not happening before a kernel upgrade.

I generated a reproducer program (see below) and bisected the commit
where it first appeared:
- Earliest commit it happens on is d46ab2c98aba
  ("io_uring: switch local task_work to a mpscq")
- On its parent, 50cb44bd0d5f, the stall was not reproduced
- Versions since v7.2-rc1, v7.3.10 and v7.4 are affected

The missing eventfd notification is lost because:
- The eventfd is signalled only when the local work list goes
  from empty to non-empty
- After the mpsc queue was introduced, a pop on a non-empty queue
  can fail when the last entry is being taken out, and a push
  interleaves with it in the right way (see the diagram in Patch 1).

I made an LLM-assisted patch for this case, so that a failed pop on
a non-empty queue is retried.

During the review, another case for missing eventfd wakes was found
by an LLM. For that one and the reproducer program see Patch 2.

(Two patches follow as a reply to this email.)

Thanks,
Matyas

---

Here is the reproducer program:

gcc -O2 -Wall -pthread -o repro repro.c -luring
taskset -c 0,1 ./repro; echo $?

// SPDX-License-Identifier: MIT
/*
 * An event loop that waits for completions on an eventfd it watches with
 * epoll, on a ring with IORING_SETUP_DEFER_TASKRUN that four threads send
 * messages to. It is stalled when it is left asleep with completions queued
 * that the eventfd did not announce.
 *
 * Exit status: 0 no stall in 10 s, 1 stall, 2 anything else.
 */
#include <err.h>
#include <errno.h>
#include <liburing.h>
#include <pthread.h>
#include <semaphore.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/epoll.h>
#include <sys/eventfd.h>
#include <time.h>
#include <unistd.h>

#define SENDERS	4
#define WINDOW	8	/* messages on their way at most */

static struct io_uring ring;
static sem_t window;

/* For calls that return a negative error number. */
static void check(int ret, const char *what)
{
	if (ret < 0)
		errx(2, "%s: %s", what, strerror(-ret));
}

static void *sender(void *arg)
{
	struct io_uring_sqe *sqe;
	struct io_uring_cqe *cqe;
	struct io_uring src;
	int ret;

	check(io_uring_queue_init(8, &src, 0), "io_uring_queue_init");

	for (;;) {
		if (sem_wait(&window))
			err(2, "sem_wait");
		sqe = io_uring_get_sqe(&src);
		io_uring_prep_msg_ring(sqe, ring.ring_fd, 0, 0, 0);
		ret = io_uring_submit(&src);
		if (ret != 1)
			errx(2, "io_uring_submit: %d", ret);

		check(io_uring_wait_cqe(&src, &cqe), "io_uring_wait_cqe");
		check(cqe->res, "IORING_OP_MSG_RING");
		io_uring_cqe_seen(&src, cqe);
	}
}

/* Takes the eventfd's count; 0 if it was not signaled. */
static uint64_t signals(int efd)
{
	uint64_t count = 0;

	if (read(efd, &count, sizeof(count)) < 0 && errno != EAGAIN)
		err(2, "read");
	return count;
}

int main(void)
{
	struct epoll_event ev = { .events = EPOLLIN | EPOLLET };
	unsigned long messages = 0;
	int efd, epfd, ret, i, asleep;
	pthread_t thread;
	unsigned int n;
	time_t end;

	check(io_uring_queue_init(64, &ring, IORING_SETUP_SINGLE_ISSUER |
				  IORING_SETUP_DEFER_TASKRUN |
				  IORING_SETUP_TASKRUN_FLAG),
	      "io_uring_queue_init");

	efd = eventfd(0, EFD_NONBLOCK);
	epfd = epoll_create1(0);
	if (efd < 0 || epfd < 0 || epoll_ctl(epfd, EPOLL_CTL_ADD, efd, &ev))
		err(2, "eventfd, epoll");
	check(io_uring_register_eventfd(&ring, efd), "register_eventfd");

	if (sem_init(&window, 0, WINDOW))
		err(2, "sem_init");
	for (i = 0; i < SENDERS; i++) {
		if (pthread_create(&thread, NULL, sender, NULL))
			errx(2, "pthread_create failed");
	}

	end = time(NULL) + 10;
	while (time(NULL) < end) {
		ret = epoll_wait(epfd, &ev, 1, 1000);
		if (ret < 0)
			err(2, "epoll_wait");

		/*
		 * A stall: 1 s asleep, the eventfd silent, and an enter finds
		 * completions. That enter signals the eventfd once for the
		 * CQEs it posts. Any further signal is from a message queued
		 * meanwhile and announced as it should be: late, not lost.
		 * (Not told apart: a sender preempted between queueing its
		 * message and signaling, for all of the enter and the read.)
		 */
		asleep = !signals(efd) && !ret;
		if (asleep) {
			check(io_uring_get_events(&ring), "io_uring_enter");
			n = io_uring_cq_ready(&ring);
			if (n && signals(efd) == 1) {
				printf("stalled: asleep 1 s with %u completions queued and no eventfd signal, after %lu messages\n",
				       n, messages);
				return 1;
			}
		}

		/* The eventfd is read: enter if there is work, take the CQEs. */
		if (IO_URING_READ_ONCE(*ring.sq.kflags) & IORING_SQ_TASKRUN)
			check(io_uring_get_events(&ring), "io_uring_enter");
		n = io_uring_cq_ready(&ring);
		io_uring_cq_advance(&ring, n);
		messages += n;
		while (n--)
			sem_post(&window);
	}

	if (!messages)
		errx(2, "no messages in 10 s");
	printf("no stall: %lu messages in 10 s\n", messages);
	return 0;
}

#regzbot introduced: d46ab2c98aba
