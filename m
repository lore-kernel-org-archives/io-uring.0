Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625430;
	b=z4HSqS9lMEEtrAaSGBqwbPniTuXiQtC6FRtv+KSNaGcbJU6P4BF9k+B886B4LPfxpkwF
	 ffwYtKEYtAOUaO6IIMjv/F12BlOu51TygTIhr8rvBNyXXyZMWBBBL9JVo3GRlonNc+Kgm
	 wR/o7UvA/YRhzMFiVzrh94BDzRQlu2R2OmnX5hYXZL9s1G6WtpHI3Eutf+R7Gm5hEODui
	 WlFdbjuRR8fXd5ahzB9dDlwQNnOlU/lxj/3BxJkj+DvgK1cTY+smhfa6IjCgXFf0v6SxM
	 I7awfG6lauLJFLhfM1FtOXrcpA41eJSKUK8GArPLhH1kUTA9T8xnMc7Sreosy4o4OZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zUAL7Z1YkMSUAn7AUtWcR7NMSLXWxAupnw2v+3C7fOc=;
	b=QhS3kcIVxnVmnH5UBTa/tYjzbRsFWOhcWglSxOSn5rt2mFPK2R2mpfkPrGYYgIOOzu8L
	 bty0XbBojviVKyfbWLsSF5Yrt6CbCFmnrhI88YWLlAkgnGEwBIn7R8JOqiXmyPLflYlbE
	 DmK55HXQiBBR6pg528TlARWJlNG+nxUvUGZcX6Bwg2hfAGNAmrVVvnN/LFITIxs+N68Pt
	 0uoyQQw98iDRPKlaptV4YsX8qPrFBMJdJ6SMMr5scf6anJ7pEyaZL1IHVXNw/IRFYic3C
	 ZH0vtk7EWWNm5iqgQPPgI9MOqdWvesutkCPeOmSKQeUjSBpTk3iyYS4TE3xzeYNMcRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2LT69kn;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B1F606A31D
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 06:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2LT69kn
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso4558588eec.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 22:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625429; x=1797230229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUAL7Z1YkMSUAn7AUtWcR7NMSLXWxAupnw2v+3C7fOc=;
        b=r2LT69knuDi5zdYsNefjOhlsFONStHwKbnuW7mLMKm1l+QrQMgRJq+OpKQRRci/2UQ
         S8vXRnya7imO2j9zrZ+1hrk5SR4r+s8mNG0tjFkwrKPzDOA/BRgYAGwYT0NT95bP6mFL
         A+qMEPLCditcSjUTrO2qIVwT3icPqNjKANuSWpPjM/p8bwoMvkxaAh052GgD9RWym4lo
         ZFxFCcPFrdvfQIpPGDS8lAq6yMDTosU74ajr3oojCsOWelnhRBLiZ6l+I80oZuyEw4Nq
         Ny8fUUF86KmRG5D441XJM/UbLHnADbkDhTzmNGFjY57PjEeajk2aUC2Tw9xHfJuOe67M
         izNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625429; x=1797230229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zUAL7Z1YkMSUAn7AUtWcR7NMSLXWxAupnw2v+3C7fOc=;
        b=b/gfP0Ysp15/A2EIA8S3otrF7a1m1MT5Ft3xegdNZBPj7U1ZylEu2eMR+p791SPbiy
         oWSkKjIx/Q5qj7D0+7hn9nKDsrPiJn6XigZGsIRXsyf6PiwKOHqo2DIG4u/m7MdGN3r7
         uWxV+MW9hWSYPShfS/vjcFOofilGmo71Zedsmi6LyRDyFXr1ImdBYAAX/dcpoyiU+Hf9
         0P4cq3aqhxlcg0tPagw3BhRFMI7jN4GvRrYs4WwbLawXhZ3olRzdhn4epvvCPgFTjDVv
         px+PpTUNLYaLHpZdZyHL1ZgUzt5H693euyaVqCh/B7NMiN+26hY1OZL36lesWxaa87tV
         BqjA==
X-Gm-Message-State: AB4q+uF8YxqHaFdTVcFHKtZojdAx1wQaXNdO4DFQHsg9R5yp6S3uaN5W
	RFjEcmDwLAo3gKgfaFvC1uZRBri+9THXA5w1/SnQhmoNoMDhQSexGGNOa4juKvrt1zo=
X-Gm-Gg: AZFdTZcyfjQrVTZw7uZmA2FDWIfb3uIpHQz0502b2HDo35oreTUrlFaLfToQbPUBOBv
	hL/EUKCvv3H9uIjrrmdsKEd8IBbCPhv3bIIrxUFaZDjeg2VYh0169gtLWY0mhnMiWVlVuILxKXG
	Jca78u81obQKEW5Pzv3kF+7i/4p1Vgb/AZVG7/M9PRearfvo5sYVWH70qY746xt0w3J6SJjuIbQ
	dBMX5cj3ZN2WVy9P5YwW4BHt56JcKnAzmLncgEN0ZblmKOvUmzFRbIDgSYFL/TAG/G6m8S0iBXB
	unnv00O3zmKxXR/xYECylJ9n8gQ+mdtbbttTxJt3MkGEq8Hq7jSP2gJ5WRE+OqUieNvXQqZUQf6
	kHENe/k1ACF6u7yQdIbzV9zYPVQvoFViH+yUbMrOdq+EsuU2x7aA1c9vUf9KO36/ilvdmZ3SaHm
	gKnuOXGmNGGZJNnlYQpmfS6dNPWqovWz9IIIVIWuTNonu4rlRi1hHKumGSawktURzIqGuIdAXFw
	Eh7DiYnss0btsPpUtOrZcA0rWLadVmKMCknmxVXR11KqWd1NJ8+Bwnrw0COcCLMa4Nnv/IdAU+f
	Hi3dQiyR1TcAE40HeFW50U91iU8COKR/OIUE/alVh4UtVsr6OHOqEe5ATTOwyc88lQ==
