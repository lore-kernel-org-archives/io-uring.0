Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549713;
	b=VYWOfralNOzVokwtKLDl9s+0NvTPi9n9mdPw5MXMKk6+0wPYjG5hycOLFaMZ0IVPL5bS
	 kvt0Tm1vc9Tp+ibbtU0fCy6/utMzAT2Pn66uQkS1Ng/OXl474Ua0wnpR0GmNz8CCoW8S9
	 PQ/I26X3a+xB56R3skS7h5DQnOAxsAU0XgZJM4rp0W16whjA9X3BNEsr4yZlODKSEvS6L
	 IRfQAFUPr4/3ge1yLjjyG/3Opt8akI4GTGVecIRgm4IDYQLAfTLtWlJxQgblA+3KF9/Fn
	 hrcsrh+1oK4d8rMCKvs5dNDnl6bBMJlHmw2nn382O9ktNE6OZK2yg24k8YS3fiuFc5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yI6o1op9QsmavJZsS4rTl1D6VB9qLl5Gk5JQm63st/M=;
	b=agGReZFfsWuGw8KCTZDmKRR8UuIxu+GEDiaSZsHJRrd3um/AL2GWLn/pa4E4eYX1n1Bl
	 BBE79MsdaHxSuru/Sa0QiOFZLcfN/bg503ncTyetRKDU0WsrD8a6dqfSwvsg0TG/+yT+M
	 ZEwg8y0lON2+uOZq61PxtV6NfiOhY7qMCovR7ZsIL6pDRDMeYAVkvBKqQe0rEKegjaLpP
	 Fp/zVSiqeypww1Bd1QqeRGoXfU/UQHV7zuWqPX+GVQFvQerJlKkb792SNWXjVUFJF1U2Y
	 YK+fLEN1QkbXdLYvMRARBeNhwxMoH7Q9iZQnsKrT+JmgNYLAMiQVu4L/W+v4UEn6WSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETglt7o1;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BBF606A33F
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 09:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38BBF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ETglt7o1
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so6034491c88.0
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 01:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549711; x=1797154511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yI6o1op9QsmavJZsS4rTl1D6VB9qLl5Gk5JQm63st/M=;
        b=ETglt7o1LENDkm8s6Zf23WYLqsVn9Y+iAUTw3uj8jkSxzqVGHbMalaYZySp8E+xlpc
         iFkIZ+/Z9EkWWUaqdJVlEjM9DT/xeAvH2L4SZeQ1Sx1DcFCgGWOG3tSbHnVMzTzJ00Qq
         4SqPS87sdE6MP4gGgNo0nrToob3ZtTP/4Yqz3W+OBPB8oY+bPxchmWjwZ6xWQkhWUO7o
         gSwSSKm1YVl/vyyLRnKsxXN843ZBUzupMaiJq0B74mdSAoVV+J5wyF3b/WLWI/57bkt9
         3IDpMkM6InkOGCN7hyRQBrP/evKNB0PkyaKpXoojZi5IHF3zqu41NnrIzluxIWivJllz
         wsSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549711; x=1797154511;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yI6o1op9QsmavJZsS4rTl1D6VB9qLl5Gk5JQm63st/M=;
        b=LBZ5WUUqInCKaUzjLgEhI/WpTPDunrnitgZYHwIXsBUCRaoH38ZoJhSyaQPfCpiEs1
         7cIF6rY2b4tYTOiOYVNkX+WG5wQDWwN/v54fWglq5xb58vXdqnSNdxMVYu274x16gCWg
         pk+p99IeNbwa3PMUjbj8ih+YNO7ykzvwzM+dGOaumexuybFZ/bg1Msm5FeXuNwNLow+1
         SBVuuhqNkbKnDZCfgJBJJWrblfjXv82We4ftU7qBkyouZJRbWeIAmxZBtwK1nb2johrQ
         cvYpos4EOdRRy+O9T3sBHFKwJ35AfNflrZtOMVxAApswDaFY0Q+fB7tuwBS9ut4zsXt+
         tTOQ==
X-Forwarded-Encrypted: i=1; AL+hErFEpy82SL1bBbXCJPguGIWCvlUrfRSy8Zc5LcNtJKw20+hhKf1KOvtbPPZ0hxD2fd0v5+kbKsyKnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbyHQyU6NRLiKwq5f7Fq3m6uIL8nY/U1+FARuVbi5HAJyx1hBB
	NCddCam5cqlkN9lVnQoJWElIHpeiJOcW8DtiZeve0Vh7r5tK3lSLmpRxmLBput8pBVbb9w==
