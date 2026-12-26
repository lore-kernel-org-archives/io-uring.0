Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326547;
	b=jjPHW6oKB2HiAuloevzwkR0S3nQz5rc+dPnxbok5VcfrADXNRmggWBJz8NjUcLRuIxVA
	 2L0CSf7jZchVvO8f4oTW3Q3/j+ra1UPTd+K2pFsxSOkrwnwnHADd4ZDQapZcXjMKg1QoE
	 eswiRfsbPXF8/4ae6V7eqFNkVatCzcnv93Dd7Zug5HDAeQCYaW8q5Wx8mfwOGnD879mgC
	 8EEZtHS/7HVE+UQCADfGLrEWuRsMaYpCdqshjp9nhqOP5pHo28QWzWID/f0ZMlnJUyzh3
	 tJKo6Ra768r/0FvspH8nOrYhZAHYqOO0kTwujzyUtYSSR3Shsv0ESw9UzfHWeEPQKCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=DdRNDPTOh9TFxExRnqMzhHaV2aXOGgygOrcKRkRWU08=;
	b=OX0UN2psaMzLBNwKKzryJRvFe0UXVJBN3MzRABUfCJjAencLr4d0j0VQZilVj1zjtnf8
	 1z5EQ36nnYKBK9CtkDe/eegB6mdyg+OghUfzgbEmk+abAR6eA8AzWrICM+htNxRAeqqAK
	 O2dzCo9cD/UKI3JPOplJD5b4wN/V0fQHssmjTcAr9H5A4D8jDUCkuQNh/RRKOoUxoZd1J
	 F3Vtt27gV6IBskLBM3pvalt7VdrwXwuRn0Ob+j18KH7S5Jnmbv//0E7llr5yGpbkd1Apd
	 ipIryv3mJ42FqIwuvt7idQQ2GZI/sUfuEicLwt/09+r0zQv+qjiZpWBNqa+QEi9IIug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xC2scOVk;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2024B606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 23:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2024B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xC2scOVk
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso8406998c88.0
        for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 15:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798326546; x=1798931346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DdRNDPTOh9TFxExRnqMzhHaV2aXOGgygOrcKRkRWU08=;
        b=xC2scOVke+0OnziYXtic70CJYRLLclITcJ+T9ATPWGGHYM2dv/xdkejpZxA0Rxnf0B
         VmvzfJV3Anbv3VmFNsWRZ1gY6bNSoWJAOlr4Pn1rF+qOaVopmgfd5oayhFo8zKtwSd3N
         sXnSL8LOayyyXq3DeAVbOhs4dD8DKRPjXlLJ84vhuW4h7OH1+jl3dsowBYLsxp6mXJ4i
         McpIBcxFu649EEsgAoxmpCqWWRZge7hIGznSGvUOwy1ooGJwrAiaV6WbQ2GuLn3S6GDF
         snc+usWsl5Z06AewCcDH4C5sRNQ6lCR5JKIHLo7Hv3tlo2ZeKRKx1aVaLVJ1f5rY0PEF
         lQTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326546; x=1798931346;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DdRNDPTOh9TFxExRnqMzhHaV2aXOGgygOrcKRkRWU08=;
        b=jh51E6aWWfGyF4T5/asbeB5MImsKXJTcJfZaHZOZ4Etx28/9tWQGrdjkuSOuaKqfDh
         nRIbavqVfo/Xy1a2AF1gG+KRWHHe50S4/MoppRE4lNoelxIAuXxc/dZfkW2ue5rMxpuW
         cEPNgIrHtPz/ECkqipGYae1fOKgt4Wz3KMqTjCu2UNznuVVeKCB0F70QFFCYP1oymoRp
         xrYZRRd2zwfzWeXeVTCb4wvhXJDjyl2brOMVsTLSb1/7//k7O7lUEu6i04zlBmN5N2rE
         1EsEf8b2lwodW/LFMyk4lTUHFgUydCaAeJlu+bnAFgYyI8ae4c93vrFSi9WRnOjJ5dEc
         0bXg==
