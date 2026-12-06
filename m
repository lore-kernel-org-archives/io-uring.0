Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530896;
	b=I23AaXfRc2lrrWo+Halz+DbEXZkQalr3K+1jf0kxnzelFVMjRTqxPPKINyThbZT8x6g7
	 BQnpz3X+gseAt3Z5VrA0F2udkYnRlY5Z7vTV0QZJpykV/o9WjuqRkiALQUV7DkEb/Zh/E
	 f0FsjB77eF5DpZ13I6TMepIfYgpIGuhYBwe7ejkTkk0lMH/xww/v2fMowacEySnZd+3+3
	 LL2JjKAJL8YMD8IwNWyGpLQIM8L9bQQRm2dA4cWLvnnaCyjMz+Kcr+J4NZvqo61C2jHca
	 ERo7X6trNwGplrJ2B7sjnmffIl22uCQLQaDj8YaJVYFRD0Q92+CLeXwdyEy2Gw93lOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l/HiA+8+p7FkMZbbA3CxM/UV/pzon7T/bzqFP1nKOpY=;
	b=1CueWCkgPs8l6Ap3BDMSBX+L2vlU+xANvOk+cFCaSQb5FOTprgL4p8+2iIc6HTcuRNjT
	 J4UHyCUpNQC0mVItbCN7o6YufYUyq7GwYgheX06B0h1+wJ/j/y/5XHrRc8RWloRThn8eD
	 XFeg+liMgL2AjtWe2XBw8lgSwFJzYZ9YZE+6GilPLSrca7m5to5ZTBIuDqmeVnL/Gi10U
	 uydsbFRmnZHJiv79LcB6cXw7R5sXkxHLgZ7bOaaUo/2xySprU7mvZG8gEsmOof6nDexqp
	 ChttZ7XyF8EY/p56sHtRRB/estXRiF2QXTJUKp+wT0pM8nLnWEGGueob1i5tC9V2QYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEM5iC8L;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5913606A321
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 04:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5913606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEM5iC8L
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso3273780eec.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 20:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530895; x=1797135695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l/HiA+8+p7FkMZbbA3CxM/UV/pzon7T/bzqFP1nKOpY=;
        b=BEM5iC8LwuwTmCeQTWLmjPaEvRcovw4DD2rGnXy5iyIAMf8mEfK0UdEBGh/E0lwRQg
         8pXNhfwhYHNspAj8+Zc3qk4t/WiJ2RLMoj6cWT/85NA08b5raGVl6W/NovlPB6tqa2hs
         ObkNkSk5+PE9yqVU9UlY8PoJXvFGeB2GpYxl8xec5ZexeD79rMoX+I+K0NPUeS/2XW5b
         LiBRyisK2K/GghCVrVBQTjaKoJeDoWTMsZqA1KQHe+TNmkae+jhGcFa/j4Ai1Qf8rJeG
         VrOBbvYbD+XYUOswkZNqgMT9mw9UAYyQ44I+KCSMpiuOjYkGAfrDXfNtzNYDXNGRaTJq
         BtFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530895; x=1797135695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l/HiA+8+p7FkMZbbA3CxM/UV/pzon7T/bzqFP1nKOpY=;
        b=MK75ATkCCuK10FHKzrNwrOkkgjG+8bieMKr5CXt85dEulllq53ax4O6806e/6Gx3Fe
         ywwjO7uyEjRqmYH33rjVLkPpZm6GxbQu6PHO/ibVEYLsz+GMnrHByX/E8ZnczDdp6Gyu
         4UjYk2FrEtMpzsnkgy9CO2a5EXtOiHk2UXLE+qW8uW8eISxQjpi9JVgXTJ3dimZQrH58
         kkMNetiyS82StWaHkUQJUq0j/3IF3C2hfTLSqBinR+NXEWq9C1LgsIGqbZH0AVJToKMs
         YToSwyxt8tBt71At9WAMGS139udLJpFyfxnA6V8ywtydNn2rAZwaLnmqm5pMlANVfkfN
         nfHA==
X-Forwarded-Encrypted: i=1; AL+hErEXhhpvYhu4Noz8nJvhB87sESsFSFcTXqP6FeCwYrVgCk949D+YWRRF3jaXbgeMn46hGWUMsprO2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkeKJ2SAGNqTIf5aMElfbwwKru5+qG6qoePuiqagEaHdXexDpQ
	l2M/nMPDEuthLu1jsa4K4HY84veXyzFg4tKKjlh/6LgtLaO2Z+asWcxsTiFdd4TNg+I/Aw==
