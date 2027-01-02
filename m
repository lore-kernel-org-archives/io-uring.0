Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903799;
	b=ChNYxTSvyHEWgyOvikp29RhvqprG2wzlWGOG/cqCbomI7IwtAxy37xvCGKSE/LgNiO8W
	 lGIqFlcwe2X3mMgl+gTGLQofqosAPXI9tHxtPM4+GkMqXhlb5gYyR1SMVDJ8M0BBZhLgz
	 vC+I3FMYLnjM9cpMzj8gt/ugaVNcKvgRxweWXV7kvmYAU7xsdE34zQyCajPmdHsNhhMOo
	 ecPfBNVNZhjhcHIn4Brd/AwHYEohb/fq9XSNn2wMfkpIGVbtkd6tQiUf1wTJJOXOx2FPC
	 QzVR1Qc+TdHkI7Qj3zxE3uaQEjOz8TraKqEgzUM5pK1l0YNWKQfscT5PE+MXYRfxefw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=o+tjPvKmvHJtA955aikHvY6gWlysFPWWg8SI1o7rQlE=;
	b=uib8Gtq2mBb6DZHPIeh8lRgGlWlYzLIRwPv3qtfc6A7fslZX2ZCsQCxRZrL9M1XAhHk1
	 6mBD/VQAP6iHhBVwGcjILBv7lT9ACyTD8hRiVFCj8nOZxzsgsNCsCZrYMlMbPZBWBk5Ky
	 THytrpdATvEiXIfxcDM5bv6V7ipeQZ/heJpW0lrzx2YegvIcL9wZm/ZGcUoMZgW5JQ3YU
	 a8d06fDsIiNyy+h8vbhgtvymwt4CcvWXAdwnuEV8ssXBR3JYxkAwPycNVVEs3exudVnfe
	 jhFZTfO2BttodEa8apfefLuE0QAwBf7VyfZcFCvnBsohOgPe/7ZFpPd7E7lOHButBeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cockroachlabs.com;
	spf=pass smtp.mailfrom=cockroachlabs.com;
	dkim=pass header.d=cockroachlabs.com header.i=@cockroachlabs.com header.a=rsa-sha256 header.s=google header.b=d7o5Fk8Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DCF606A683
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 15:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DCF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cockroachlabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cockroachlabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cockroachlabs.com header.i=@cockroachlabs.com header.a=rsa-sha256 header.s=google header.b=d7o5Fk8Y
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56081eabd66so118903331cf.2
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 07:29:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798903797; cv=none;
        d=google.com; s=arc-20260327;
        b=XtNSfJVs83cHmzC1hRgNAmxfh7hTYLLUaMZr07czK9PZqVO0p5Ea9tySALFtvkLs1c
         ZAdVE/DkbLBCXs36ZS16x4YRTaYg7QGokHWNRbkYfbYzHwqkEOmxtPumuOpuYQthgbJJ
         9dZ3sHwhmHnr5QP8S6QEO6BwKO+fDIU0XdXkeJU72zWfPSil+EcvH9BU5SMEt8ZQYA58
         vpaG+axtt9cpR/pQRlq2ee1P/XfSbDjO6Hsl5z3IUAOIaQ1iHyTtqOawgrDjZqvZ/sv2
         VlxRXXk/LsQ7wBoHSv4Q/YcJTaFHohfU6F2S7ZM2kqjN4SYJhgSLn5fnZ1JAd4Nn3UtV
         WsYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=o+tjPvKmvHJtA955aikHvY6gWlysFPWWg8SI1o7rQlE=;
        fh=IuH8cmTM9oA9bm0O4L4cORq6T5g3cOjWbBqbO3WWbEo=;
        b=X3SPd54kv18JtqKDR/QEzY7pjSNnw7EcUrMo1Huj71SvDFTF8+8C6aVulAauMe0V7c
         khbXb/b8CORQFiSqoWaSQxuekwSuWwoQ9wORFG197XL6Hjp059lgl2jpr+YWO4WA3ftS
         eK6z9eIUx3SHAE7X45PmzPTaO3h1aWZeBJdrnBVwIQsgoe8/H1L1T3SvJCCy+xu4riQg
         XdoWOpDb0LH5xU6SvFD60UqOSFvrRVlwWCI56Qs4AKTf1EAKRcdz6WXjbltcPgqxRG2a
         J35x6aC10IMaLi5HqzJISzKM+NzQrRAvPTrdzKwiKpzNBjHAnwhkQuBSYwh2C/WGGYmT
         7fbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cockroachlabs.com; s=google; t=1798903797; x=1799508597; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+tjPvKmvHJtA955aikHvY6gWlysFPWWg8SI1o7rQlE=;
        b=d7o5Fk8YE4a6sbq/EJ/CGgeWTtUtkQNYD+b7dlFCziwt0hY97UEPA+wDUA413UJAJM
         2fBXkDIJ+N6cDYm70XT+CeOhSJ/1lZ9rvU4v6SPiWysNtuga4FSzy2PsPzjo5UkEvg4e
         Pi4/p7W6yogdv9aRnTS5hooCvMf3/hkJnoxF7/sOqkPoq1kEp8LuD2jrunTzD40UBjp9
         8V15aSB0iloXIzLPymTeA51A2johRzeYCtrdzf5FOpD0o+O6gczfodZVUJ35M6NriXpX
         9FftoB8Jk6uRqujietux+a/rnCsMHYtzI2wmUn4TV2ALvnr034sCFNY3CiBBx+kEbTmq
         Yj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798903797; x=1799508597;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o+tjPvKmvHJtA955aikHvY6gWlysFPWWg8SI1o7rQlE=;
        b=CP9oahLY0xnpx6QHITqqxYZLN6xOnUrF/P6nQ6lv5DLkEYA4qgFMJvKGZ2ofM5t42i
         fcnj9soENgSG1z8rOkYW0IfVZAf/JW5z6DA2GbvUMTHfYQbWFWyL5FSujdGFhhjaB2xU
         LntNo4QCFNGDAJrsQDriyF0TVGE0wk5GeQWrx7sQ7q2SokCHfWx60nUR1mtJUmqLXbGQ
         7JkfPuUTV0ZcAAbpxPhOCgapWfMkETd3Va/StlpmEyS6zdbWczviUy/jKfkv/0E0X/yr
         0ACPlr6ylJGLrT+dyLUyPTJv4LpjZSWNjawumCy6aixpeLMsI+pO8uBmtEBRIxZOJy26
         mV9Q==
