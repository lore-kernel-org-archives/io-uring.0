Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254986;
	b=fpAHYKNgScoFgrO8EIf3leVxU77l3ojRMnK6EU4W4sL0OE7YjbW6UwskZB5h+eA5WTNl
	 P2C2SVZO6VHsAr8wP6f1jI5HcKSEuuzL0osvnBh+GMDco6XpykDnJYSi3agEQ1c8+Ae3w
	 XBCznNlToN/qApJxeWygbt4q2EdgV3bFyfcIk6o9MggsSlNK3ekwAt3o+h+gbejYaW6zR
	 CefJIJxwfAtqEfIEvQiiGrDsb8e/ecpyjmMZpXk/1wsT/AAOwl/qzR/nAo996OYsujRps
	 +a3HawG1AsrNzq+9KhvsW+VgT/tAquzwSXdvzNu4nOBxYugoLncvSO5TY/ak3dTxyQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AQ9/zUkZ4g1CH937lfHzIqIdSzvRHiPUmgU96susrnE=;
	b=WQb4Stzv6z0sMsAMrsrnMfU8hCy/+ncCS/U4fRJhW3WDqJ52l89sX4MMoeMmeDo3i0/H
	 bQbVijlZJETOOcetxELc+iaSHfWPwOez7+RcxNmDYFdb72MUAaEBuZNismuHzG/kGz5n3
	 ii/L2/fI2zQDpaWuUsgM1qwUZa/V8AQD6s/atRJpRGOB3i6GncoA01QuPaW7q6rUdwvSo
	 smZZoSJDcwbBwwUH82j/FwrSPdbltheOt6WftcXmAfc8H+CshJFWtRNSOWQN08mkFlvnY
	 sFCPJ5hmKBl6D2Qu7SU2hYiRZedq34hMPKuBY48Qt6kluHKbP1Z8r/MqCejYCL2eH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oVBcDrYa;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D26B606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D26B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oVBcDrYa
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-866d2f23036so512129a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254985; x=1798859785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQ9/zUkZ4g1CH937lfHzIqIdSzvRHiPUmgU96susrnE=;
        b=oVBcDrYaDmCzbHIbBV64naU5si/KTScJKwCYZ67NIEMiPfMVwn8UHOann7WWBo9SD1
         D7AwXTx74867vKXQubwWzssLtb8ms5YKvsCv+V6nVTZcV9oPKTZp+A5720gqKk/T2TEk
         iVxRHqIChAENaO48RAHuVwGYsliaxXi/VRLE0uF2I0GmKteuaqyXQvjqWfAACUYsNO50
         0MH+OccEWI77vx61EJhDXesy9cBnNiC0tDQY+IrUZ2hTJ5MqigPzq5gqqsHn+tXvLow/
         hQIyopzsR6vU2QOgZM32b3kXN3GFTBDUCGSQIwPPHdN3QtGeexOGPi+LxP0itk8Zl4Pn
         2chg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254985; x=1798859785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQ9/zUkZ4g1CH937lfHzIqIdSzvRHiPUmgU96susrnE=;
        b=CCFZNeUFyP1gSmiAlYKRYQsovzDQzpQuhkFICPZf7ijJuIUllOJ9gS6LciFF/55UrM
         G9hIrtL+O0Zyx1CQnu9rnrXBSv7rRbmx9LB2+c5gyzl1e2DbX3gJoTGxjmNAfv0NRXPc
         jMqNNpv75pVomlrm/5Sah0VkWLFc/Y1zp55fPPHIGit1JY5HymjfyyLCVNOXcvSxjBxI
         e1GHfswdNsTj0XLbHQJZoLg9/eR2Ulg3xqryOT0Mq7JgfqXJpIShKkwurz4KTERFYDS2
         mJCC1bmme+xEhCD13hxu/tswjghjpJvy7dESWd+7kI4mXn3xqmD9B3g1CW0rOMrax1fn
         tx/Q==
X-Gm-Message-State: AB4q+uF0evpAiYTvcTysqPoINnrAuMF/kKsS+YLw69TjI/DrWZW+EJcU
	Hw6UY2JXcu+MZ3SoKQjneTFHJQZNpN/hVh4qUPmr1+3q2JFEwGbWzqCUzGbZKBomvCUX8LbxdAK
	3AV6cLm0=
X-Gm-Gg: AZFdTZckGIFyGnKDaSSdowzB6g+Eklpy1uXj/fE3FFYavmD5oAvKl7giD19XtwY///0
	5av2xO5t+UH6YvZP7lY7ZblmQrUvbeJYjeguTy5n/0hYXbrZXISLBqS/6KPHr2uWMjIdqCna0UJ
	FVqBF1kMTHLycUdQHPb4cIuBqKpO11rlrVb/X3rf3D9mWfBPaKKnPksE3zRLzC1sVCtFYR5wp93
	vL9CtERsS0ovintfEhN78zdCXiXuiCyWKejWs/pRT7esNmoTOfOj+vHYHW8OGMzWCQmON40BGLx
	sXI45JeVX3UT3aVWVOb/kig2GLqR5CMCwTU/+WNO0KjZBeAMNAwqksiCnN+U+LzZ1VXvoEWFeIW
	HwPDs5sLYsUn17XFpbjDWf+XSnHsjc6rNb+A7Laf/p6WM16ak8M6/JvEplDZucFB0P+1S3hJ80w
	Fq/uBMAsytUVaWAJbH4wSJJ6z6bTEif6wlysygAF3ld+89l+W6Rc3mh+pMYxE2cV3KAfklrTI8n
	NV1uJXLIZAo0mmT3H2YczQSyQ1AmmOmcdxNUhgPY9uaZrgS2UFK5BthPs1dLw+rFpl/N5HkNLQB
	HaJUiQpK3GSQIqOZbpCRgm/xTOt+jrJW24NL3gi0oxpUWSQ5jwxOK76D6zPfQZb46xq+hL8x6LF
	6cH1bkAGSKqU2sl17b3xPcjTuGTK4uDUx3E0MtI++keZ/pH1aNK7T2BUGGw==
X-Received: by 2002:a05:6830:680b:b0:862:eaac:1738 with SMTP id 46e09a7af769-8667b3afa95mr9576455a34.10.1798254985259;
        Fri, 25 Dec 2026 19:16:25 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 08/13] ktime: Add us_to_ktime()
Date: Sat, 26 Dec 2026 03:16:04 +0000
Message-ID: <20261226031609.3146085-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: David Howells <dhowells@redhat.com>

Commit d1fd972914239996dbd15c5142d7f6e09d95a002 upstream.

Add a us_to_ktime() helper to go with ms_to_ktime() and ns_to_ktime().

Signed-off-by: David Howells <dhowells@redhat.com>
cc: Thomas Gleixner <tglx@linutronix.de>
cc: Marc Dionne <marc.dionne@auristor.com>
cc: linux-afs@lists.infradead.org
Link: https://patch.msgid.link/20241204074710.990092-2-dhowells@redhat.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
---
 include/linux/ktime.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/ktime.h b/include/linux/ktime.h
index 3a4e723eae0f..383ed9985802 100644
--- a/include/linux/ktime.h
+++ b/include/linux/ktime.h
@@ -222,6 +222,11 @@ static inline ktime_t ns_to_ktime(u64 ns)
 	return ns;
 }
 
+static inline ktime_t us_to_ktime(u64 us)
+{
+	return us * NSEC_PER_USEC;
+}
+
 static inline ktime_t ms_to_ktime(u64 ms)
 {
 	return ms * NSEC_PER_MSEC;
-- 
2.55.0

