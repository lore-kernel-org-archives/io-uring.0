Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256586;
	b=yzzTy1Sbo7dUKCb0DmogH9mRlMXDBgs6g4r36qPRlhssnVFnovXKHgeq9oN1Rt7aqd/7
	 LJuzXzBK4vpXzDDfSXOTy1iRx0PhvYxzw2ri07QlqfRac/f7DlMZfzdlIgcyKyAdebm3E
	 O4rNE6OA0Se9yCWirPVpAkweEoV1Gk7AhQOw43ga5Fw7itQOTgV/u5Fs9byLTV+ml4ksF
	 f6v2puHvhsm2YEkquBf4gvCFidjN2dn1hUILslmy52Hl9gUyQyqhI6/YGT+bMPPALKxle
	 TBgweJfgWjf27GOX/K9mXKpBbpOaI9CsvqrkmT+igty+yB/tHdUqcb747nVDBNnmScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lR7utsxODVTS9bP5TnQJciWHYlMPnrnkDQls6j430CY=;
	b=cBtrqzVYgVD8naOOfx9+TmAMHEkb+XKG34TTYSBwMYwJg7f9dD4DVInheBWf7cIqLaTl
	 UWzq8irBxOqgEwdfHT9OHetT18K0FP0PT7Qgb4+bWIhtMHOhuHrGbqi6MsEp9FNPy2QfK
	 pBbvejTOagYHYNzsPBd2HK4p4Kc3/1CngMJ7IkIhBqZfM3UeQebPdh6CiIk722D+EiC25
	 nELWXyzGqjUVbJA2vaI10TbT5F0285o3qkAVpJCIWYt4xhJQcDie41oGIfgiJKHwOvCLS
	 6/xm0rWvicJ5rSywQ119AcNixSPrgAEUpCt7vBA/u8coArY4rKqeboLFf/WvFBYJ9JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnANBU7R;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46300606A32C
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46300606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnANBU7R
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866c0001811so787757a34.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256585; x=1798861385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lR7utsxODVTS9bP5TnQJciWHYlMPnrnkDQls6j430CY=;
        b=UnANBU7RCkmu2rtInsxcxRE5QIwWok20wxRzfYHRMCcCktjviVu4twWVYUkERfuWgh
         C8vvtoTiSvjj/Wlqoc8VcNdTWdeiQfIBfVupAVnjyZdaqCxH394ZGiBxcjXgpFJ3VJaW
         bl4ilPqCSaySK2AmeHJPi9PWbFU/rmItfsYF+zCb6tEs971fsE88irfuzFs8AlghYCmf
         dFJMB1Pxw1Gerhuzb5Je/TajfVRqBJzGEP+dilYpp+/Fnsol2o6y8U0s/xZnyIOfKBOO
         eCtkTt/2HegUtC3NJWuS5hjZObNzz/1cv6G0wpf1guYzW9bdl0Q97T7/5bQcjbOPZGCn
         U5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256585; x=1798861385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lR7utsxODVTS9bP5TnQJciWHYlMPnrnkDQls6j430CY=;
        b=Tf2rili6FO4sxQ7cNJWXUoy4byqv/KG1pS3UsGGxHNe/vKeX6ir9DJWXJ3uEQ1A4Z0
         S2VbbdhwVB+J0ngJJv9JP0O3HPeFgZeqL7ixuZho4BQTxKYGF0w6Ep/BPY/x+VddCW1c
         PRrCtptEZGwLsTY5I59Pu07b96Iir56O1aDTCdoFz7/0BmjMQhUmlJbo1LbDQUQvlYrY
         civA5DaIgGRvTKvDnu0cTW13bNat4+s87ZdvSayf0WWtukJtF0NE3ItiZ4UscxbqbWax
         d5LgJba8DFtUYIx+9IQl7/f9FpxNLzBXHnby6Fg/Z2J3M6V3Vl7Pt3HLJ9c+FEYN0HUd
         2GvA==
