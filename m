Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530872;
	b=TyYeaByjyFrxNlHIqJa2ELxIiXLuKhmJrByA8AQbVfr6sIHqHSXS/ncG8X9F4hXy/sZ4
	 GRT4ryRtZotf5qHCUSMXNQDOcUN0/h5FEcnS2t9kcWw1j8yn7ETKGJ+bRIIMooiIP+KsB
	 30SBWPtkAW/VD577+4h6vQh7noyYpmPwr1U+awfJdbxk+9P8qjjmrX7zkRaOIA8q2NYDM
	 qmJbXI1yQNgaE26WOCiYCoe04tHEH6vIMFb8yhVB0Ykw605yAonmYPeyHKCJRp4s4mXAp
	 chFpXOqmQ9+VRDhvl/xVJCryDpDO4LaRO+xZA1KFE3tK1vwum6kNrXYSckR4K4SnjEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xc2uqmPsDV90pSqSW/VTdyz0OrI/7h3w8NTj0NCMAzE=;
	b=3CQuRRZVPlHrp8uLmlgOcxm62b8VSqaCUwmOSeL4Ho34CWnol2oBtuJYZCGkZadOYdlG
	 2aSko8jCaBYYObk9uKfc/CnaY/8AyNmABxKQJIRmcCBYWEl17NtMPE25oKZtOfFWaErL4
	 pYGJToQG3wbJMU9/ySetuJQBuquG/LuWvzoLUDIcn/AIay5pLO9KMANQm5Rbli4eLKuow
	 ag2XtEDPIySjsaF9XLE80QSOSbezUGH3Dl0CR5RFIyRK+ZzTAjHIdleeYiqWePvvKsA3H
	 /2E5otZnDt1FpOUSurP4/ArHgvAQnc+sw1ICpJ0l+Z4xpd+6A0bAaOwDsLzp5LmKenw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwqTr8uz;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64254606A31F
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 04:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64254606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwqTr8uz
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so3671977eec.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 20:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530871; x=1797135671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xc2uqmPsDV90pSqSW/VTdyz0OrI/7h3w8NTj0NCMAzE=;
        b=vwqTr8uz8y/y2RBXdJstrhgWrr9uBNo3tVGzDyimpylTMeWWcB7ieP/PSX6SrND1+U
         4iJe+BrAaPovdMDgwm6/xHWYmKYjkoyXovg1CMrMBAMkAHdqqGZjNL6EgNs/ev4wbFa/
         8ygQbj+MQu+lU/CqNcA3UW1z3KzKnfqF5LPT900gmnhiLmROSHL6HDFtifpAeCfuHEAq
         ej/2mCAjlokPcLHEbfaY6+HFfh/siP5ff2BcubpGsFbeMgLgz66XlGok6xjsoyHxMHLp
         rT84nZXzFMBSs8Fj3lYZgw2cz8CFmh6+r/ZDrchcDTDqLykcqndGYwhtEEG9uNYo+yKP
         xxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530871; x=1797135671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xc2uqmPsDV90pSqSW/VTdyz0OrI/7h3w8NTj0NCMAzE=;
        b=tXkBtPLqNipmXJqS02z6VJD3iBWvy8j3wMbjNo0xTwuYQLnKU7X2fHKFdvVfvFLAhp
         jRsYdK5xO6I6elhPcUv9lv0vQ7OLVCMzWlbPNDWev6e8uMt6cXgJMBrQQ0L1Ye2BREVS
         ejKUi2h8fMkB9ZAucbwV4cXw55ZmKnHBGXivOnIPj+17hupOJ3X8jszgnOoYY7o6T1c0
         5YtgVMYJ8cwgKqBWwXLLjd9BNmBi0ypyo2V3pIzbugykjoN6jqGPovwr09seQPzjWMnZ
         pH6KOqixEM7YST3IjbpQAJFlzbxPEv+hWTfvBB3JAuZUPeXfZ37m40QnP6R3HBs2YPCb
         I5GA==
X-Forwarded-Encrypted: i=1; AL+hErFA23u40D17hnFQlbBpKyEqq5Cjpuvmsh2/iwA+LosLq1NiR7SbC23etCbulcp7+w1xm6RDuxRNVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPb5QZ2EZ8F5M8eXz3Nqq7YIb6JuBcya/0VIItDsUUWxWH07cS
	K5MwHOFaPNj54YohiAXDvnrI+AEd0CU6XI163VxVuNPbvFOxyUGyoKM4
