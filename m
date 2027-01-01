Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833830;
	b=TsO4EKn+obAtX6Nh18G90J2sQJfsjsG3y4z/G7tzHb+5NQmbYlWPJ+u1cBsLcKJe6STQ
	 YfQfpEl6w58+mfrUf6pyFpi5r5Jzms0/xl2xBUl86vLlnz9RtPv44uY9OonSH5TIJfQel
	 pjrvCJSs6TWswt0mbMk7beLhQfON5L1vqiPyifIAW4zwNqyji8bWU3nCIR6+OhlEYnsHB
	 YatUnbF9vexspDETxY3+lboJ4rgR3e4gtNiev/eZatwOl7RkyPImexcD1hUijFifjHxQz
	 ZiCQOtxCKNO9aFUDr/DeaqK5K22Uy/6McdSIwqF7dG4KUZCkKX3BDcd3dNC4aKjykZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bBwsaQAeIS0ZXB+Mqu0sSnN2VMybEu2S7W+xAb7wj90=;
	b=VNAsZQO7KsGyhJ/iaxD2Wc8LDiBnaSJLWQOUsXoUad14iy65ChTXSJa1CLIvDF6hhh3Q
	 RLtmJU/Kwco7kHfj7lM7CPVF0s2VksEDbzoO7QbvdFOrpU2EXXiRxhcgccuEpbnIfSkJk
	 onJmirljZ426y8OgpHC0F1ViX9jWNrVap9gXO9AVX1GnNaMMsKc/TxeHO3gsV+bdwmc2a
	 aC5YLxgFIaTrnzLkpybLigU2uMBBHHrwVc6vmM55um7Qh8cqoE34cnx5dZg/64M9ZBw2H
	 ytbYXcr7tCLtQBquigCFKaUpGCA5xaHvHKk/TVyv0Wu5YL0yzO6KQLkX2RmCxrxkVyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="hAr/KG73";
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C88606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C88606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hAr/KG73
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-7324cbf4783so5092164eaf.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833829; x=1799438629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBwsaQAeIS0ZXB+Mqu0sSnN2VMybEu2S7W+xAb7wj90=;
        b=hAr/KG73z8RknC+XqKihi3+gyXalEq+w+e2MamMDWNtigMMSL/5aOuseWKK5eHrjeV
         /XQ+MNHoGUE9iDuinB9GIZVAEBT9zlWhwsqNbt2jRx8TELNThfMwgHTUrUvJSYSBSOZe
         QR0xn6nGqHZmbF+TTCxKBolDgg3Cstje+SFrpDrVtadlWPJwV2N122q3O0IRFNVu28RT
         mHEIsykW34oH2ts2zFXiwzhx3e8SvpMUp/rIsC2VpB+EOoqNsGStCwlu6psMUPP3U72j
         BzbbyC9KvOKkjdbkjTmC1N1IWrSk/JfP9xpsLsyFF4x9ZFbSFhiwz4SwPY14JFoNHQim
         v55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833829; x=1799438629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bBwsaQAeIS0ZXB+Mqu0sSnN2VMybEu2S7W+xAb7wj90=;
        b=HaJxL2dXhiovj6xFRsjIpt0b2vBOmcxN7naDR+6O0QsbyTX4Sio7CXKZWSzZ6qN+bl
         YP5ccmCEuwxKV7Lug4aJSN3Le6NHKpISV/mFKP6SjvarjNEd/Jan0lduS8wWjBbZQE8d
         2h7IbtffpzIds3zL7WFXpjUwzv5kcIoJWusAm4Z6na4ou9IRAvhuL90M+FLZjhhsdzC4
         byJgYyjICOgoVLBt7rOiX8LJaHXEdxrbak5oYO/RwUlg3sjUcjznw+TL8vDSAvHtWryL
         dGCWY+YdAZFsQXcKEcs1pMwi7/hwjpf4/RMjcl8/ZULZZ6aESIhv5lMsKQYmhxKcxKCo
         O6vQ==
