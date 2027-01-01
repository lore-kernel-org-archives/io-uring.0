Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833868;
	b=3N+Hadl2SgwF/XfoZTSjuvfBBagiAiCg3Mb6yLLWWq9bUIioMDgzktBaYRx3dtNNH+NQ
	 qvzqtH61mZ6W/k/QbldfUCKMRjKlD1g+2LSTVLq9bmcgaN2j8WYxfCbWhRC7ik6XmAFFI
	 sXfemqpEmxAS5oVAnXfUkqNKmxUqy2r+s43doNNX7Ut4bAMkGAqOoOSueto9sqNWug+k4
	 YqCv+rAhylm0V/h9HPdslaASdumpzSjyWGvWnpUW8c2WkiJq+JkmQUtFL1WwRgeMGJO0u
	 eyoaSIRzpBMvNE4L/tuHj0VMC0cGIQuWub3Cmd+Sbg1/rNBYbxUqtyvBtWmthN216XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
	b=qufDnDjgcdbYwmSsztHmbG045cx1VhJijmtQFjUuHOaMCfHj5fc39XyVfPLa6Afzmbri
	 LDjJLAF/vxTnPEYkGbODSyDq3zJJLCINvXLTHhAgIA0g+Pfr9qwK6FzHRbLmN4/Eso3hF
	 mxP0ctEj8+p2faobMTMTjzF+5JRPlj/wrPee2Xi2oYuMXGsd2PJWHE8AX5EzNFBw69xmv
	 edi2rRJ0KzHjhlDLFPzJENpYh5owDoJNzgQdgIBNZb1zkQQj950k1CZ7fmjC/p8A+YsT3
	 uzEOKd0q7UAmpoSzRX5Pixwpb985Z7/bvzZTXO+xW+5cYn65tNqFX3zPDuc5sH5lEwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ea3jXGTS;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDEE606A685
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDEE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ea3jXGTS
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-865e37abe77so5858149a34.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833867; x=1799438667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
        b=Ea3jXGTSF3og+RjeYftKfXU3/KL0RK1RrsRzB9k4fN3N6D8OuziTDlCVYp8DqrBzED
         uafs4vaBCG/UU5ZKDktX3IlW7mSCP9/zfb9+rKIrY0tkegzG/VhMErpyKwGjUzcSCBYm
         kBvoHr/ag/nsOFzDsk/Cp+HxHbCTuT1dcdpPkBAWGlo7O+w3vuDoG/RIGLUugO0R/lH+
         en0C8sEAlFfsJg0T2mT2puL20H9zLM241i08e1qvV7YI90ETnUGTuD6VtZ0HCkgybQkD
         4+hTtqLAppmbTMT4nv3bGdjUstM7oUKFnvbmpph9BBgSCQBxMJcN8XDhhqyqNK3/PGqQ
         vRFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833867; x=1799438667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
        b=Zy4VzCFkdnx46Sg2poQhYS2Od94uJ2QTVKgJSkqZnZjhx/fhjERrezzQFAyy/EFZgJ
         bDzZcX8HPmflvTl69LZXEBv7y3RqonqIFpQSuLtmEFSK9MO05Wg/gAlz+z2Vv/3mAJey
         dfVJQQy7k0hvu2++f+Oi711Ghpa6dCaZ9vuywF03CIb95Ko6Lfed3hGxVJK++pCGba1I
         MmV0Sfse+rpXBZYsQextf5J8uVz6B007Ui5nFL4Y91eLebPg8hLC3Wus2vQcoqu30s62
         7PfbQE0mar5fFWurBnRYP9NYHHqFbTHmiPugCZGnetr9ArcMgSwLXtcBbtHfQ8fQLthI
         SmGw==
X-Gm-Message-State: AB4q+uFyoJk4iooMiLjuuxJkGLeTmChitd/Tr85sA4yTkeWv15j+sRRW
	7oKA05FfH7jifPuhzRlxJJ+wqVDz2c8/kal1QcxIOq9BUwKAXMERi6C5clUbIyNsgD0=