X-Gm-Gg: AZFdTZcSYdobCEfR8QEDG2y8yAC9veugCF+fFXIbPBLLucOojcNY+ywNtpCujxUMTQO
	eXwTRM2aTd1k55djweYYZHhJ0hKdEjqdrk6HwY8LOjkC9hmdAtVequIxGXq3PU9yN9qV2WxLV1/
	VGkIBl6SVXZ2NY04jtXZwuR9SbpMcHIbijsqX9fI8J/ziD4vwiaKSqvXaVngOeEm0EJSC+YgHSg
	fi5eHM4pwhJSvtWgBtwwdu3ppCaWTXKiNbGU2FZ8dRijtFZSOxWuyMK8GKqTI5ENvoZE2RWXCiE
	r4Tp/xBDL2dksR82UTHuu66FJFKnf/463McZpJGpCJLsjTRWEpanZXeB+XG6grBRwpqMpMJwc/+
	hBQo+guHKrKbIa1X65WZX3b3GvE1kL3TwrIXKHsI54hW6oVqaRZJsFkU+2+v5AoLHxA9VTO/msD
	UV7w57jK7n2sfrplL1Ts5hhtAvFic1ckREOA86Kkpny7zi1uWjbiaL9HJHUsAhbABj1LBEKgyIi
	6b7F3L31IoH/El5ep+/Wp6hzQ2ZnmtvnonW58bfAGtycx8E84iEiovbOI65JwQiY7k45nz0dpwJ
	jguPsmmsnNV3N87b4lelEPPWeHL5/tzrUBd7X+l5ntsFmWUqzvZMW0dIEm2qYSU9kNc/s4oqn7B
	H8SjUTf1xYOnshg==
X-Received: by 2002:a05:7301:92d:b0:386:b827:de97 with SMTP id 5a478bee46e88-3875215c56cmr7322584eec.34.1796530871169;
        Sat, 05 Dec 2026 20:21:11 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm25186464eec.15.2026.12.05.20.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:21:10 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yang Xiuwei <yangxiuwei@kylinos.cn>,
	io-uring@vger.kernel.org
Subject: [PATCH liburing] test/futex: test a linked waitv that is cancelled and woken at once
Date: Sun,  6 Dec 2026 04:21:07 +0000
Message-ID: <20261206042107.2023028-1-hang.zhengyang1010@gmail.com>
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

Link a NOP to a FUTEX_WAITV, then cancel the wait and wake its futex in
the same submit. The wait and the NOP must agree: both succeed, or both
are cancelled. With IOSQE_CQE_SKIP_SUCCESS, a successful wait posts no
CQE, and a cancelled one posts its CQE but none for the NOP.

This fails on kernels that have neither "io_uring/futex: fail soft
links when cancelling a wait" nor "io_uring/futex: ensure partial wakes
are appropriately dequeued", where the cancelled wait doesn't cancel the
NOP, and on kernels that have both but not "io_uring/futex: don't fail
a cancelled futexv wait that got woken", where the woken wait still
cancels it.

Written and tested by Claude Code, I handled the review process.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 test/futex.c | 123 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 123 insertions(+)

diff --git a/test/futex.c b/test/futex.c
index 4dc5a305..356fde80 100644
--- a/test/futex.c
+++ b/test/futex.c
@@ -392,6 +392,117 @@ static int test_wake_zero(void)
 	return 0;
 }
 
