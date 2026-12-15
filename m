Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337196;
	b=faZv2TkUGkPNiS1+X+pszNSsmVco6zjvUOaW7sW0W5rc/pWMsIlTStkzhx1ytRT/W7OK
	 2t/Qi0vYSZeLIYIATY+NABafw3yLXut7Nvfto/gqh/mFrOJ7r3PuBOLBxyENTtT4jDPM5
	 +lSVApqT0oBlrY2CIx54vvjW/8ugTfrDRxRn8UXWbijRnXUGyX0YP3VppMdPfS1+G0pqO
	 KorPiCEtdZ+RKsx8vDfqFQe1wjfQM5eMR7285ZTG4AobvrplyVPzTcmRq0X3zsIZ+q1H1
	 meSeQ4KXEt5o1mlQXZWd3v1i/UwmErlPhcIMkVgOzG7CfNGNviDXMYmz4Jm+F1pUMag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=iKaAV1FT6gn3kJn/O56SoPvAHPVVqJn8gfWCUuIvVnY=;
	b=tvVK2qYznyOLtq2XiOaXRJi7srCwY+GKG38RiNM50/RjOhl8NUaGyf6p75FmnwlPGGZU
	 IsG5CZWokzeVN+ippmRYTWBOVkeSbW/P4zFe5YkvrHSXVnFfjUh/hN92bWW9XEpz3fi4u
	 Mo5XTHs5ncLwv8n9dTg9GXXFKBVYWHK+gkr61KdjEz8wU60NgWLVlfvgAVgEfp8NMpyfq
	 rfDpFJ7BiGsz/bGd87JnrK0HPFWwCICZyBaaLhYEIOERp8/OvCxTHWMORlkbrVeBmtfrL
	 bt8hN/JlJEOzQus4rCcididRsllwd7QLXN8WAJ4XBag6uMTftUPP/jpJdkKy1n344hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BcD66+xG;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA119606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 12:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA119606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BcD66+xG
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso315565b3a.3
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 04:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797337195; x=1797941995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iKaAV1FT6gn3kJn/O56SoPvAHPVVqJn8gfWCUuIvVnY=;
        b=BcD66+xGLFJkFxFX0oxhPxSFXJ5oNsFMQgqXHCG9GrfcqTvyR8gftncFbAF5TfTi41
         P83dOUplovaz2qLT3G22w3Zl19Wy+XdIbDjWZns0z4wCC9ptea3bIMkAUXwhhTsk4Yur
         auu9vjOXUKeDfXkLVnlWQAuX9XuNGoYjXP0/cPehPy9PTT8UBYTsiiGadmydXQoWeKRr
         OKlH4BCRSPMmL6gNjiAwfAH+5i1wN784LH/3EK1SXNNfEMCZ6Oaru5SxvrtPub3niU56
         ZGRoB5WD8S+87GKM4hRpnRXqzWqz5AGgcsIbLVCeQinvvp05g5AEfe7l6EInWDWAITdg
         NFwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337195; x=1797941995;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iKaAV1FT6gn3kJn/O56SoPvAHPVVqJn8gfWCUuIvVnY=;
        b=Ho28ag2rZoRXsYKYmx+7P4TiVqlUdBybSAefOPBf0Iq+PlFZr7EpwrvXgQ9rEPkhnF
         YzbUXTPKxUqEwR1LVgsx6N3zs8swcewIswpKriKTiKWE4/pBGAJ+GsLzoDPT3O7fYFIZ
         XFqDLAv24JFX8gyeS6rmpJnx90KjQ8u9tKucmesJGT4/OKgTdlI4f32fUNgrd2YaQLpy
         NvAPwwTu3h8bedXWJqfXsk8V/jyP5C0L+Lfq1ccwF76FbMRIxgo0DLTXSmJklW9rsKG4
         6crJLwTxQlmQt4cFFHVV4UfKUWvNbd/VJNph6W98JbudM7T8dWkxZx/V4mpXxuNc04M7
         RPyA==
X-Gm-Message-State: AB4q+uFZ1iBY4pGfKE7p4XUIZcxDCMWhEVQRyjKLc88yFVogsLWOexOb
	MUePpXeXMwmFlZyB6r9svuOav1zhTgPQuCGLYv9vcvHh1p1Ar3OqM1lsB5JDQsWFB8EJINGmfOh
	ArAUQf94=
X-Gm-Gg: AZFdTZeHZT/BzfhucfjiP6JYuellz/XBaY3Wv/bpNI0hBnpejGhq2g7ySF2vr9wNvwI
	DQY0u6n2HCmgbYhJClxAhJ9QM/dB2X+jXttUAzJOLZbIg4QSZZVMgf2EBV0Bw9TcJxPp6XBGsZg
	fFlZyAFltO8SEFb6VO20kfMdjDFlzdlfastxY3FHJiw/4ApNU6AEcA3weJOC2CumrtOqBeeZchj
	HIrbDhcrOsGB66Ua7TnuHXCr7vsTCcrh7qFiy8ngNjyspYFtvpezXUHF0wNS2pA14NyEJYWlFsu
	kWz023yLxqaXcvjc6YgWb+To6eP8ao2S5zDvYEp39wbqH61Fn2E/FL0URZJSFMtoEZKQ7iJ0dlG
	9rYR/n6d3T+yggSKp3rbGrzZXnfxZ2Hbarii70uNKx9e/EYk5K1PpTqiVGvNJoNWtFgFRr789G0
	B10eu6cVjqOVF8wzRorJwHqcphVSqn5AVdFEQS8SO2ifz1BhVWdgkQE1UeJp4pJ8iAlUvPqlwEa
	1q7agxP992PteDd5i1jQ/4Z73YhjsSR1xlFALUfI+u7rEyzNl37vumzUq4zvK2B8YtVJ1K4y3Et
	HTMlNGljC739ppiTg2PPI/okYMv7bxJ5eFgXLuxW3VmSqnhLNALcB7CkZDBOP5R2TtLbgAFih0Q
	im51iN3xBkNoyrQZTS2pEeWlhzoZTegqu27U0KJsxOTZI9s5l
X-Received: by 2002:a05:6a00:22d0:b0:899:3439:c8d5 with SMTP id d2e1a72fcca58-8ef4e481cf0mr1656194b3a.14.1797337195020;
        Tue, 15 Dec 2026 04:19:55 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm1872370b3a.57.2026.12.15.04.19.54
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:19:54 -0800 (PST)
Message-ID: <94d54012-ce77-41b6-8ba0-a094c6e4655c@kernel.dk>
Date: Tue, 15 Dec 2026 05:19:53 -0700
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
Subject: [PATCH] io_uring: flush deferred completions in io_req_post_cqe32()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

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

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 1bd30a321942..a12d5f4ccb3e 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -965,6 +965,9 @@ bool io_req_post_cqe32(struct io_kiocb *req, struct io_uring_cqe cqe[2])
 	struct io_ring_ctx *ctx = req->ctx;
 	bool posted;
 
+	if (!wq_list_empty(&ctx->submit_state.compl_reqs))
+		__io_submit_flush_completions(ctx);
+
 	lockdep_assert(!io_wq_current_is_worker());
 	lockdep_assert_held(&ctx->uring_lock);
 
-- 
Jens Axboe

