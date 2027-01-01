Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836752;
	b=RnNqigD3VCAbdIFKYxllvpZ3kMPZXNPErSDyX/BEocQk/422xYOlABhjuAYhPyJ89gwB
	 C7eqabhsgAXwlJ1XA/TdDBslt4yRQHWtLuNc9Pucmd0qhCFDKQYQ0s01mAzdBbXDnmws0
	 1XpPAXxCunyariewbgD+0ex1O5eXNu3zM6yWMWDKUlgOkNM6JA8XK/8XOGjkcPg7Fqnb7
	 NhQ4ymAepxUe8+IhWro4x4N6cggISaTZniY+dYTfM6sMIGR/L4dQOzWS4Ndyz8pw1sq5w
	 n56CGA33EEQeHOZATiO8pVhynsuCeQDiLojtHtKz1Ql2QWKkFoEJ+LmejKSXM+nA03g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836752;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=16zUrrV+txCcppHMocl85xPA8b1OoFUTiwRh4p/b4lk=;
	b=YO4Ot/1U2LQkcoY3u3AaE1xHilOCN7G5l6sXSL8BW3b+lsyESRwOnvVdGVpUBUdxhuwt
	 eOydTUu7T6KEuNONFaaB2trIOyIn1ltGDqMThjfsLn6FouHrj3BySQbJPSry4so29trZI
	 mtUEFBowXTZR+cgYunKwvR8xFaFLwBu9Sks0RyFc4w5KshEAbtQtsbEJgdfgJKrJwWIV8
	 YwXVSItHffV1RjeZqMcYDFy73YrgSKoOVqIekJbPmaCnWnntO9bCp01PynOlzxbo0NHG4
	 DFDsgipz6iz+bS0EOm78Ni668ejqydRaSrcACVld8ELYJiQge2xBeItack12fXuhbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=dDQIJQRp;
	arc=none smtp.remote-ip=198.177.127.221
Received: from out-utut-a221.jellyfish.systems (out-utut-a221.jellyfish.systems [198.177.127.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5D6606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=dDQIJQRp
Received: from tychen.cc (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k1GG70tDFz8sWR;
	Fri, 01 Jan 2027 20:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798836737;
	bh=16zUrrV+txCcppHMocl85xPA8b1OoFUTiwRh4p/b4lk=;
	h=From:To:Cc:Subject:Date:From;
	b=dDQIJQRpjBirHaHOV96fySnQF24V1vdk3tfEy+90/WfahwuJMTe+uH34XIUoH5Rq2
	 HiX6QYYU27RmH82iAfMVGdSM5/08rKbtUwWehE6nDO53YkaAfD6eLhnvJgIOXAUn3Z
	 5KpNXyfDg82SqUWC1cHMDiSKCw4lPkYLifLffdl0NHnAd3pIKTITHn21tOTWlLdgbY
	 Ua3jQybWUOjEefDruBXpaTNy5MuyWbbf/f4JBlRHqsxErNZWRyhaEJf42E0/Tkti4Q
	 Z1/dR6WSDto+N14P76TkhN8ziCl9sR0Fj+10R6rJWt2jwUD36bT8KB1+AaqNk3g/Un
	 FyzVQt9vxeRbA==
From: Tianyi Chen <hi@tychen.cc>
To: io-uring@vger.kernel.org
Cc: Tianyi Chen <hi@tychen.cc>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH liburing] test: exercise CLOCK_BOOTTIME in timens-abs-timer
Date: Sat,  2 Jan 2027 05:51:49 +0900
Message-ID: <20270101205149.427683-1-hi@tychen.cc>
X-Mailer: git-send-email 2.98.0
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
X-Envelope-From: hi@tychen.cc

timens-abs-timer only tests CLOCK_MONOTONIC. wait-timeout registers
CLOCK_BOOTTIME but leaves both offsets at zero. Both tests pass even
if io_uring_enter() uses the monotonic offset for every absolute wait.

Move just the clock under test back two seconds in a fresh time
namespace. Using the other clock's offset then makes a deadline one
second ahead look expired.

Assisted-by: Codex
Signed-off-by: Tianyi Chen <hi@tychen.cc>
---
On Linux 4282ca8931bb both tests passed. Forcing the conversion to
CLOCK_MONOTONIC made the new BOOTTIME wait return in about 1 us.

With make runtests on liburing 0f85142c in KVM, read-mshot-fuse.t
failed on both trees and 13 of 276 tests skipped. I also saw iowait.t
and zcrx.t fail in the patched run and in an earlier unpatched run.
The guests lacked ip for NAPI and the builds lacked libbpf.

 test/timens-abs-timer.c | 120 ++++++++++++++++++----------------------
 1 file changed, 53 insertions(+), 67 deletions(-)

diff --git a/test/timens-abs-timer.c b/test/timens-abs-timer.c
index cd5471b..e573a2a 100644
--- a/test/timens-abs-timer.c
+++ b/test/timens-abs-timer.c
@@ -8,12 +8,9 @@
  * deadline submitted from inside a CLONE_NEWTIME namespace fires
  * immediately instead of after the requested interval.
  *
- * The test forks a child, enters a fresh user namespace plus
- * time namespace with a -10s monotonic offset, submits an
- * absolute deadline of now + 1s on each path, and asserts the
- * call returns after ~1s rather than after <100ms. The test is
- * skipped if the kernel lacks CLONE_NEWTIME support or the
- * caller cannot create a user namespace.
+ * For each clock, move only that clock back by 2s in a fresh time
+ * namespace. A deadline 1s ahead then looks expired if the kernel
+ * converts it using the other clock's offset.
  */
 #include <errno.h>
 #include <fcntl.h>
@@ -56,11 +53,11 @@ static int write_one(const char *path, const char *buf)
 	return 0;
 }
 
-static int enter_unpriv_userns_timens(void)
+static int enter_unpriv_userns(void)
 {
 	int ret;
 
-	ret = unshare(CLONE_NEWUSER | CLONE_NEWTIME);
+	ret = unshare(CLONE_NEWUSER);
 	if (ret < 0)
 		return -errno;
 
@@ -71,10 +68,6 @@ static int enter_unpriv_userns_timens(void)
 	if (write_one("/proc/self/gid_map", "0 0 1\n") < 0)
 		return -errno;
 
-	/* -10s monotonic offset: host_monotonic - 10s inside this ns. */
-	if (write_one("/proc/self/timens_offsets", "monotonic -10 0\n") < 0)
-		return -errno;
-
 	return 0;
 }
 
@@ -83,11 +76,11 @@ static unsigned long long ts_to_ns(const struct timespec *ts)
 	return ts->tv_sec * 1000000000ULL + ts->tv_nsec;
 }
 