X-Gm-Gg: AZFdTZf5bzriU6sjGio3qpg0ZtSG28MPAU3ui4b7t3jlZkJOTSpj6v7Wnr2ycnpW5zZ
	8cw9vpfuL8qIghFczi3yUF7Q0xC1LVvKtoVVCBVQCHsmS0CDibmmWNp0xpBeRUheo7StgCNjqWn
	hyqrHafAB8xMJIOXyIarBfQcmnvUU3pwxZW4KOsWD5cvZj2HDhYuQsG9+pzbEVogMo2IjvuWQ/w
	wqIVZ+axDnMJ6CiX6KmNGjmI3q0BHR3rUslPDjnNu7JVUEXhXU3xGfNzDhsLDZO1HaTGtmFHVYN
	lIXtcHyk5PDAVZO7AId3lbaP82aDEpzVgoC4VkuSsN/ho69DcvLVKtlcVm2nlU+Sp91N1QlLwk3
	Vxz5iPAbu8jPSvHml/9dPpKn8+bENonnImOuTPElh26/Aad2QO86JTfFEx6btQ2gf1p5yvmvM52
	QyXrFihciupMdCFHbqIhtBNjcy/ksWoYJv6AAST6cQNN9KmI3U1nZtabJjgAdtnrg7RLICgI99v
	sh3Yoqe8SI8XRoWDR6pdcRMAGfs4tenrZA5L58SEBrd1dPatNqc1g0mYY7U3FuYbLyaFDvNdUk+
	bYCL3UsVHBIJU1k3mZNdXgI2ar1Gtmx/tN+6+kXA1K2ivWBe+82NaPzA3T/zTM2qFg==
X-Received: by 2002:a05:693c:65ca:b0:36c:b138:651e with SMTP id 5a478bee46e88-3875212d2a9mr7112073eec.22.1796549711059;
        Sun, 06 Dec 2026 01:35:11 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm30206661eec.22.2026.12.06.01.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:35:10 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Andres Berbescu <aberbescu@gmail.com>,
	io-uring@vger.kernel.org
Subject: [PATCH liburing] test/buf-ring: test ring buffers of 2G or more
Date: Sun,  6 Dec 2026 09:35:07 +0000
Message-ID: <20261206093507.2059837-1-hang.zhengyang1010@gmail.com>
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

Put one buffer of 0x80000000 or 0xffffffff bytes in a ring and select it
twice with a length of 0: by reads of a regular file, without and with
IOSQE_ASYNC, and by recvs with IOSQE_ASYNC. These commit the buffer when
it is selected, so the second request must fail with -ENOBUFS.

From 6.12 on, without the kernel patch "io_uring/kbuf: keep ring buffer
selection length within MAX_RW_COUNT", the second request gets the same
buffer again and all six cases fail.

Written and tested by Claude Code, I handled the review process.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 test/buf-ring.c | 128 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 128 insertions(+)

diff --git a/test/buf-ring.c b/test/buf-ring.c
index 924b5df5..30e4c450 100644
--- a/test/buf-ring.c
+++ b/test/buf-ring.c
@@ -10,6 +10,7 @@
 #include <string.h>
 #include <fcntl.h>
 #include <sys/mman.h>
+#include <sys/socket.h>
 
 #include "liburing.h"
 #include "helpers.h"
@@ -401,9 +402,121 @@ static int test_running(int bgid, int entries, int loops, int use_mmap)
 	return T_EXIT_PASS;
 }
 
