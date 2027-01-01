Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833795;
	b=h9G2OUKAqr43w1g+V76QJFpKQwhlRAwYjBwazJbidNwHh1KIk6V6+GpOhCwpvQ7jhvTh
	 EhEX2Pbjmp5WLsCQs6jPxgtxNEC+/Qx0yxwA7hDkR75GTrruaAGzghZguF30Vz4oqrlYe
	 Ufr4KBTzO303nQLPl4X2knj3iIGYjh7linHRnEIPtcheVYXCaV0dCmrE4zRf3RFxemGRo
	 l4UEqL4/n68BXVO5ig1WoT2voAm4rzV3MU6VcK6VdamfFj8BEVFNtbJ0wBuaMr+SE8s1K
	 jSEOmA3yCEnVIo6Vgfvbhh7bjaTFcy5b2O+uoc7vNlu3vF6Hz5qVt2pDVm0Sq4E+GQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QVyG5ePgMvNdMkjkUtl2pRATOsbBLR2udfhgu7fA2JI=;
	b=Haikm6dsPV0vK4puAZSsXELKfhdiRDu+f+Pg/pdchOzFPeLqvVU5Wgd5LifWZX3ry0Yf
	 anQX+WJ1c4CPmjD9PTJB8NWZdy4GcrDGglUf2rduPW7jIUoj3DN9+TlWgjWP3AgiTxKfu
	 KZ1KmtePs/K7kW0nlxCyej/vNJQeCX62gudSVgPwfn/wcbumpXo/czPZcncmfhP1ML2f0
	 5OfKWo3LnqT2fPve+zU+hqRxHZhC9ILaKUng+o1Woc2soG0xRLn9LLkw2AHhouUnshok4
	 hUBqJEAz/8S+qrWSBQQqYbt9n9d2B15XPZo6U7PEXlhhnYsGLVERhRZHoJn/D3b7CIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f7pNXfE5;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A549A606A690
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A549A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f7pNXfE5
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8668ee26fc7so4844688a34.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833794; x=1799438594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVyG5ePgMvNdMkjkUtl2pRATOsbBLR2udfhgu7fA2JI=;
        b=f7pNXfE5B69eYOUU9/mcRvDa8j1smsU15NU7KGpwL0LWBGwLJbfUq0+mAH1CqQgNgR
         4Obmc2ey1KqUGAK9pDuaeZa4Ujy+V84Vqx84y96Cxbsi1TLM+cdK/nqW1koL4GYL1uQM
         QmuDKS2HI9lIjjpg8Cw5d7Z4eV0088GxJT9eX5OaE1UNlOxQ+0joyfB4GDizo/FXZVwP
         mhPCt6/gN8nNvxpxRYlJrmikb3iff2XiRWnqF3C/RFea/8FjT+pnsJLnq4uqaS5YEd35
         nfDJ0fgTfyX1Awj7GZg1+fabjlLUzRHSAhO05o5frPgRPXUOJuuY4UXIF5HVWKYkWV3U
         y7LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833794; x=1799438594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVyG5ePgMvNdMkjkUtl2pRATOsbBLR2udfhgu7fA2JI=;
        b=aXT7L+GIcvLv6jynuqVIydOEpb83LrNzLep8Ul7kDr50luPbRpI/bD2SI0l5TVz9Eg
         qj1q/pFGteNvhre6yoblFfsBA6VgHAtXznzBu3DFsHkbDU8HYLeQR3MuTjIgaZ+OYVFm
         RgxPeDsUfAvnEqOfxUX6MySs41PTD4Poe2ufk86i9OZyjHJl0XjAzd10gdYRkODrW25v
         EuzqfIC4Yrq7v7SiV4W4abUv42ohS1RHXcBXei2cP5XJ1IG0jcsN7jS/92kkT9OH7b92
         TVRFhpJyRUio59genA0vMr8Xy9bFmOgroLFPdkko9fgjgKHqea5cGrui/NysAMf6xUbw
         Mkzw==
X-Gm-Message-State: AB4q+uEkVf6tcn9RxWyZzuPqILLhvH5aBn/g2BOnOorOgQ/pzXawfR0b
	Q8xb4RVE/d7xj+tYz9CTJNgYRp00Awq3aMttkUGB9UPuUnQF+KneBtTzya2aj1UDFvES0Q1yf0L
	Msh+YzqE=
X-Gm-Gg: AZFdTZdd9kJWMfxydH9iM5wFdfWaaQhLSLKU0S9csoWwnMuPh1Idjn2Zo7htY439mrU
	yP4ZRZ2CIfbFN8AP9Dum1QfZU7sy6NZtYGwbJKF9swuQlVMJupdgTSeDzS0ApdCu1FsTw3vPFVU
	0/ReE5byYb/lZsEm8HkYltzE8J/YPx+ys40Z72LKGqATy40/lKMbFcN+un7rdMsz+FadYfZgcUU
	95cLlGmG6wFwrSZug9LJa/Bc2qVOAFAO2jgrW5iNcY3Dv++tGAJrKiGYFtP5zV9c4Rv/umU6PuR
	BFQGtK1rcgurLWQtWQa9M2HFOM2rPqEbN9ajFTk0Xrd3d7fVaqQc2fEcbyPBJMVowxbeKMm++yt
	PXhTOZ7VN+mfrxXiyafV9nbw/oxdevA2zyCI/RE/sYr2PbzSnnCnf+l0TumoXtVkOM10p7wwroK
	u+FEB6+EHvDUokKswvMUO4IfLEiqX80kHIDtqD7IrN8J/k7MTOIpuo1b1pADcQ5/28SQwtjyBhA
	lhEz7sdXXbYXZCxBqtpnDHf9Ot2+x9+unVWcckJMOblmnE3PVBCOQ0ir7weLHsT+MgOYkeQT+VR
	/o5LefUbMjm40B3NqL1/r8DJnKtJYlw0nbBb7wwL88BCps1xnXK1rbij6lxRTAmdF0ycTFk9V5u
	jjnPwqzT8CNWsIZn0xgajF6Oa0TrbSpIk4cXxyAOG6wjSEInmgsw6hQRK4jAyB69tc+xoK3HKMu
	9jri4=
X-Received: by 2002:a05:6830:901:b0:868:707d:f36 with SMTP id 46e09a7af769-868707d114amr11714130a34.17.1798833793727;
        Fri, 01 Jan 2027 12:03:13 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 08/10] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:02:55 +0000
Message-ID: <20270101200257.2871077-9-axboe@kernel.dk>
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
index 8a61597e79be..a90ae5563b0b 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -275,7 +275,7 @@ static int io_sq_thread(void *data)
 	struct llist_node *retry_list = NULL;
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN];
 	DEFINE_WAIT(wait);
 
-- 
2.55.0

