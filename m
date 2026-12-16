Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386319;
	b=tkA8dZjPcLv1g0NhvxSHu2xdbc7mImahV/00S+sKpeuNLHizIySGcAQpqybI7IXl3ndW
	 hBHQXattlyr0blT/CceNeND2BKEneE2FN5bcbfkbnsUlExDWiIRiTlaWIYL8UBbxI5F8v
	 e0iKUzuD1if3YuvabBhtcbq5bxwRLPcK5Z+SkgyzrqeM3kHVkfQmltn9r3A4PL2KjQRAu
	 17BHpmhr00dBhxjp0ZaGYyTLVuGjDhBy1/wYVQ9zbs51YdnO+PeOLwjOyF7vl4iBKK1JH
	 q6ROEmaVHDLfQ/MX5I7iF52dx8XwfwhiLd4B9/OHiG6ezi+dRP58illoOyFkHuOqDpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nFEui9Xjd+DOty7cnZ1boDzipAQrCtXtuQX32lpGyIM=;
	b=ykMNxbGUU6hTYpUEC/y9avQjxvN7cW5vK8RemnrIfQmpvmWx9vrrEgw4TWAoQi1hn++0
	 4rcBFzo6Ax5uHtIJtr3v/uw0xYDg39xzIjQ2bQMEqv/wbh3AFyTykJcZqG1QrtV/bnr9y
	 jpYEiXVicTql673qDqnH7e/lQwV2sWaVCmhZx1KOwU06jpNrKSNXSPRm3KBgHfSdjfG6t
	 1D2tZOc0YQYKpeVtVX+Ko2hwe/uxDwKNwZ5KUwZ4wzsL1ovFKyyveopmr76gIg44uKtl4
	 5Wmp1RhUJ0JpWUSFzpUmxHo8rUINNA5QatQBVpZV8Vu3zWe8nscPsGiD4uqT6QgfGkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAp8MkFm;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EC0606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 01:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95EC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAp8MkFm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a456f1491so3698829eec.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 17:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386318; x=1797991118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nFEui9Xjd+DOty7cnZ1boDzipAQrCtXtuQX32lpGyIM=;
        b=uAp8MkFmN6dxcU9EZ8+IWejszdyE3Zm3vt9vGf/eJxHZER8YL+iVNj2sFhxhBJnYKO
         2BsBnkWAeRJgV9O4+MalfVd0IS+Ac2dwi92VT4lN6+YMv5KscBQdKENz0gO3dC0g5q70
         p+CAC9p3ByYzqWM+rQR2W8cllMNMCrQQy4a1XT7K09rn8fUsCLFUPOUyrWUHiadSgvgS
         N7q/xQXMy2sxx+2WgaF7BLAwGYI1s6Gy0/r2XpM2+wuOszhkjkOAhbLswP3Pjjjwgmrz
         3+I6fAcOBlRWvXAHT0eepvEcvmmpDtVURZ5FcjZvp8Mxs2M1ZJM/T/neGqQz439YXk02
         OLaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386318; x=1797991118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFEui9Xjd+DOty7cnZ1boDzipAQrCtXtuQX32lpGyIM=;
        b=nhXEEeAduLINPkHhmMmBRVgLcPX0u7AFBd77ww1YXAjmlsDsLcledE7pAdyHTLMEye
         rfGBwNQjlIj66D0SHNkAzvvJBLaIACwDdizZDj00tIRZiQjp8zX2U1Ltvw9saRp897Gm
         c6ufp1FGVqQ4y5S60WCRV7urXzCWVutQf8g3FY5TlWO8kQgikYz6jqQ1n9f8kdSJJFKc
         NwiYAu6ls45RVHIbgzDQ52O6Xgy0bnxXNcy1LK6uUti2DeL2G+UwG5/tOdQvFvg+HGgT
         cLyYGx8RI4Km23NqsyPR05dP7YgalC8ESVIxthTWBSbghPEyqZvMNShKjw1a3WOLthAl
         +npA==