X-Gm-Message-State: AB4q+uF7HvItv0CI6K7H1OCcKfAmef49ezabXgSr9XE8U0YxZ4twkG9/
	TiK5O/pCMt+sNgj+WR4Q+fpei7fht3WjGDp0uQOH5lt1j+TVP5lL0ua+c6zKN0Zm9PsfBUiTlGD
	089VgQCPWfldyn/tVq8jLWxtUJMqn+ljm4TcHEChTkNSw/YCYTPLl8tFb
X-Gm-Gg: AZFdTZfSsy393GXKptQfspUDix/Q4F4PTmFd9vCJo7tL1G8nzp/F2/t0E8aF109nRm6
	/p1qxlC5FE64Ne16RjIAp+mUa+Mp4T8cqyvi8HdYQwndqQaVvR9gAVb/A60XSwHq9BCsSmBWlYs
	YQtMRK8gz4DyzJU89Urbzey/s6KKbK8JZ8MsREKtiydPEZWumDkCDGBD3i3idVkLVst0gbmcRxE
	dnvu2i5mbAO6Abx9D3h0f9JQeRqK0x7U6JLLgc7/GP7LXkBUHS4SUHqpE+kIe2ffTAvcLz45RBR
	2I6jdXWS99UIxqSGKVHWCvCrmUNMVHzjuFPCemAhYtfWcsIDlDTUv/SmsWRP7t3//mH8JfbsO8A
	qOq3mTVesvYB8Z373hopdPROSOdhIEhq3SRba1kdj6YPOdM2dSoYS6/5BPg==