+/*
+ * A ring buffer of 2G or more, selected with a length of 0 and committed
+ * when it's selected (a regular file, or from io-wq), must still be
+ * consumed: the next selection must not hand out the same buffer again.
+ * Reads of a regular file, without and with IOSQE_ASYNC, and recvs with
+ * IOSQE_ASYNC, where the buffer is also committed at selection time.
+ */
+enum { LARGE_READ, LARGE_READ_ASYNC, LARGE_RECV_ASYNC, LARGE_NR };
+
+static int test_large_len(unsigned int len, int mode)
+{
+	struct io_uring_buf_ring *br = NULL;
+	struct io_uring ring;
+	char name[] = ".buf-ring-large.XXXXXX";
+	int ret, fd = -1, sv[2] = { -1, -1 }, i, res[2] = { };
+	void *mem;
+
+	/* only the pages that are written to get memory */
+	mem = mmap(NULL, len, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
+	if (mem == MAP_FAILED)
+		return T_EXIT_SKIP;
+
+	ret = t_create_ring(8, &ring, 0);
+	if (ret != T_SETUP_OK) {
+		munmap(mem, len);
+		return ret == T_SETUP_SKIP ? T_EXIT_SKIP : T_EXIT_FAIL;
+	}
+
+	ret = T_EXIT_FAIL;
+	if (mode == LARGE_RECV_ASYNC) {
+		if (socketpair(AF_UNIX, SOCK_STREAM, 0, sv) < 0) {
+			perror("socketpair");
+			goto out;
+		}
+		fd = sv[0];
+	} else {
+		fd = mkstemp(name);
+		if (fd < 0) {
+			perror("mkstemp");
+			goto out;
+		}
+		unlink(name);
+		if (write(fd, "0123456789", 10) != 10) {
+			perror("write");
+			goto out;
+		}
+	}
+
+	br = io_uring_setup_buf_ring(&ring, 1, 1, 0, &ret);
+	if (!br) {
+		fprintf(stderr, "buf ring setup failed: %d\n", ret);
+		ret = T_EXIT_FAIL;
+		goto out;
+	}
+	io_uring_buf_ring_add(br, mem, len, 1, io_uring_buf_ring_mask(1), 0);
+	io_uring_buf_ring_advance(br, 1);
+
+	ret = T_EXIT_FAIL;
+	for (i = 0; i < 2; i++) {
+		struct io_uring_sqe *sqe = io_uring_get_sqe(&ring);
+		struct io_uring_cqe *cqe;
+
+		if (mode == LARGE_RECV_ASYNC) {
+			if (write(sv[1], "0123456789", 10) != 10) {
+				perror("write");
+				goto out;
+			}
+			io_uring_prep_recv(sqe, fd, NULL, 0, 0);
+		} else {
+			io_uring_prep_read(sqe, fd, NULL, 0, 0);
+		}
+		sqe->flags |= IOSQE_BUFFER_SELECT;
+		if (mode != LARGE_READ)
+			sqe->flags |= IOSQE_ASYNC;
+		sqe->buf_group = 1;
+		io_uring_submit(&ring);
+		if (io_uring_wait_cqe(&ring, &cqe)) {
+			fprintf(stderr, "wait cqe failed\n");
+			goto out;
+		}
+		res[i] = cqe->res;
+		io_uring_cqe_seen(&ring, cqe);
+	}
+
+	if (res[0] != 10)
+		fprintf(stderr, "len %#x mode %d: first request %d\n", len, mode, res[0]);
+	else if (res[1] >= 0)
+		fprintf(stderr, "len %#x mode %d: buffer handed out twice, second request %d\n",
+			len, mode, res[1]);
+	else if (res[1] != -ENOBUFS)
+		fprintf(stderr, "len %#x mode %d: second request %d, want %d\n",
+			len, mode, res[1], -ENOBUFS);
+	else
+		ret = T_EXIT_PASS;
+out:
+	if (br)
+		io_uring_free_buf_ring(&ring, br, 1, 1);
+	io_uring_queue_exit(&ring);
+	if (mode == LARGE_RECV_ASYNC) {
+		if (sv[0] >= 0)
+			close(sv[0]);
+		if (sv[1] >= 0)
+			close(sv[1]);
+	} else if (fd >= 0) {
+		close(fd);
+	}
+	munmap(mem, len);
+	return ret;
+}
+
 int main(int argc, char *argv[])
 {
 	int bgids[] = { 1, 127, -1 };
+	int large_failed;
 	int entries[] = {1, 32768, 4096, -1 };
 	int ret, i;
 
@@ -470,6 +583,21 @@ int main(int argc, char *argv[])
 		}
 	}
 
+	/* run every case, so each one shows whether it catches the bug */
+	large_failed = 0;
+	for (i = 0; !no_buf_ring && i < 2 * LARGE_NR; i++) {
+		unsigned int len = (i & 1) ? 0xffffffffU : 0x80000000U;
+
+		ret = test_large_len(len, i >> 1);
+		if (ret == T_EXIT_SKIP)
+			fprintf(stderr, "len %#x mode %d skipped\n", len, i >> 1);
+		else if (ret != T_EXIT_PASS)
+			large_failed = 1;
+	}
+	if (large_failed) {
+		fprintf(stderr, "test_large_len failed\n");
+		return T_EXIT_FAIL;
+	}
 
 	return T_EXIT_PASS;
 }

base-commit: ed312b3c94f16aea679f689d4950284a954d3b5c
-- 
2.53.0