X-Gm-Message-State: AB4q+uFu2QovDo1I3F6J4iz2/7G+c9tspTVBMrU3J1WIfe4Y7KO30xRK
	+MuDe8EPNPJ89TywRXZZ2F0je+Rwskpo5AlkfzSn9Tj0N0EVh0Cp9sapWYgHwOCLp2Y=
X-Gm-Gg: AZFdTZcV5QWOqyVZe0PulHsfnnej85r/yzXwB0uiqBvY9m35RozEdaoVgnEIAcjS9tG
	36hNux6U4AOJH3IsimBHb2VhtMk7gt+B/7XfesExycEcBED9LiwQgJr3xUzF1hWu5D9Dw/PrANQ
	C5fCS0pfeUBAGwoXXeED6KC7XxPSbvOj5myqlSxQg3ycvW+cK3Afwoz2JA2Yn1vCJVlMzWDxU26
	Bhx1pW9Dp1JMvdtWYcM7FGtkDjyMrUHJZywhrGoOMW4D2UO6qZaqc97EgBVtOiBN66ffmfzEnbN
	IZXTtFnJFI9AX5YxLFVId1OIXDbujzR2RZndhv4FtEZCRstZvJQMh01VnGates7QLmTpKLYHr8+
	ilYRTweQGseKqUhO+x/VNoldCEFTi40fSN39OaNPqrQzpb3mKZ3l02YKAR+thC9yys42ZokPNQG
	rX5yOmDo0qbv/0/CdME5GYPyUxqBrspERsZimJsiOZcGeg4Sl1Ygg8dBRFybLDLZ6Ifk4CtXfnL
	+Djho3bPYBlUu2CfMadBEWWttxNNwquQMKrQeC0Wfszz3gTXY9m3IZEpYdgNS5Ib1eYPQHdc2Yl
	EzeVa9DZ1PY/T+nITybdCQulpu29tWLQ9Ea2xIUGD6WbLYOLdlWnZ4G8HWS3OjeZaIuhIWfZDj2
	f9C4Gi2DbWK29rJZsCKLjYvaOfla4QGJwFzeQKkxJ9vgSBS0rAq5d/naFbQ==
X-Received: by 2002:a05:6820:f04:b0:71a:e389:925d with SMTP id 006d021491bc7-73ac7e903dcmr24498982eaf.74.1798833828992;
        Fri, 01 Jan 2027 12:03:48 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 03/13] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:03:30 +0000
Message-ID: <20270101200340.2877106-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

From: Kavish Sathia <kavishwer2301@gmail.com>

Commit 956777df0039358d52c33697e426effef25dd127 upstream.

io_poll_wake() returns 1 even if it didn't get ownership of the request.
That tells the wait queue that an exclusive waiter was woken, so it
doesn't wake another one. But the owner may be about to end the request
without handling the event, and then the wakeup is lost.

With two accepts on one socket, this happens if a client connects after
one is cancelled, but before the task work for the cancel has run. It
also happens if a multishot accept ends with -EMFILE while a second
client connects. The other accept is never woken, even though a
connection is waiting.

Return 0 if we didn't get ownership, so that the next waiter is woken.

A busy multishot accept can now cause one extra waiter to be woken. If
that one finds no connection it re-arms, which counts towards
APOLL_MAX_RETRY.

This doesn't fix the case where a request gets ownership from a wakeup,
and is then cancelled before the task work for that wakeup has run. The
wakeup is still lost there.

Cc: stable@vger.kernel.org
Fixes: aa43477b0402 ("io_uring: poll rework")
Reported-by: Syed Ali (GitHub: xuckless)
Link: https://github.com/axboe/liburing/issues/1704
Assisted-by: LLM
Signed-off-by: Kavish Sathia <kavishwer2301@gmail.com>
Link: https://patch.msgid.link/20261219122836.62140-1-kavishwer2301@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 8be915a49f6a..68f18778b9b3 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -450,8 +450,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

