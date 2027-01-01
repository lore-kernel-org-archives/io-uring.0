Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833765;
	b=G8BX+ck6szfoULXqaeGpOKBEAE84m/dSRTIvfVdsZF4SIKeOmueY8aO6UWaeClXkI8MH
	 Aw4YkXqqsWY1EKYwII1Va7wFREu8uTJfZ1YRYjj4C9PM4KGcqu8jW4YT8nR7b4A7DpMyu
	 Bh79Esg/XTudKa9ENSJrcP0Y+LsGIFvfzLJzFjIJyPl+mVdAXl+giubILvCRm8lqmaYGZ
	 MZNVUBLXBB2UaKgkeTncwOpoHqqB4rXGYkbIsr2fSRGMraT1Bx3Yrg8rAJO5lxNsbJKEr
	 h/tNTkKsJxCb+/7B64zYQ6d5jZOIp9IUWD6qcNL2KCebAVH+J2F41/oICpP9izZHxlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nEqGRnVcZwCCavHMqpqNpIHn6CUnxsc5I+9BMIX0cXg=;
	b=G/nouX9cBL5Kn7jwvWjiCHhXV3iqKkXkO4pbl6VvrBYPeHWfp3a4RLtAmsCe1pEH8dHq
	 5wHkAvUDPDIakdWb4Up4VXPnAJSWilU+wjDNqrXE92ztXzUdKgQkjcOft7tME06uUaWG9
	 cQi0WjdSAYGHKg3c85p9lHjS0GfL6R+NRbtIn4aYqT1BCmf062ku+0XNlBqvXGM69IpDy
	 nvflwc6PstYvr5fnOsltM6J7+eWbX8rIqnDCKER8eWu2YJiMBbUokuMLmCc2HzfPkRrTu
	 kLujt6iVpPnAr81UjpFZ8P0X2qiAd6qlwpmPCEdZ0IgOlMka9NLHwBANEZZ7PZfIRGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UDLqRxPj;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3142B606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3142B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UDLqRxPj
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-730d908d5bdso4998166eaf.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833764; x=1799438564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEqGRnVcZwCCavHMqpqNpIHn6CUnxsc5I+9BMIX0cXg=;
        b=UDLqRxPjM0lmRiSzAHvijQM71dEQKElDRE/1a/H5Cf8uk8HOe2pKHOOcM2qdB1hZTW
         Kugwh9eBfv/NhwvLso6Oyai70mWJ5cXnrGMS0JzXyoedbfYaJLK5rDhd2FoMMhqVSNUl
         gKVYeOkHX4O+ztnEmUHzUn8vBgcN98iA5iciZk8W5T7t9wfZkxNj08jJTENmtbqG76r9
         G0ehzqoe2UD+0hne3/33FM/46PzYPfK3bQUk9tLm0//ljBFDIh2vdxAmFpiPSYaatFqq
         9f1m8SD0tZh33NQQl5s5iRi+l826TP7/7cvQRYPCDh4CsulY9yl9V57k8Ddggjgq/FuL
         DLNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833764; x=1799438564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEqGRnVcZwCCavHMqpqNpIHn6CUnxsc5I+9BMIX0cXg=;
        b=RKS0wiMsilcadnG/478Ot1MSKPy75DUTyFasqQlA4BIMVjtEXplXK5nO7w6MAQRwhG
         SiVMV7JdTcTBMGCxTPyZXj5MEwdhs82uUGq7K+bPvy0A/pF95INQ6l3f6z3iEcsmqtuV
         3uIrM1tRRxp2weDuVMUVngwfJ9rlFm73iGYGZrKW36cWc0ddrIy3Vz6U5ibf3Ui0uAZM
         fF8P7AYgIM5+660X+jEDD7h+LkPQ3GmYgcWrPltMRc05KaRk2AssO+KhPynYUpPr2r8/
         /zSGkp6H+V/pNRVxA1a0+BkLkBgUeh+K5ZxQx0aASLQ6nS2GauJhGjDA2H4J7UrOs7jZ
         jZAg==
X-Gm-Message-State: AB4q+uGd7tNFQgdrw6hDJF0RKrQ1TzYELTKbtzZhEUCP1m0XxzscbTbY
	xzJs8OhuIw+KFShKBH6MzrIS2SIlnm3/6jEASTcTTIQLC1WoUCZVwnrC2Av0KpN0CE0I5yw4ALn
	879855Ts=
X-Gm-Gg: AZFdTZfTYBI2GgJNOBN/GIRPm5RcaMYnX3LqQKbCCx0s79qdjWizO2X/YHizOk4Zn3S
	7WXDb9V95eT/RAg2oy4BdSYNxtRpNOzXheSrvDUfxcfv1JetkirEeV/K/+bW9nxbRnJy6ank404
	qQuUs8UOnYNI2h5DoMNvSw7ZHtwG2Ww4pfJVVkFH6tZKoysoXCNHkYPZRFaYIkUaIiTJlBR/u2Y
	iJ0inWgX8iSbQskSVOmGnO9ovc887D0Quh0+ZdspEFiZdAyrrdaYchqIoTjKQxbAKnxFvRqhecz
	pp6JUvMitmM5gVK6U0TAmpqVNwY2HEn0Ep0OyPaxWTHz+A3KvOP4UEsJ2K9O4yWjaOa8KdivVeF
	N2vr7mVa+2x6fuewX65RDwBZc2NKKe+XJF8ziUuC4k6Xskd6VVmL1H6FI7NTY/TttasQg/CU20m
	E4GRxmItOCUR/lTEoplAgygHrxhjnUtqNWM8NyvoNkiXV+Ey5+gvQHwZfmkUCJwyfHL7pP/Oezw
	ZgIxK1ElbfEjSbgvR8tWPaeOAMmOp4Jm1x5Bba6dotXr+2F58L9deIYqmS9l7RQm73YPjSAFtzD
	5lLmbrhkOTr3jQStvrkbsbu9lqqdLvusWecMNleDCnHwU+ArkqHheSsmWIsL9c+eLuAHK6b8Tnb
	9WWd7pT+UJiOcBBeTmSLuTP2w0b/o2ALW0xzxzJVYPrCxiSUmjTw6nlEiig==
X-Received: by 2002:a05:6820:c746:b0:71a:eb81:7717 with SMTP id 006d021491bc7-73ac69620d4mr19834482eaf.70.1798833764177;
        Fri, 01 Jan 2027 12:02:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 3/9] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:02:29 +0000
Message-ID: <20270101200235.2868480-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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
index 10786e84b372..4175e71fca99 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -493,8 +493,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

