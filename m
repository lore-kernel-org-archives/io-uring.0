Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912489;
	b=o5UZ4lBbsz7FGK+w4nJalOxY70rNP8ZoYyNMRzgJCP4FvmoOvNA/EDGhW1ubKt09nsu3
	 n2BC9WWvw87GCHsxh7YiZCNvYvJOw0VYHyjOqY6pMJRG+jAwV6WjEaaS8WnwFy+yaesSg
	 3/QpSxFaNAA236gGV+zHsKzQffanGTn8lZMUYS/iEM2miNnHoD15XT5vk4Qw6cxjaoee1
	 t3p4JnmakdYAml0SL1wSmj3jboYGj5k3/r/Z1ZRTCQGT5q8bbyMbm+JROlMWfaQDupLGi
	 ie5Ppttsorp67Qlz0UZKY/FnPMdXwjvMqADqbbpWSgBLhEiMAK/rwQOrloP35vbOwsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=tEE+RQaJUQuVVSoUemi7al7GUbzR3blFqt5FCqslLlY=;
	b=eEd36pJyu7LZ76dT9V9jWSoSPfj4tzhcap4LcPDMWk+xv4zbW/DY70tCJwf2PzrlNdbc
	 ac+arkZPfv/ij7NoIHeWP1x8WrapTspGYwiroqiSC54wNrZgQKVs2dposrxJi4EuHov81
	 85ZZwkzBOTctEnrdR/173rlYo0E6PYEJLt+038l8koLEEvdFYs0Ea6jAz46UytTyBmBI/
	 j3+iPJCDmAEJlLqDBnHG7L0Fzr2aKXtwQd07c5eeOKbySHs4QAV2IUih6ZwFAl09oQBX1
	 rgH38AD0EIGC6E2hRv4U9XbhI4kWk1nYPLDuoKRMmiuXR1gBrKaghwIVIFXji7SYGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=irUKVGhb;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0BD606A68E
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 14:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0BD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=irUKVGhb
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so937687c88.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 06:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796912487; x=1797517287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tEE+RQaJUQuVVSoUemi7al7GUbzR3blFqt5FCqslLlY=;
        b=irUKVGhbkAJqSRxgaluABIyjxKAPlezeZydr1ZPh0gZLKJT9FsMPMP5KOKq0y6bBAZ
         4z5HQNnv4W1HWna2RdYOLFoZdzzKrTajX7lwAR8/wNFIkt//LpllkOVKZoJGrD2QJiIR
         RN/b5ADtBTt24xTL5KfyEkxkPwyNI93vVfMsXi9r+RrMy2xNssJjdx29NoonUhy8FYzr
         mDuzTq0mvXDkfqX9L/S3ni12t6t1SWK3xp8gWdxYS9DmgbsB9eazPMNSvJ/8t3JFJj21
         6hQpe+2zJriiqQFjyuqfJPb5ws9TWYFOWVa2qyIdYkNIYPEO1p+g1Sb34qfPMu8HrYgY
         IY0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912487; x=1797517287;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEE+RQaJUQuVVSoUemi7al7GUbzR3blFqt5FCqslLlY=;
        b=YQiFBJZCbMYVX32wggj8FrOx7sXTYbELmTRdjGt8hMggSWbeGO4qe15OlEid6E5qW/
         xxDzd1FTVwv6+nwMwQncK8R/6pf0aa0IOAXu/OeFCdZ1K1CIlWW0L+X9uJY/NUUHjCDq
         +xoCrbW5MHzmeuexQgrl+Mgwp3GTETtaiyrzjqnmeD4zF9hRgn+Vy2+YI7mUFRoBLn1d
         MayoHu4ZDVVK0+B5X46sRvcO7qrNDXu6cckr3RLX0u5+xdpm6uJ+fU5WsDHFLax9Vh27
         39r/BZt+p42vF3srHZXQHIfcjSYQ8iVBK91CRYqZuicDklcXNX5uiQYQ9lHkc/y+prUJ
         A6fQ==
X-Gm-Message-State: AB4q+uFmQEJOMCAJW3lDc7t/Vkskc/q1EHJFc/RrhQrHkzBIcR9PkVGB
	V/e3G0hwFynkUgWGO6absiCjgnXQqBdEK9JeoZYmJF1SZqACPt2z8DjVUmxNhDi3+3tbyOWOCmG
	9HYDWwkk=
X-Gm-Gg: AZFdTZduesoWHtUmXwxReuBR1mzkgVAIsgDFjUNeyPxrIA7pthrmQoIcv30Z0vzX3rW
	y1BrNIQOrLhAwyIw4mgbssJvwvtNdLKZLzyo3OR+kaZDu8VcJl+x9bR48BxX1NykGgePWgDwW2q
	qU325VsUGvQQryhntdSDRs1QT0d/PvR0pBWeC2VdGGvWd5nDdB2I5C9h/+F0rwHFcjd1dswIKeI
	Gt3QvDAl1p2Rb1UbVIrVRcSWbgfOUzQbAsnfPSaXaAwgn326Bxe7SluwR+hn0dkT8Tm2g+3GEXZ
	GytV2m7xvA2UTNHZWXRorUty0G9EHaB+7Qa6eWoghY6+gbRaGWWei+ijU2gImE4UUf3sCKm0Q8N
	46zCgqtgA/jBtPWiEsoJmVXRPmjCFZN/1xYVZflyzOa0HN3QMK9O8jnYTfnzETUHKFDADj2ox7O
	cr1SvrR46qXIDz1J2b4Rk8LAi0wWSCmhUMaIK0fUJoLVnWEAQOYVRwtklIEgLo3B4fhXLlrgelW
	T1YslzgHeDYQxYLUqLEiieayJNrnHVX6SsFvJtyDptxlDd22/vuO/kz5CkSu9xdXU1ArPRfCRpx
	7b8x4tun+z8PJtWs/PIPCHOwNdjWrLHjzMOuCBODHOEEtfbjcg/4A0UBXfO4iI9Ig2+eIqhXawn
	H7PGK5rv4N1DDJWkiv5oklK76E0PuIHy03xABCoZORfZ3Ns8t
X-Received: by 2002:a05:7300:8cac:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389bc408bfbmr7752652eec.37.1796912486549;
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm20695702eec.11.2026.12.10.06.21.25
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Message-ID: <263d9e8f-78bc-4c37-8620-017f29f8054f@kernel.dk>
Date: Thu, 10 Dec 2026 07:21:25 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: io-uring <io-uring@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH] io_uring/sqpoll: report an RCU Tasks quiescent state from the
 SQPOLL loop
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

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

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index d387488db2de..144688e08225 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -343,6 +343,12 @@ static int io_sq_thread(void *data)
 		bool cap_entries, sqt_spin = false;
 		struct io_sq_time ist = { };
 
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
Jens Axboe

