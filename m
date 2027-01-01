Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833793;
	b=J07WYKMAlmfMQ3MqZ8k3M8WTMEZFIKOOLib87mCTtZFqCANkYMJpkBVjuU+hzwhh5gcd
	 L3pehZru3OvGrz2eRKL3QDPaH2zXBjOQyK3u9GzbU/NNcrsKpBB5uqtloFjDC8eskKfeo
	 F0h5JxizR+3HB8XQf6P7cpnLFlidYlTufEJeE/l311leJKRYSkHSHl3pih7EAeJVh0dxT
	 /7kYGYjunIFCLP24+JBsdlT5EsUmzaQGeTj8Ab7whNBlK+F1Bu+inv9Rtp4pR0I/+U1j4
	 ujS8z5A3JXbxf2ZtQVByooNAKRHYKuveFIS2B08C57NKfzEg4dXe0yMWZdOdUfAe/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MjEkKAGVa86aLRotMCWTf9sn2+P0W0pNNxa/ej2OC0E=;
	b=oyDQ1QwvODAelHnDoNfuPxd/X/Iq3MN544pE3VOGkkOaV4vLWAGzIU0vTfI+YmYHh78F
	 +4nM8SyL1vX1xdhfFESl0lBMnaIiX8EBb+LiIo0rDjQIe+cruH1yyzXeRvej5d/yYo6I8
	 IjpEyPIYZJmUiaVJxl2k/Lwx6tGkx6vEhlI3b5VKBmx2pfMocmBErWQB6iigq9q9otQ8x
	 WGQwmit/9E1vQu+THBBdbYgw5uvAiOst8sys5AJnIy2SeJFpkt2NlrB77PA1xP/S2+8zu
	 a3Xd4yH1TmbcU9+QT/kUZQ2zvFrhPMs/70t3sA7F3HEFkGsOhggzCCKP5xbs1erNfgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=euvp6eIs;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D09606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D09606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=euvp6eIs
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7401ba7613aso2477539eaf.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833792; x=1799438592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjEkKAGVa86aLRotMCWTf9sn2+P0W0pNNxa/ej2OC0E=;
        b=euvp6eIsQUALa/cjvVpcGcZNM7P7bNBS+1HbOxhIO3mVzrpIBLAqD8vfPlEWVV5AWa
         NiOCiwEPnaQxHeJfTFZaRjtF/cQHILkWBTSKD8MHoU85izkcclg6GzNJCQccqGvq36aJ
         RP6tTTOtTBn2UmAnIEOUJkkfrKGoWzBjb59CLGoWYJybArHdpki5E8z3NNKs/JvcvWyq
         0ergx3hutNlkx7QQZftIL6BWD5lfC8arTQhBVvUwwiqxQpZG8ve7686H/CLtZa4L0w8O
         BYdFaQq7X24w6FRJod01gZZu2X41MisEsK5dVPAWqFT0wIcng2r1Ys5fOL1cZ0S12dpk
         8/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833792; x=1799438592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MjEkKAGVa86aLRotMCWTf9sn2+P0W0pNNxa/ej2OC0E=;
        b=QXJx/GUhR05/pqcxlRzPT9Ejd7H6D0NeKjtYrZ/y4kyphoDcJScgBciV+Dh6FjepB0
         7liGyAfevxRuornZz3YtBJ+vqg3foSJpbyBTPqKQzv32X/1tl9AwX2dmLmxYVCj8LYAg
         EFoNmSCbsTdroEWukIvgQopsQxQHw59pi1wan/wzpNklmtqI0drjHdYIG53Hrgt4bh6f
         X/iJe2XhJ0Zrz5MfubFPvZ7XHgNLB48HWHd9hx9Dy3NczgLJyDkBzMK3bG6ai6wB2l3y
         859P0akckbTWECbk9viDRsYFI/tU4sRyswQo81DX3S65lG8x+xZtQXf4SM2dpqWMZM6V
         qSeQ==
