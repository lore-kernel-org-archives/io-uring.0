Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199433;
	b=mUse+sAtWPJHAGHHXOPbiBaXRzfgp3I2/IEil01eDM2ftQC1c1zMwXDGFSw9n1nGNmQw
	 ss523UdKMWQAy50QL0RZZ4DhvH4ZaxK2o9pWFsoKgiZs41umxCtzhYLXwBIrHi2Bf8PKK
	 J8Fg2KxYfZzwVG73G5zcmw5YJBqPYiwa9GIoSOa4XVJfWe/DeCl42i5E+wMQVCBpp5xYb
	 v1BGbZKqUvvDMPjCYTjZ8WzGkYhTzVD4yrU4Z02tmXHf0mNU1NfEOz8e8qYxHSzpqa8ED
	 l5h9WKo552n36gQaBNe/3h/ESPBd/0uTPuxqC8eFisbLgg/36L+PkrnBMEiXqlPPNZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rL3PTyQiETTv8AIIwJoKNvwaEHmW5La8WbhbSP6/2ss=;
	b=fgcsvf4BqnTJYwOfOE9q+3whqHu/ALs5RnwCAZYTIYZL9vIirxeCCmiUSn0pvvOUg3Kp
	 /IdwymBzdd886ojXo4nBhY5geYUmwzzFYYHSQDZbt9vsRgzwpkss16iXaOgQW6L5BGPuG
	 LOEGKfS/8HrtmHgk2rguLcVegm77sVKyrvO/n6cRHDf6bLiYPHi+spo1AN50H7buM3+Hz
	 f7ojpRUPF19dxHYEeKwkjmuZJf/8YigX9pIfPDj9kH3hhQifRp9eD9aLw1LbdQngHUNP8
	 E/Jhq/Xzcqo974y7kmLILjcyuXV56kwK/UBVoeGSXrP1CmAIjXvcSM23n7dBEJD+zzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ce+zu77M;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F70606A32E
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F70606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ce+zu77M
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57e49de1d8bso1134508b6e.2
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199432; x=1797804232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rL3PTyQiETTv8AIIwJoKNvwaEHmW5La8WbhbSP6/2ss=;
        b=ce+zu77MoegLkmn3edamtJd0FJuAoJDnbgTd2pgzErUTpxiMHMzmzVjlXKgbBcB7iC
         HCtJ8e2CNgLdwdR9Q3FuKSeYSjNsBROLHQBzEoNT4BpQkqaXDWPfDGBH7h6ICV2eNqbI
         2ujt7bcPQcE5S08oe7xqRyGA4tYo0yDTHMc/Wsgx6QoOc5n0lwJuazpRPh+X3/y9zy6w
         tVa0xQAfSDmrzxCQ8/eNofXO6Ixv75erm2CUxohj87a22ezB+K3UBBlbJuhqcZdnJmVY
         S5QAGf/lGQPhnC/Un4vvwZ1IAAnYfQSbTfI6ylIclnGJVUaJaotjrpL8wVL8mabkIJOZ
         6WWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199432; x=1797804232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rL3PTyQiETTv8AIIwJoKNvwaEHmW5La8WbhbSP6/2ss=;
        b=NlYbchL7VuuF2Lu+viXh468UB88aW/BC4o4oWS0eYTk3M5k7HRdytetroOydHxGvUO
         J2HorRK+o+T80koCbHYL9stqKP/alT52r6sgC7GPlmKyz1nKjNgltrQb3d18msXH49xS
         qaNxbPq4gM1yO2BEYoa4fC449etVWiGsjEwQpYnWzUInQo1LXlUKERkTGbo3X9eNeU8Q
         I9EFtpnfQFc19esFAI9ysHRHSNaQl5J2pjvy9QPR3KsLt9x0t5Fr0GHt1j5NUf1/RQWH
         c41/MtDW1rU4pKio5y7mz4mZb+oVvTUyyFH35a92AbPs3hEVXWbjrlu9zTUn+v85Rxez
         lo3Q==
X-Gm-Message-State: APuU4Z9V/647IKV8tPOJx390dFPGPonzwTy8Wuz5e1tnTVLbRFX1hFnk
	sY1oWqCBw2jRh3hkI+wBciKP0dAZY3GVhM1mZLDJPLZqkh7aXIitFwHPDRQxHijMwHTCi7x8W7+
	aE3o6Vvk=
