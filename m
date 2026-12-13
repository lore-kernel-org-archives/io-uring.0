Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199414;
	b=v3BzcoHuxNAT3KoTwmK4aMJbBtAycbTljcsWcv3F02TpPNR9Sdh/ikzZKLYafMSuC5f8
	 CRHxWNV8ESymg3Hvqkjk9IIdJmPGNmzLE9NciBOuAztzH6SrsrHZQ8qroUEwp2pcElLgt
	 L7/8CpBDzo/haXKt3ivkVATamCTmnGq5n+iRQff+nAVsRcQEFayzyHJuQ4Dvbhol85QUU
	 G/HNIS2JageH68OyB1Ty/MRWruIwoaUILj+xqlSzD9TiOtEVHGy2gvCnkfOaCiC9GvcEE
	 CRIAU0vTazIPXjns3spcw7OcHn3WQMNw7jIaMsD7ZOCgKrFNJzTWAvoRVFzCJSuSdqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MtoPJXjW3TkKhQ5GCSkNy4DCG6dkzQAC6IchUwBisu4=;
	b=ANL7Pn+IN+VPFOYNFGOEAt11+aRfR8jGkXAiQyw41rYVFGn8UdBT1Wk4fhHhbAjRTs5i
	 EBPWgQgW6fJrcOyMJESDp7X+TAmszPkJsKdMvymjelxv2ysfZHZq52xZzOIOapTdcrom/
	 tDMfUlCbWdFpw24FfkTCcEDATqbz3iHSLKLW5+Gf96YPIezd6aGkaWGDUI5BzPZ7ayVgA
	 FNy3mDHiw7vngAres22Fs4w6f/ZcSwd4r+MahZYSdp3FVysQp51G0jInStHy39dm3E10G
	 dNBoAUmUHRS6Q3U1h7Q7MB0xu8I+oSfPt4VH4vcJBuv0gbxD1iF0ybwkGDHK8+ddM3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="ovpTINy/";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EA1606A31D
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6EA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ovpTINy/
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8643d995067so1277599a34.2
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199413; x=1797804213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MtoPJXjW3TkKhQ5GCSkNy4DCG6dkzQAC6IchUwBisu4=;
        b=ovpTINy/us913dSjFH6pWyp2/MVmmN0a2/SLAevsGSXJ9IdA/FK6CkukRkyt0hOeN5
         r6yvMq0CWT6ZOUP2rLuQGPQVpZlzWOzSIvDNxKFM8cfTijw963mrGfTYEninZ4/xqMyr
         sKwwBw+WSQEe/skbBVoTjjyvtsIBmWLAEOwhGVh7b+YF/5Q9i4ShmnwKciHwZx7B9Q1A
         /NeP1qJ3DxPPzizhKVF/Algm9kQ3yzEBKWYxAwcyvWaHtTUaKbc+W0xqRzOCMH87163V
         bIa17aquf8Vpt6oSGdcxboUXJWxTWX29Dm69wymzTS3XPx6GkO+3O8Es5BSwHgLEFKDj
         AF9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199413; x=1797804213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MtoPJXjW3TkKhQ5GCSkNy4DCG6dkzQAC6IchUwBisu4=;
        b=Wok/+LUGKcpwjEWQ4AUKOt78AskbBPNtmVQbojFK5kqhp57HMV5P3NDRrA9aIRgpO7
         /XskDZ+8ksEBBr+BdldKa/9Cj5N8uSkgs1Rb+7n9m5Ma5f2KUH20sWmsYvQmZUzOZY3V
         qKetlF56TtkI1Jv1CZIJ2DiK0HYpxE54G3rkqld6qwCrD5TwCUZxvBdCHQEMrpACrdtW
         om9onsMWgWGu4ZhMKLVib8eA3lmifGrgUc7D6l0yj4GWb1BQjSNULgSPrgqe4WyRWsUR
         0J7fJlKZvvISMIXx9kXXhZLC6RE7cmJLWK5usQUx2MTjuM85nwHWcVZo+XOqLTf+SAVR
         FhQw==
X-Gm-Message-State: AB4q+uEBpuu6v6lzX8aChq43l/i9N9VLn8DoqjPbBHiiEPW/our1sLqY
	A/4qE1zRf0oRflFH2NpUnnZ4xD7U2/otgNBKig4tzkale2O5QeWCV7W1itLoAYsp3uHLuxa9yzB
	jcbrWDlM=
X-Gm-Gg: AZFdTZdQMmz/ud4Ta/jqoX6pAq6RX99PWVm5cNuAzbLjcx4pyyc8fVSni/V5UvifBwX
	YB0bLRiPltH422LCD0htFsW/E2BF8gV2v+FGGwzj9ERnVlPoc85czYTz3iTjf+tmSORoLFKF26P
	IexjZo4obo5gnFKQnstqrked8xVTFqX2uMmpByMJd40xSBCLj1VjKhsdcPF4Y/eeCq10OpYKFEj
	0Ss3eo07Go3b0jTwVLv1mVzWarKxb69OmESYyudIkQS7ghqIlFUkRXR2V+9iLOdmD1rmQ4aMwXH
	/Gq9sbmt2tUf36XKEjrUORZcyfH6cG3Bu7iDRQpBQIesuGHvZyavD80tnBSfnMshLZq/O8Zh2cI
	ihW2xy8FvMlEl8YZqZXyoAq9kpBhA+VdUHDlAIEuk80Xwpz3tFkTJSRmT2ZsCU+eq2hZth2KenC
	NZv5DAZ0wZiLvKufqj6vJGXdhOEVzPccD2YqXpe47vuhb+PxZgSEXn6bQ3wjQ8RY/8k2oSJ5PkG
	pypNVfUnU0ls/iiMjQWbF959OyLzS+7RZKuQ4H4Chfg5Xj8VQcNc6YEQ9i5X2aeLc10HkvgG3W8
	Qks73L4QFlxwUKyhL/8X9nE8SeTL/jCRo9NKXmrx7Pu5w2XC3I6ncabCYjHppue2SCZph+i6rHo
	X/qcHSG+Z7oJYN3C0YlJLKCH1Y3s3czzgB8sx
X-Received: by 2002:a05:6830:640c:b0:81c:e293:7d66 with SMTP id 46e09a7af769-8646f74ff0dmr7183444a34.21.1797199412930;
        Sun, 13 Dec 2026 14:03:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 1/5] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:25 +0000
Message-ID: <20261213220329.2620146-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220329.2620146-1-axboe@kernel.dk>
References: <20261213220329.2620146-1-axboe@kernel.dk>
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
index 130da8f8f67b..4c8fbee2c86a 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -349,6 +349,12 @@ static int io_sq_thread(void *data)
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
2.55.0