X-Received: by 2002:a05:622a:4d3:b0:562:59cb:a393 with SMTP id
 d75a77b69052e-56259cba52amr144235521cf.35.1798903797008; Sat, 02 Jan 2027
 07:29:57 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Radu Berinde <radu@cockroachlabs.com>
Date: Sat, 2 Jan 2027 07:29:44 -0800
X-Gm-Features: Aa3M54oV_Hp9ZzrkkMDARBGuFdG-ZUvFFRFmX5CtjVtVIae_Pzh6w9d6L82OzYc
Message-ID: <CAEthiYC+LD5T3EFtYB7AZtM6Sj8EdM47uO5gVePH9AT5jzesVw@mail.gmail.com>
Subject: [PATCH] io_uring/poll: keep the extra HUP pass across a requeue
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When io_poll_check_events() sees HUP with more than one reference on a
multishot request, it drops down to one reference and sets 'again', so
that the loop goes around once more and the request gets to see the end
of stream.

If io_poll_issue() returns IOU_REQUEUE in that pass, because a multishot
recv hit MULTISHOT_MAX_RETRY with data left in the socket, the function
returns and 'again' is lost. The requeued pass sees HUP with a single
reference, so it doesn't ask for another one. The recv takes the rest of
the data and stops there, the last reference is dropped, and the request
stays armed. The peer is gone, so no other wake up comes, and
the recv never posts the end of stream.

Before the commit below, the references were still held when the request
was requeued, so the next pass saw more than one and did loop again.

Take a reference back before the requeue if another pass is due.

With a multishot recv with 1 byte buffers on an AF_UNIX stream pair, a
write of 34 bytes or more followed by a close hangs every time. 33 bytes
or less is fine.

