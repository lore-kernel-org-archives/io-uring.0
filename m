Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797569550;
	b=cVscwozTXyIjXjvjQZLWs63MFPFnC8KC2VH+0FntOMdtnr0LxkY/uDxMWH3UBs8u998l
	 xdhYHK9gQimzzJ4Ax2KHvETCAfYGMCaFLDhW22YdMBCsDMCELDdNqCZiTtIEs1HZI+ZeU
	 mQ9uG6+WWaPwT2ncaD7MvEQWH/CrT/XR4ZcJ/LTrA4hgysIRE18PynluDBgfJj8WFGy5h
	 kx0oj7iiPD5tnNN4iDuH1i4tvy4Ccoi7D2XN4gZmOJ8J7bLapSU9Vitwv/+XtD9nHENez
	 SUSLlz24SLSrczOKFQKYBd1/rNHRC2g96UbmJOF2MR20VKfgdUprQmTe3OVXVHnZuzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569550;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IsiZR3Q94zpHieq5UGm6/LCjNBZ6QCBswSAaXJ8MYqY=;
	b=CTEIczW2T9UdIA5+JWmSca70jcqR+ITYjpGBnI4H2/AZrkjzqSD5762pYmpQrSA8CBNN
	 1bL/FlRSqpxSSlQS+07QKb4KAbTurgEUd9EiWF5LSKDNdNJxXDNBJG+bgEhr2S8av6469
	 ApkPlnKRjIy9+T4oLy6k+Z91I53pwtIkZZ3/TKJH9s9xqZnDTli8MrRdNJ6qEysD9PU3U
	 EfjsNf5wMQwnmOlTiCBG9SabkgB5tLzujyXMu7OoZ659aeIfnoBS//l4S974iWlyMaZXM
	 NOMjLy4klARABOtKwftD8ScLo3lNtKoFkIuG5O/yfZC2mFClJ51GpGzHgi3udTEyqXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dclNFQFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FE3606A31D
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 04:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dclNFQFI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797569550;
	b=lh7IRwKUdodjKKqHk5zoJLbcAJ2n2enwiTtsn9QT6U09+pLHH9gLFF40+Gblqxmgqjp4
	 K3uXydotgz5mQt93XLN5y8mWWVv0w9rbbUpQ+WVejfbdScQRBOAmcekQ/TPIlelKnVovs
	 deyf7+zEGr2RwUiAMyT7W4FKFvBF7/yoE6rEjN8tB/2AC9qVX/M8lMm0TSTdwU9VDKXSI
	 lw+uJWrVJs/l3BeeyM5XtkEosQGtPr1ZALKUgOS6xv4qV5EsURxVkio+p/zxaIKKycnnD
	 +O/D7TfH+VvgtUO9GLEDuXmq+AmI9pRyvUIg7PivOAJBKNo7X5q7//J4RCBHQ6hPbFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797569550;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IsiZR3Q94zpHieq5UGm6/LCjNBZ6QCBswSAaXJ8MYqY=;
	b=cEb2Uxb/1wR6IOoHbSafESJfhzcDGFCPMIDG9gi0ct0cmriJ33tKmHT6qZXquvoLv84h
	 NgaoyxM5lh0e8r30/TTp3YVUg+SJrc/CM/8aYF01Vsv7l2mMpOexuHSNpIfPfqz0B/s12
	 TE3xbGv2Xlrjzb6lPyJ+tbKBE8EzmN0D71fa0HvwmebqFPVNkXXhhQBs3Hvln9fxomuCG
	 vHotulcz/4giiuBgtobsoo87jfNYstVFJhIRPsgbUlSXoFsA2INkfnxsNU5M6ROBXgGtZ
	 nWwKPkMj/M6tpD818x0vpf/lk/KCab/bn+RSzv/nt0L3e3ch0AHLpRer6MT8mGqkZ3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F18B1F000D9;
	Fri, 18 Dec 2026 04:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797569550;
	bh=IsiZR3Q94zpHieq5UGm6/LCjNBZ6QCBswSAaXJ8MYqY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dclNFQFINo8c06GwVpFz3eQDRFn+e/Z4otn2yUwlyYVhVvgBvvZ37C7uUIO8Y3/q5
	 a0dPv319FoxHRXREZLC3luKLRDEJ78Dx8Dg63c26xrFGxeZuqr1ObJepHhClBp5oIP
	 bjKO2HldaRHfuBuutLwPh/jXKbwnR8RmzxftIEucrj+0ZFUFlTVyu13EITZizQEOPd
	 LmN0WdepHfbsfaqAa0VPWmchol8lonF+ZzB9If4Rj2BtX/SdxghNPKwHb1ePE3kk0W
	 Z9wkxGIBeR82icFxGnDchJFnpv92vQoL3jMBwHcE8bepPsKZmu9Fl1e4O1D8pV8ubx
	 YH/rWDw5XYuHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0110B47427;
	Fri, 18 Dec 2026 04:52:28 +0000 (UTC)
