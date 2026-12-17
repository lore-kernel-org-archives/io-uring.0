Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526717;
	b=rRUJFmabgPdAYGxyS0y+NKKuRJgGcuntVRBuxql6lUvKC/d0zoB90HbawMDqjBsmr7jx
	 1TFsxuZ6pqZunLR0xZV43SRWC+SQPQtStN8wD05r2lO35H4Py7q6nEmC4GwBNprM2qXp3
	 s8zjs8aCmy3XeADJkhP0pS4QRahfw+ZZRR5IdbN2WfyOrLmutbMO9XkzQWSj4NSt2qL0J
	 anqQd3+Z+dX9fHPGUdSgJo5iYqWgHIJiRJ9S94jEGrHgiWG0XqiVVv2NQTZplfKWEzw0U
	 D/3Tm5MD8P3i9mRGpqU+eRVw8I5WQxVW0vPVp0g93PTZWbs0hUpiPh2svuavgyvYl/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526717;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:X-Change-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nPzAD1OdR3S3f+dMnb/14ijxxGy7ASeCOUtfavtMeik=;
	b=rILd6MVoKYQWdIronRO6Vy44lKpP0m7CHlGXdeXHSaM96biA3HtBRKzWRdAGEIJ/lxBl
	 sFl3uNUmh8xrvVxElIUagRpQkjZbCMNhB8q3WJs8inQQlriyzKJ3IIRhAN2DI5w0S6z7s
	 Uftn+Q7FEkh3RYH8iWyfZ01UdXwveP7wlt+Q2vyQ8/ytcPrIp9LPEJAwBGb9hR7aFPPN4
	 GzKKU9fkW7pZOQSWuUWGDeCIePx2SNV8iHEr/0i7wiRw0GQbk461xRup+v7PpQB4WlYKh
	 DlfDplZCdibcJ7zou1ntX1oNvTpXqDoOGCoCKxc1Svsa1w4h7j+ll0kQybUy+osB+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="dHnqt/1D";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pSmxL+KZ;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13828606A32F
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 16:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13828606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=dHnqt/1D;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pSmxL+KZ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 774DC1300298
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 11:58:36 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:58:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797526716; x=1797530316; bh=nP
	zAD1OdR3S3f+dMnb/14ijxxGy7ASeCOUtfavtMeik=; b=dHnqt/1D2qU9B+E2oD
	SEd4d2BR3SbbnoNFBiB1QFXZodMv+9yBI9qcEZQAQEyT2wXe0DwbqE8taLEseEG1
	tGnNlnu1QrmSKzOlqbQRegYST+qdRK3fiECz5yoynUg7jI9jl3cAys2OpJQSw6Z4
	Hyc3QWU6+CYVl9Z6idAB5DDS9yV2bSe+yr9YM8wF/TwtkNQsb2foRY71MzkK9hLF
	UoDXG72GA85iV5dYzpiKTRA0X9obHFF1fT41xpvWTWuYv+8RfMf2nU0jpTmYIf6o
	56aX2E2FXDPnYpc7AZTsnp+LF3J7nIpNKOx7Rk1L+L8wzyN4NyPsVrlsU+LPgJYe
	zx/g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797526716; x=1797530316; bh=nPzAD1OdR3S3f+dMnb/14ijxxGy7
	ASeCOUtfavtMeik=; b=pSmxL+KZiF0es5FjWwWg5xyw48vVZvS33rLTBjSBaR0+
	BZi3kM0Zx14dNnm1u2TqFrKnTP531w9Gq6ADXzO3cTqTgQKMRkp6UTeWlFWd3gj0
	zZ2rrH4FExMKELyDHTyZq3PVYsWNOigGmbSfN1Rm1dEDlrE+r2VQiNm+HFJwtnE3
	uiIlXaC4suctBgGmnNOmJdeTbCssCA0EaTz9+E9NazyC5ymxBHDrih3I73y3jOz1
	Q2SsoRj6NQqwvL9OlI9NtsDFdOi9FEkj+0xismgLckUQgH56NO/v5zaOOy+69lXC
	XLrfL6Sa/YO44WDMjdRTKYymIv34Prlvm8NP0w1/ng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797526716; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGlvLXVyaW5nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:JYhkistNB4zyIB2l2f7sBSkKt8FXidPICEszBMZDWrCgNaC
	MzfMvR8Cx92CVlKclv7TuedIAah+36F/o2APLnIcCFte9cqfT8QI3CJN5toE0hpi
	mI+N/HFOVvbAVW8aKiBLEzLqmjg7K3I3kJlKomebcN47wXRseoA33BLY6N79CGn5
	xukHgBh5RSEM1bNiNE3OoitDyDT9NRvjgxebQtah5hQAdS5ML342Cj8J969W09sQ
	cZghDo52KwKmHk24A8kwNmqYmZC9eG1DXuQk64KgTcgjea8PG58fXd+mW0z6dbMP
	53tmAJ720od3LSPhsJ4UBRdcwsGfLEelOt0vl+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:bMg7ZravkixRfDWxnYyOvkeC8KFP2CX8efaeFU/hW5o=:J+9Fh5frvpHSTHzRF4l3SLZuxxAbwJv26oSN2Zfw9L8=;
