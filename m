Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.70.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497398;
	b=tkZCTaffDKRpYIUZtYNYFDafpBImu9BabVFgHr4kIjT2084s1Wb2c+tamimNH4WgI6d0
	 Eijsp2uBQfpgjnW4Oh+6bNLJpPD2fm0O9XIy/lyqQI4ZRXUnSbHTvOaGjAAW/HK5WTzP9
	 qXTNc760CS1U+fKhgJIn2lJtUS1c9O9vcoGqmQ8Q0fuvodqMy7h6SqtbzKby2pfiolo7o
	 3z6704nCmmNUr3t6hJOOQZKZ5qSch+NeN7hRi4u0FgwIcN6qU6/E87zmOiXsPkJ64dde4
	 xTuSMJNn8gIkwCmuIM19IqIPIEzRit7oMa5SvgcDSvqVQjEvC3iuyVwAIfOmXgkDC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497398;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=OYPdZlMVysQpZQIgtudQ5VBze0MU5YIYQfAcWsW7sxs=;
	b=D1vLTtagyquZ6d7jHu53ANi57MaQtulKNGearmdL/+AD7PDHKs+HNs4NBBCo/fZUDZdg
	 Ni66hsfLWVBE9/i+a2+5OVOJxPgMj/ixFb8CBcT/6hhPj4A+3dX+vsZo+hkle8fUtOr36
	 H+WyRm9ReUR38CmdFthfRbuNozXK6qnkrexrvTkYvbX2XTApx2seZRxrhf6mZNcP2ggax
	 2mIbFo1t1FO7mbKOGjjajdplsYbplTPOpPt9khiKbc9jaEN9QROoSfEQ47QgvZQuyZkr3
	 g3Bjxw+ZHcwwcBZj0fvKAqMZ4e7M0QZYjyiqoUaLutYrJgsV9CuDqSwswHpGN0iQVSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=SKyOOiYN;
	arc=none smtp.remote-ip=57.103.70.83
