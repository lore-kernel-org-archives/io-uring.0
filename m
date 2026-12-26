Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290082;
	b=vWgbv2J8avKT+yjSQVl7dPRUBvrNhcnp0d1cPBXzT9YdDvK3OPj1SG8z+hhnsfr/A4ix
	 9zoxUagglwBvwmpax6zKB/D9eiiGkYMxfkooTwnehmMnbWwaI0VgSZKrFZTSZYAhm2QiT
	 RAeGgkLoJAK3MUxhlxzalazl74dvvfw4gsI//a6hxA+M1MF1MecDrWMS3opwGv0tSq2qC
	 2XOhYbP0VWUNntUHmfnoi7hFWHKCWeuBDJFwM0GAdJHgwr/9qjw8Cr4tXkZUWXSp8FmQ7
	 3uFAxoj/32Y2zs8qHcI8jei+04LVkLtLf7x9pWppE6zHBo1lxRSPJq2DXrUVi6V5Hjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290082;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HYvLwhuJKLoS1GWUJbOV+jDR4HkPqRJYnQL+ut9vSS0=;
	b=mTKscmnyTwYgU2dP8BBatwXvvlTWW37BY/qKDBFOuzliApp+zKQN9+nbHkhLvKmUbrnS
	 xHKntfPY/ztgASKH2CfAWd1GMCg4pPQCR4GRz1VeHmrCsNt1OQAyHpri4rN9b4coZytVM
	 Lg8F5hZTvOC9RlHqhmQqQhS0CulYRW/Zt5ZlmhMxtB7gZgbg8L0Vivj43qiGlGUjxxA1R
	 GYUxM/bY7nz+cF9ubDFJv3NDhpEx7eTAHBu5nQ2+arz/4NsKF5iv5STbx3Cnr2ym0JBR7
	 Rujcmq5YDyrLJBMqjD3BwCqAVIWXztsy+xcOI6UcF7YElHm+0IMIC22O2HUiIipcMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=GXNI9EMW;
	arc=none smtp.remote-ip=115.124.28.223
Received: from out28-223.mail.aliyun.com (out28-223.mail.aliyun.com [115.124.28.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CF3606A31F;
	Sat, 26 Dec 2026 13:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=GXNI9EMW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798290071; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HYvLwhuJKLoS1GWUJbOV+jDR4HkPqRJYnQL+ut9vSS0=;
	b=GXNI9EMW7JGo54+Q5uHLgQ9lx5zwYYtPHKMf/QRC3sw0vZFwvWIAsPd3o6iZutYTZl8SoD/fTqPLmkifR/+IqRuKmMxLyWgqOPgahb8ZVn8rgw8ghQgbAq1mUOnEyJ2AJIza/s5+XxGjLedhjlBmESZcJyWRYNLcd/tC1oRK3ohNBbhOve6eE0aH3BkPkXU/KpFMnXUAJyyjVaYQaH1e5xe+X6NQgWTKPT/7jLn6gzzrfxIXwOgvMhsJxcccjngcYtLJV0P2WdA+PrzQ5iYwV0oA0zx+yfkFNU3XpbJl/+LlkV+RTeLFNXVDyW43vSZbqYi2MbSK+uqaIEPFBp19Dg==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07984614|-1;BR=01201311R201S84rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00597169-0.00120808-0.99282;FP=13392951996188341237|1|1|1|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=ck@hitmux.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kWbegIH_1798290064;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kWbegIH_1798290064 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 26 Dec 2026 21:01:10 +0800
From: Cao Kai <ck@hitmux.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] io_uring/timeout: avoid redundant scans on timeout lists
Date: Sat, 26 Dec 2026 21:01:00 +0800
Message-ID: <20261226130103.486775-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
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

This two-patch series removes two unnecessary O(N) list traversals under
the IRQ-disabled ctx->timeout_lock in io_uring/timeout.c:

  1. io_timeout_update() currently locates the target request via
     io_timeout_find() and then calls io_timeout_extract(), which runs
     io_timeout_find() a second time while ctx->timeout_lock is held
     continuously. Cancel the hrtimer directly on the located request
     and reposition it with list_move_tail().

  2. Sequence timeouts and non-sequence/multishot timeouts currently
     share ctx->timeout_list, forcing sequence insertion in io_timeout()
     to walk backwards past all armed non-sequence entries. Split
     non-sequence and multishot timeouts into ctx->timeout_noseq_list
     while packing cq_last_tm_flush next to timeout_lock so the timeout
     block stays 56 bytes within a single 64-byte cacheline and
     sizeof(struct io_ring_ctx) remains unchanged at 1536 bytes.

Verified with custom timeout/update/multishot/exit tests, cross-CPU
-EALREADY race tests, liburing timeout regression tests, and pinned
KVM microbenchmarks showing ~44-50% latency reduction for patch 1 and
eliminating the O(N) scan over armed non-sequence/multishot timers
(~1.2-1.5 us flat up to N=4096) for patch 2.

Cao Kai (2):
  io_uring/timeout: avoid double list scan in io_timeout_update()
  io_uring/timeout: split non-sequence timeouts into separate list

 include/linux/io_uring_types.h |  5 ++-
 io_uring/io_uring.c            |  1 +
 io_uring/timeout.c             | 92 +++++++++++++++++++++++++++---------------
 3 files changed, 64 insertions(+), 34 deletions(-)

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.47.3