Fixes: 67bb1ad9a517 ("io_uring/poll: don't loop on HUP with multiple
references")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Radu Berinde radu@cockroachlabs.com
---
Found while chasing a rare hang in a test that streams 8MB over an AF_UNIX
socket pair and then closes it, on Ubuntu's 7.0.0-1021-aws (arm64), which
has the commit above. That hang looks like this one, but I haven't traced
it. The reproducer at the end hangs on that kernel every time.
6.18.44, which doesn't have the commit, is fine. By inspection 6.18.71,
7.2.15, 7.3.11 and mainline at 4282ca89 are affected.

Tested on 7.3.1 in an x86_64 guest (QEMU TCG). Without the patch the
reproducer hangs at 34, 35, 66, 67 and 100 bytes. With it, every size gets
the end of stream.

I can turn the reproducer into a liburing test if that's useful.

 io_uring/poll.c | 10 ++++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -354,8 +354,16 @@ static int io_poll_check_events(struct i
                         ret = io_poll_issue(req, tw);
                         if (ret == IOU_COMPLETE)
                                 return IOU_POLL_REMOVE_POLL_USE_RES;
-                        else if (ret == IOU_REQUEUE)
+                        else if (ret == IOU_REQUEUE) {
+                                /*
+                                 * The requeued pass must loop once more too.
+                                 * Take back a reference, so that it sees more
+                                 * than one.
+                                 */
+                                if (again)
+                                        atomic_inc(&req->poll_refs);
                                 return IOU_POLL_REQUEUE;
+                        }
                         if (ret != IOU_RETRY && ret < 0)
                                 return ret;
                 }
-- 

Reproducer, recv-mshot-requeue-eof.c:

// SPDX-License-Identifier: MIT
/*
 * A multishot recv never posts the end of stream if it is requeued while it
 * drains a socket whose peer has closed. One thread, no race.
 *
 *   gcc -O2 -o recv-mshot-requeue-eof recv-mshot-requeue-eof.c -luring
 *   ./recv-mshot-requeue-eof
 *
 * 1. Arm a multishot recv with 1-byte buffers on a Unix socket pair.
 * 2. Send N bytes and close the peer: two wakeups, so poll_refs is 2.
 * 3. Enter the ring. io_poll_check_events() sees HUP with two references,
 *    drops to one, and sets "again" so that it loops once more.
 * 4. After 33 receives (MULTISHOT_MAX_RETRY) with data left, io_recv()
 *    returns IOU_REQUEUE, and io_poll_check_events() returns. "again" is a
 *    local variable, so it is lost.
 * 5. The requeued pass sees HUP with one reference and does not set "again".
 *    It receives the rest, drops the last reference, and stops. Nobody reads
 *    the end of stream, and no wakeup is left to come.
 *
 * N <= 33 never requeues and is the control.
 */
#include <errno.h>
#include <liburing.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/utsname.h>
#include <unistd.h>

#define NR_BUFS 128

static void die(const char *what, int err)
{
        fprintf(stderr, "%s: %s\n", what, strerror(abs(err)));
        exit(2);
}

/* Returns 1 if the end of stream arrived, 0 if the recv hangs. */
static int run(int nr_bytes)
{
        struct io_uring_params p = {
                .flags = IORING_SETUP_SINGLE_ISSUER |
IORING_SETUP_DEFER_TASKRUN |
                         IORING_SETUP_CQSIZE,
                .cq_entries = 256,
        };
        struct __kernel_timespec ts = { .tv_sec = 1 };
        char bufs[NR_BUFS], data[NR_BUFS] = { 0 };
        struct io_uring_buf_ring *br;
        struct io_uring_sqe *sqe;
        struct io_uring_cqe *cqe;
        struct io_uring ring;
        int sv[2], ret, got = 0, eof = 0;

        ret = io_uring_queue_init_params(8, &ring, &p);
        if (ret)
                die("io_uring_setup", ret);
        br = io_uring_setup_buf_ring(&ring, NR_BUFS, 0, 0, &ret);
        if (!br)
                die("buf ring", ret);
        for (int i = 0; i < NR_BUFS; i++)
                io_uring_buf_ring_add(br, &bufs[i], 1, i, NR_BUFS - 1, i);
        io_uring_buf_ring_advance(br, NR_BUFS);

        if (socketpair(AF_UNIX, SOCK_STREAM, 0, sv))
                die("socketpair", errno);
        sqe = io_uring_get_sqe(&ring);
        io_uring_prep_recv_multishot(sqe, sv[0], NULL, 0, 0);
        sqe->flags |= IOSQE_BUFFER_SELECT;
        io_uring_submit(&ring);

        if (write(sv[1], data, nr_bytes) != nr_bytes)
                die("write", errno);
        close(sv[1]);

        while (!eof) {
                ret = io_uring_wait_cqe_timeout(&ring, &cqe, &ts);
                if (ret == -ETIME)
                        break;
                if (ret)
                        die("wait", ret);
                if (cqe->res < 0)
                        die("recv", cqe->res);
                eof = cqe->res == 0;
                got += cqe->res;
                io_uring_cqe_seen(&ring, cqe);
        }
        printf("%3d bytes: received %d, %s\n", nr_bytes, got,
               eof ? "end of stream" : "HANG, no end of stream");
        close(sv[0]);
        io_uring_queue_exit(&ring);
        return eof;
}

int main(void)
{
        static const int sizes[] = { 1, 32, 33, 34, 35, 66, 67, 100 };
        struct utsname u;
        int hangs = 0;

        uname(&u);
        printf("%s %s\n", u.release, u.machine);
        for (unsigned i = 0; i < sizeof(sizes) / sizeof(*sizes); i++)
                hangs += !run(sizes[i]);
        return hangs != 0;
}


-Radu