Received: from outbound.mr.icloud.com (mr-2006b-snip4-11.eps.apple.com [57.103.70.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE26606A335
	for <io-uring@vger.kernel.org>; Mon, 28 Dec 2026 22:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE26606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=SKyOOiYN
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-20-percent-2 (Postfix) with ESMTPS id 247ED1800255;
	Mon, 28 Dec 2026 22:36:35 +0000 (UTC)
X-ICL-RepId: 01a2becc-653b-72ef-aa83-0ad75afa0a70
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798497397; x=1830033397; bh=OYPdZlMVysQpZQIgtudQ5VBze0MU5YIYQfAcWsW7sxs=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=SKyOOiYN9rFO7lkK1z0bAGtFhlK+kcrcmskQrVaH38p4UmrCVgrhPD6vZtLs2nOwQf/cMHC1ZSNluhzFCpBe3WlsYvgL5j+FSYijrj46kcscj9dnfMcTB8o6ofaAm+nXr/fUYbR3TafVXtsT2iG6+Xnz7KC5bImHzF9DdsfSlLTGsitG85NmHJ6csHdzDx3w1J97qAVMMa+5U267uI4WdLImwf3tqYwZRU7sZQK4WgQN5eFt92AtpFtqUPtV1q8H3zP1mFlIrUJivoKUfnccdhWEWDfJ+ZE4R6ZFeSFsmTMXSTK/GWMdagYLjfA5yFRQKFJEwitJlyHkYFfvLMZ3vw==
Received: from localhost.localdomain (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-20-percent-2 (Postfix) with ESMTPSA id 78B901800135;
	Mon, 28 Dec 2026 22:36:34 +0000 (UTC)
From: Dominik Frisch <dominik.a.frisch@icloud.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dominik Frisch <dominik.a.frisch@icloud.com>
Subject: [PATCH] io_uring/poll: don't reissue a request that is still queued
Date: Mon, 28 Dec 2026 23:34:57 +0100
Message-ID: <20261228223547.67226-1-dominik.a.frisch@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <2a513ec1-3130-4180-b39b-13451d327b1f@kernel.dk>
References: <2a513ec1-3130-4180-b39b-13451d327b1f@kernel.dk>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA4OSBTYWx0ZWRfX3aHzi4Sa5XFy
 3Chg58eKoafxIXBJwg5Z2ZH2L147j79gziC3eyRVgJa2PDvK1AkxMwM/h8u90JR93KuX+nMoDyH
 9t0uir+CRGfBIHe4cpiv+mho5ISx5A4=
X-Proofpoint-GUID: 2O_HYqQjvJhmZ8r1E9ZII-ZHyPSoYlHx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA4OSBTYWx0ZWRfXyIkwGTjBrsaL
 YK8opGySK/k6ZWYllfOiLosBR0ezX/nuh3ixP36AcDwWR2S0S7SvaebbEOHEE9RgmgEP6vu/Jz8
 dgWX3BRD5By/frc6NhBaxkustNH6tObClmhSeOM7ZVNUCjRNZiD8vrdcrQ6q1ExDgzywxfxSVPU
 pCWFX0mnjiZrCNjAoUR9Vx5UMP9BoXL7Fb+FldbiXnld58hdAQ3876Nsc8fMTSEqtHulx2YG6Gx
 boAHVVBQoTQNY4WFJHzpjpvx6dhP2di+GB/THXl9CaTnrq7CLw3njutSb7AxhAQ0lel5cXLPixf
 qcxq36hIwF13euDSU7FdYaBlAmKldauKLXqlhgwFQh/stFrjuPH0My75N4oO5w=
X-Proofpoint-ORIG-GUID: 2O_HYqQjvJhmZ8r1E9ZII-ZHyPSoYlHx
X-Authority-Info-Out: v=2.4 cv=BLsmP1QG c=1 sm=1 tr=0 ts=6b32e474
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0kMCx4jyGeMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=RwuFXZ2R_MmAvR3-S1nW:22 a=v3ZZPjhaAAAA:8 a=dG0V9GtIPE2g-LDQd-sA:9
X-JNJ: AAAAAAABZXzEQ6+DhW+fzMpZcNVYvaueW+h5vgwO+KDi4k9Hlk9RpzdH3nsytw34ejeIJS
 uekReYcEMDHzhWOdAb8DbCz2qhNCh5Lps6yx6vx8d48drSE3Uf8lquDMsg56FgxDwrnXMu
 YH1uHRosJvYD3gVE5NLvzAr2U+G6WWZ4FpmtN0O/x295zsg4LwwnhvCHTzisz6W4LfBpRQ
 /EtFcrFD+5fspW/636zllZzs9YMGDPMgW91TrCR/g25R01Wb9CA2RuAsDrmCsVAVSRtae6
 cEw5aFRxyuIII2DUqrpdnPNXWDXo1pGaw0f1+dYoJrTehiybE/K+mQm4NQ9E/APatFWGno
 wnKKPBYZO6MAlHuiOFDEx9WNrnaigb9djU+T2U4BeIH7h6q3ALIdT6/76E4Uaotw97imiD
 7ugEC5Jy2RQNOXwBVgJfRm44Kykc1Txh/lfpofDRxXvsBB80YMNYrqNHhmSSD3CDJ6WBT1
 GyPM0AVKccOkfTZpyc1Pw74THMI5tNBEC8YF2Xdxxs8BQZIo/lIHmdfQppPKqL8GBzzhBu
 s2gHfEjACFjUplFdWib07ZctMhWXFgEZwX/rzXKmJt6FO5oVkXiO9hs4OR/3DPaIc0dTrR
 L7GaFbHya9GEwynfyxoQtD5Y9yix2C1Ukf0DXfeXDtl0jKZvV02+bwF1PuT/cliK7BT0QO
 Qxo3ldyNV4qrGIUW5mgWLG4RVyYrF/NmmhCVT88AE24/c8Opufcnk5uIJ5x+09GPu8/jEU
 AZh73aeHFlCCMTFj+SxswzvqMcolS4d6iSLV8SX8tA3LiucPgHZjir5oq0ZMzISAnMhHXy
 NWgD3tfnFx7w9FJdQZaanEsKsGOcArH5G2ndXVgtGZkqyIXiuyx/5vkzsCoTF+fCHKC7Pj
 IJdV5T9ITM1kOvUhyyajCVtFqDw2zI4x/rt2jW3PN2A8Ggj1Qv+VzMXJwWGCHHw+51v1ue
 gls0YlLQF6m0oftac4OBIGkwYq8tsN4w9GGc9jU0e77UaCOyj6ShZD6NvtXxRHwYYnGx2h
 BnxMhMZ9n2FQY34ypKJRmjI/9wWyAbHVnUjD8Q2KeSThdXs0l/zwZOrkvQJE5lUAMv1JwU
 qcs0PmR71aseseKKtAFf2k4vLaVdwZOjpfzH8psw6MQhC+3g/LbAxG97/NvkgmFQt6oom9
 dF71Q8j6D/ED/b4RWxyVSaacsFkP2rgrsABwXWNdij2T0Co9v2cpAqappwHyzd6dbUBYuM
 5JZYPkTR6w==

A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
the signalfd does not want. signalfd_notify() wakes the waitqueue for every
signal and without a mask. io_poll_check_events() then finds no event and
reissues the request, and each round uses up one of the APOLL_MAX_RETRY
attempts.

The reissue is for a request that io_poll_wake() removed from the waitqueue
and that nothing would wake again. It only removes a one-shot entry if the
wakeup has a mask. After a wakeup without one, the request is still queued
and can go on waiting, as a multishot request does.

Only reissue if an entry of the request is gone. A wakeup with a mask whose
event someone else took is still reissued and counted, and so is a file
that reports an event but cannot make progress.

Fixes: 6e5aedb9324a ("io_uring/poll: attempt request issue after racy poll wakeup")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
---
Hi Jens,

Here is a patch, tested on a79543c10b20, x86-64, in a VM, with KASAN and
lockdep:

- The program from my first mail: the read ended with -EAGAIN after 127
  signals. With the patch it passes 1000 and then returns the wanted one.
- The liburing tests at 70289d9: 273 programs, no failure that the
  unpatched kernel does not have. accept-cancel-wake and zcrx fail on
  both, and sq-full-cpp did not start for lack of libstdc++.
- A stress test with default, DEFER_TASKRUN and COOP_TASKRUN rings: reads
  and polls of a signalfd racing with wanted and unwanted signals, cancels
  after such wakeups, and another reader that takes the data of a FIFO, on
  one and on two waitqueues. No lost wakeups, no reports in dmesg.

 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index ccea952e3..79dc5be9c 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -241,6 +241,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
 		__io_poll_execute(req, res, tw_flags);
 }
 
+/*
+ * io_poll_wake() removes the entry of a one-shot poll that it got a mask for,
+ * but not one that was woken without a mask. Must own the request.
+ */
+static bool io_poll_still_queued(struct io_kiocb *req)
+{
+	struct io_poll *poll = io_poll_get_double(req);
+
+	if (poll && !READ_ONCE(poll->head))
+		return false;
+	return READ_ONCE(io_poll_get_single(req)->head);
+}
+
 /*
  * All poll tw should go through this. Checks for poll events, manages
  * references, does rewait, etc.
@@ -303,8 +316,12 @@ static int io_poll_check_events(struct io_kiocb *req, io_tw_token_t tw)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
