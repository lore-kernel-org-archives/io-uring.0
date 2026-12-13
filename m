Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199441;
	b=RwSHIj8IIdwzR0Ja1oyes0QpDFO2XyzdEKgP/rkWlAzmASjtQECPz3y2A1N+BwLph3OP
	 KnikYCi5jwsjgmpqv8u2yQrj3CmNr6fUzlouxVIgQqn3JQgijwVgR0Xz0FiFRORY+EVqx
	 P1EfXvKYlorj+SbmDH9M+8lI2DMkTGj4EFE5Vhe7OtVYjr5OJd5Bnq1WGwqsnTNFWNDoe
	 PaiKm6xb1li2b8bSxTRtunXD3tVZ15unWUv3WdFZW50377PmvwJOMSWCIbqfri0DKtJUf
	 SGiF1M5RT/SN6SLFJ1TR03QpTNmmnaru4D17IZpJ2T1c/yVlJtKVSVYBirR4bJ8ttaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OY32DDGnP24HUuLeRTm0fx05IV+xvU4HuRPxOZIgXrQ=;
	b=FDJaF4ONey/Wc+9Kt7d4O1FmSK8WPQP4T4P16WByojnD5lnymudOFWsaZYXEWncOnMYn
	 rPAQzeyHynS+b14+DHBJu/d5joVdG4EtTHVrUKEOPmOza8jlOW6J9nNKB8bzpYM4kroPZ
	 gC7Wl7gt4AOGofnvD3g5+YrcNK9xOXp6wceuthkC1+Da2xBxibGIK70Bd1ID+SSHOqZwx
	 ayyxUNFkHCXacuePTsjC87iqZ1eGuqW5jWa6/aabaNH+E7xkJa2WuqDu3gXCNtYSgNK0h
	 A7w5IBfAf5gzooVL4O5oK6fgKbjV5A56jMIP0yHD/7xiaJVwfeTl+i7zOkxihYhXbvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Sc6hL5yp;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2079606A338
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2079606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Sc6hL5yp
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b45386310so1555474eaf.3
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199440; x=1797804240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OY32DDGnP24HUuLeRTm0fx05IV+xvU4HuRPxOZIgXrQ=;
        b=Sc6hL5ypW4WYyuu8APXml4hRqrzw1WHshtqdtMGRWPz6Ot35em2UoF4JU6We8+gc7e
         lVvuR75W5U7zlFVum04PZ7eV56E9/ijRSlnio2Rsnt+ilxHiARelT5KnOucHwXNxVjSu
         ZDRlc4V68JFdUpnPbl5IqM8n4NmiNbkXItjCTFsrovjZYErOcWHsKSUAlFlUznodB0Zm
         wDpvohXLRVh/cRADMMMnfF52gl+ymK/j8DN39bmE7kC7wWvNKTnGgteXOl7v9SFqJI9m
         AExCqKUy3cSHH944YE4m6UeIpzwflFfV5WcIFrcmyr1AVNEtMEUUmXWSMIvrSFu4v6uo
         B15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199440; x=1797804240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OY32DDGnP24HUuLeRTm0fx05IV+xvU4HuRPxOZIgXrQ=;
        b=AyhuMhpxlQLwyWS4UrQ8dpJPo0d28dVegS4TFi2510zE5SnJDaU75SAnE7ljJrqdAr
         pzpn6ryNJu4L0FGslCqxnTMskd7WS8LVWwgneezzNEpM9Be6IX+zdlGJ53nP2mH6i4U8
         K1wCzCc0Vp1z7Tfv8w2BG1uOu7LAQvymRWVJgaItjsDM3Y0oLVfWUhNQvi+qYBpyoig4
         Vlu1K0iJ8e2y/ZgcCicJgWi7JXvGBVwI4ssADY78X7HwLiC3WuXuEso+3861GoBdKBYk
         vDVgAD+SQu62vpo5e6pVQnvNKAPY3Vk47oHIXrdBD4tybCkw+om4lCy1pH0yP7EZyVuH
         wkRQ==
X-Gm-Message-State: APuU4Z9nBd+s1DsXYc6iISq77P9ozK+mLc7uhmjPo5Yb0xKkZG+wS2jM
	9lXeo/B9ueUP0zSqyrGSXFWaMYGLE1Sx2Bl4DafzbssmMWGvIHxWa5s3c24ccMxB4obFZdI33pm
	trAb+wqE=
X-Gm-Gg: AZFdTZf2V6ufQcISf/GNZjAqHWOcLxHALcAb+/vW6rVWXm1DvXJa5kDH9En/0IJ0QjG
	GG6iQn+CoRU6SKbgvKZzStOiNxLlvUj0uYDBu6CRHWawcwCjfx1HAO4hYoe+1eOxo+CW9EQ6gBg
	JhZs/xHy+zDcaYFSVQxGhmqbZ8lw3SVo0+0J83sd7ERmneSmiapPNWKLq/6NTSnYmwdnYoqYIyd
	vncfZbaeN049NEt6l+Si1XH8QCMoUKXlk5mx5idzI2/ndPozbZxfw9I7rXQ39I0h3Xh1sCenJ9+
	EB1pTDXlhhDlN/9cgfZHSBlMwXTg4YKwzPOvur+rCb3gGzMrtLfUEa1xy3aswGF5c+NjMTJvjVI
	/aoanRuwQcrAMCAfUjLyTjsjaokiJYiPKXbPW74gdqqa7Dllsx4YKBqJ0kf4BBcFs9r+D/gfHbK
	JaL2ujV0HiGKao7cxlnj6CmiR7HvX1mD+UEG+BrvtTKDBWvsYw1K4xAqYQo4yzXk9x4FcWUFxA7
	P1YIRbfNQk9LqeqvO7+lpkWknHH64tE0TMEwXaWhv0E5Ttsd1FWsMw0tZD9dI9XWxgwAXo/BU+a
	ZkkKf8dr4Ua1bfv5Cq4H0YqiiIuNYEYotDNPFDU/g/GAWMp/tsVljPNviO9cRICydEzekAadRfa
	bYMAqNv/DZRwqVuDUL/+meqdJnfmxImHoV9gi
X-Received: by 2002:a4a:e915:0:b0:71a:fb0f:810b with SMTP id 006d021491bc7-71c62393deemr4657550eaf.29.1797199439746;
        Sun, 13 Dec 2026 14:03:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc3fa77sm5871865eaf.10.2026.12.13.14.03.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 2/4] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:52 +0000
Message-ID: <20261213220354.2621924-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220354.2621924-1-axboe@kernel.dk>
References: <20261213220354.2621924-1-axboe@kernel.dk>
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
2.55.0