X-Gm-Message-State: AB4q+uGymEwkaAf9ikXYaIKjYfjH2o7URLEdS7PKnVch5ceXK87GPy0j
	0lVYe/eUefeTWcA4oimIcOIQjy3M4NDlPziaTmreivHfXvBRJFui37LCshYhi/+KZwSo7bYRk70
	zSreS5hg=
X-Gm-Gg: AZFdTZfMsryHYV2zdAs2NyTxKXm7YRXV0TnorG0DMm5cUjGcZWJvIRQ9HtG+zboP/QS
	bU82BSnC0xtCqbBiOysKblsecEas7zzgaAoEcSf1QqtEYZYuvLsX5xjW1Tep7QbAkslb3WQM4kv
	shx/mWVOqt82HG+RobIx8BQiTqVRmO8sWqv93GsiH6RPFpquik1TieQmeNRKGJPLhguCRNRVm5J
	nlnE8mGPmgCb4jWORQn+3r7svfkG5NoGZFjODCt7i6k5XqsRP63yyzo31SrNPTfCZhla7SL5K8m
	/vMmejsNajKe0Cc3SSl9c6nd4qSQWh9uhyTTXYFQ+8SDguVKZ2A7VlUIJyF5ZO23Mqq13NxwFrg
	bNEcbXFPzo2088/x2BCVViFKZEuyaLuhxPFSEOm50wW8b/g9Ki+JXT4dOGK5T3bKcCfC4EaB39a
	3QCm7h2xvXFxaygG/RS7RJPQL9ogquxgD99uibR+NtFEtaK6lyFvtHa8pDa4J2EYZI8dQGXxOkI
	lTF5vIYqwafppwDwYTrlKPsjxxqgJBP1znzexmHp2TBfi4tUqGejcildEP8QKmrHpAfQ0KbWpHq
	cflHaB05ohigd8A+x+FAxw3dRxwsvTE6FSBEQL7MS5CulvDkE2KTkv15N8Eq7Dc4hwm8KmscYF0
	FP22p3CuN55+lY7pZ1z6laGyx4svtOTIDWquW0AbzI7yQ8IazzF++FYqPX9hTDtl/vn3VEK1l
X-Received: by 2002:a05:7023:c9d4:20b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1c9ace2d2f2mr15501169c88.0.1798326546078;
        Sat, 26 Dec 2026 15:09:06 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm76752981c88.8.2026.12.26.15.09.05
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 15:09:05 -0800 (PST)
Message-ID: <47251e63-251a-499c-ab33-5c5f1be551a2@kernel.dk>
Date: Sat, 26 Dec 2026 16:09:05 -0700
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
Subject: [PATCH] io_uring/net: require IOSQE_BUFFER_SELECT for
 IORING_RECVSEND_BUNDLE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

IORING_RECVSEND_BUNDLE is documented and implemented to work only with
provided buffers (IOSQE_BUFFER_SELECT), but neither io_sendmsg_prep()
nor io_recvmsg_prep() rejected requests that set IORING_RECVSEND_BUNDLE
without REQ_F_BUFFER_SELECT. Without provided buffers:

Reject IORING_RECVSEND_BUNDLE with -EINVAL unless REQ_F_BUFFER_SELECT is
set.

Fixes: a05d1f625c7a ("io_uring/net: support bundles for send")
Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

diff --git a/io_uring/net.c b/io_uring/net.c
index 0444516a5fb5..d302bffdd4b7 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -455,7 +455,8 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		sr->buf_group = req->buf_index;
 	sr->mshot_total_len = sr->mshot_len = 0;
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_SENDMSG)
+		if (req->opcode == IORING_OP_SENDMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 		sr->msg_flags |= MSG_WAITALL;
 		io_req_set_flags(req, REQ_F_MULTISHOT);
@@ -907,7 +908,8 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	}
 
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_RECVMSG)
+		if (req->opcode == IORING_OP_RECVMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 	}
 
-- 
Jens Axboe

