Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543898;
	b=fVRER/yztYMrWly3aK2pJmp2jetc5XzNEt+woINaCNlyJoqyeiqMYMbdcweCMv/8SG97
	 DnwxAVAKkPIFTYO0rTpIHnSL5+ltV6VY6BYGO4RzNpFyRZQ1TLVHFtg+pUV5v7qODJwuf
	 CEuPYPojMdj1zenJOVqzU+UMbJ9H+gFnJCyC818Wbkd4eV/iPk5TeEpahOFdWSONHrNP1
	 JafETI9BxNcaj69ED5EoUiqu20KOg+sldYqbsvpCTlYVkoGydDE6gxp/PhNs9z99hSAnQ
	 9BLmF8lu2swU8Jm8KvstJg3Vz9TYAOqouhBetwEYl7Udy64cUv5GYV0ZHK3bN7tC3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543898;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wMmOwoPpjOFWTqpusf8tG8HydZcC5mZxLfQkfcqrfVE=;
	b=rJ2H3yYzEGQmurddOhhs5GupjZXpOb6FXGrFKXMUsqukvsDe8bwMZaXTa5+DEF29rfUr
	 8eUzeLpM88IizhQpUQVM9WMOU556oYgo6FPeVr0Pdl7GuHEZe4hLtJY1Ba1qFLiQEOR9H
	 4b1mg9r8VKjjvWLgGjvGLSMf2lCfxPicR2IEX2T1cdUY6cCngul5dE4u2NaCl2hgozyzk
	 iaokOGtZq0iJ5BFCdV/JvweXTtL1mzB88RNlbi7SAbbO5y7GKqZd1Fe0NFYtduVYVnQSt
	 0bZfjcx+xwoRBjVwnez1UHkgmOLPalLME3iNyuHvUAqAo2X+kZ8fukFfwVGbh1RGznQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pEwHqBjj;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42DB606A684
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 11:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42DB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pEwHqBjj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=wM
	mOwoPpjOFWTqpusf8tG8HydZcC5mZxLfQkfcqrfVE=; b=pEwHqBjj5lPZpjBwy5
	dfTX01oEUOAyQnaf6F5eXaisS1/hbVCw9DRmhhgBRcVPxy1xpF4b0yOGLjOrDkYM
	f2X5D5P655FsTl3t5zqMT269oW11bp0ZZOg54vV+LYhVwKDWf4d1TzVvfBM/26pC
	6PcXxncLpgPQXISCDD5BFi72A=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXlh0LmjNrSgsdNw--.40747S3;
	Tue, 29 Dec 2026 19:31:25 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org
Subject: [PATCH] io_uring/waitid: account multishot growth allocations
Date: Tue, 29 Dec 2026 11:31:21 +0000
Message-Id: <20261229113122.3637381-2-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PSgvCgDXlh0LmjNrSgsdNw--.40747S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw4rAF1kZFyxtFW5GFW3ZFb_yoW8XFWUpr
	sxGF15ZFWYvr48GaykAw4fu348Awn5CFZxt3yFvas5tr13JFnFvrW8K34Uua92vF1rGrW5
	Xrs7twsxZa1jyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UXqXdUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Q1RX2szmg3VIAAA3I

The initial PID arrays for WAITID multishot requests are allocated with
GFP_KERNEL_ACCOUNT, but io_waitid_mshot_grow() uses GFP_KERNEL for the
replacement array.  A request that grows its wake list can therefore retain
memory that is not charged to the submitting task's memory cgroup.

Use GFP_KERNEL_ACCOUNT for the growth allocation as well.

Fixes: b07f7d8440c7 ("io_uring/waitid: add multishot support")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: full x86-64 bzImage builds; QEMU baseline and patched runs with 512
        children and 16 WAITID multishot requests; git apply --check;
        scripts/checkpatch.pl --no-tree --strict.
        The patched run charged 192,512 bytes to the cgroup kernel-memory
        counter over the measurement interval.
Reproducer and logs: https://gist.github.com/shaos26/804a38f8d3d2deb9e058729e99e36f68

 io_uring/waitid.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index d583acfb13350..6c442139fc27b 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -678,7 +678,7 @@ static void io_waitid_mshot_grow(struct io_kiocb *req, unsigned int dropped)
 	dropped = min(dropped, IO_WAITID_MAX_WOKEN - ms->max_woken);
 	max = 2 * roundup_pow_of_two(ms->max_woken + dropped);
 	max = min(max, IO_WAITID_MAX_WOKEN);
-	mem = kvmalloc_array(2 * max, sizeof(struct pid *), GFP_KERNEL);
+	mem = kvmalloc_array(2 * max, sizeof(struct pid *), GFP_KERNEL_ACCOUNT);
 	if (!mem)
 		return;
 

