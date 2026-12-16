Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390333;
	b=pxhLAbtzs5majmByIQUHGkqV0ITMYRfBlx5t0PCvr3eIu4Zal1WX4lmLnLJwWEodkiDy
	 pUcFQfDjVSBuMTXqXMsgRN8GD9bu+epNnxGnV7jJQt9pxdIPkygO5x26mdnNuSwPxy3zD
	 vcl/slfveKnWAv9FWA5LluR2D5M67/jsfC4lARof2aZcf4G4gr+qjuUbGcu5EtYWItbSE
	 06EY4u3mjxw26wAx/PSUlsEgWO9l+l8S0lkcVSHmRbijJhnaXK+DZeHtQmDMNB534DJAr
	 SEv8gPSMhidVEhrYNMWYFxDOn/FBl/+V4gXoMHEb64DnMPP47Qx3NQ8yIWHjiZQbZGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ui2OaiGmV6pdgs0LFMhV+xFQoQ1oZFcXgR1WfoxZF0=;
	b=dVcnaauTni7xR35PM8JZDEJ8tHLu8QK2GtaiScFfqJZRHt1vCjkuF0CNDqMPNCObJwBs
	 SHb7LEuK+QOgsFVp09zpiXOE/QSxIg5YjphNRKDb+9CWWl08YaSa+GuMdLB9fobF00uHf
	 z36dBtQoQMI8kdeMiPsKRUCFanQyfK67f+978OnwGd5e4qH/WK1qqeHmayHf/wTrLabzB
	 NqW588OOCloTa/i850+mjeAInJF9hfZmqNAJamegdqSqQrhDcNFkS1iCsxdEXAWppi88d
	 S+DpsJCWeP4E/3QMwsARCJGIVyyyu6vnif2CU6V5KabTiN1q/5ClAR9Qx7Iy5KKFZ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFAa03uB;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D68A606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 03:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D68A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFAa03uB
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3450702eec.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 19:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390332; x=1797995132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ui2OaiGmV6pdgs0LFMhV+xFQoQ1oZFcXgR1WfoxZF0=;
        b=vFAa03uBQIlqwUEcFeTUrsQlLuN3l7AUj3PXXEAcoDI9Z9NHrjJ/DBF5MO+lvS+8t2
         LpitVjV7bqWT0oGstP6Wazx6Hp+7Auo5bfTqLstWQmRdo49eMtIsd9N3JCruIydDuoSN
         +L5Ots1aeWbAq6hhNuyk4mm8K1yInDroNrHiDT2yXEsxjMdva/t5FQwGBPdmpJ71NlBs
         FMmZmtuWlPPtF1uwXvbNC3pA3iqD7L+5hfwhCKyYd7WvUbM1cJ1LBZA2WoVzLCVMRJb+
         1oYC4uLmhrutLTSWC7B6FpHWoHlF9RY4beNEcFGpgsZ84FWArHKaDNYNrb0mlwyUBUUv
         gGBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390332; x=1797995132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ui2OaiGmV6pdgs0LFMhV+xFQoQ1oZFcXgR1WfoxZF0=;
        b=KXWzcmtIYZcILEyejHSHh/xaxcOE3aJmfQx8gwxu6zJLEHGfKWtcmAPf2SYRw+O/CC
         6xPxDMjxWuZ1MeVvAe9bKDtdFGdNhGxd3beYIL7UIAiS2J5Yl3SCsKXVUtvPhAX80API
         PFdZ1muEMdhYnBmI+CCI5/G3gxhTMhlLeUWMWRJN6xwL6UB38NncVj7GTDnT2DD4iXTS
         G8Faa2t7bIzwmOEjIhMGUe9j1Sfb9bb5ZOUaTdZAG4Om3IjsSU5Qzo/p50QFZZmxhvK6
         rfvdFq7CEvJsSJAClpDVNnVkOIaqd9jldPDAdh2ej3ZcqWaPWVrkl9MNOTO9Vii9fzo5
         PqHQ==
X-Gm-Message-State: AB4q+uHxSYup8r7NPAXn/Rq0W1EdG04qqnQb/eptnuqHUrhUKVnsiH+J
	OmB896W+zHdBFJ3TfgJubvxevXQ79tJXxYBbMm0PiO8JdS55IuBBn2rN