-static long long elapsed_ns(const struct timespec *start)
+static long long elapsed_ns(clockid_t clk, const struct timespec *start)
 {
 	struct timespec now;
 
-	if (clock_gettime(CLOCK_MONOTONIC, &now) < 0)
+	if (clock_gettime(clk, &now) < 0)
 		return -errno;
 	return ts_to_ns(&now) - ts_to_ns(start);
 }
@@ -139,7 +132,7 @@ static int test_op_timeout_abs(void)
 	}
 	io_uring_cqe_seen(&ring, cqe);
 
-	elapsed = elapsed_ns(&start);
+	elapsed = elapsed_ns(CLOCK_MONOTONIC, &start);
 	io_uring_queue_exit(&ring);
 
 	if (elapsed < 0) {
@@ -165,7 +158,7 @@ static int test_op_timeout_abs(void)
  * Path 2: io_uring_enter with IORING_ENTER_ABS_TIMER, parsed
  * inline in io_uring/wait.c::io_cqring_wait().
  */
-static int test_enter_abs_timer(void)
+static int test_enter_abs_timer(clockid_t clk)
 {
 	struct io_uring_getevents_arg arg;
 	struct __kernel_timespec kts;
@@ -180,7 +173,20 @@ static int test_enter_abs_timer(void)
 		return T_EXIT_FAIL;
 	}
 
-	if (clock_gettime(CLOCK_MONOTONIC, &start) < 0) {
+	if (clk == CLOCK_BOOTTIME) {
+		struct io_uring_clock_register cr = { .clockid = clk };
+
+		ret = io_uring_register_clock(&ring, &cr);
+		if (ret) {
+			io_uring_queue_exit(&ring);
+			if (ret == -EINVAL)
+				return T_EXIT_SKIP;
+			fprintf(stderr, "register CLOCK_BOOTTIME: %d\n", ret);
+			return T_EXIT_FAIL;
+		}
+	}
+
+	if (clock_gettime(clk, &start) < 0) {
 		perror("clock_gettime");
 		io_uring_queue_exit(&ring);
 		return T_EXIT_FAIL;
@@ -203,72 +209,55 @@ static int test_enter_abs_timer(void)
 			"io_uring_enter2 returned %d, expected -ETIME (%d)\n",
 			ret, -ETIME);
 		io_uring_queue_exit(&ring);
-		if (ret == -EINVAL)
+		if (ret == -EINVAL && clk == CLOCK_MONOTONIC)
 			return T_EXIT_SKIP;
 		return T_EXIT_FAIL;
 	}
 
-	elapsed = elapsed_ns(&start);
+	elapsed = elapsed_ns(clk, &start);
 	io_uring_queue_exit(&ring);
 
 	if (elapsed < 0) {
 		fprintf(stderr, "elapsed_ns failed\n");
 		return T_EXIT_FAIL;
 	}
-	if ((unsigned long long) elapsed < BUG_OBSERVED_NS) {
-		fprintf(stderr,
-			"IORING_ENTER_ABS_TIMER fired after %lld ns, expected ~%llu ns. "
-			"Likely missing timens_ktime_to_host() on the ABS_TIMER branch.\n",
-			elapsed, EXPECTED_NS);
-		return T_EXIT_FAIL;
-	}
 	if ((unsigned long long) elapsed < MIN_OBSERVED_NS) {
-		fprintf(stderr,
-			"IORING_ENTER_ABS_TIMER fired early at %lld ns\n", elapsed);
+		fprintf(stderr, "IORING_ENTER_ABS_TIMER (%s) fired early at %lld ns\n",
+			clk == CLOCK_BOOTTIME ? "CLOCK_BOOTTIME" : "CLOCK_MONOTONIC",
+			elapsed);
 		return T_EXIT_FAIL;
 	}
 	return T_EXIT_PASS;
 }
 