X-ME-Sender: <xms:uxQka47SfiVDnS00WzP95JoWhdxAEVHTtNxZWWxXoxsL_75GwABw8A>
    <xme:uxQka0sOogJkw6AnIcA4_hZ6eyUvmI3CZVD2STbJBwrzgE5wepba6ocZAbZfDPHXu
    BxBubluWo0qmSHToufph4dSJrWPTrRLusiAfvHGZhTMtaPLLmIHqAJZ>
X-ME-Proxy-Cause: dmFkZTF4PCLMzVgg72j/gujFhdULU02LNA9bsVF9nphTNbStjg4+SDTDPb5chsVoyBhrZW
    rl7Zrejig23AcYignvrQ0gbuOx8YmcRQZtMKd70Q+mUitsjcHvzjQFIHcQtNdKRfk3eL77
    jFWPmHXN+ho6NbNqxWhnpSKpTLtr2FfeoZTtorqzCJTds//JyM6eSaXGORY7HmI+Mjl3Ld
    2EdFf3pGLL9d7uE3gaqGEnwIBHpGP4oy1ZBCq0WnYI7Zlpdv0n3nxXwKRpC9xT6TADzYjD
    aXGAAaN5nCvYMnFTELWAEFfWQXejziOAjgVBNwfq2yYitZlkIFjMH3q+5Wi4gQnFO1BlO/
    5qEhYwxpuUlNACXiGAE2E0ps644MSEHFlG9PAZNgdgrzZPDQJikBsqlvdKYiKhz4LS9lga
    fKbvRf73DSzRTiYJCuMGSeS4F4Xd0b9k6Sw9mzjhskqJeQ3Xp8QmgLykWfkYuLNf6DTIQl
    GPyzpAh3tlbm6J/WwdxeNY9NPu5eLBjo0Cl/IDcCgc3ZR6WKa1D9ZnNmoxG8H6duKFazl2
    7/H5ONyELgPfvAkFaBoB/j1XkLdZ18FLb167r5jocQiuW90RpAcLmUj7XQDvKOtMJ0EOVd
    Ig7Y6rJnzJL215vFZ3V/Yo4JWQqAf143iGM0YXxHnzMnxvBAXNnz7+ADnpGg
X-ME-Proxy: <xmx:uxQka-ekJot1AE0P24THwF8KZsEGTqcFeQq9D8JaIaWCT5ZvHYTDYw>
    <xmx:uxQka4VBIVk2SCXCdXGCTKCFxD6WJDTwGPL9YVZGO3SUOeSB52lVuQ>
    <xmx:uxQka3dtdf6-N2UzBylH8z9GyHKJV5edVuuUF-qkNamHBUb_Z36UXQ>
    <xmx:uxQka0NGO1dSWO5kVwPXfukBYRBPHxoKG1c9_KiwfGxjpI9SJwRtPA>
    <xmx:vBQka02w_sEtih9N7TayLFYRyypKpYvfXOpCQAtEik5mumFvzLmksVJj>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id CA32AB6006F; Thu, 17 Dec 2026 11:58:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring/cancel: don't miss the last completion