From: Samridh via B4 Relay <devnull+samridh.modal.com@kernel.org>
Date: Thu, 17 Dec 2026 23:52:26 -0500
Subject: [PATCH liburing] test: add recv-msgall-seqpacket test
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-test-seqpacket-waitall-v1-1-320500b7fc05@modal.com>
X-B4-Tracking: v=1; b=H4sIAAm8JGsC/yWMQQ6CMBQFr0L+2iZtI6Bexbgo5Ylfmwr9RUkId
 7fqcjKZWUmQGEKnaqWEFws/YwGzq8jfXByguC9MVtvGWNOqDMlKMI3OP5DV23F2IagGuj0cXQ2
 976nEY8KVl9/4TIG7OXEc6PI3Mnd3+Pz90rZ9AOt3VeuEAAAA
X-Change-ID: 20261217-test-seqpacket-waitall-6e0789a5e04d
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Samridh <samridh@modal.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797569548; l=6933;
 i=samridh@modal.com; s=20261208; h=from:subject:message-id;
 bh=oN1mrbuagwLSaI8uO80bLlSRW72nCSvAZYzOmLfkaYw=;
 b=aAPcga7GUZRyF/BWl+9VrG4wXJlwD0ndBDzF/JIBL7Bs9wDl7dLJtq8hdx/viz8+vW4vTXP2q
 ApY/xYne7IkCGA1hTL9LqO2c5DWLHFvUlPtR20ul7CMkumNbe6lLSWI
X-Developer-Key: i=samridh@modal.com; a=ed25519;
 pk=I3ItLRmIPxYynrapgTe5NRG+jJC28D50c6S+4At2r4I=
X-Endpoint-Received: by B4 Relay for samridh@modal.com/20261208 with
 auth_id=1789
X-Original-From: Samridh <samridh@modal.com>
Reply-To: samridh@modal.com
Content-Transfer-Encoding: 7bit

From: Samridh <samridh@modal.com>

Test that a MSG_WAITALL recv or recvmsg on a SOCK_SEQPACKET socket
returns one record and that a short record fails a linked request. Also
test that an AF_ALG receive still waits for the rest of the data, since
AF_ALG sockets are SOCK_SEQPACKET without records.

The test fails on kernels without "io_uring/net: don't retry MSG_WAITALL
receives on SOCK_SEQPACKET".

I wrote this test with help from an AI coding assistant (Claude Code),
then reviewed and tested it.

Link: https://lore.kernel.org/io-uring/20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com/
Signed-off-by: Samridh <samridh@modal.com>
---
 test/Makefile                |   1 +
 test/recv-msgall-seqpacket.c | 198 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 199 insertions(+)

diff --git a/test/Makefile b/test/Makefile
index 86a04c6e..43312475 100644
--- a/test/Makefile
+++ b/test/Makefile
@@ -226,6 +226,7 @@ test_srcs := \
 	recv-bundle-short-ooo.c \
 	recv-inc-ooo.c \
 	recv-msgall.c \
+	recv-msgall-seqpacket.c \
 	recv-msgall-stream.c \
 	recv-mshot-drain.c \
 	recv-mshot-fair.c \