X-Gm-Gg: AZFdTZeQjSPnRMcHsovrZ2yCfl8MnadXMYtFTregi2sP7vS/ONraHtPtQJVW65Nbndt
	ZZW2N/Qq8n4pgWd5u9lBY780mAAsjoOXArfLQKkoBGNlUyLHKwGcXEEqagCxfXC7dU5k1tvI5Ac
	r3EO27dnxMZSRljQUdCSY1XrucljhqKcCicJAcL2/haEPjAlZi7gxFFfg8UOb29o8yzxo4g9Bir
	UhvrBBV/Xm1AopiSnjiqIO5ckcFjpTLrIWpJ59Ij7ZVZ3UWXgXffgUufe9ZVJQ5xNp2182IXFf/
	RQjPk5TizxX/mjbRxBjH3GDo/M3/M8JGvkl28G9FEx9ag6fxXKKLZm816a62iqM1bW9JPOAtrjB
	CBiK2N9Tiu5mavS1NL6ZomCd7b+1oAn142i+S0ducgR3+/zvNV+w0m9L4A5jCiFtk3ekVTgUyaD
	eytoj3f39IptTqjl/G7lFO8mEJnOlD56KFcUGMO7uSvlAFQtTRRqinPYD/7VDb3xE2Nj4VeECTl
	1dFIlJCxrLOONbQEhDGPxwymXrdv2V2GnTSkNepZOsWOp9FEncUhHEnDyKhZ63SlbCXFms2LXAb
	OVSqMml/kEUtP0l/wncmQmAsKWSpEd6yHRdFU/pGxhgnCPFRSmO7xIANe1pn1zDCEWXV81H117T
	CknrLTn3f8zc=
X-Received: by 2002:a05:7300:7b27:b0:386:b494:8642 with SMTP id 5a478bee46e88-38762d2be7dmr3791834eec.13.1796530894875;
        Sat, 05 Dec 2026 20:21:34 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm27346077eec.4.2026.12.05.20.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:21:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Norman Maurer <norman_maurer@apple.com>,
	io-uring@vger.kernel.org
Subject: [PATCH liburing] test/recv-mshot-limit: test that a multishot recv stops at its limit
Date: Sun,  6 Dec 2026 04:21:31 +0000
Message-ID: <20261206042131.2023175-1-hang.zhengyang1010@gmail.com>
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

Test that a multishot receive with sqe->optlen set receives exactly the
limit when more data is queued, with limits that aren't a multiple of
the provided buffer size or of sqe->len. Cover plain and bundle
receives, normal and incrementally consumed buffer rings, and data
queued before or after the receive is armed. recv-mshot-fair uses a
limit that is a multiple of its buffer size, so it can't see a receive
that goes over.

The plain cases fail on kernels without "io_uring/net: cap a non-bundle
multishot recv at the remaining limit".

Written and tested by Claude Code, I handled the review process.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 test/Makefile           |   1 +
 test/recv-mshot-limit.c | 160 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 161 insertions(+)
 create mode 100644 test/recv-mshot-limit.c

diff --git a/test/Makefile b/test/Makefile
index 8771aa50..273b3c71 100644
--- a/test/Makefile
+++ b/test/Makefile
@@ -228,6 +228,7 @@ test_srcs := \
 	recv-msgall-stream.c \
 	recv-mshot-drain.c \
 	recv-mshot-fair.c \
+	recv-mshot-limit.c \
 	recv-multishot.c \
 	recvmsg-inc-tail.c \
 	reg-fd-only.c \