X-Gm-Gg: AZFdTZcLGDJHI6+9t8KEMWXnj1JFmhzK8UCJyFpZvm4InMJ/o8ad/K2hdoLQVcUaMlE
	Nsuue14JUJCo9ac3+02a5MXNTXIaMUr6xyTKnVCTumVxkMqVxQYLUoie8ifYC8X2x8aKh5HEnC9
	EDyw7Oar++17XItaMP5ZS6xLRYKHI0fw2ag1Z7GgDR1bL/ZCl7lqEV5ghnQEJZWA7BNWqgEii9O
	lpcKZnTusJT3MatmHCor8sEXAQkph1oO6U+j0lK9ckbkn44s1lNv8tv0Ijj4+qED74uIuRPrmsr
	lo8Pz1NP70N+LrNquoZgoczOyMQ9/dTuvmF+xzVQkp0BsuL9hbO28ezlHiKbnN6rsOED1Q0Rp+M
	CIII2BJo4/SoUCuWIqO8yj9pW8n89l110xwCBxvOLz4tIZRIgimImApkxsg58oPIfNjt0ueCiuM
	8q6dId3OlTSCOn8cFx4YLy9r+ZQSQJfCOlsxijIpZsevnZjcOVeMq50dateygVwSTPuHj80MJJq
	7h1cryg76BGiqlJmFj1/hqsqGkzTqDV5ZqOeGMLrbz32Ra//VnbBcH1sNyoaQsrPcHbqqz2jgEa
	/9N8dIhnimwdVVZ8uyjljD6Nj0uJdZmiH27NC2k38jwapfPdG3MeiLaYTmZJuMXzjSfYVuBaxqD
	RLiqvjoIbSA4HMDPm1TuozLBgS8PRkBfERIc1PXDKaWfVAOKu9+BnEIEymPzvH8gjbXaZLcB0tK
	PdNQQHu0hbUrzWfASmR+fyODUGzXDB4RcjTAqCrkU2wng33vojoHB8SqHN7LcSQwQ5HLs9qQAlT
	DsnzV/gUIwytdFmRpEIrxVpQ5kCgVr0PznqDUQbWkSVf2JQZFuwqtsVATwT/3HWKyzoMayvFwxt
	UixR7Z5GdJeCNM9mfqFY/zIgeTJNnKVRmsaNM8IAQnBx1GMgW6h155y3
X-Received: by 2002:a05:693c:3948:b0:387:4b50:f109 with SMTP id 5a478bee46e88-38a5769b12amr988878eec.18.1797390331962;
        Tue, 15 Dec 2026 19:05:31 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm1113634eec.18.2026.12.15.19.05.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 19:05:31 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org,
	asml.silence@gmail.com,
	Artem Andreenko <miolini@gmail.com>
Subject: [PATCH v2] test: add BPF event loop timeout test
Date: Tue, 15 Dec 2026 19:05:30 -0800
Message-ID: <20261216030530.4105-1-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <14bc39d0-c283-4170-9256-7c496af9c678@kernel.dk>
References: <14bc39d0-c283-4170-9256-7c496af9c678@kernel.dk>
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
v2:
- Compute absolute deadlines in the BPF program using bpf_ktime_get_ns()
  from a relative delta passed by userspace, fixing time-namespace
  offsets (folded in fixup from Jens Axboe).

 test/Makefile                     |   2 +-
 test/bpf-progs/loop_timeout.bpf.c |  88 ++++++++++++++++
 test/bpf_defs.h                   |   3 +
 test/bpf_loop_timeout.c           | 167 ++++++++++++++++++++++++++++++
 4 files changed, 259 insertions(+), 1 deletion(-)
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
index 0000000..0410cbd
--- /dev/null
+++ b/test/bpf-progs/loop_timeout.bpf.c
@@ -0,0 +1,88 @@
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
+/* relative to bpf_ktime_get_ns(), the ring's (host) CLOCK_MONOTONIC */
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
+			if (cfg_mode == TEST_ABS_PAST)
+				lp->timeout_ns = 1;
+			else
+				lp->timeout_ns = bpf_ktime_get_ns() + cfg_timeout_ns;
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
+			lp->timeout_ns = bpf_ktime_get_ns() + cfg_timeout_ns;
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
+			lp->timeout_ns = bpf_ktime_get_ns() + cfg_timeout_ns;
+			return IOU_LOOP_CONTINUE;
+		}
+		if (step == 1) {
+			out_wait_res_step1 = lp->wait_res;
+			lp->timeout_ns = bpf_ktime_get_ns() + 500000000ULL;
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
index 0000000..b63eba1
--- /dev/null
+++ b/test/bpf_loop_timeout.c
@@ -0,0 +1,167 @@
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
+	skel->bss->cfg_timeout_ns = 50000000ULL;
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
+	skel->bss->cfg_timeout_ns = 500000000ULL;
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
+	skel->bss->cfg_timeout_ns = 30000000ULL;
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