-/*
- * Run the actual io_uring tests inside the new time namespace.
- * unshare(CLONE_NEWTIME) does not move the caller into the new
- * namespace, only its future children. So the caller sets up
- * userns and timens, writes the offset, then forks once more to
- * enter the new time namespace.
- */
-static int run_tests_in_timens_grandchild(void)
+static int test_in_timens(clockid_t clk)
 {
-	struct timespec probe;
 	int ret;
 
-	/*
-	 * Sanity check: clock_gettime should reflect the -10s offset.
-	 * If it does not, the offset was not applied and the test
-	 * would silently appear to pass on an unpatched kernel.
-	 */
-	if (clock_gettime(CLOCK_MONOTONIC, &probe) < 0) {
-		perror("clock_gettime");
-		return T_EXIT_FAIL;
-	}
+	if (clk == CLOCK_BOOTTIME)
+		return test_enter_abs_timer(clk);
 
 	ret = test_op_timeout_abs();
 	if (ret != T_EXIT_PASS)
 		return ret;
 
-	return test_enter_abs_timer();
+	return test_enter_abs_timer(clk);
 }
 
-static int run_in_timens(void)
+static int run_in_timens(clockid_t clk)
 {
+	const char *offsets = clk == CLOCK_MONOTONIC ?
+		"monotonic -2 0\nboottime 0 0\n" :
+		"monotonic 0 0\nboottime -2 0\n";
 	pid_t pid;
 	int status, ret;
 
-	ret = enter_unpriv_userns_timens();
-	if (ret == -EPERM || ret == -ENOSPC || ret == -EINVAL || ret == -ENOENT)
+	/* Only children enter the new time namespace. */
+	if (unshare(CLONE_NEWTIME) < 0)
 		return T_EXIT_SKIP;
+	ret = write_one("/proc/self/timens_offsets", offsets);
 	if (ret) {
-		fprintf(stderr, "userns/timens setup: %s\n", strerror(-ret));
+		fprintf(stderr, "timens_offsets: %s\n", strerror(-ret));
 		return T_EXIT_SKIP;
 	}
 
@@ -278,7 +267,7 @@ static int run_in_timens(void)
 		return T_EXIT_FAIL;
 	}
 	if (pid == 0)
-		_exit(run_tests_in_timens_grandchild());
+		_exit(test_in_timens(clk));
 
 	if (waitpid(pid, &status, 0) < 0) {
 		perror("waitpid (timens)");
@@ -291,25 +280,22 @@ static int run_in_timens(void)
 
 int main(int argc, char *argv[])
 {
-	pid_t pid;
-	int status;
+	int ret;
 
 	if (argc > 1)
 		return T_EXIT_SKIP;
 
-	pid = fork();
-	if (pid < 0) {
-		perror("fork");
-		return T_EXIT_FAIL;
-	}
-	if (pid == 0)
-		_exit(run_in_timens());
+	if (enter_unpriv_userns())
+		return T_EXIT_SKIP;
 
-	if (waitpid(pid, &status, 0) < 0) {
-		perror("waitpid");
-		return T_EXIT_FAIL;
+	ret = run_in_timens(CLOCK_MONOTONIC);
+	if (ret != T_EXIT_PASS)
+		return ret;
+
+	ret = run_in_timens(CLOCK_BOOTTIME);
+	if (ret == T_EXIT_SKIP) {
+		fprintf(stderr, "Skipping CLOCK_BOOTTIME\n");
+		return T_EXIT_PASS;
 	}
-	if (WIFEXITED(status))
-		return WEXITSTATUS(status);
-	return T_EXIT_FAIL;
+	return ret;
 }

base-commit: 0f85142c0dab860a1c7f19933fcf75233fa21790
-- 
2.98.0