X-Forwarded-Encrypted: i=1; AL+hErF95pdF3rWQmVANmL8dPn3neiitAr+rEDFXzQBZ+qovmPEkkw0kYbLoiBSU05dKFhXUxVvMjsKhNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+5FucJ1XnMBzVCtiqucBa76okuHwP+kTaDTwFzCpoxEYfEIoL
	8/WVOCxY07ad38TLV5hViqtJQrwZOPr5C0ZVwMrE1cHrHlkNxtYKIL8r
X-Gm-Gg: AZFdTZdZwKcHSayPMA3fTaLgRhXrYEwfniILK7vNSK5S+WSMp7SP/zm1peSVOXfnY2n
	lfftHTSs0FI5QYuJ9u27aLLx2pTx3HYWXzm3HQozSZP58R4maQJ53aVRQhgkDmwq1dimDbpaVkJ
	/OsT8ULhFbCH44CdUQ8NkYZ69hpi9d/gIpW1YNQPCnRV7j11kENN4Ou09LI0Jhj30N54PKM1K1/
	qnZRu6KS0vJ2Yp1C1UwDJkIlk2cbxxO3GG6Atlnpz2nDIoq2BOf/TwzniL1+DSHWfkvZGKvz58w
	c+EvHu9py2+99WlmjgMDJPLJAwyHAiZ/QnU0DLjRsoMXmIc7014gPh+Ps6JAFFR7qGJD2qru2Bt
	2QWm9LVQA5GKMinHjAllJE6uPDWnflNw6bnhFtyUfVwYU1wJhFFnVPnCJs81e5hfoCQJi0G305O
	PylWTkn9Ljnrzwso+5rHW0OLfaKT4nBapT+ci0Nl0s9rqRe/AVoFHTCLr/2h4Ry3BCl0PkJy484
	lXFHugPvaUtN/ztisUXYLIxXp9rfhZDw/qIJ8snGLP7sXZiOrRYSzqi//73MI1ekEvqtU4QnIDe
	9n+1Y2dA6rTG11fw197BGrkQP6M1jwQX6JyuQax599n+wGWmzSU1jIB7F3aBDWxnrcr3EU7PwwI
	Qq28cQEXOkzQvZlCxZ0cCPZvIYY4mAKToZ+ee4ScEX+F+sLgjPyrhsJonuYXQxWrzYsJCDY/vtF
	hBy0AYwMvYJgMbL6bHJaRGmhW2G2YbVjnalS4/NeEZteSb1KJ1x/gz4rVVOBRuBUBsr3UlSJd52
	CxUPLUwDWIZS/BW0i0ks+YXKv1ifK9brAMaGwWJFrv2pqPXyrtVKkeMfQBNywIKrQxj5NdnDMie
	c3O7sPfuAvNu5fJ+ZBdbmAhxtwnivD3gcHg1fQ4EY024s3+MRzJ+bLpm
X-Received: by 2002:a05:7300:4352:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38a546f0b49mr1634191eec.28.1797386317460;
        Tue, 15 Dec 2026 17:58:37 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm3409868eec.19.2026.12.15.17.58.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 17:58:36 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: [PATCH] test: add BPF event loop timeout test
Date: Tue, 15 Dec 2026 17:58:35 -0800
Message-ID: <20261216015835.77852-1-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Add test/bpf_loop_timeout.c and test/bpf-progs/loop_timeout.bpf.c
covering absolute host-time deadlines, already-expired deadlines,
early CQE wakeups, wait_res reset across iterations, and invalid flags
(-EINVAL) for io_uring_bpf_ops.

Signed-off-by: Artem Andreenko <miolini@gmail.com>
---
 test/Makefile                     |   2 +-
 test/bpf-progs/loop_timeout.bpf.c |  84 +++++++++++++++
 test/bpf_defs.h                   |   3 +
 test/bpf_loop_timeout.c           | 168 ++++++++++++++++++++++++++++++
 4 files changed, 256 insertions(+), 1 deletion(-)
 create mode 100644 test/bpf-progs/loop_timeout.bpf.c
 create mode 100644 test/bpf_loop_timeout.c

diff --git a/test/Makefile b/test/Makefile
index 8a9a055..51b807a 100644
--- a/test/Makefile
+++ b/test/Makefile
@@ -347,7 +347,7 @@ ifdef CONFIG_HAVE_CXX
 endif
 all_targets += sq-full-cpp.t
 
