Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199404;
	b=JOoRKZ8Fkplw/Yy5fQEzbeo/rJnCU87NfJsRW7lhnFcCcSibCqmGya9NvGaXkGOWp7bZ
	 9obbN8gqw2dowby7UMSKtxI+4mgSHEr5Bg0pUiw9KN+0ykhxsVjTzj50qlNpS/ds7Fa0s
	 1PIiBnBCcGCt2XOFU7McyAKYqNonPStlbtB/OxAzGk6tsEIA6eMlluQ7jT8p9CAUNmm27
	 xHwboNRh98TEjpnCT1YUiJ+HFavu35BLwxhHlVFxcAL9pJNV35rmn5nMqRGUKBHh7ayWs
	 C2AzlPuNf9VhDiR9XLWEPLIwIC+RW/VVKv3guiGrwDPnUJrB4EnvbuwYrYUkDShmduw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q1qxZDxfJtBPlBMVafMUiImgliF/tM+iZpLdINPVp50=;
	b=isV5fwc8C5Ps4eQ3kHD62MKbcgB3yMEyEh6g66jIO+jxx+Zid+GNzoI8X0tsem0WJxWB
	 pT6ZbSbTZcFqosNVIb+q5DiNRn2ck7iS/xcy/FM1fcZ/5ELB1HvkLr26iJIXfCLdj+heD
	 ibeeY/mfOBNLMXhNPUQr50QMKPiJ7txx+YtOCDovo/T+HJbjSQ2Smc4g4uIsHc+l6QD5p
	 3rXja+Axi4wpEQt9QTEo1JZDKp69OHm8Dbke2Hc8p4u7yTf6hK2dDnM+BXDZrU4/1xMTX
	 EBNmeAnyjf5f24J4Eo5plXrhtY1yp7XZwMuNRphzfjpw+UFL65fDhdTSkwDP4eHaYHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=I9V8B9vA;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B979606A681
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B979606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=I9V8B9vA
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8629ef48703so1441684a34.3
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199403; x=1797804203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1qxZDxfJtBPlBMVafMUiImgliF/tM+iZpLdINPVp50=;
        b=I9V8B9vAHbWeyUJEBdFdSEm0dMvNFYyG2p3i/H3tWScjHivtQ1ejAsvPvzBNa+tPqP
         Jw0kKioO8Jy+QnPRsbVn5/mAN5gLB3aCWKeSGdTKpfi1T7SXkp41I/BZVBBc0w1JLwZy
         V3IYOC/TLNDtNWCSNZxNq4bBpKhC5o2KpnpoemEFp5FHOPEhMa0cuDrFRTGSdCTyGtIr
         llcjyzoPATNudxt7i8fP7fJi4SOc105F2txU1OnElwWqobroU0TatBLnEDpgWcPcWKcH
         lCQMiL11fvvK/cP/BtPpBPO3nimfADbz9Qf9hd/Qs8mj+jOs5OuXKtk8mapFqkaPz6tX
         Nh3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199403; x=1797804203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1qxZDxfJtBPlBMVafMUiImgliF/tM+iZpLdINPVp50=;
        b=pO8EeleXCp8qKrV47lLT0Av2GvPRICviU71vgLYCCLhHU5m5Kx+f9x8hIqLAIh9hyJ
         KCA6ZD/voIrpj+VwtQcwUUPddAJ+efym4aaH6MTP2WersCLWn60Wo7y9dGR30xMsABkx
         V8q+RWzxy5g+Yojg0cGQOq6lRSahngitLWZT1tdE3VWXhdqAD94wzjcoGhS9osTJgCOh
         bJGdb7E/lTTRbfTrUXUO+WIDWnQlcFzoxxhTGxP7wtc44WxqAa34qegP7PssJoaPMJ6c
         sK+kTSu9MwTGydbujcs0J1k46VBEuey10muE6r9xdj8DSwLYt1ju4LTW5nDJslJw1l4+
         xNtA==
X-Gm-Message-State: APuU4Z82tM4LvXdcKenB6kkNQS/UNQkzlKkOUPYaIs1QjAcyCZzlW3SV
	lzZfkpnCg3vZ0l1AQxqs0d/SdkDl2wDPrdZQ/lmo71WTpBphUzCHP/Ks5aM+J8e2rVaJYwn9FXG
	DIKmqSds=
X-Gm-Gg: AZFdTZfFY4wBjJiy8qF/nIkuVz5ALin5lAKkCQPKF3FkUX0tK/Gvfo/Sz52dDwoH1R/
	PnM5asspXFNll1fm7F0lrB3VT0lMLodjs8ctCbXSDJqa2ApX/f99oyXo/BqzW3Z4C6us62X4APj
	h61WdsbfvLsU2MITDTn4+io0ZoQL8bPnUsfN6hGGFpgrUyDuJUZD7mXM6lBlK42dV87CaKl7NJx
	Jupkxt6fwA58ZhpzCZcKBkeCr7ulZaEgOqSFmBFOOzUGN6+oqXAUHS9/NZSecVtxKNetlP05x8t
	CrrVaO4YlCBZadcmKuV2wMRCr16sx1Suk4ffSDh3IBCXSl8ceypFBvbFeox6VH5GS1Z4ZBcM1fq
	rJW6zIVjRLeio7kunZ0OqH+sYjmtUaM0kYnZGQ28+Ka18EK2D1glbfsKSZMA3S5RsGezaCjnFC4
	6OnAXmPL1G/uEsnp+X8A0/cEnOaROWntowPAEwiXwTyV5Ds5vSCkxrG/u1Huxz+B0AZ0y7B2PJH
	HYFfcTAqKyipH0H7LSMOH9m323OKzAJu5u5ZwG3EYC+tLQybDlMwkmYNQpnsYkaNiS3uHZykzhQ
	k75o+VwZoixqvi9oR8oTk2Nu/FF0+CCEJeVPN8+wnOCpG8TQoPWZsjAPfTbfJmiiJfkQysNWcgP
	gxumRE3lIdxq3tq3nydw0Fma9wlL8hzcSf4Ai
X-Received: by 2002:a05:6808:c413:b0:4d6:9153:2965 with SMTP id 5614622812f47-57fedca3833mr5945720b6e.54.1797199402981;
        Sun, 13 Dec 2026 14:03:22 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm4156998b6e.11.2026.12.13.14.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 1/1] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:18 +0000
Message-ID: <20261213220318.2619562-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220318.2619562-1-axboe@kernel.dk>
References: <20261213220318.2619562-1-axboe@kernel.dk>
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
index dd6f279ef17c..2db7c320b255 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -265,6 +265,12 @@ static int io_sq_thread(void *data)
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