diff --git a/test/recv-mshot-limit.c b/test/recv-mshot-limit.c
new file mode 100644
index 00000000..9aea42d2
--- /dev/null
+++ b/test/recv-mshot-limit.c
@@ -0,0 +1,160 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Test that a multishot receive with a total byte limit (sqe->optlen)
+ * receives exactly the limit when more data is queued, with limits that
+ * aren't a multiple of the provided buffer size or of the per-receive length.
+ * Covers plain and bundle receives, normal and incrementally consumed buffer
+ * rings, and data that is queued before or after the receive is armed.
+ */
+#include <errno.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/socket.h>
+
+#include "liburing.h"
+#include "helpers.h"
+
+#define BUF_SZ		4096
+#define NR_BUFS		8
+#define BGID		1
+#define DATA_SZ		8192
+
+static char bufs[NR_BUFS][BUF_SZ];
+
+enum {
+	F_BUNDLE	= 1,
+	F_INC		= 2,
+	F_LATE		= 4,
+	F_ALL		= 8,
+};
+
+/*
+ * @probe: the first run, where -EINVAL means the kernel has no limit support
+ */
+static int test(unsigned int limit, unsigned int len, int flags, int probe)
+{
+	struct __kernel_timespec ts = { .tv_sec = 1, };
+	struct io_uring_buf_ring *br;
+	struct io_uring_sqe *sqe;
+	struct io_uring_cqe *cqe;
+	struct io_uring ring;
+	char data[DATA_SZ];
+	unsigned int total = 0;
+	int fds[2], ret, i, more;
+
+	ret = io_uring_queue_init(8, &ring, 0);
+	if (ret) {
+		fprintf(stderr, "queue init: %d\n", ret);
+		return T_EXIT_FAIL;
+	}
+	if (socketpair(AF_UNIX, SOCK_STREAM, 0, fds) < 0) {
+		perror("socketpair");
+		return T_EXIT_FAIL;
+	}
+	br = io_uring_setup_buf_ring(&ring, NR_BUFS, BGID,
+				     flags & F_INC ? IOU_PBUF_RING_INC : 0, &ret);
+	if (!br) {
+		if (ret == -EINVAL) {
+			io_uring_queue_exit(&ring);
+			close(fds[0]);
+			close(fds[1]);
+			return T_EXIT_SKIP;
+		}
+		fprintf(stderr, "buf ring setup: %d\n", ret);
+		return T_EXIT_FAIL;
+	}
+	for (i = 0; i < NR_BUFS; i++)
+		io_uring_buf_ring_add(br, bufs[i], BUF_SZ, i,
+				      io_uring_buf_ring_mask(NR_BUFS), i);
+	io_uring_buf_ring_advance(br, NR_BUFS);
+
+	memset(data, 0x5a, sizeof(data));
+	if (!(flags & F_LATE) && write(fds[1], data, sizeof(data)) != sizeof(data)) {
+		perror("write");
+		return T_EXIT_FAIL;
+	}
+
+	sqe = io_uring_get_sqe(&ring);
+	io_uring_prep_recv_multishot(sqe, fds[0], NULL, len, 0);
+	sqe->flags |= IOSQE_BUFFER_SELECT;
+	sqe->buf_group = BGID;
+	sqe->optlen = limit;
+	if (flags & F_BUNDLE)
+		sqe->ioprio |= IORING_RECVSEND_BUNDLE;
+	io_uring_submit(&ring);
+
+	if ((flags & F_LATE) && write(fds[1], data, sizeof(data)) != sizeof(data)) {
+		perror("write");
+		return T_EXIT_FAIL;
+	}
+
+	do {
+		ret = io_uring_wait_cqe_timeout(&ring, &cqe, &ts);
+		if (ret) {
+			fprintf(stderr, "limit %u len %u flags %x: no final CQE "
+				"after %u bytes\n", limit, len, flags, total);
+			return T_EXIT_FAIL;
+		}
+		if (cqe->res == -EINVAL && probe && !total) {
+			/* sqe->optlen was file_index before the limit existed */
+			io_uring_cqe_seen(&ring, cqe);
+			ret = T_EXIT_SKIP;
+			goto out;
+		}
+		if (cqe->res < 0) {
+			fprintf(stderr, "recv: %d\n", cqe->res);
+			return T_EXIT_FAIL;
+		}
+		total += cqe->res;
+		more = cqe->flags & IORING_CQE_F_MORE;
+		io_uring_cqe_seen(&ring, cqe);
+	} while (more);
+
+	ret = T_EXIT_PASS;
+	if (total != limit) {
+		fprintf(stderr, "limit %u len %u flags %x: got %u bytes\n",
+			limit, len, flags, total);
+		ret = T_EXIT_FAIL;
+	}
+out:
+	io_uring_free_buf_ring(&ring, br, NR_BUFS, BGID);
+	io_uring_queue_exit(&ring);
+	close(fds[0]);
+	close(fds[1]);
+	return ret;
+}
+
+int main(int argc, char *argv[])
+{
+	static const unsigned int limits[] = { 100, 1500, 6000 };
+	static const unsigned int lens[] = { 0, 1024 };
+	unsigned int l, n;
+	int flags, ret;
+
+	if (argc > 1)
+		return T_EXIT_SKIP;
+
+	for (flags = 0; flags < F_ALL; flags++) {
+		for (l = 0; l < ARRAY_SIZE(limits); l++) {
+			for (n = 0; n < ARRAY_SIZE(lens); n++) {
+				int probe = !flags && !l && !n;
+
+				ret = test(limits[l], lens[n], flags, probe);
+				if (ret == T_EXIT_SKIP) {
+					if (probe)
+						return T_EXIT_SKIP;
+					/* no incremental buffer rings */
+					if (flags & F_INC)
+						goto next;
+					ret = T_EXIT_FAIL;
+				}
+				if (ret)
+					return T_EXIT_FAIL;
+			}
+		}
+next:
+		;
+	}
+	return T_EXIT_PASS;
+}

base-commit: ed312b3c94f16aea679f689d4950284a954d3b5c
-- 
2.53.0

