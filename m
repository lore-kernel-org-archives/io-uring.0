Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632277;
	b=f+ZUZmB8++/8dVSspmX2qAu8C1K1QW3yOLomsYBij+OwSGFRT44slXNHcOhwaN4+3dpv
	 BNdDcGHpJ3S6izFBvsGMqttu8sMxidRQIKkZJNnfyRH5GWifvcFNZlzpV/fqlpOT03U84
	 rEG/EChHEec4aocWk36wORHRTd/RXHFkJyyo1qlj+8z4L0CmH+66VKrwsUJ1698/YRjel
	 rIoqVakM1mzzupT+Mb6kV1SJfIHSCB37fsoBYcRQzM71nFJKcWHU/mXt2wKRQEoTQ5xH8
	 b8EstT0bQHL1KR4hD+1fFaKJ7VW/aV2MCPaCKhgjhpsB5CsXSoRhTmMmS8uDR1NjRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632277;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=42SZ6zBENmQ/UseTPuelP1b9sQtxPYDOODfjOx5h2No=;
	b=IjXVvAB5pL66eFVjBPUdcMgO1yJLY45jyXmEeHWptL3Z83gwKT52KQ4cauqM2UdQZKkU
	 xrzfvqaxYkGX0MJg2fH5Ojuv5w8CxSvuAEUDaRhbU5r7U7lC19T6bCCM3/Iaiu4Gp7GV5
	 JeUtW+Ys+MnnvC3kBgqoeVo4oF5zyLITazPSkRgvnw+wUZOWrKv3tmvTCMg68jbHobuAj
	 zDyGenEMUDAQ1oCW78rCxqw43SaumDyCf33zB7YMuWFDJUVfB5xzF+AGnVvE3Y8ExQ/Ly
	 QY2PUjVFJhjZ2OSseNDDI+zJZFA1+vKkmP5rqxog+8nLXJOlKk+U/g2XlpIDZO2Dgbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wLbtjicY;
	arc=none smtp.remote-ip=95.215.58.244
Received: from mta1.migadu.com (out-244.mta1.migadu.com [95.215.58.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6566606A330
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 08:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6566606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wLbtjicY
X-Envelope-To: io-uring@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eCrc8XcEg9VOmtef7cOSpdhA5RcFNIwg/YVZ/lzzROc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632274; v=1; x=1797237074;
 b=wLbtjicYJgVLePHMJwbetEV5lG+6l8UnaXfWq14xQicA0loSTp/42E9kXJloFzI0urB1NiZ+
 ZnD+J/VWt2taHSk8qPS7Qu2hXkNEJENS5iM5HNkQXaWEUhcbYcYBQ9aDYMZymmy8k9cdn9NT74j
 SX5mwUW0dyUs6fNdZa8Y4yWk=
X-Envelope-To: io-uring@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2c926dcb9bfeeb70;
	Mon, 07 Dec 2026 08:31:14 +0000
X-Mizu-Trace-ID: 2c926dcb9bfeeb70
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	cuitao@kylinos.cn,
	cui.tao@linux.dev
Subject: [PATCH v2 0/2] io_uring: account remaining per-ring allocations to memcg
Date: Mon,  7 Dec 2026 16:30:58 +0800
Message-ID: <20261207083100.467469-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

Rings and their per-ring objects still allocate with plain GFP_KERNEL,
so a container can park kernel slab outside memory.max by opening
rings it never uses.

v1 carried these two patches in a seven-subsystem memcg series; the
other pieces went their own ways, so the io_uring ones now come
standalone.

Patch 1 charges the allocations that scale with ring count and
configuration: the ring context, the SQPOLL thread data, the io-wq
hash map, and the task context.  Patch 2 charges the io-wq and its
workers, the alloc cache entry arrays, the provided buffer peek iovec
arrays, the registered eventfd contexts, and the head-page array that
registered buffer coalescing keeps.  The rsrc and tctx sides are
already charged by commit 075d5837bafc ("io_uring/rsrc: charge buffer
arrays and nodes to memcg") and commit 0b34e7b20a48 ("io_uring: charge
tctx nodes and personalities"), and the per-request side by the series
from Hang Zhengyang [1], already in your tree.  What stays uncharged
for now: the tctx percpu counter, the ring percpu_ref, and the io-wq
cpumask.

Verified on next-20261204 under qemu, base vs patched, everything
builtin: 1000 rings with registered eventfds charge 20.4MB of
unreclaimable slab with the series against 1.75MB before, and drop
back once the rings are closed.

Changes since v1 (patches 6/7 and 7/7 of [2]):
- sent standalone; changelogs updated per the v1 review, and the
  registered buffer coalescing array moved from the first patch to the
  second, where the per-object grouping fits
- A/B refreshed on next-20261204

[1] https://lore.kernel.org/r/20261206100449.2060856-1-hang.zhengyang1010@gmail.com
[2] https://lore.kernel.org/r/20261106131829.3228926-1-cui.tao@linux.dev

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
--
2.53.0