+/*
+ * A FUTEX_WAITV linked to a NOP, then a cancel of the wait and a wake of
+ * its futex in the same submit. The cancel claims the wait first; on some
+ * kernels the wake still wakes the futex and the wait completes with its
+ * index, on others the wait stays cancelled. Either way, the wait and the
+ * linked NOP must agree: both succeed, or both are cancelled. With
+ * IOSQE_CQE_SKIP_SUCCESS, a successful wait posts no CQE, and a cancelled
+ * one posts its CQE but none for the NOP.
+ */
+static int test_cancel_wake_link(int skip)
+{
+	struct io_uring_sqe *sqe;
+	struct io_uring_cqe *cqe;
+	struct io_uring ring;
+	struct futex_waitv fw = { };
+	unsigned int *futex;
+	struct __kernel_timespec ts = { .tv_sec = 1, };
+	int ret, wait_res = 0, nop_res = 0, cancel_res = 0, wake_res = 0;
+	int wait_seen, nop_seen;
+	unsigned int seen = 0;
+
+	ret = io_uring_queue_init(8, &ring, 0);
+	if (ret)
+		return ret;
+
+	futex = malloc(sizeof(*futex));
+	*futex = 0;
+	fw.uaddr = (unsigned long) futex;
+	fw.flags = FUTEX2_SIZE_U32;
+
+	sqe = io_uring_get_sqe(&ring);
+	io_uring_prep_futex_waitv(sqe, &fw, 1, 0);
+	sqe->flags |= IOSQE_IO_LINK;
+	if (skip)
+		sqe->flags |= IOSQE_CQE_SKIP_SUCCESS;
+	sqe->user_data = 1;
+	sqe = io_uring_get_sqe(&ring);
+	io_uring_prep_nop(sqe);
+	sqe->user_data = 2;
+	io_uring_submit(&ring);
+
+	sqe = io_uring_get_sqe(&ring);
+	io_uring_prep_cancel64(sqe, 1, 0);
+	sqe->user_data = 3;
+	sqe = io_uring_get_sqe(&ring);
+	io_uring_prep_futex_wake(sqe, futex, 1, FUTEX_BITSET_MATCH_ANY,
+				 FUTEX2_SIZE_U32, 0);
+	sqe->user_data = 4;
+	io_uring_submit(&ring);
+
+	/*
+	 * The NOP completes last. If its link was cut under skip, it posts no
+	 * CQE at all, so don't wait for it forever.
+	 */
+	while ((seen & 0x1c) != 0x1c) {
+		ret = io_uring_wait_cqe_timeout(&ring, &cqe, &ts);
+		if (ret == -ETIME)
+			break;
+		if (ret) {
+			fprintf(stderr, "wait: %d\n", ret);
+			return 1;
+		}
+		if (cqe->user_data == 1)
+			wait_res = cqe->res;
+		else if (cqe->user_data == 2)
+			nop_res = cqe->res;
+		else if (cqe->user_data == 3)
+			cancel_res = cqe->res;
+		else if (cqe->user_data == 4)
+			wake_res = cqe->res;
+		seen |= 1U << cqe->user_data;
+		io_uring_cqe_seen(&ring, cqe);
+	}
+
+	/* make sure the cancel found the wait and the wake reached its futex */
+	if (cancel_res < 0 || wake_res != 1) {
+		fprintf(stderr, "cancel %d, wake %d\n", cancel_res, wake_res);
+		return 1;
+	}
+	wait_seen = seen & 0x2;
+	nop_seen = seen & 0x4;
+	if (skip && wait_seen && wait_res >= 0) {
+		fprintf(stderr, "skipped wait posted %d\n", wait_res);
+		return 1;
+	}
+	if (!skip && !wait_seen) {
+		fprintf(stderr, "no CQE for the wait\n");
+		return 1;
+	}
+	/* under skip, a wait without a CQE succeeded */
+	if (!wait_seen || wait_res >= 0) {
+		if (!nop_seen || nop_res) {
+			fprintf(stderr, "wait succeeded, but linked NOP %s %d\n",
+				nop_seen ? "posted" : "missing", nop_res);
+			return 1;
+		}
+	} else {
+		/* a failed link posts no CQEs under skip */
+		if (skip ? nop_seen : (!nop_seen || nop_res != -ECANCELED)) {
+			fprintf(stderr, "wait %d, but linked NOP %s %d\n",
+				wait_res, nop_seen ? "posted" : "missing",
+				nop_res);
+			return 1;
+		}
+	}
+
+	io_uring_queue_exit(&ring);
+	free(futex);
+	return 0;
+}
+
 /*
  * Test invalid wait/wake/waitv flags
  */
@@ -579,5 +690,17 @@ int main(int argc, char *argv[])
 		return T_EXIT_FAIL;
 	}
 
+	ret = test_cancel_wake_link(0);
+	if (ret) {
+		fprintf(stderr, "cancel_wake_link 0 failed\n");
+		return T_EXIT_FAIL;
+	}
+
+	ret = test_cancel_wake_link(1);
+	if (ret) {
+		fprintf(stderr, "cancel_wake_link 1 failed\n");
+		return T_EXIT_FAIL;
+	}
+
 	return T_EXIT_PASS;
 }

base-commit: ed312b3c94f16aea679f689d4950284a954d3b5c
-- 
2.53.0