-bpf_test_srcs := bpf_nops.c bpf_cp.c
+bpf_test_srcs := bpf_nops.c bpf_cp.c bpf_loop_timeout.c
 bpf_progs := $(patsubst bpf_%.c, %.bpf.c, $(bpf_test_srcs))
 bpf_test_targets :=
 
diff --git a/test/bpf-progs/loop_timeout.bpf.c b/test/bpf-progs/loop_timeout.bpf.c
new file mode 100644
index 0000000..5ffadbd
--- /dev/null
+++ b/test/bpf-progs/loop_timeout.bpf.c
@@ -0,0 +1,84 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#include "../bpf_defs.h"
+
+enum {
+	TEST_ABS_FUTURE		= 1,
+	TEST_ABS_PAST		= 2,
+	TEST_EARLY_CQE		= 3,
+	TEST_RESET_WAIT_RES	= 4,
+	TEST_INVALID_FLAGS	= 5,
+};
+
+__u32 cfg_mode;
+__u32 cfg_cq_wait_idx;
+__u64 cfg_timeout_ns;
+
+__u32 out_steps;
+__s32 out_wait_res_step1;
+__s32 out_wait_res_step2;
+
+SEC("struct_ops.s/loop_timeout_step")
+int BPF_PROG(loop_timeout_step, struct io_ring_ctx *ring,
+	     struct iou_loop_params *lp)
+{
+	__u32 step = out_steps++;
+
+	switch (cfg_mode) {
+	case TEST_ABS_FUTURE:
+	case TEST_ABS_PAST:
+		if (step == 0) {
+			lp->cq_wait_idx = cfg_cq_wait_idx;
+			lp->flags = 0;
+			lp->timeout_ns = cfg_timeout_ns;
+			return IOU_LOOP_CONTINUE;
+		}
+		out_wait_res_step1 = lp->wait_res;
+		lp->timeout_ns = 0;
+		return IOU_LOOP_STOP;
+
+	case TEST_EARLY_CQE:
+		if (step == 0) {
+			lp->cq_wait_idx = cfg_cq_wait_idx;
+			lp->flags = 0;
+			lp->timeout_ns = cfg_timeout_ns;
+			bpf_io_uring_submit_sqes(ring, 1);
+			return IOU_LOOP_CONTINUE;
+		}
+		out_wait_res_step1 = lp->wait_res;
+		lp->timeout_ns = 0;
+		return IOU_LOOP_STOP;
+
+	case TEST_RESET_WAIT_RES:
+		if (step == 0) {
+			lp->cq_wait_idx = cfg_cq_wait_idx;
+			lp->flags = 0;
+			lp->timeout_ns = cfg_timeout_ns;
+			return IOU_LOOP_CONTINUE;
+		}
+		if (step == 1) {
+			out_wait_res_step1 = lp->wait_res;
+			lp->timeout_ns = cfg_timeout_ns + 500000000ULL;
+			bpf_io_uring_submit_sqes(ring, 1);
+			return IOU_LOOP_CONTINUE;
+		}
+		out_wait_res_step2 = lp->wait_res;
+		lp->timeout_ns = 0;
+		return IOU_LOOP_STOP;
+
+	case TEST_INVALID_FLAGS:
+		lp->cq_wait_idx = cfg_cq_wait_idx;
+		lp->flags = 1U;
+		lp->timeout_ns = 0;
+		return IOU_LOOP_CONTINUE;
+
+	default:
+		return IOU_LOOP_STOP;
+	}
+}
+
+SEC(".struct_ops.link")
+struct io_uring_bpf_ops loop_timeout_ops = {
+	.loop_step = (void *)loop_timeout_step,
+};
+
+char _license[] SEC("license") = "GPL";
diff --git a/test/bpf_defs.h b/test/bpf_defs.h
index df78bb0..066a8e1 100644
--- a/test/bpf_defs.h
+++ b/test/bpf_defs.h
@@ -12,6 +12,9 @@ struct io_ring_ctx {};
 
 struct iou_loop_params {
 	__u32 cq_wait_idx;
+	__u32 flags;
+	__u64 timeout_ns;
+	__s32 wait_res;
 };
 
 enum {
diff --git a/test/bpf_loop_timeout.c b/test/bpf_loop_timeout.c
new file mode 100644
index 0000000..6b8baa0
--- /dev/null
+++ b/test/bpf_loop_timeout.c
@@ -0,0 +1,168 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <time.h>
+#include <bpf/libbpf.h>
+
+#include "liburing.h"
+#include "loop_timeout.skel.h"
+#include "helpers.h"
+
+enum {
+	TEST_ABS_FUTURE		= 1,
+	TEST_ABS_PAST		= 2,
+	TEST_EARLY_CQE		= 3,
+	TEST_RESET_WAIT_RES	= 4,
+	TEST_INVALID_FLAGS	= 5,
+};
+
+static uint64_t mono_ns(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return (uint64_t)ts.tv_sec * 1000000000ULL + (uint64_t)ts.tv_nsec;
+}
+
+static void prep_timeout_sqe(struct io_uring *ring, struct __kernel_timespec *ts)
+{
+	struct io_uring_sqe *sqe = io_uring_get_sqe(ring);
+
+	io_uring_prep_timeout(sqe, ts, 0, 0);
+	io_uring_sq_ready(ring);
+	/* Advance SQ tail without submitting; loop_step submits it */
+	*ring->sq.ktail = ring->sq.sqe_tail;
+}
+
+int main(int argc, char *argv[])
+{
+	struct loop_timeout_bpf *skel;
+	struct bpf_link *link;
+	struct io_uring_params params = {};
+	struct io_uring ring;
+	struct __kernel_timespec ts20 = { .tv_sec = 0, .tv_nsec = 20000000 };
+	uint64_t t0, dt_ms;
+	int ret;
+
+	if (argc > 1)
+		return T_EXIT_SKIP;
+
+	params.cq_entries = 8;
+	params.flags = IORING_SETUP_SINGLE_ISSUER |
+		       IORING_SETUP_DEFER_TASKRUN |
+		       IORING_SETUP_CQSIZE;
+
+	ret = t_create_ring_params(8, &ring, &params);
+	if (ret == T_SETUP_SKIP)
+		return T_EXIT_SKIP;
+	if (ret != T_SETUP_OK)
+		return T_EXIT_FAIL;
+
+	skel = loop_timeout_bpf__open();
+	if (!skel) {
+		fprintf(stderr, "failed to open bpf skeleton\n");
+		return T_EXIT_FAIL;
+	}
+	skel->struct_ops.loop_timeout_ops->ring_fd = ring.ring_fd;
+
+	ret = loop_timeout_bpf__load(skel);
+	if (ret) {
+		if (ret == -ESRCH || ret == -EACCES) {
+			printf("io_uring BPF loop timeout not supported, skip\n");
+			return T_EXIT_SKIP;
+		}
+		fprintf(stderr, "failed to load bpf skeleton: %d\n", ret);
+		return T_EXIT_FAIL;
+	}
+
+	link = bpf_map__attach_struct_ops(skel->maps.loop_timeout_ops);
+	if (!link) {
+		fprintf(stderr, "failed to attach struct_ops\n");
+		return T_EXIT_FAIL;
+	}
+
+	/* 1. Absolute future deadline */
+	t0 = mono_ns();
+	skel->bss->cfg_mode = TEST_ABS_FUTURE;
+	skel->bss->cfg_cq_wait_idx = *ring.cq.ktail + 1;
+	skel->bss->cfg_timeout_ns = t0 + 50000000ULL;
+	skel->bss->out_steps = 0;
+	skel->bss->out_wait_res_step1 = 0;
+	ret = io_uring_enter(ring.ring_fd, 0, 0, IORING_ENTER_GETEVENTS, NULL);
+	dt_ms = (mono_ns() - t0) / 1000000ULL;
+	if (ret || skel->bss->out_wait_res_step1 != -ETIME || dt_ms < 40) {
+		fprintf(stderr, "abs future failed: ret=%d wait_res=%d dt=%llums\n",
+			ret, skel->bss->out_wait_res_step1,
+			(unsigned long long)dt_ms);
+		return T_EXIT_FAIL;
+	}
+
+	/* 2. Already-expired absolute deadline */
+	t0 = mono_ns();
+	skel->bss->cfg_mode = TEST_ABS_PAST;
+	skel->bss->cfg_cq_wait_idx = *ring.cq.ktail + 1;
+	skel->bss->cfg_timeout_ns = 1ULL;
+	skel->bss->out_steps = 0;
+	skel->bss->out_wait_res_step1 = 0;
+	ret = io_uring_enter(ring.ring_fd, 0, 0, IORING_ENTER_GETEVENTS, NULL);
+	dt_ms = (mono_ns() - t0) / 1000000ULL;
+	if (ret || skel->bss->out_wait_res_step1 != -ETIME || dt_ms >= 20) {
+		fprintf(stderr, "abs past failed: ret=%d wait_res=%d dt=%llums\n",
+			ret, skel->bss->out_wait_res_step1,
+			(unsigned long long)dt_ms);
+		return T_EXIT_FAIL;
+	}
+
+	/* 3. Early CQE wakeup clears wait_res */
+	prep_timeout_sqe(&ring, &ts20);
+	t0 = mono_ns();
+	skel->bss->cfg_mode = TEST_EARLY_CQE;
+	skel->bss->cfg_cq_wait_idx = *ring.cq.ktail + 1;
+	skel->bss->cfg_timeout_ns = t0 + 500000000ULL;
+	skel->bss->out_steps = 0;
+	skel->bss->out_wait_res_step1 = -1;
+	ret = io_uring_enter(ring.ring_fd, 0, 0, IORING_ENTER_GETEVENTS, NULL);
+	dt_ms = (mono_ns() - t0) / 1000000ULL;
+	io_uring_cq_advance(&ring, 1);
+	if (ret || skel->bss->out_wait_res_step1 != 0 || dt_ms >= 250) {
+		fprintf(stderr, "early cqe failed: ret=%d wait_res=%d dt=%llums\n",
+			ret, skel->bss->out_wait_res_step1,
+			(unsigned long long)dt_ms);
+		return T_EXIT_FAIL;
+	}
+
+	/* 4. wait_res resets across iterations */
+	prep_timeout_sqe(&ring, &ts20);
+	skel->bss->cfg_mode = TEST_RESET_WAIT_RES;
+	skel->bss->cfg_cq_wait_idx = *ring.cq.ktail + 1;
+	skel->bss->cfg_timeout_ns = mono_ns() + 30000000ULL;
+	skel->bss->out_steps = 0;
+	skel->bss->out_wait_res_step1 = 0;
+	skel->bss->out_wait_res_step2 = -1;
+	ret = io_uring_enter(ring.ring_fd, 0, 0, IORING_ENTER_GETEVENTS, NULL);
+	io_uring_cq_advance(&ring, 1);
+	if (ret || skel->bss->out_wait_res_step1 != -ETIME ||
+	    skel->bss->out_wait_res_step2 != 0) {
+		fprintf(stderr, "reset wait_res failed: ret=%d s1=%d s2=%d\n",
+			ret, skel->bss->out_wait_res_step1,
+			skel->bss->out_wait_res_step2);
+		return T_EXIT_FAIL;
+	}
+
+	/* 5. Invalid flags rejected with -EINVAL */
+	skel->bss->cfg_mode = TEST_INVALID_FLAGS;
+	skel->bss->cfg_cq_wait_idx = *ring.cq.ktail + 1;
+	skel->bss->out_steps = 0;
+	ret = io_uring_enter(ring.ring_fd, 0, 0, IORING_ENTER_GETEVENTS, NULL);
+	if (ret != -EINVAL) {
+		fprintf(stderr, "invalid flags failed: ret=%d\n", ret);
+		return T_EXIT_FAIL;
+	}
+
+	bpf_link__destroy(link);
+	loop_timeout_bpf__destroy(skel);
+	io_uring_queue_exit(&ring);
+	return T_EXIT_PASS;
+}
-- 
2.54.0 (Apple Git-157)