X-Gm-Message-State: AB4q+uFsEZXRL9/AcrYc6afBZy3+J/I+nLWMBDyyTqhkn+2M5bu1qBzn
	ti1nm8vjl7792ci23pePd06Rez4Ac5c9+TxBTQBLjyfVEZBW6w/O3ktvUpCWsWrmBINR5RvrFtn
	PcjvSbno=
X-Gm-Gg: AZFdTZc7kpXDEWvbWIfqEwKdQnXIhpu0UJeBKnWbxyHb+Pqeu+Meda3DIsLbI5wm7zD
	q5KlIWVKMM0m1yceHoEDd56kp4TfR0arBmrRmquDiw5AdqACFx8ME4StgJB0ZaSEkWwMS7DU5sA
	RUKZP3s1dYc+5eWTUSvNbGrd0D0jcLRS2G1ulR0FFy3LbRy/zZg5sEkEa7twbqkx9uXhAqSvUxK
	c1934j9Irj8p0Jkbn19JlLumKDx7Yr6v5OjlJMXCO5zDmJHV9kTjgyHkzUoflOGaF1uQHs/CAiB
	SUHWMIpK70M4lAnItWD7v03YfQu+A16gZvFRFXVUrW8JRhoV4MkCy5jasAyjt+5kTSYzb39EhF9
	5NrhTcYkD2UraivIbOSiSp03PiL6qGcKzRkkNF+9k8qQ2EfHCL9Sjwezz7H7JSuJgWHE5Uo55o4
	ogqtMleXpoArqGUZgtrLnm66pqmfvmPQogsKnTTvCgudduHZN97r7757UgaKL/32Z5YmPFcxQnP
	SvTNrZaxlOV3LA5kV/nDhq39KgrA5/6Qd9nwCwWxRX4G2MCsIBRZF2UjNOSu7aVZTh9Tf2B1BGO
	oi0TPB2hrOSLEvKAvSY0mpXGtAVyDTl6baEEq3T1YyLfEDc33bK8SGHzjKvjPRFRAJ8N+TdkW1K
	7+ce3shBS3XnZtTcY/iVr7WyrpzmQpIc8bTIewlL6pTf9pnqKKDG99mJ7bg==
X-Received: by 2002:a05:6830:4123:b0:864:4b95:5706 with SMTP id 46e09a7af769-866840491eemr11667764a34.23.1798256585381;
        Fri, 25 Dec 2026 19:43:05 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:04 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 16/24] io_uring: flush deferred completions in io_req_post_cqe32()
Date: Sat, 26 Dec 2026 03:42:23 +0000
Message-ID: <20261226034232.3326424-17-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

Commit 90101b16b003beeddf4376b6453660b834656513 upstream.

Unlike io_req_post_cqe(), io_req_post_cqe32() does not flush
ctx->submit_state.compl_reqs before posting an auxiliary 32-byte CQE.
If earlier deferred completions are queued on compl_reqs during the same
task_work run, CQEs posted through io_req_post_cqe32() (and
io_req_post_cqe32_overflow()) can overtake them and be observed out of
order.

Flush ctx->submit_state.compl_reqs before posting, matching
io_req_post_cqe().

Fixes: ac479eac22e8 ("io_uring: add mshot helper for posting CQE32")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e67b7f5772e0..e5e870e513ba 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -966,6 +966,9 @@ bool io_req_post_cqe32(struct io_kiocb *req, struct io_uring_cqe cqe[2])
 	struct io_ring_ctx *ctx = req->ctx;
 	bool posted;
 
+	if (!wq_list_empty(&ctx->submit_state.compl_reqs))
+		__io_submit_flush_completions(ctx);
+
 	lockdep_assert(!io_wq_current_is_worker());
 	lockdep_assert_held(&ctx->uring_lock);
 
-- 
2.55.0