Date: Thu, 17 Dec 2026 16:54:49 +0000
Message-ID: <20261217-b4-io-uring-iopoll-1-v1-1-cdbcaf0a04ff@bacik.io>
X-Change-ID: 20261217-b4-io-uring-iopoll-1-116b8a43c940
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

If threads that share an IOPOLL ring exit with I/O running, one of them can
hang forever.

An exiting thread checks if it has any requests left, reads how many are in
flight, and then sleeps until that number changes.  With IOPOLL another
thread can complete its requests.  If that completes the last one right
between the check and the read, the number is already the final one.  It
never changes again, so nobody wakes the thread up.

Fix by reading the number before the check.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
This is the third problem from my report:

https://lore.kernel.org/all/1797523181.64276328b089fe67@bacik.io/

With the program below, 224 of 600 exits hang on mainline, and none with
this.  I ran it in QEMU on x86_64 and arm64, on an NVMe disk with
nvme.poll_queues=1.  A third of the runs had KASAN and lockdep.

This is against mainline.

/*
 * A process whose threads share an IOPOLL ring hangs on exit.
 *
 *	gcc -O2 -o iopoll-exit iopoll-exit.c -luring -pthread
 *	./iopoll-exit /dev/nvme0n1
 *
 * Only reads. Each hang leaves an unkillable process behind.
 */
#define _GNU_SOURCE
#include <err.h>
#include <fcntl.h>
#include <liburing.h>
#include <pthread.h>
#include <stdio.h>
#include <sys/wait.h>
#include <unistd.h>

#define THREADS	4
#define READS	16
#define RUNS	100

static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_barrier_t barrier;
static struct io_uring ring;
static char buf[4096] __attribute__((aligned(4096)));
static int fd;

static void *submit(void *stay)
{
	pthread_mutex_lock(&lock);
	for (int i = 0; i < READS; i++)
		io_uring_prep_read(io_uring_get_sqe(&ring), fd, buf, 4096, 0);
	if (io_uring_submit(&ring) != READS)
		errx(1, "submit failed");
	pthread_mutex_unlock(&lock);
	pthread_barrier_wait(&barrier);
	while (stay)
		pause();
	return NULL;
}

static void child(void)
{
	pthread_t t;

	if (io_uring_queue_init(THREADS * READS, &ring, IORING_SETUP_IOPOLL))
		errx(1, "ring setup failed");
	pthread_barrier_init(&barrier, NULL, THREADS);
	for (int i = 1; i < THREADS; i++)
		pthread_create(&t, NULL, submit, &ring);
	submit(NULL);
	_exit(0);
}

int main(int argc, char **argv)
{
	int hung = 0;

	if (argc != 2)
		errx(1, "usage: %s <block device>", argv[0]);
	fd = open(argv[1], O_RDONLY | O_DIRECT);
	if (fd < 0)
		err(1, "open");

	for (int run = 0; run < RUNS; run++) {
		pid_t pid = fork();
		int ms = 2000;

		if (!pid)
			child();
		while (!waitpid(pid, NULL, WNOHANG) && (ms -= 10))
			usleep(10000);
		hung += !ms;
	}
	printf("%d of %d exits hung\n", hung, RUNS);
	return !!hung;
}

 io_uring/cancel.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index e6be39161fbe0..bab7f9f8a5e82 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -680,12 +680,11 @@ __cold void io_uring_cancel_generic(bool cancel_all, struct io_sq_data *sqd)
 		unsigned int state;
 
 		io_uring_drop_tctx_refs(current);
+		/* read completions before checking for them, and cancelations */
+		inflight = tctx_inflight(tctx, false);
 		if (io_tctx_cancel_done(tctx, cancel_all, group_exit))
 			break;
 
-		/* read completions before cancelations */
-		inflight = tctx_inflight(tctx, false);
-
 		if (!sqd) {
 			xa_for_each(&tctx->xa, index, node) {
 				/* sqpoll task will cancel all its requests */
---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-b4-io-uring-iopoll-1-116b8a43c940