diff --git a/test/recv-msgall-seqpacket.c b/test/recv-msgall-seqpacket.c
new file mode 100644
index 00000000..ca80bb6e
--- /dev/null
+++ b/test/recv-msgall-seqpacket.c
@@ -0,0 +1,198 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Test MSG_WAITALL recv/recvmsg on SOCK_SEQPACKET. It must return one
+ * record, but AF_ALG has no records and must still wait for all the data.
+ */
+#include <errno.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/socket.h>
+#include <linux/if_alg.h>
+
+#include "liburing.h"
+#include "helpers.h"
+
+static void submit_recv(struct io_uring *ring, int fd, struct msghdr *msg,
+			int use_recvmsg)
+{
+	struct io_uring_sqe *sqe;
+
+	sqe = io_uring_get_sqe(ring);
+	if (use_recvmsg)
+		io_uring_prep_recvmsg(sqe, fd, msg, MSG_WAITALL);
+	else
+		io_uring_prep_recv(sqe, fd, msg->msg_iov->iov_base,
+				   msg->msg_iov->iov_len, MSG_WAITALL);
+	sqe->flags |= IOSQE_IO_LINK;
+	sqe->user_data = 1;
+	sqe = io_uring_get_sqe(ring);
+	io_uring_prep_nop(sqe);
+	sqe->user_data = 2;
+	io_uring_submit(ring);
+}
+
+/* returns the recv result and stores the nop result in *link_res */
+static int reap(struct io_uring *ring, int *link_res)
+{
+	struct __kernel_timespec ts = { .tv_sec = 1 };
+	struct io_uring_cqe *cqe;
+	int i, res = -1;
+
+	for (i = 0; i < 2; i++) {
+		if (io_uring_wait_cqe_timeout(ring, &cqe, &ts)) {
+			fprintf(stderr, "timed out, recv %d\n", res);
+			return -ETIME;
+		}
+		if (cqe->user_data == 1)
+			res = cqe->res;
+		else
+			*link_res = cqe->res;
+		io_uring_cqe_seen(ring, cqe);
+	}
+	return res;
+}
+
+static int test(struct io_uring *ring, int use_recvmsg)
+{
+	char rec1[50], rec2[70], buf[120];
+	struct iovec iov = { buf, sizeof(buf) };
+	struct msghdr msg = { .msg_iov = &iov, .msg_iovlen = 1 };
+	int fds[2], ret, res, link_res = -1;
+
+	if (socketpair(AF_UNIX, SOCK_SEQPACKET, 0, fds) < 0) {
+		perror("socketpair");
+		return T_EXIT_FAIL;
+	}
+	memset(buf, 0, sizeof(buf));
+	memset(rec1, 'A', sizeof(rec1));
+	memset(rec2, 'B', sizeof(rec2));
+	if (send(fds[1], rec1, sizeof(rec1), 0) != sizeof(rec1) ||
+	    send(fds[1], rec2, sizeof(rec2), 0) != sizeof(rec2)) {
+		perror("send");
+		return T_EXIT_FAIL;
+	}
+
+	submit_recv(ring, fds[0], &msg, use_recvmsg);
+	res = reap(ring, &link_res);
+	if (res != sizeof(rec1) || memchr(buf, 'B', sizeof(buf))) {
+		fprintf(stderr, "recvmsg=%d: got %d, want one record of %zu\n",
+			use_recvmsg, res, sizeof(rec1));
+		return T_EXIT_FAIL;
+	}
+	if (link_res != -ECANCELED) {
+		fprintf(stderr, "recvmsg=%d: linked nop %d, want %d\n",
+			use_recvmsg, link_res, -ECANCELED);
+		return T_EXIT_FAIL;
+	}
+	/* the second record must still be queued */
+	ret = recv(fds[0], buf, sizeof(buf), MSG_DONTWAIT);
+	if (ret != sizeof(rec2)) {
+		fprintf(stderr, "recvmsg=%d: next record %d, want %zu\n",
+			use_recvmsg, ret, sizeof(rec2));
+		return T_EXIT_FAIL;
+	}
+	close(fds[0]);
+	close(fds[1]);
+	return T_EXIT_PASS;
+}
+
+static int alg_op_socket(void)
+{
+	struct sockaddr_alg sa = {
+		.salg_family = AF_ALG,
+		.salg_type = "skcipher",
+		.salg_name = "ecb(aes)",
+	};
+	char key[16] = { 0 };
+	int tfm, op;
+
+	tfm = socket(AF_ALG, SOCK_SEQPACKET, 0);
+	if (tfm < 0)
+		return -1;
+	if (bind(tfm, (struct sockaddr *) &sa, sizeof(sa)) < 0 ||
+	    setsockopt(tfm, SOL_ALG, ALG_SET_KEY, key, sizeof(key)) < 0) {
+		close(tfm);
+		return -1;
+	}
+	op = accept(tfm, NULL, 0);
+	close(tfm);
+	return op;
+}
+
+static int send_alg(int fd, char *data, size_t len, int flags)
+{
+	char cbuf[CMSG_SPACE(sizeof(__u32))] = { 0 };
+	struct iovec iov = { data, len };
+	struct msghdr msg = { .msg_iov = &iov, .msg_iovlen = 1 };
+	struct cmsghdr *cmsg;
+
+	if (flags & MSG_MORE) {
+		msg.msg_control = cbuf;
+		msg.msg_controllen = sizeof(cbuf);
+		cmsg = CMSG_FIRSTHDR(&msg);
+		cmsg->cmsg_level = SOL_ALG;
+		cmsg->cmsg_type = ALG_SET_OP;
+		cmsg->cmsg_len = CMSG_LEN(sizeof(__u32));
+		*(__u32 *) CMSG_DATA(cmsg) = ALG_OP_ENCRYPT;
+	}
+	return sendmsg(fd, &msg, flags);
+}
+
+/* send half the data before the recv is issued and half after */
+static int test_alg(struct io_uring *ring, int use_recvmsg)
+{
+	static char in[8192], buf[8192];
+	struct iovec iov = { buf, sizeof(buf) };
+	struct msghdr msg = { .msg_iov = &iov, .msg_iovlen = 1 };
+	int fd, res, link_res = -1;
+
+	fd = alg_op_socket();
+	if (fd < 0) {
+		fprintf(stderr, "AF_ALG ecb(aes) not available, skipping\n");
+		return T_EXIT_SKIP;
+	}
+	if (send_alg(fd, in, 4096, MSG_MORE) != 4096) {
+		perror("send");
+		return T_EXIT_FAIL;
+	}
+	submit_recv(ring, fd, &msg, use_recvmsg);
+	if (send_alg(fd, in + 4096, 4096, 0) != 4096) {
+		perror("send");
+		return T_EXIT_FAIL;
+	}
+	res = reap(ring, &link_res);
+	if (res != sizeof(buf) || link_res) {
+		fprintf(stderr, "alg recvmsg=%d: got %d, link %d, want %zu, 0\n",
+			use_recvmsg, res, link_res, sizeof(buf));
+		return T_EXIT_FAIL;
+	}
+	close(fd);
+	return T_EXIT_PASS;
+}
+
+int main(int argc, char *argv[])
+{
+	struct io_uring ring;
+	int ret;
+
+	if (argc > 1)
+		return T_EXIT_SKIP;
+
+	ret = io_uring_queue_init(8, &ring, 0);
+	if (ret) {
+		fprintf(stderr, "queue init: %d\n", ret);
+		return T_EXIT_FAIL;
+	}
+	ret = test(&ring, 0);
+	if (ret == T_EXIT_PASS)
+		ret = test(&ring, 1);
+	if (ret == T_EXIT_PASS)
+		ret = test_alg(&ring, 0);
+	if (ret == T_EXIT_PASS)
+		ret = test_alg(&ring, 1);
+	if (ret == T_EXIT_SKIP)
+		ret = T_EXIT_PASS;
+	io_uring_queue_exit(&ring);
+	return ret;
+}

---
base-commit: 2286456f56a9b9b05da77aa965cd7ed08de35a54
change-id: 20261217-test-seqpacket-waitall-6e0789a5e04d

Best regards,
--  
Samridh <samridh@modal.com>