X-Gm-Gg: AZFdTZc41DOtarh/odMssXVNqY2BaW3S0ev8z6vFriXT6I3pZ/4y0xbmxNvrC78Q8NL
	k4oMw4GHWbFqFAGhJiMS2H38sRlrdbdE1EDITB1GV1hYwpuMbF0a1CJJsjvfQUXDjNPDn27Cw+o
	82Xbb9rN1vBRjdC084zKTjimaemC/2oSfENBLHYADSqs2XejYvjzPX5fHHdUw2dxq+nwywUX5vq
	8X1WelTVhhZq5isJDhfSViTrPHC5FzgvnE6OMUcS9Xanh04OBQpHKAwO38cWEsA9wkM49z+2y70
	hfmlQ/uOZ66I6L/oBvjP/0H8t/dLupF+5+/as6s4FJ9LHoxj98XvcBxE74g8QhMNJvpeQgaXLFX
	wrAJYDc27HeDwIkzdFAfzPxtoXXmiYt0VxUqVf223BFHIwxu3zmVlBiM/C4DFXqLm9QXmtgyKAg
	O4FXP9m58jNpQbxPmaGlFmDdFCRt6wz6BGOHOpAFV4TmIqTLeOm6V3+IMS+OxCKkdGYMAUbaIoV
	HNCNK+jcWV+B1V9hdcU0k3sC3DdEgZqsoujd92kqeaScFkf+kESP8f6BDvL9n6rrdEln2Bf5b2g
	4CgD1cELyvM24KUsDPZ4tghAqGuMDEvBi74KWquMYOnL/kR/0f4jWFVciacbpFM5utI5LpA4wLB
	Vo6N+8qD3hPRBtSnYkJ38L70qufrDbhdafA5XZEjbCnpel1VZdgzQHNlTMXI5RV3WsBWeJ6wmt0
	te7yI=
X-Received: by 2002:a9d:6519:0:b0:866:d154:18bb with SMTP id 46e09a7af769-866d1541996mr14892482a34.13.1798833866738;
        Fri, 01 Jan 2027 12:04:26 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:25 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 08/18] io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
Date: Fri,  1 Jan 2027 20:04:00 +0000
Message-ID: <20270101200410.2880912-9-axboe@kernel.dk>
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

Commit 6a3c25e545e481f632ea564c2e7a7fb4848e9c8b upstream.

IORING_OP_MSG_RING with IORING_MSG_RING_FLAGS_PASS lets the sender set
IORING_CQE_F_32 in the CQE posted to the target ring. That's rejected
for a target that has neither IORING_SETUP_CQE32 nor
IORING_SETUP_CQE_MIXED set, but it's passed on as-is to a CQE32 target.

IORING_CQE_F_32 is only meaningful on a CQE_MIXED ring, where it tells
userspace that the CQE takes two CQ ring entries rather than one. On a
CQE32 ring all CQEs are 32b, each takes a single entry, and the kernel
never sets the flag by itself. Userspace that sizes a CQE by the flag,
like io_uring_cqe_nr() in liburing, advances the CQ head by two for
such a CQE. That either skips the next completion or, if it was the
last one posted, leaves the head one entry past the tail.

The CQE posted to a CQE32 ring is a 32b one regardless, so just clear
the flag for a CQE32 target rather than fail the request.

Cc: stable@kernel.org
Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Link: https://github.com/axboe/liburing/pull/1714
Reported-by: Karan Kurani <karankurani3k@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/msg_ring.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/io_uring/msg_ring.c b/io_uring/msg_ring.c
index 3067c9343991..f5952a34a027 100644
--- a/io_uring/msg_ring.c
+++ b/io_uring/msg_ring.c
@@ -102,11 +102,19 @@ static int io_msg_ring_cqe_flags(struct io_ring_ctx *target_ctx,
 		return 0;
 
 	*flags = msg->cqe_flags;
-	if ((*flags & IORING_CQE_F_32) &&
-	    !(target_ctx->flags & (IORING_SETUP_CQE32 |
-				   IORING_SETUP_CQE_MIXED)))
+	if (!(*flags & IORING_CQE_F_32))
+		return 0;
+	if (target_ctx->flags & IORING_SETUP_CQE_MIXED)
+		return 0;
+	if (!(target_ctx->flags & IORING_SETUP_CQE32))
 		return -EINVAL;
 
+	/*
+	 * All CQEs are 32b on a CQE32 ring and each takes a single CQ ring
+	 * entry. IORING_CQE_F_32 is only posted to CQE_MIXED rings, where it
+	 * tells userspace that the CQE spans two entries. Don't pass it on.
+	 */
+	*flags &= ~IORING_CQE_F_32;
 	return 0;
 }
 
-- 
2.55.0

