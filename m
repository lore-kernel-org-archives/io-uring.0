Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833880;
	b=Njfx7i009bbjKx8yOykF3MGNx4qHbJTElAMVVULVHCkfzvoyrEVa5vWeZRo6S9zasMbL
	 8di2zaT1HwI7FNl6h6MlPQA0PpHaK92UpxeAx9Ck15qynIIgCQRdXZf+HCFNlQqA03Wr5
	 07Nw5UuK6XjKFhNsbIahU6oZhJk++fjYT63HCmDrsqAFUReCwCBzhihcM/LECLzIqQbar
	 tEJ4dX14iXPiZp4v2QxHNC3OakoPeEAeAJw3cdwy1e7oPlai6JsT0e88RgY1u/3+q5AOF
	 clkTQxPp1mGkAQSiU5PFZq3Rk3YOWFMmOkKnabC/9pOfN3aaCGhBiaLZZSnC1DSmAzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
	b=EUcVPjiQQgM2R7vKRG5Shom0tNaEo1sOxojS3efr9jKXoCcHwVQwPxnx6Uuu/3stFtb2
	 udCgIRVvYH2ujGUQjM7HRNQ9wfk/a+dKOGK+lbk1XjzmnkjEj+SEsJZ4bwmBMBoJ77CUA
	 JSw1dDpz09ekuxh5nKygXI+lEh3GdnVpTms9BgcawQUg4vuwG4hNqbiVwzXYRJ80BX01N
	 soX0G5hDMOfvNQA6oM2c4fcyU255OMYiZfwGtktDcTmyrzbn5b9J21xnzxrf+S7CEoLwU
	 9SNoSRytj+ojm1DBikLYNNX/8ekytu0QfqCiQRXr2qVkweaSeEdAhRNoor9tiUv7tTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AVBX6mfz;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54574606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54574606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AVBX6mfz
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71ec031ae62so4803289eaf.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833879; x=1799438679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
        b=AVBX6mfzHU8Ce7HCl5oaCXAHr3mG/ifBd4PR1YYebgid+K/9prSCkn9HlflQkkgfLP
         ujw0jOK6r/pWJnMHR+iN2wAu/FYb24+9JjgMFxKNH9XDRb080e3Ww1YqOrCEFRK64Uzh
         dRlzG/YJf8q9AZK9CEuCMxhXWP4wgiFk9cSNPcGbJf6swUciv9pIF8ZJ8hqW3nLmCO58
         n578ji7OHA9AyyxY83blDTrDzCWSA4/ZsXjwimjS+Lig6u91tryjxq0d52W6wowQsK1o
         yFPJS1vo+fZZ8yQNqgd9loLwe2P676rdZcEW4dmIoOD3NBiS6iMTex6JYxcvZBfyB7vy
         PyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833879; x=1799438679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
        b=ieY86y38IONQmeUYWe/B5i9aoyntohqWqqobR8fAdQRH9o/mOeY+fj3mdnV4VPn0H+
         zewIxvZUnipiKf3q7sTuHQhm8jTKWicoaIpggUmZrI8H7Etlus1IywMd8HMvXJS1+XOJ
         ftBRbbHG/lqPgXUHciB9HOsBxW8+h8DXZRWjlk6yjvZAJZRO7qv8Ktrc+YRl/hhiPeFk
         dAKXgD/odC1CUANoSFPYPuTScCiA3iAG6nMfc/qzZ/x/z/OB4oQTxQvRHYVbvgI72L0q
         FUQ/KJl0MMoY2M9+NHbyRF3aJrnbco+rs+iAMTtBAwa9gkcZKYLIsfNrRyAQpbct4C42
         +bFA==
X-Gm-Message-State: AB4q+uFO2K3WfI6wiL4VnRvvwaIBd3C5waP64mGDedFAXrWofPLMYiKQ
	JtZaGajYLgoo8xmeNhua2qbM6SaEP1oAhtft3cMook7yxc6XGYXQaI1+REIzxKs4vfA=
X-Gm-Gg: AZFdTZeANvw7WDcjxMkCYEcTNOb/vZbQnldNqEDHFSCOn9R8EVl+LH5keb1wLbVp7hH
	8VMvjut2AKhj4NeO/V7gh8WXaYVoNk3MUaGQJ/kDRn/RFlq1BeSWNbDrdEq22TZqsRmOPFW/UP8
	7eI+HYGNkOUOXEh6LTn8nonS4bcM+dN8zA5dAror0cP4FPGLW3jPHvHF4W2Z6ledw50L+7uE6kB
	HMm+rFpU+VVIg0FoZ1KZhoW8o53S1iFjrh5i+vVw2mP/j9HcO/NWl7yE1L9qeGXDJ1SzdOS2JG+
	NQjX64oLc3QdrPCMQypPsiIoy4Idcgz4Y3HrYohD+UmT0kLlEKHue1I3j5AyN/Ac8r61XZokOXQ
	ym+SeVEr1xcymDZBR00710JDHgDdhj5RsskfnzRRb+xN+eZjFrXF5ZrH2oZi0oWo5zGlxEds/oV
	eL2HBzCbUl+PiM5ctERkglWh9L2XkoEmnLBUP1aw51JZcLAeL9OWFL1MtU+j81aoAqm+rAPJYSM
	93N6qR2A6sqwGpkebh6J7LtJ3ko4xVzvhOel2POmq/cKqPJ/oomdKckPQRxym2JO5YY24czeb+Y
	N//sCjDcaw2de3XaQ0LdgTkwil5fQPYsR9eOLP8zmwXz2hQMl6eUNXInZMtD0YTvypY4yWOeuXa
	R1alMRIjtu5Fi+MLLgfl0R90Wa27nlPBJ485zDA3gDUn9Zral3V8uHeU63w==
X-Received: by 2002:a05:6820:16a9:b0:764:ee42:b934 with SMTP id 006d021491bc7-764ee42bad4mr2649377eaf.4.1798833879433;
        Fri, 01 Jan 2027 12:04:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 16/18] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:04:08 +0000
Message-ID: <20270101200410.2880912-17-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Ardit Dulemata <a.dulemata@endian.com>

Commit 7608734c1361e30b96e21a0d55cb599f4c7abd6a upstream.

io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Fixes: 7d41e8543d80 ("io_uring: remove indirect ctx into sqo injection")
Cc: stable@vger.kernel.org
Signed-off-by: Ardit Dulemata <a.dulemata@endian.com>
Link: https://patch.msgid.link/20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 144688e08225..61778ae843ec 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -304,7 +304,7 @@ static int io_sq_thread(void *data)
 {
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN] = {};
 	DEFINE_WAIT(wait);
 
-- 
2.55.0