X-Received: by 2002:a05:7300:2a93:b0:389:9662:df38 with SMTP id 5a478bee46e88-3899662dfd1mr3035060eec.5.1796625428621;
        Sun, 06 Dec 2026 22:37:08 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm40823890eec.28.2026.12.06.22.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:37:08 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org
Subject: [PATCH liburing] test/recv-mshot-fair: run with buffers smaller and larger than the cap
Date: Mon,  7 Dec 2026 06:37:05 +0000
Message-ID: <20261207063705.2460540-1-hang.zhengyang1010@gmail.com>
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

With 32-byte buffers, a non-bundle receive that ignores the 1024-byte
per-invocation cap gets 33 * 32 = 1056 bytes in a row, within the
test's one-buffer slack, so the test can't catch it. Also run with 512
and 4096 byte buffers, allow one receive of slack, and size the buffer
memory to match. Without "io_uring/net: cap a non-bundle multishot recv
per invocation", the 512 and 4096 byte runs fail.

Written and tested by Claude Code, I handled the review process.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 test/recv-mshot-fair.c | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/test/recv-mshot-fair.c b/test/recv-mshot-fair.c
index c032bb0e..352eb949 100644
--- a/test/recv-mshot-fair.c
+++ b/test/recv-mshot-fair.c
@@ -2,7 +2,8 @@
 /*
  * Test that fairness exists between multiple streams, and that setting
  * optlen is honored in terms of terminating a multishot request when
- * a certain byte limit is reached.
+ * a certain byte limit is reached. Run with buffers of a few sizes, smaller
+ * and larger than the per-invocation limit.
  */
 #include <errno.h>
 #include <stdio.h>
@@ -21,7 +22,6 @@
 #define RECV_BIDS	2048
 #define RECV_BID_MASK	(RECV_BIDS - 1)
 #define RECV_BGID	8
-#define RECV_BID_SZ	32
 
 #define PORT	10210
 #define HOST	"127.0.0.1"
@@ -32,6 +32,9 @@ static bool no_iter_support;
 static bool no_limit_support;
 
 static int use_port = PORT;
+static int buf_sz;
+/* how far a stream may go over PER_ITER_LIMIT: one non-bundle receive */
+static int slack;
 
 struct recv_data {
 	pthread_barrier_t connect;
@@ -164,7 +167,7 @@ static int recv_get_cqe(struct io_uring *ring,
 					int diff = bytes_since_last - PER_ITER_LIMIT;
 
 					if (bytes_since_last > PER_ITER_LIMIT &&
-					    diff > RECV_BID_SZ)
+					    diff > slack)
 						rd->unfair++;
 				}
 				last_rd = rd;
@@ -270,7 +273,7 @@ static void *recv_fn(void *data)
 	}
 
 	ring_setup = 1;
-	if (posix_memalign(&buf, 4096, NR_RDS * rds[0].max_sends * 4096))
+	if (posix_memalign(&buf, 4096, RECV_BIDS * buf_sz))
 		goto err;
 
 	brflags = 0;
@@ -285,7 +288,7 @@ static void *recv_fn(void *data)
 	}
 
 	ptr = buf;
-	buf_len = RECV_BID_SZ;
+	buf_len = buf_sz;
 	for (i = 0; i < RECV_BIDS; i++) {
 		io_uring_buf_ring_add(br, ptr, buf_len, i, RECV_BID_MASK, i);
 		ptr += buf_len;
@@ -547,14 +550,23 @@ static int run_tests(void)
 
 int main(int argc, char *argv[])
 {
-	int ret;
+	static const int buf_szs[] = { 32, 512, 4096 };
+	int ret, i;
 
 	if (argc > 1)
 		return T_EXIT_SKIP;
 
-	ret = run_tests();
-	if (ret != T_EXIT_PASS)
-		return ret;
+	for (i = 0; i < ARRAY_SIZE(buf_szs); i++) {
+		buf_sz = buf_szs[i];
+		slack = buf_sz < PER_ITER_LIMIT ? buf_sz : PER_ITER_LIMIT;
+		ret = run_tests();
+		if (ret == T_EXIT_SKIP)
+			return ret;
+		if (ret != T_EXIT_PASS) {
+			fprintf(stderr, "failed with %d byte buffers\n", buf_sz);
+			return ret;
+		}
+	}
 
 	return T_EXIT_PASS;
 }

base-commit: c090a84d3736aef05e1d55692c87a6f453fdea9a
-- 
2.53.0

