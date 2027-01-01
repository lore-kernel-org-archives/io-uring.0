Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833906;
	b=uILDykinEEj16UjD3tYz7aIou24xevngexx9MA3Kzrp1wAxD/3EWVe3yKmLLr9bt2T/G
	 wBsEWc6gk02qLhCHP7vdLAbjCbaJ8wyZhymGmjTHH+tfLzps8jpOATJpFIuYkkcAwDJLI
	 eyRJIuRKlBFAhL+qrZGTMb5UBkJOixiJfgFxf2QFH6FO6rnDAtUfWsktIs2nCMLXw0+dO
	 BfKkNkDNg1zRbywMbg/WKu4rtJLpMmmQ4FTmOLAewahr6Jgw4ihLzM3mXP54yExfoQ6ap
	 Zz7o2yW63m7aS53rI3Wci1YtP0qcHfBdERY2g7DHcgzbpvl7ADIIO94btfFPpYrucjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
	b=3dJQ59puAE6GWujK8rbg4nljklXjOhxHXO/GKMt2Wwzj5Y7N74viICQG6X3F2gKnA4ua
	 VnA8xvZxDoFNJzr6QeGsUjzlAr5AjwACK78WD6LtV34T/I/ofCmeno2/ZOAdX5GCLh5iU
	 hf28wjq4RL0MOtUTKqwCPOvOJ6CJ2MI7dUkmg/EJdrKBpy0++F/NT/YYvru2DhGb07OmB
	 vT7GB8493bXbs6gjYjYcK9pKAfzPDN7HFOF9oQEmYRXf0g6GCLplgbaU/NQm3Va59Zu2e
	 ywvLlY1Nikqa1HPGc6rR13IBZBu/B3YbD+7tgNeWmOY4zW/6MfYr2n9dIBbYa5qBg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YDH65jK7;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1082606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1082606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YDH65jK7
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-5848dfa44b7so5013755b6e.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833905; x=1799438705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
        b=YDH65jK71xwaw3JTcXP6tEXPvQVMf0RJ5VmPI8xXVP3/71zaRqZYOI5sJRa8g1LGne
         vBJMRA+4e5ajuJNjdpF20ATbzN9ajSDR2NpgZvccHHYDUdW4625NJ6pwtNOfE2U2L6A+
         QX4R0pGLAkgs/wjqSrChqbgmSouCfQzWRpulw6sMYkg85vKo4fzNR112MkStzTquR84i
         xYKdicyQjQmAOLhJdZi1AL6sBK/bOy5Ut8s0g0+IbEUe+vFFBpqhcpAQ+9dOswYnyo4o
         X2bL4OWfqezElStYfUqs0v8lKtW6oPf2dDmOzR7+WsIi4gb/YksIRv2BZrtt4cb9h635
         Qbjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833905; x=1799438705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lryco8wU/GhkT/qxA6kL5HV+dsF0SZDZb3Joavas29E=;
        b=N2IdGPYDtTKotulk9/l+UqPer1LApsiYqoZ5KcxJJOmP2cbFlgJ/QT3F5Xr0b/EaPW
         3DhKD33+c+Zwrgo7BpLKzolv+L3GsLgxpcOYSZRCn7F1rqI0HRBXrGHodT1RF7iv0v9s
         wzo9HYHlMaJlth6XrG2PtAMsk3h4tawSL2l7Y1fb9E7YmOZITZy2LSW79sVRrT6o+lKe
         hxN2R7j2syXhIAOxk/vubtY+oniu3Yrj+nYkixqDEqP6MjocNxnJzMFhiZq+5sYSlGz2
         yzwkqSjNgpS4ou1mfhYi2l4V09FYP7CoXWR4CFU8aPxMCcovw2WOIO1p4nBJZkfrXgln
         Jecg==
X-Gm-Message-State: AB4q+uHxz3Mp2UukGU6+CCM0VIUFR5ANcwzeEhN/SYZJnFt3eYpsNNsg
	wJx9jWZz6lKbtz0t6toK78JEo86VtnGFbCHwOH2ZkTztQ0BxGLInKb8RvrEYN0oKTAQ=
X-Gm-Gg: AZFdTZdYQfZuvbzB0nP3BB4oaxWX7Qu+JBaowMu1FM1nKuCpCt4jbL26wDtvuTvaHrU
	VhBYBofF2wG+edsniSQZpXw/g5zKNmlLxPV2l91ZeRy0FC+AgFsljWuQhboDEmzxI+lPnmB10ba
	OO5SUSW5AOp9bC6/rkWsFSM/h1cBO4aB6cuMhJiKMEKZLdBnxrsBPUceAuH2vn73kPISaUd/p59
	j3AHpD8DxWutCB2nxdcW7RZ3u9My2JivgSaESnzrVO++ZbRafuqDD22sncMSJIKhfpMEy95qW3p
	DIUB4hJ6q+STcsu12mSniHFRq16xkqyzVuY4Og8f3rN+F6X9epnxTZgz1MeCnAWjBhm/C5tjL5I
	kvQXR2pw+tYbmwt5JjN3dCNpsoElSl89l4vm3bMQOGcykphHlwCU8xkAlGRBFAmbqPK6HP62gdb
	RybxKn3c28iF9JK/cR+Iqd7yt4XT/YEf14boVFlsy69ommeJ84E/34A4J5M3ESpLfkPdFcbBJpM
	cRUZP2JXQxA2rS3uBSvHac+vCcUHCahRaFWqjqg1c9N7CnGqEN3TkQtKU7vbtOcQ3iNd5XxnlSk
	S/Wjqe21VeuULoSCRFUr4DN2LsAGTQ6sRawIFNA0M/+hq/pcUJT3LiIOCxo6TeF/euiAdb/T2s8
	mPaJqg+JEF/908Xbi/5Lw5E9AA3TxMitByyciGvuADH4l5tL0q3J7wfV43w==
X-Received: by 2002:a05:6808:c12d:b0:589:6b54:fa94 with SMTP id 5614622812f47-589a38621dbmr29549183b6e.51.1798833904940;
        Fri, 01 Jan 2027 12:05:04 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:04 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 09/21] io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
Date: Fri,  1 Jan 2027 20:04:34 +0000
Message-ID: <20270101200446.2885154-10-axboe@kernel.dk>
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