X-Gm-Gg: AZFdTZdiUgvY07JGC3D4FEfyeJ1h+8amncUgR/7oJAFkkPIWBFOGzq4BObiDYfZBACX
	HZzlfLvT/SRGShohN1AghH4mWrLkMuvSARolpoOv3fwp4F6Tz1cjqv+8rf1wi1t5EZEE/oUsixS
	Z8uHDCO0kLx0uvaqiMm9kEL/qhvOLbVL1EBv0K6F4ZkfF4KYf8tvrwESYsr/abVmsWmUGWgOWGU
	NG4MuBDzdIGzHWrF3yBBfTr3I7V+mSUIDoZkxPcrkYMQmTuKZRQXljjByNpUowMQNewQDkpXYxq
	nD1bklcglm1R8djNS0fH9dLE5oiKEvkiiQFTrGNuR7jTx9ZAXWMZEDDmUS/cXjrUXc7HqOmS5CS
	k9ZUZOpVV6jYy9+uA5TOH1Y9ID+HRH98l4BxEAlDUm5vWedb8Nx7d92UhdY4Z9kuVvsdTrq4wFF
	Aw+yfuoy24NwCTNMkFhLNDweFimxJPKV+W5ZXScWlvfoLPjB1z2/oxf5OrJFVf/U5qDR2Ffnc6f
	ibelvQXL2FUiz3tKmZ5GjjsfuoAN98TwMm6Hd3xyM62BAVzGK+G8kz9wgl5/R7iFp5/eTuPdfPt
	Rq0iZ6IcxoQ/1oRyJzpig8N5CzeM36tZcC8sFPR++E1EoEwyOlrO2qcCod0jEcM1KZVGTNpdOX+
	WkmSYYv1WC3fTf+PmBVURC3wFkPqh3qVlhjOX
X-Received: by 2002:a05:6808:c2f9:b0:531:7f68:842e with SMTP id 5614622812f47-57fe97cdc13mr6206050b6e.8.1797199432401;
        Sun, 13 Dec 2026 14:03:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe712f71esm4293822b6e.8.2026.12.13.14.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 1/1] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:48 +0000
Message-ID: <20261213220348.2621347-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220348.2621347-1-axboe@kernel.dk>
References: <20261213220348.2621347-1-axboe@kernel.dk>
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

Commit 9ba31d002f5ff411bc6cb167c319bebd63f6c1fd upstream.

RCU Tasks only takes a voluntary context switch, the idle loop, or
running in userspace as a quiescent state. An SQPOLL thread that always
finds work does none of them. It never sleeps and never returns to
userspace, being preempted doesn't count, and neither does the
cond_resched() it calls when need_resched() is set. As long as it stays
busy it's an RCU Tasks holdout, and anything that waits for an RCU Tasks
grace period, like attaching a BPF trampoline or unregistering dynamic
ftrace ops, is stuck until the thread goes idle:

rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 10095 jiffies old.
INFO: rcu_tasks detected stalls on tasks:
000000009bb34416: .. nvcsw: 0/0 holdout: 1 idle_cpu: -1/31
task:iou-sqp-2487    state:R  running task     stack:0     pid:2488
Call Trace:
 <TASK>
 ? tctx_task_work_run+0x118/0x270
 ? io_sq_tw+0x3b/0x80
 ? io_sq_thread+0x2d5/0x800
 ? ret_from_fork+0x197/0x2a0
 ? ret_from_fork_asm+0x1a/0x30
 </TASK>

Report a quiescent state at the top of each loop iteration. No request
is being submitted or completed there, and all it costs is a check of
->rcu_tasks_holdout in the task. This is the same issue that commit
1a86a1f7d889 ("net: Fix rcu_tasks stall in threaded busypoll") fixed
for threaded NAPI busy polling.

Cc: stable@vger.kernel.org
Fixes: 6c271ce2f1d5 ("io_uring: add submission polling")
Reported-by: Sil What <silwhat96@gmail.com>
Link: https://lore.kernel.org/io-uring/20261208141559.4153-1-silwhat96@gmail.com/
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 263da37d45ee..8a61597e79be 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -312,6 +312,12 @@ static int io_sq_thread(void *data)
 	while (1) {
 		bool cap_entries, sqt_spin = false;
 
+		/*
+		 * Ensure that even a busy thread will schedule voluntarily
+		 * when needed, so that RCU quiescent states are handled.
+		 */
+		rcu_tasks_qs(current, false);
+
 		if (io_sqd_events_pending(sqd) || signal_pending(current)) {
 			if (io_sqd_handle_event(sqd))
 				break;
-- 
2.55.0

