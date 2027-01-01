Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833922;
	b=CSZjboBf/Gz7+eehlIGKIgVnPewq8caXh4qubYfReHCA5CXOT3OOzJ+P5u4hH4viLRzO
	 /DFhYVIY33OiibiVKlWXVl1h934Cg/AgSZrCsI1nLiVRYZjLXIWK8vQopKVU9ZMOoZeRY
	 9PIzqInMtvDE1bbKvJZzWOgnPflQymXpPLU/rA24zDZbPij0RfXrEpc898DFXHdxoroIv
	 fCEOF7bruYgEpbGbHVqIaJMbM+scMenNT2PcwkXZ5ZZ+F9gnAlwsqNCMuM3LKaF+9a+hq
	 JruKkGVs1pLsuuUwsoIs4EI6Ct1SXfVkIGBtY6A5WWf9fEL98JJDfXH/FMxdrHSYQww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
	b=mtltVW4PybtbZRuiEnbuRRJDiISNDNmHrl+QpDIHBnq5DAYYILswk7Kc02f15fEMtu3G
	 gcotOQwpIqR9qywTmrelyrYWfmlSpXQRdVUMeoSi8yKYXXpnFvTWPUsZnbsuBqG5jqzW2
	 Nhcle6FXhLeAAq8GmXGNbdx7+k80lyArxE+92YgSQC1mYkSSv9VEIxaOyQ6Uic7FpzJmK
	 rSWuSPcRc+mw8zQ3o0TDR1DexR+HIvkUCM+1cxzzojemAgHUG0ypFwE+bfg0zZIYBw9k/
	 GOQJfA9WdNGjwEyDp41aINi2htrr78IELIsdT/nwJpmHUTX46RYexZm5QqhDkzbscWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Glg7SyXw;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DF2606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Glg7SyXw
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-585e6c7357fso3593172b6e.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833921; x=1799438721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
        b=Glg7SyXwwvYhSgt6V5qVK6pA2TfRMm9xu2IyNYI73AKu+JsYUZapb+1PWcbydODU2J
         12ARWPSMfn+WbBEoM3CjwGjqY+wZcaq/sFNUnDGahJUve0sM4yd74HauXWEBZrweB+Xz
         1v+yAqEyAlaV0LT87VxSgfQS7rTbJ99gzxekyeBkfnnbAYcXWa6lUzi0iwGl138eSfjc
         750eCvpttVDZ4Y9Nv1EDQPBdMuJuDrfODL+monZf1TM120Mu8bpFgdK3IcHVOTZQIzDF
         bIiF3euVty4xNEq40tw2a1Kz9svyUWkJF6xdQxVImDF7j26zq3gUn+V4Zo0TQw6/jgOx
         Rvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833921; x=1799438721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIyoFXze5XmN7IeyhXiKBxwPiZKoul4cmTUyMeu+/dU=;
        b=j99rzrZnuVVKRnQpyejItVIjPqCS/mZkCrni/H5wkuWeXBnl9KizhGUykl3V6ofQuu
         0rLWc5aPC71n7B/z8aaFWOMDtco0Uj5bl5alw1obfrbSVsiOVxHhI/bZxyEhAJimeDge
         p7ouxevEH33sX/OOqQN648Eeb/kClh1liHJ46AKw3u5mEr6TQ0ge6fD1VSWUv5nuDYOT
         hzMvIOCKCyNYXhUkM2eVC4zGKG/Hu6UvLRBmNb1lKQz4wTF3H/U2fJ4QAO+uhQ/U5Ds0
         /bIxKy7OjAffEEgLJIW2XSntdj8AmXXRpg/wPU3Dz3z7Rm0ZjrV167cUfJUXuKoddZeY
         boRA==
X-Gm-Message-State: AB4q+uFDMacn/vKu1O3MOj/L3prkKwijZFllzY9ovS0bnRV6WbJyXkJs
	GHfFFDojvUdwHff/gTSMCssxXrJ++USRx+DSGXiJMeeybivvqtfv0oeXzhZb3vKgyMkM0YEJQu7
	VEycyKco=
X-Gm-Gg: AZFdTZfLj1zM0cW99YCvwfv0lEWTe78RD9UtkLaGlm9Whuyvkbk0NNy/NUo+gqw9Q59
	BA8/jyWcd9GkGkUm2flZLfCjx04SwHp+s9LeKxp5nqYfDsoRbJn5kaATCL6AgBhDsx8q4/Ej7tr
	yQy+tgKpCjpFl2rCDkqGtJGXPrZbaGU3gw8gf7035fjUyF7En3i+2hJvQQ/WETGproO3I/cbgs1
	/q0E4Vv0Tkvtga8czroo853vvntTn1WpXmrucYO164CNPw0xFBR3PXeaTAIdlabSLFwWFo+KTjR
	ucb2ChAumsFv6yh4tDdKCfmmcuMNNdJNjufQ43oc/9f6rvJpMPKaQcKSJ7XyRdN3Hjf7cM3eWRk
	zIjqzrgAziAL6BLJns4B96FWleddZmvVq9rm0bbdHCONu5FrU58/u2BxMvkOAdvf/N0sBKrqsHE
	twDFHX7enPQe6wf/ebPHW7bk8ACoLX78rDsh/SO3pQn4InntDtEoibhoGDezkTOu1OlQtoM2Kgg
	aoawUwIra5yTa7d+h1f1lUsDB5qJEn/yskhIxXL45rnM0QXlO1emB44qGMHaPiWbtTh/gPqQ55T
	vlP7zbaBwyIdX7mlKwk2pbeqAHkXafDn9yDzQZVaQoQ0ue882gZvbAejiXZo/jYcDhag+NFHiFs
	33jhTDhEXBLMbLAXgVqJLTWiHA2oVZDvT1egxDR9z8ZtKRi3PDSUmXMdSPw==
X-Received: by 2002:a05:6808:2210:b0:574:93c0:5aea with SMTP id 5614622812f47-5899ebcc51fmr25206044b6e.63.1798833921175;
        Fri, 01 Jan 2027 12:05:21 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 19/21] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:04:44 +0000
Message-ID: <20270101200446.2885154-20-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