X-Gm-Message-State: AB4q+uHcXBIGYpvKmVJqYv0NzTz6x1pyRC9Yaq1td/RbjrByQPsZA/37
	uZzrv1AlTv4fQ0KgFazncCCEaMaU3tRV8w+avHKaMyBuWfqx1vnCGefaFR8AgIORYUzB9jaZTsi
	isnVUHyM=
X-Gm-Gg: AZFdTZdS1WpgZ8tMiV3xPhc03HNsxIE6RriArCFBWgtmY9ibrgMa5jeVUxbTaozh8aw
	uwfTOYuk7e5KfcyI49PpdN1FZgLZYKoDkAeKQ4FcjVzkBiJT342g1EhdoOY4qphLPQWva5iw5zI
	OH1toSNZpy8ko6m1RxWgZV4dI8VrUV+vT90pQUu2Q8B6/CLhVT2g48gpvg0XeP5nedOB2I07R5s
	E4wCvldsb+KztlpLu3lgXeNhT4tqciw3isPgdbkU6tuu/JggBumVRMW0wodX6YYm82yQo8407sO
	akBWNkMR6QUYQfCSSlZHj8/bcEzVTsNcxU3WIibOJO0TBJOH+qqK8PDym0ha552AyUL5eXbFFRO
	UBMxzvSpXME+s2J/PU8yuvK3WAQFJfMLOTEXhmF+zP2/yLUClcLzfTl7AJYKN8438PZ6dB0QMTl
	SCCma0o6vxbZJpYSFDUW9GR4NCKUsih82T9xGMRcmk4ovMHYExq98iQiHH/jEiS+si4D0dPjEK8
	63YEopwIAJCeFWjKMN6SBGyDSPCYA7o+JBd+ac9QtLdpO/IE5K0sxLF/tUKkOvM14glWx2m0iwa
	fo1QMEDfyIA90aV7+2Ve24US/9319iEzv4QJ4HRyNhPoafKocCmfm0Hp1/q5afFwoUGNUM2Xhl/
	pEMo0uWq+CCFp0IDshaiT8VkeRsIUUcDjEqfGDKp3EJ6YvEWickD26BRrbQ==
X-Received: by 2002:a05:6820:150d:b0:763:f4a8:94d3 with SMTP id 006d021491bc7-763f4a896dcmr3141378eaf.18.1798833792142;
        Fri, 01 Jan 2027 12:03:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 07/10] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:02:54 +0000
Message-ID: <20270101200257.2871077-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit 2604d657a316a4966d12a531133a0dcf69cf87be upstream.

A linked timeout never fires if the first attempt of its request is made by
an io-wq worker and that attempt blocks or only arms poll. Neither the
request nor the timeout completes. Three kinds of requests are affected:

- opcodes that always run in io-wq, such as a splice from an empty pipe,
  and an IOSQE_ASYNC open of a FIFO
- a request that follows another one in a link, if the worker that finished
  the first one goes on with it, such as a read from an empty pipe after an
  fsync
- an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
  arms poll without calling io_issue_sqe()

io_wq_submit_work() used to start the timeout before it issued the request.
Since the commit below, __io_issue_sqe() prepares the timeout and queues it
only after def->issue() returns, which is too late for the first two kinds
and is not reached for the third.

Start the timeout in io_wq_submit_work() again. __io_issue_sqe() then finds
REQ_F_ARM_LTIMEOUT cleared, and nothing changes for requests that are first
issued inline.

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Tested-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261229184643.98541-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 doesn't have __io_issue_sqe(), nor the multishot check in
io_wq_submit_work() that only arms poll. Adjust the comment to match]
---
 io_uring/io_uring.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c887689bc2d5..255f3204f019 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2030,6 +2030,17 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block. Start a linked timeout before
+	 * it.
+	 */
+	if (req->flags & REQ_F_ARM_LTIMEOUT) {
+		struct io_kiocb *link = __io_prep_linked_timeout(req);
+
+		if (link)
+			io_queue_linked_timeout(link);
+	}
+
 	if (req->flags & REQ_F_FORCE_ASYNC) {
 		bool opcode_poll = def->pollin || def->pollout;
 
-- 
2.55.0

